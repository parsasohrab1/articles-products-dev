# ReadmitCal | MIE 2027 evidence review, 31 December 2026

**Hold further submission.** Keep the synthetic benchmark and the retrospective analysis distinct. Use one reproducibility review, not two manuscript rewrites. This note is a technical record only. i-Petro tracks editorial decisions.

## What the archive reproduced

The [archived ten-seed script and results](https://github.com/parsasohrab1/i-petro/tree/cd01fa03496b5bc62d9cf5f89858d2484c3597d2/research/s_mie_readmitcal) were checked against [UCI 296](https://doi.org/10.24432/C5230J) (Clore, Cios, DeShazo & Strack, CC BY 4.0). Of 101,766 encounters, the historical eligibility and lowest-eligible-ID rule yielded 69,990 unique patients, including 6,285 with the under-30-day label. Do not equate lowest ID with first chronological visit.

| Model | Archived raw ECE | Replay raw ECE | Archived AUROC | Replay AUROC |
| --- | ---: | ---: | ---: | ---: |
| Logistic | 0.0053 | 0.0052 | 0.6458 | 0.6458 |
| Histogram boosting | 0.0061 | 0.0068 | 0.6502 | 0.6503 |

The cohort size agrees; the results are not an exact reproduction. The original software environment and correspondence to the submitted version remain unresolved. Historical seed intervals use overlapping samples and do not estimate patient-level uncertainty.

## Separate sensitivity analysis

The [fixed-split audit and reproducibility instructions](https://github.com/parsasohrab1/articles-readmitcal-diabetes/tree/6eea14c4a946807aaba3ecadcf6cdaa11f4682fe/docs/uci) use train-only feature selection and scaling. The split is 41,994 training, 13,998 calibration and 13,998 test patients. Compared with unadjusted predictions, paired bootstrap Brier difference intervals included zero for Platt and temperature scaling for both models. Isotonic scaling had higher Brier error on this split. This is exploratory evidence, not proof of equivalence or a general finding about recalibration.

## Before reconsidering a paper

1. Reconcile the submitted analysis with the exact source, dependencies, cohort selection and split definition. Keep the two analyses separately labelled.
2. Predefine endpoints, comparator, calibration diagnostics and uncertainty. Report bin sensitivity rather than relying on one ECE value.
3. Obtain an independent, appropriately licensed cohort with actual dates or site identifiers for any temporal or site-transfer claim. Never infer them from UCI patient or encounter IDs. Discharge features also preclude an admission-time claim.

No clinical use, external validation or TRL 5 is established. No patient-level data are included.
