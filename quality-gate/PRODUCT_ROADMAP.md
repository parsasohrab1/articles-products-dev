# Product roadmap

## 0.1 — Protocol and audit schema
- Standardized evidence-first criteria and severity model.
- Per-manuscript audit template.
- Clear separation of automated flags and human scientific judgement.

## 0.2 — Document ingestion
- DOCX/PDF extraction of sections, tables, captions, citations and references.
- Figure asset inventory and OCR/legibility signals.
- SHA256 version tracking; immutable originals.

## 0.3 — Consistency engine
- Cross-section number/unit reconciliation.
- Table/figure caption-to-data alignment.
- Reference metadata resolution and citation-to-claim review queue.
- Detect missing sample size, controls, split strategy, assumptions and provenance.

## 0.4 — Evidence and reproducibility
- Dataset provenance registry and real/synthetic/simulation labels.
- Re-run hooks for linked product repositories.
- Environment/seed/command capture and results reconciliation.

## 0.5 — i-Petro integration
- Read article status from existing registry without replacing it.
- Show gate outcome, critical blockers, assigned correction task and re-audit history in Articles tab.
- Generate correction tasks without portal submission or status mutation.

## 1.0 — Controlled release
- Human sign-off workflow, role-based access, audit trail and regression suite.
- Journal instruction snapshots with date and red-list enforcement.
- Acceptance criteria: no silent manuscript overwrite; no fabricated evidence; all active records have explicit assessed/not-assessed status.
