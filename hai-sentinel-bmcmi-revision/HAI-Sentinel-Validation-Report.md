# HAI Sentinel — Validation Report

**Product:** HAI Sentinel (`inno_medical_hai`) · **Repository:** parsasohrab1/inno-medical-hai · **Maturity claim:** TRL 4 (laboratory prototype, synthetic data only)
**Validation date:** 2026-12-26 · **Environment:** Python 3.12, NumPy 1.x, Linux sandbox

## 1. Scope and status

All results below were produced by executing the actual code in the repository (`python -m inno_medical_hai.experiments`, `python -m inno_medical_hai validate`, `python -m unittest discover -s tests`). **No number in this report or in the revised manuscript was entered by hand.** All data are fully synthetic; nothing here constitutes clinical, surveillance, or operational performance.

## 2. Test suite

- `tests/test_core.py` + `tests/test_validation.py`: **23 tests, all passing** (0.99 s).
- Legacy TRL-4 acceptance criteria (3 seeds in CI): injected-cluster recall ≥ 0.80 → 0.80 / 1.00 / 0.80 ✔; false alerts ≤ 3.0/year → 2.0 / 1.0 / 0.0 ✔; antibiogram MAE ≤ 0.08 → 0.0423 / 0.0476 / 0.0414 ✔. Overall **PASS**.

## 3. Audit result: claims of the previous manuscript vs. repository code

| Claim (previous manuscript) | Implementation found | Verdict | Action taken |
|---|---|---|---|
| Kulldorff Poisson likelihood-ratio score | `poisson_sf` p-value only, no LLR | **Inconsistent** | `poisson_llr` implemented; alert score is now the LLR, and the paper says explicitly that the score is not a probability |
| Multi-window alert fusion with window concordance | temporal merge only (overlap + 3-day gap), no window record | **Inconsistent** | `fuse_candidates` rewritten: max LLR, min p, contributing window list, `n_windows` recorded |
| First isolate per patient (CLSI M39) | no patient ID anywhere | **Unsupported claim** | optional `patient` pseudonymous ID + `first_isolate_filter` implemented with tests; manuscript states dedup is applied only when IDs are supplied |
| S/I/R antibiogram, susceptible proportion | binary resistance booleans only | **Inconsistent** | generator produces S/I/R; antibiogram reports susceptible proportion with Wilson CI (normal CI kept for comparison) |
| Committee report with MDR/XDR/PDR flags | report printed alerts only | **Unsupported claim** | `resistance_flag` (Magiorakos-style, 3 tested classes) added; XDR/PDR explicitly reported as NOT ASSESSABLE |
| Precision-recall curves, detection delay in Results | no experiment produced them | **Fabricated results** | experiments A–K executed; PR curve, delay, window comparison, threshold sensitivity, runtime scaling all generated from real runs |
| Wilson CI | correct Wilson score interval | Consistent | kept; coverage simulation (27,000 trials) added |
| Baseline estimated excluding the test window | correct (preceding 90 days) | Consistent | kept and documented |
| TRL 4, synthetic-only, 3-seed CI | consistent with repository | Consistent | kept; TRL 5 not claimed |

## 4. Scenario experiments (A–K, 10 seeds each, means ± SD)

| Scenario | Records | Injected clusters | Alerts | Precision | Recall | F1 | Redundant alerts/yr | Runtime (s) |
|---|---|---|---|---|---|---|---|---|
| A Stable baseline | 1759 | 0 | 0.5±0.7 | – | – | – | 0.5 | 0.087 |
| B Injected clusters | 1821 | 4.6 | 4.3±1.3 | 0.930±0.114 | 0.840±0.191 | 0.864±0.125 | 0.4 | 0.085 |
| C Resistance shift | 1914 | 4.6 | 4.3±1.3 | 0.930±0.114 | 0.840±0.191 | 0.864±0.125 | 0.4 | 0.087 |
| D Increased sampling ×2 | 2638 | 4.6 | 9.2±1.9 | 0.475±0.122 | 0.915±0.138 | 0.617±0.122 | **5.0** | 0.090 |
| E Overdispersed | 1836 | 4.6 | 5.9±1.3 | 0.688±0.110 | 0.860±0.116 | 0.759±0.098 | 1.9 | 0.086 |
| F Missing data | 1734 | 4.6 | 4.4±1.4 | 0.887±0.129 | 0.820±0.204 | 0.833±0.136 | 0.6 | 0.087 |
| G Small sample | 449 | 4.6 | 1.1±1.0 | 0.500±0.447 | **0.190±0.202** | 0.266±0.262 | 0.2 | 0.079 |
| H Repeated isolates | 1821 | 4.6 | 4.3±1.3 | 0.930±0.114 | 0.840±0.191 | 0.864±0.125 | 0.4 | 0.086 |
| I Multiple clusters | 1885 | 9.4 | 9.1±1.6 | 0.943±0.074 | 0.904±0.120 | 0.916±0.070 | 0.6 | 0.087 |
| J Negative control | 1759 | 0 | 0.5±0.7 | – | – | – | 0.5 | 0.085 |
| K Heterogeneous baseline | 3041 | 4.6 | 4.5±0.7 | 0.893±0.109 | 0.870±0.108 | 0.874±0.070 | 0.5 | 0.087 |

Detection delay: median 0–1 day across scenarios (alerts start on or within ~1 day of cluster onset; clusters are strong, multiplier 5–8×). Full per-seed data: `experimental-results/experiments_per_seed.csv`.

## 5. Baseline comparison (fair calibration on seed 0, frozen parameters, seeds 1–9 evaluated)

F1 score / redundant alerts per year:

| Method | Homogeneous data (B) | Heterogeneous baselines (K) |
|---|---|---|
| Fixed count threshold (7-day count ≥ 8) | 0.860 / 0.8 | **0.099** / 69.0 |
| Moving-average control limit | 0.347 / 4.0 | 0.323 / 13.7 |
| Single-window Poisson scan (7 d) | 0.863 / 0.1 | 0.880 / 0.3 |
| Multi-window scan without fusion | 0.098 / 72.5 | 0.061 / 123.1 |
| **Proposed fused multi-window** | **0.864** / 0.4 | **0.874** / 0.5 |

Honest reading: (i) fusion's benefit is redundant-alert suppression (≈70 → ≈0.4 alerts/yr), not higher F1 on homogeneous data; (ii) on homogeneous synthetic data a fixed weekly threshold is competitive; (iii) the stratum-specific LLR scan's advantage appears only under heterogeneous baseline rates — the regime that motivates the method.

## 6. Alert fusion vs. alternatives (scenario B)

1. **No fusion:** 72.5 redundant alerts/yr, precision 0.053.
2. **Highest score only (fused max-LLR):** 0.4 redundant alerts/yr, precision 0.930.
3. **Fused + window concordance recorded:** identical detection, plus the number of contributing windows is stored for triage. Concordant windows occurred for strong clusters; single-window alerts were typically the 5-day window on slow-onset clusters.

The fused LLR score is explicitly **not** a probability of infection.

## 7. Antibiogram and interval estimation

- Wilson coverage simulation (3000 trials × 25 cells of n×p grid, seed 20260101): Wilson ≥ 0.91 coverage everywhere; normal approximation falls to **0.21–0.40** at n=5–10 near boundary p, and leaves [0,1] in 21–47% of those trials.
- Scenario H (25% repeated patient isolates): dedup applied (`patient` ID present) reduced isolates from ≈2250 to ≈1835 and improved antibiogram MAE from 0.049 to 0.043 (10 seeds).
- When patient IDs are absent, `antibiogram()` returns `dedup_applied=False` and the committee report prints the limitation; the manuscript no longer claims duplicate removal in that case.

## 8. Multiple testing

Each evaluation day tests 24 strata × 3 windows = 72 hypotheses/year ≈ 26,000 tests. A global Benjamini–Hochberg FDR option (q = 0.01) is implemented across all strata and windows; empirically it removed no alerts at the default p < 10⁻⁴ threshold because candidate p-values are already far below the BH cut — the conservative fixed threshold, not FDR, carries the multiplicity burden. This is reported as an honest negative finding; FDR was not added for cosmetic purposes.

## 9. Runtime and scalability

24/48/96/192 strata × 730 days: **0.20 / 0.40 / 0.83 / 1.61 s** (linear in strata). Interactive use confirmed.

## 10. Remaining limitations requiring real hospital data

- All results are synthetic; clusters are strong (5–8× multiplier), onsets abrupt, delay ≈ 0. Real clusters are subtler; delay and recall on real data are unknown.
- Overdispersion (scenario E) raises redundant alerts 0.4 → 1.9/yr; a negative-binomial variant is a documented extension, not implemented.
- Scenario D (culture sampling ×2) produces 5.0 false alerts/yr — a ward-wide culturing increase is currently indistinguishable from organism-level clusters; ward-level sampling-rate adjustment is required before any real deployment.
- Small-sample scenario G: recall collapses to 0.19 (insufficient counts to distinguish clusters from noise) — a genuine power limitation, not a defect.
- No molecular typing / WGS; alerts are phenotypic signals only.
- No real hospital data, no NHSN case-definition mapping, no prospective evaluation: **TRL 5 is not claimed**.

## 11. Reproduction

```bash
git clone https://github.com/parsasohrab1/inno-medical-hai && cd inno-medical-hai
pip install -r requirements.txt && export PYTHONPATH=src
python -m unittest discover -s tests -v        # 23 tests
python -m inno_medical_hai validate             # TRL-4 criteria, 3 seeds
python -m inno_medical_hai.experiments --out results   # scenarios A-K, baselines, Wilson coverage
```
