# HAI Sentinel — Revision Log

**Scope:** scientific and technical revision of the manuscript "Windowed Poisson Scan Statistics and Wilson-Interval Antibiograms for Early Warning of Hospital-Acquired Infection Clusters" against the actual repository code (`parsasohrab1/inno-medical-hai`), plus code corrections, experiments, and rewritten deliverables. Date: 2026-12-26.

## 1. Software changes (all with tests; 23 tests passing)

| # | Change | File | Tests |
|---|---|---|---|
| 1 | Added Kulldorff-style Poisson LLR `poisson_llr` and `scan_llr`; alert score is now the LLR | core.py | LLR value test, burst detection test |
| 2 | Rewrote fusion: `fuse_candidates` keeps max LLR / min p, records contributing windows and `n_windows` | core.py | concordance, collapse, FDR tests |
| 3 | Global Benjamini–Hochberg FDR option across all strata (q=0.01) | core.py | `test_fdr_filters` |
| 4 | S/I/R categories in the generator; antibiogram reports the **susceptible** proportion with Wilson CI and normal-approx comparison | core.py | SIR + bounds tests |
| 5 | Optional patient pseudonymous ID + CLSI M39 first-isolate-per-period dedup; `dedup_applied` flag reported when IDs absent | core.py | dedup tests |
| 6 | Magiorakos-style MDR flag (3 tested classes); XDR/PDR declared not assessable | core.py | flag test |
| 7 | Committee report upgraded: LLR-score ranking, window concordance, antibiogram with CIs, dedup status note | core.py | demo test |
| 8 | Baseline detectors: fixed count threshold, moving-average control limit | core.py | run tests |
| 9 | Scenario generator A–K (stable, clusters, resistance shift, sampling change, overdispersion, missing data, small sample, repeated isolates, multiple clusters, negative control, heterogeneous baselines) | core.py | scenario tests |
| 10 | Cluster-level evaluation metrics (redundant alerts counted against precision), detection delay, runtime | core.py | metrics test |
| 11 | Experiment runner (10 seeds; per-seed rows + aggregates; Wilson coverage 3000 trials × 25 cells; runtime scaling; threshold sensitivity) | experiments.py (new) | run in validation |

## 2. Manuscript corrections

1. **Removed fabricated results** (previous §4 described PR curves and delays that no experiment produced). All Results now come from executed experiments (10 seeds/scenario).
2. **Removed unsupported claims:** first-isolate-per-patient dedup (now conditional on patient-ID availability), MDR/XDR/PDR report flags (now MDR only, XDR/PDR not assessable), "fuses alerts to reduce missed events" (fusion demonstrably reduces redundant alerts, not misses).
3. **Score semantics corrected:** the LLR is a severity score, explicitly not a probability of infection.
4. **Epidemiological wording tightened:** algorithm detects unusual elevations of isolate counts; cluster ≠ outbreak ≠ confirmed transmission; alerts are signals to investigate.
5. **Honest negative findings added:** FDR non-binding at the default threshold; fixed weekly threshold competitive on homogeneous data; culture-sampling increase (scenario D) causes 5.0 false alerts/yr; small-sample scenario recall 0.19.
6. **Related work, references and DOIs verified** against the original reference list; no reference invented; NumPy citation retained.
7. **Figures/tables:** 10 figures (Figs 1–10) and 6 tables (T1–T6) all generated from real outputs; each referenced in the text.
8. **TRL:** stays TRL 4; TRL 5 explicitly not claimed; evidence table added (manuscript §13).

## 3. What was NOT changed (and why)

- The 5/7/14-day window set, 90-day lookback, p < 10⁻⁴ default, and NumPy-only dependency policy: retained as product decisions; sensitivity analysis shows the default threshold sits on the knee of the PR trade-off.
- The legacy `scan`/`merge`/`evaluate` API: kept for backward compatibility with the TRL-4 CI criteria.
- Negative-binomial model, probability calibration layer, ward-level sampling-rate adjustment: documented as TRL-5 extension points, **not** implemented (avoiding cosmetic additions).

## 4. Remaining gaps requiring real hospital data

Real-data validation, NHSN case-definition mapping, threshold calibration on real baseline rates, overdispersed real counts, molecular typing for cluster confirmation, prospective shadow-mode evaluation. TRL 5 evidence table lists these prerequisites.

## 5. Deliverables produced

`HAI-Sentinel-Manuscript-Revised.docx` / `.pdf`, `HAI-Sentinel-Validation-Report.md`, `HAI-Sentinel-Experimental-Results.csv` (+ `experimental-results/` with 8 raw CSVs), `HAI-Sentinel-Data-Card.md`, `HAI-Sentinel-Figure-Files/` (10 PNGs), `HAI-Sentinel-Methods-and-Formulas.md`, this log. Repository updated at `parsasohrab1/inno-medical-hai` (code, tests, CI, docs).
