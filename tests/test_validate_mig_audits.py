import tempfile
import unittest
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from validate_mig_audits import validate

class ValidateMigAuditTests(unittest.TestCase):
    def setUp(self):
        self.record = {
            "schema_version": "1.0",
            "manuscript_id": "demo-001",
            "title": "Demonstration record",
            "audit_date": "2026-12-23",
            "source_snapshot": {"path": "demo.docx", "sha256": "a" * 64, "immutable": True},
            "gate": {"outcome": "NOT_ASSESSED", "human_review_required": True,
                     "human_signoff": {"signed": False}, "critical_blockers": []},
            "checks": [{"rule_id": "NUM-01", "status": "NOT_RUN", "evidence_refs": []}]
        }

    def test_valid_not_assessed_record(self):
        self.assertEqual(validate(self.record, Path("demo.json")), [])

    def test_pass_requires_evidence(self):
        self.record["checks"][0]["status"] = "PASS"
        errors = validate(self.record, Path("demo.json"))
        self.assertTrue(any("PASS requires evidence_refs" in e for e in errors))

    def test_pass_with_notes_requires_human_signoff(self):
        self.record["gate"]["outcome"] = "PASS_WITH_NOTES"
        errors = validate(self.record, Path("demo.json"))
        self.assertTrue(any("requires explicit human sign-off" in e for e in errors))

    def test_original_must_remain_immutable(self):
        self.record["source_snapshot"]["immutable"] = False
        errors = validate(self.record, Path("demo.json"))
        self.assertTrue(any("immutable must be true" in e for e in errors))

    def test_blocked_requires_critical_reason(self):
        self.record["gate"]["outcome"] = "BLOCKED"
        errors = validate(self.record, Path("demo.json"))
        self.assertTrue(any("requires at least one critical blocker" in e for e in errors))

    def test_needs_author_requires_explicit_decision(self):
        self.record["gate"]["outcome"] = "NEEDS_AUTHOR"
        errors = validate(self.record, Path("demo.json"))
        self.assertTrue(any("requires at least one explicit author decision" in e for e in errors))

    def test_revision_required_requires_documented_finding(self):
        self.record["gate"]["outcome"] = "REVISION_REQUIRED"
        errors = validate(self.record, Path("demo.json"))
        self.assertTrue(any("requires at least one documented finding" in e for e in errors))

if __name__ == "__main__":
    unittest.main()
