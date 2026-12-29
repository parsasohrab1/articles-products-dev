# GlycoAI external transfer evidence — BUT CGM 1.0.0 (research only)

Recorded 2026-12-29. This is a technical audit record, not manuscript prose. The existing internal results are not changed. No deployment, clinical, novelty, or TRL5 claim.

## Selection and provenance
- BIG IDEAs 1.1.3, ODC-By, 16 participants; verified frozen product script [blob at merged commit](https://github.com/parsasohrab1/inno-endme-sorush/blob/cddf2783eff1436721b874762abad787de04bc4e/scripts/evaluate_cgm_forecast.py), SHA c90b8fb29ed938b1219e74e032c014d7091a6d21.
- CGMacros 1.0.0 was not used: CC BY-NC-SA 4.0 and possible interpolated one-minute exports despite 5-min native Dexcom. [Publisher](https://physionet.org/content/cgmacros/1.0.0/); publisher cited interpolation audit DOI 10.5281/zenodo.23526695 (title verified, full audit unavailable).
- BUT CGM 1.0.0: [publisher](https://physionet.org/content/but-cgm/1.0.0/), DOI 10.13026/hv8f-3w60, CC BY 4.0. Šaclová et al., 2026, [source descriptor](https://doi.org/10.1038/s41597-026-08982-7). Predominantly active adults without known metabolic disorders, native Dexcom G7 every 5 minutes. This tests device/population shift, not diabetes care.
- Publisher SHA256SUMS digest e340391f80a2aa336e4d3b242eae14a997aed7b914ff35e104b16283a79a86c1. Verified all 63 published participant CGM CSVs and subject metadata against publisher checksums. No raw data saved or redistributed; two successful in-memory executions yielded same aggregate result. No full archive/other modalities retrieved.

## Frozen protocol and results
- Original train data verified (36,898 readings, 36,382 valid windows, 16 participants). Fit original Ridge (StandardScaler + alpha 10) and HistGradientBoosting (max_iter 100, max_leaf_nodes 15, L2=1, early_stopping=False, random_state=360) only on all BIG IDEAs data. This differs from its original internal leave-one-participant-out result; hyperparameters unchanged.
- External semicolon CSV Timestamp and Glycemia (mmol/L) converted uniformly using 18.0 mg/dL per mmol/L, documented by data descriptor. Native sequence windows exactly via original frozen `windows` (7 readings including current; 6 steps forward; reject ambiguous duplicates, missing/out-of-range values and non-5-min intervals; no fill). No tuning or iteration of clinical thresholds on the external targets.
- 65 sessions expected, 63 CGM session CSVs available; 150001 and 158001 missing as documented by study. 58 independent participants. 176,539 readings; no missing numeric rows or duplicate-timestamp rows; 175,783 candidate windows, 161,248 eligible windows (14,535 excluded by frozen contiguous/range/horizon checks). Repeated sessions processed separately then pooled by first-three-digit participant ID; equal weight per participant, not per window. 4,000 paired participant bootstrap draws, seed 360; exploratory uncertainty conditional on frozen trained models.
- Runtime numpy 2.3.5, pandas 2.2.3, scikit-learn 1.8.0. Both in-memory read-only runs completed; reusable standalone script push was blocked by repository branch rule (even on feature branch), so independent re-execution from versioned added script remains pending.
- Primary metric participant-macro MAE. Ridge failed to replicate the prior internal gain: greater MAE for every evaluated participant. Gradient boosting had worse MAE despite slightly lower macro RMSE, with 13/58 participants improving. Subgroup MAE differences below are descriptive, not clinical or fairness claims. The population/device shift may explain but does not prove the reason; no corrective hyperparameter tuning on this external cohort.

| Model | External MAE (mg/dL) | External RMSE (mg/dL) | Paired MAE difference versus persistence | Paired 95% bootstrap interval | Improved |
|---|---:|---:|---:|---|---:|
| Persistence | 12.4687 | 18.2132 | 0 | — | — |
| Ridge | 17.9669 | 24.4627 | +5.4983 | +5.1451, +5.8563 | 0/58 |
| Histogram gradient boosting | 12.8094 | 18.1080 | +0.3407 | +0.1742, +0.5128 | 13/58 |

| Descriptive subgroup | n | Baseline MAE | Ridge MAE difference | HGB MAE difference |
|---|---:|---:|---:|---:|
| Female | 18 | 12.3094 | +5.4567 | +0.5260 |
| Male | 40 | 12.5403 | +5.5170 | +0.2573 |
| Age <30 | 48 | 12.2170 | +5.5999 | +0.4524 |
| Age >=30 | 10 | 13.6764 | +5.0103 | -0.1954 |

## Author's next gates
- Do not market internal performance as externally verified. Do not select or tune a replacement using this inspected cohort and then call it untouched; obtain new held-out cohort.
- Related work [Donmez and Mansour, December 2026](https://pubmed.ncbi.nlm.nih.gov/43077729/) already uses BIG IDEAs, 30-minute horizon and participant-heldout analysis, but excludes CGM as predictor and uses personalized excursion classification. Scores not directly comparable; these design elements alone are not new.
- Verify originality, exact scope and overlap, author protocol review before choosing full-paper submission; do not claim readiness based on this evidence. Retrospective healthy adults do not establish clinical efficacy or TRL5; clinical validation remains separate.
