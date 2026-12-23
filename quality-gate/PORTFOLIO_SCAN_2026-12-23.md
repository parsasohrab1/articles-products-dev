# Initial portfolio scan — 2026-12-23

## Scope and method
A read-only structural extraction was run against the 21 manuscript DOCX files in the i-Petro registry scope (19 records marked `ms`, plus 2 `pack_ready` records with an actual manuscript DOCX path). All 21 files were extracted successfully. This is an inventory and triage scan, not a scientific audit.

## Observed inventory
- Manuscript DOCX files: 21
- Successful extractions: 21
- Extraction errors: 0
- Extracted words (approximate): 39,438
- Tables: 18
- Embedded figure images: 0
- Reference-entry candidates: 139
- DOI strings detected: 0
- Placeholder candidates detected: 0

Absence of a DOI string does not mean a reference is invalid or that every reference must have a DOI. It means metadata/DOI lookup remains outstanding. Likewise, no embedded image is a review flag, not an automatic failure; the author must decide whether the target venue and evidence require figures.

## Priority structural findings
Four design-oriented manuscripts have no detectable Discussion or explicit Limitations heading and no recognizable in-text citation markers:
1. Applied Energy — Intelligent energy and carbon management / virtual sample generation.
2. IntelliSys 2027 — multi-mode UAV decision system.
3. Global Energy Show 2027 — EOR injection optimization design study.
4. EIGN 2027 — reformer tube creep and methanol catalyst degradation.

IntelliSys 2027 also has no detectable Results heading. Its content must clearly distinguish design targets and planned simulation/validation from achieved results.

## Additional human-review flags
- 16 manuscripts did not yield a sample-size/denominator keyword signal. This may reflect wording or study design; manually verify n, groups, controls, split strategy and denominators rather than assuming a defect.
- 5 manuscripts contain no table.
- All 21 have no embedded figure images detected.
- All 21 have no DOI string detected by the first-pass scanner.
- No placeholder candidate was detected; this does not prove all content is complete.

## Required remediation
1. For the four named manuscripts, add or revise Discussion and Limitations only from documented facts; do not invent findings or validation.
2. For IntelliSys, make the Results heading and content status explicit, or keep it as a design/simulation protocol with no claimed results.
3. Insert in-text citations that point to each relevant reference; verify source existence and claim support.
4. Resolve reference metadata against primary sources and record DOI where available.
5. Manually verify sample sizes, groups/controls, data splits, denominators and evidence type (real/public/synthetic/simulated).
6. Review whether each paper needs figures and tables; create them only from source data or reproducible outputs.
7. Reconcile all quantitative claims across abstract, main text, tables, figures and supplements from underlying data/code.

## Status
Every item remains `NOT_ASSESSED`. The scan does not verify scientific truth, novelty, ethics approval, permissions, source-data provenance, DOI validity, journal scope or reproducibility. No manuscript file was edited or overwritten by this scan.
