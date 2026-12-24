#!/usr/bin/env python3
"""Validate MIG audit JSON records without altering manuscripts or audit files."""
from __future__ import annotations

import argparse
import json
import re
import sys
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_DIR = ROOT / "quality-gate" / "audits"
OUTCOMES = {"BLOCKED", "NEEDS_AUTHOR", "REVISION_REQUIRED", "PASS_WITH_NOTES", "NOT_ASSESSED"}
CHECK_STATES = {"PASS", "FAIL", "NEEDS_AUTHOR", "NOT_RUN", "NOT_APPLICABLE"}
SEVERITIES = {"critical", "major", "minor", "info"}

def validate(record: dict, source: Path) -> list[str]:
    errors: list[str] = []
    def require(condition: bool, message: str) -> None:
        if not condition:
            errors.append(f"{source}: {message}")

    require(isinstance(record, dict), "root must be a JSON object")
    if not isinstance(record, dict):
        return errors
    for key in ("schema_version", "manuscript_id", "title", "audit_date", "source_snapshot", "gate", "checks"):
        require(key in record, f"missing required key: {key}")
    require(record.get("schema_version") == "1.0", "schema_version must be '1.0'")
    for key in ("manuscript_id", "title"):
        require(isinstance(record.get(key), str) and bool(record[key].strip()), f"{key} must be a non-empty string")
    try:
        date.fromisoformat(record.get("audit_date", ""))
    except (TypeError, ValueError):
        errors.append(f"{source}: audit_date must be YYYY-MM-DD")

    snap = record.get("source_snapshot")
    require(isinstance(snap, dict), "source_snapshot must be an object")
    if isinstance(snap, dict):
        require(isinstance(snap.get("path"), str) and bool(snap.get("path")), "source_snapshot.path is required")
        require(snap.get("immutable") is True, "source_snapshot.immutable must be true")
        require(isinstance(snap.get("sha256"), str) and re.fullmatch(r"[a-fA-F0-9]{64}", snap.get("sha256", "")) is not None,
                "source_snapshot.sha256 must be a 64-character SHA-256 hex digest")

    gate = record.get("gate")
    require(isinstance(gate, dict), "gate must be an object")
    if isinstance(gate, dict):
        outcome = gate.get("outcome")
        require(outcome in OUTCOMES, f"gate.outcome must be one of {sorted(OUTCOMES)}")
        require(gate.get("human_review_required") is True, "human_review_required must remain true")
        signoff = gate.get("human_signoff")
        require(isinstance(signoff, dict) and isinstance(signoff.get("signed"), bool), "gate.human_signoff.signed boolean is required")
        if outcome == "PASS_WITH_NOTES":
            require(isinstance(signoff, dict) and signoff.get("signed") is True,
                    "PASS_WITH_NOTES requires explicit human sign-off")
            require(isinstance(signoff, dict) and bool(signoff.get("reviewer")) and bool(signoff.get("signed_at")),
                    "PASS_WITH_NOTES requires reviewer and signed_at")
        if outcome == "BLOCKED":
            require(bool(gate.get("critical_blockers")), "BLOCKED requires at least one critical blocker")
        if outcome == "NEEDS_AUTHOR":
            require(bool(gate.get("author_decisions_required")),
                    "NEEDS_AUTHOR requires at least one explicit author decision")
        if outcome == "REVISION_REQUIRED":
            require(bool(record.get("findings")),
                    "REVISION_REQUIRED requires at least one documented finding")

    checks = record.get("checks")
    require(isinstance(checks, list), "checks must be an array")
    if isinstance(checks, list):
        seen = set()
        for index, item in enumerate(checks):
            require(isinstance(item, dict), f"checks[{index}] must be an object")
            if not isinstance(item, dict):
                continue
            rid, status = item.get("rule_id"), item.get("status")
            require(isinstance(rid, str) and bool(rid), f"checks[{index}].rule_id is required")
            require(status in CHECK_STATES, f"checks[{index}].status is invalid")
            if rid in seen:
                errors.append(f"{source}: duplicate check rule_id {rid}")
            seen.add(rid)
            if status == "PASS":
                require(bool(item.get("evidence_refs")), f"checks[{index}] PASS requires evidence_refs")

    findings = record.get("findings", [])
    require(isinstance(findings, list), "findings must be an array")
    if isinstance(findings, list):
        for index, finding in enumerate(findings):
            require(isinstance(finding, dict), f"findings[{index}] must be an object")
            if not isinstance(finding, dict):
                continue
            require(finding.get("severity") in SEVERITIES, f"findings[{index}].severity is invalid")
            require(finding.get("status") in {"open", "in_progress", "resolved", "waived_with_reason"},
                    f"findings[{index}].status is invalid")
            if finding.get("status") == "waived_with_reason":
                require(bool(finding.get("waiver_reason")), f"findings[{index}] waived item requires waiver_reason")

    for index, change in enumerate(record.get("change_log", [])):
        if isinstance(change, dict):
            require(change.get("source_file_modified") is False,
                    f"change_log[{index}] must confirm original source was not modified")
    return errors

def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--directory", type=Path, default=DEFAULT_DIR)
    parser.add_argument("--file", type=Path, help="Validate one audit JSON file")
    args = parser.parse_args()
    files = [args.file] if args.file else sorted(args.directory.glob("*.json"))
    if not files:
        print(f"No audit records found in {args.directory}; nothing to validate.")
        return 0
    all_errors = []
    for path in files:
        try:
            record = json.loads(path.read_text(encoding="utf-8"))
            all_errors.extend(validate(record, path))
        except (OSError, json.JSONDecodeError) as exc:
            all_errors.append(f"{path}: {exc}")
    if all_errors:
        print("\n".join(all_errors), file=sys.stderr)
        print(f"FAILED: {len(all_errors)} issue(s) across {len(files)} record(s)", file=sys.stderr)
        return 1
    print(f"PASS: {len(files)} MIG audit record(s) structurally valid; no source manuscripts changed.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
