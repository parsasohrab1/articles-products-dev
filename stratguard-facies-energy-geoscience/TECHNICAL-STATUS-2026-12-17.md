# StratGuard technical and editorial status — 17 December 2026

## Current submission status

Active editorial track: Computers and Geosciences, manuscript CAGEO-D-26-02428. The manuscript was desk-rejected for mandatory submission non-compliance, not rejected after scientific peer review. The editor identified a missing detailed Computer Code Availability section and a code repository/README that did not satisfy the submission checklist. A fresh submission is permitted after the full checklist is complete.

The prior Energy Geoscience record ENGEOS-D-26-00436 is marked as superseded by CAGEO-D-26-02428 in the manuscript registration metadata. Do not start a parallel submission using the superseded record.

## Latest real-data evidence

FORCE 2020, seed 42: 20 LAS files in the curated repository subset; 10 selected; 7 retained after quality filtering; 72,285 labelled depth points; 3 training wells, 2 calibration wells and 2 held-out test wells (28,656 test depths).

| Metric | Result |
|---|---:|
| Nominal coverage target | 90.0% |
| Empirical coverage | 88.6% |
| Minimum held-out-well coverage | 80.8% |
| Sand coverage | 84.7% (n=20,828) |
| ShalySand coverage | 98.9% (n=3,202) |
| Shale coverage | 97.5% (n=3,052) |
| Dolomite coverage | 67.0% (n=1,574) |
| Limestone test support | 0 |
| Base accuracy | 70.8% |
| Grammar-decoded accuracy | 68.0% |
| Grammar violations | 464 → 0 |
| Cost-aware referral rate | 76.2% |
| Accuracy on retained depths | 75.4% |

Interpretation: grammar decoding removed forbidden transitions but reduced accuracy. High overall coverage masks poor Dolomite/Sand coverage and a weak test well. Limestone was not represented in the held-out test partition. Referral burden is high. This is not sufficient to claim TRL 5.

## Technology readiness

Current assessment: **TRL 4**. Real relevant public well-log data have been processed and evaluated, but reliability gaps, a small held-out well count, missing Limestone test support and no geologist-reviewed field pilot prevent a TRL 5 claim.

## Code changes

- Added optional class-conditional split-conformal calibration with pooled fallback for classes with fewer than the configured calibration support.
- Added stable well IDs to prediction rows and per-well/per-class coverage, accuracy, set-size and referral metrics.
- Added tests for sparse-class fallback and per-well/per-class reporting.
- Extended the real FORCE validation runner and CI to test class-conditional calibration on the real-well subset.

CI evidence: https://github.com/parsasohrab1/articles-stratguard-facies/actions/runs/50153277278

## Before resubmission

1. Add detailed Computer Code Availability section and a versioned repository release.
2. Complete highlights, cover letter, authorship statement, word limit, single-column layout, line numbering, reference style and embedded tables/figures.
3. Replace older performance values with the latest reproducible FORCE numbers; do not claim class-wise coverage guarantees.
4. Add multi-seed / leave-one-well-out evaluation and resolve under-coverage and referral burden.
5. Have a geologist review the workflow and agree the decision-cost matrix before any operational claim.