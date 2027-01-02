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

## 2 January 2027 | What does the low average error hide?

[Aggregate results and rerun instructions](https://github.com/parsasohrab1/articles-readmitcal-diabetes/tree/7299fde5fb214627eecb7c89d8b4f969c7199adb/docs/uci) extend the same exploratory seed-0 split. The endpoint remains the supplied `<30` label. This is not a new test sample.

**How much does individual prediction add?** Assign every patient the training rate p = 3,749 / 41,994. On 1,216 events in 13,998 test patients its Brier score is [1,216(1−p)² + 12,782p²] / 13,998 = 0.079329. Skill is 1 − model Brier / reference Brier. It is not a percentage of admissions prevented.

| Unadjusted model | Brier | Skill | Model minus constant Brier [95% interval] |
| --- | ---: | ---: | ---: |
| Logistic | 0.077332 | 2.52% | −0.001997 [−0.002732, −0.001229] |
| Histogram boosting | 0.076761 | 3.24% | −0.002568 [−0.003188, −0.001868] |

**Do averages hide underprediction?** Weighting the three age bands by patient count, logistic predictions run 0.29 percentage points *above* the observed rate overall. Among the 2,297 patients under 50 they run *below* it: 6.76% predicted vs 8.05% observed. Observed minus predicted is +1.29 percentage points [0.23, 2.42] for logistic and +0.61 [−0.46, 1.73] for boosting. Both older bands show negative point estimates for each model, with intervals including zero. The directions partly cancel. A small overall ECE cannot settle subgroup performance.

Intervals use 1,000 paired patient bootstrap draws, within band for age estimates, conditional on fitted predictors. These are exploratory pointwise intervals after examining the data, not simultaneous limits or a comparison between models. The gaps are mean residuals, not fitted calibration intercepts. Do not select an age-specific correction on this test set.

### How this differs from existing work

- [UCI diabetes readmission study, Healthcare 2026](https://www.mdpi.com/2227-9032/14/9/1185): already examines calibration and Brier. Its authors note that patients may overlap across folds. Different sampling and event rates rule out ranking models by comparing the published Brier scores.
- [Open patient-grouped UCI implementation](https://github.com/shihab-sarker/hospital-readmission-project): already includes prevalence-relative skill and post-hoc calibration, with oversampling. This is a code comparator, not peer-reviewed evidence or an independent cohort.
- [DERRI external evaluation](https://pmc.ncbi.nlm.nih.gov/articles/PMC6413863/): the change in discrimination between development and external populations motivates a separate test. Its model, prediction time and population differ. It does not validate this pipeline.

### A falsifiable next question, not a transfer recommendation

Does a global calibration update learned in an intermediate period reduce later-period Brier loss while leaving systematic mean underprediction among younger patients? Specify a single primary model and contrast before accessing outcomes. Freeze the first-period logistic model, fit a global Platt update only in the intermediate period, and compare updated vs raw predictions on patient-disjoint later discharges. Use the first-period constant as context. Predefine precision targets, age bands and secondary contrasts, require sufficient events and non-events per band, and report paired uncertainty, reliability curves, slope and intercept. A materially different result, including no benefit, must remain reportable.

**Feasibility review: no direct frozen UCI model test yet.** The [UCI source](https://archive.ics.uci.edu/dataset/296/diabetes+130-us+hospitals+for+years+1999-2008) and the [MIMIC-IV 3.1 hospital records](https://physionet.org/content/mimiciv/3.1/) do not share a ready-made endpoint or feature dictionary. The following are design requirements, not results.

| Decision | Required before analysis |
| --- | --- |
| Access | Credentialing, approved training, the project data-use agreement and an authorized environment. No restricted records in chat or source control. The [100-patient public demo](https://physionet.org/content/mimic-iv-demo/2.2/) cannot estimate transport performance. |
| Index admission | Define eligible inpatient diabetes codes across ICD versions, 1–14 day stay, lab and administered drug evidence, surviving discharge and hospice exclusions. First chronological eligible index per person differs from lowest UCI ID. |
| Follow-up | Define the next distinct inpatient admission at the same institution strictly under 30 days after discharge. Link all subsequent admissions before selecting the index; do not require diabetes on return. Resolve contiguous transfers, planned returns, death as a competing event and incomplete ascertainment near data end in advance. Other hospitals are not observed. |
| Feature availability | Audit prior-year utilization coverage, drug administrations vs orders, diagnosis count and principal code, specialty, discharge destination, tests and result units. Exclude features finalized after prediction time. Do not map unknowns to zero. A reduced or newly trained model is a separate replication, not transport of the original model. |
| Time | Use within-patient intervals, not shifted dates across patients. Map each stay to a plausible era range using anchor year and year group; exclude boundary ambiguities and preserve full follow-up. Medication-administration capture changed during [the 2014–16 rollout](https://www.nature.com/articles/s41597-022-01899-x). Check coverage by era before partitioning. |

Stop if three defensibly separated periods with consistent measurements and adequate precision are unavailable. A one-site analysis cannot establish multi-site transport. No new filing or clinical maturity claim follows from these checks.
