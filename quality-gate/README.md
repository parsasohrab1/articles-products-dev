# Manuscript Integrity Gate (MIG)

A research-integrity and submission-readiness product for every active manuscript in the Articles portfolio.

## Purpose
Translate the visual guidance shared on 2026-12-23 into a repeatable, evidence-first quality gate. MIG detects inconsistencies and missing evidence; it does not fabricate data, citations, experiments, or conclusions and does not silently rewrite scientific claims.

## Core controls
1. Numeric consistency across abstract, main text, tables, figures, captions, supplements and conclusions.
2. Reference integrity: each citation must resolve to a real source and support the attached claim; DOI/URL and bibliographic metadata are checked where available.
3. Figure/table integrity: readable labels, units, axis definitions, sample sizes, denominators, uncertainty, legends, provenance and alignment with reported values.
4. Method transparency: study design, data source, inclusion/exclusion, sample size, split strategy, controls/comparators, preprocessing, assumptions, software and reproducibility details.
5. Evidence classification: real observed data, public benchmark, synthetic data, simulation, derived data and hypothetical assumptions must be explicitly distinguished.
6. Claim calibration: conclusions must not exceed the design, sample, validation or external-validity evidence.
7. Reproducibility and novelty: code/data availability, seeds, versions, baselines, ablations/sensitivity, uncertainty and a defensible novelty delta.
8. Submission integrity: journal scope, current author instructions, article type, word limits, duplicate submission checks, ethics, funding, conflicts and author/affiliation confirmation.

## Gate outcomes
- BLOCKED: a critical integrity or evidence issue prevents submission.
- NEEDS_AUTHOR: a factual decision or confirmation is required from the author.
- REVISION_REQUIRED: a fix is possible but not yet evidenced.
- PASS_WITH_NOTES: no blocking issue found in checks performed; human review remains required.
- NOT_ASSESSED: evidence was unavailable or the check was not run.

A tool result is never a substitute for scientific peer review. A passing automated scan does not certify truth, novelty, ethics approval or journal acceptance.

## Latest portfolio scan
See [PORTFOLIO_SCAN_2026-12-23.md](PORTFOLIO_SCAN_2026-12-23.md) for the read-only inventory of 21 manuscript DOCX files, the priority structural findings, and the remediation queue. All manuscripts remain NOT_ASSESSED until evidence review and human sign-off.

## Portfolio application
Every manuscript in the archive receives an audit record. Priority is: in-progress/draft/revision-required manuscripts; returned or rejected manuscripts being remediated; submitted manuscripts only for correction packages without changing portal state; archived/withdrawn records as read-only history.

The article registry and editorial source-of-truth in i-Petro remain authoritative. MIG must not overwrite those records.

## Non-negotiable safeguards
- Never invent or interpolate sample sizes, observations, metrics, references, DOIs, experiments, approvals or funding statements.
- Never describe synthetic/simulated data as real-world operational or clinical data.
- Never promote TRL or claim external validation without dated evidence and a documented validation setting.
- Keep raw source files unchanged; write review findings and proposed patches separately.
- Never submit, withdraw, transfer or approve in a journal portal automatically.
- Check JOURNAL_RED_LIST.md and journal_red_list.json before any journal recommendation. Geoenergy Science and Engineering and its former title Journal of Petroleum Science and Engineering are hard exclusions for new submissions.

## Workflow
1. Snapshot manuscript and linked evidence; record file hashes and version.
2. Extract text, tables, captions, references and figure assets.
3. Run automated consistency checks; preserve exact locations and excerpts.
4. Verify references and data provenance against primary sources.
5. Recompute reported values from code/data where available; record command, environment and outputs.
6. Human scientific review of methods, novelty, limitations and claims.
7. Author confirmation for declarations and unresolved decisions.
8. Generate a remediation queue and review report; do not overwrite source manuscripts.
9. Re-run checks on the revised version and retain an audit trail.

## Live portfolio connection

The operational dashboard and editorial registry remain in [i-Petro](https://github.com/parsasohrab1/i-petro). The current read-only structural inventory is [the 21-file DOCX scan](https://github.com/parsasohrab1/i-petro/blob/main/outputs/manuscript_quality_gate_docx_inventory.json). All 21 manuscript files have a separate [human-review queue] (with four high-priority cases)(https://github.com/parsasohrab1/i-petro/blob/main/data/manuscript_quality_gate_priority_queue.json). These are triage signals only; all four and all other inventory entries remain NOT_ASSESSED until document-level evidence review and human sign-off.
