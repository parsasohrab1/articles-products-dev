# Product roadmap

## 0.1 — Protocol and audit schema
- [x] Evidence-first criteria, severity model and gate outcomes.
- [x] Per-manuscript audit template and machine-readable JSON schema.
- [x] Structural validator with conservative human-signoff safeguards.

## 0.2 — Document ingestion
- [x] i-Petro CI extracts the registered DOCX inventory and records structure-only signals.
- [ ] Add PDF/DOCX ingestion in a controlled runner with SHA-256 snapshots and immutable originals.
- [ ] Extract tables, captions, references and figure assets with source locations.
- [ ] OCR/legibility review for figures and scanned supplements.

## 0.3 — Consistency engine
- [ ] Cross-section numeric/unit reconciliation against source data.
- [ ] Table/figure caption-to-data alignment.
- [ ] Reference metadata resolution and citation-to-claim review queue.
- [ ] Detect missing sample size, controls, split strategy, assumptions and provenance.

## 0.4 — Evidence and reproducibility
- [ ] Dataset provenance registry and real/synthetic/simulation labels.
- [ ] Re-run hooks for linked product repositories.
- [ ] Environment/seed/command capture and results reconciliation.

## 0.5 — i-Petro integration
- [x] Display gate inventory and task rollout in Articles tab.
- [ ] Link each audit record to the exact registry item and source file hash.
- [ ] Show critical blockers, assigned correction task and re-audit history.
- [ ] Generate correction tasks without portal submission or editorial-status mutation.

## 1.0 — Controlled release
- [ ] Human sign-off workflow, role-based access and audit trail.
- [ ] Journal instruction snapshots with date and red-list enforcement.
- [ ] Regression suite for all supported manuscript types.

Acceptance criteria: no silent manuscript overwrite; no fabricated evidence; no automated portal action; every active record has explicit assessed/not-assessed status.
