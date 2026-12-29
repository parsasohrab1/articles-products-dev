# Measured-product evidence upgrade — 2026-12-28

Existing article identifiers preserved. This evidence pack is for revision planning; not a new paper submission, not a reconstruction of existing manuscript content, not TRL-5 sign-off.

## LeakGraph — WRENG-8084 / CMPB-D-26-10842
Product code, actual source archive (CC BY 4.0), selected model and exact results: https://github.com/parsasohrab1/articles-LeakGraph-/commit/af79d15e9b980c2f92ed53e78c581e4045244fb9.
WDSEventDB, Lehigh University (DOI 10.5281/zenodo.17547955), 25,165 measured testbed rows, three leakage runs including 4,108 rows. Train run 1, select run 2, refit 1+2, test run 3; pressure and flow only with causal features. ExtraTrees test balanced accuracy 84.54%, F1 0.82459, AUROC 0.98345, recall 72.27%, FPR 3.19%. 193 missed positive rows and 21 false alerts. Clean run zero alarms, other event categories tested separately (not independent proof of no leak). This is a separate measured leak detection benchmark, not a measured validation of the previously submitted simulation-based graph alarm/localization method. Need graph/topology labels, residual baseline, episode-level evaluation, further measured networks, and compliance with existing WRENG technical revision request. Keep manuscript ID and status unchanged; avoid parallel submission.

## Turbine — ENB-D-26-10855 / existing s_mimar draft
Product: https://github.com/parsasohrab1/digital-twine-gas-turbine/commit/e0b76ef1aa8278dbf9adef36603276a4c0d98eb1. Official UCI 551 archive and selected model committed. Five strategies; 2013/2014 rolling validation selects most-recent-year HGB; refit through 2014, 2015 retrospective MAE 7.083 mg/m³ vs 12.282 previous fit and 8.184 most-recent-year median; R² 0.305, positive bias 4.952 mg/m³. More recent labels plus changed fitting protocol contributed to gain; 2015 previously inspected. No recalibration or claimed coverage improvement; new independent period and calibrated interval validation needed before any adaptive-conformal manuscript claim. Existing papers remain in registry; no new submission.

## CBM — proposal retained, not submitted
Product: https://github.com/parsasohrab1/inno---inteligent---ref---park-naft/commit/2bda7e88cd9557b6833bdb7a98af627a08b2fc84. Four phase-aware classifiers; 14 physical channels and 588 features from 2,205 cycles. Selected HGB assessed on previously inspected 523 held-out condition-combination cycles: balanced accuracy 100%, healthy 273/273 vs previous 63/273. One rig and reused test group; no field or cross-asset proof, no independent new test. Exact confusion matrix recorded. Update existing proposed research plan with this evidence, independent equipment holdout and early warning / false-alarm gates; verify no overlap with RESS articles prior to submission.

No journal submission or portal status changes have been performed. Data/weights were placed in product research folders as documented; this central pack contains aggregate results only.
## ASCE author-correction checkpoint — 2026-12-29

Canonical tracking remains in [i-Petro PR #176](https://github.com/parsasohrab1/i-petro/pull/176); this is a manuscript remediation note, not a second registry or new submission.

- WRENG-8084 and WRENG-8097: separate 06:10 UTC publisher reminders dated 29 December 2026 state withdrawal if no response within two weeks (approximately 12 January 2027, exact hour not stated). The January 8 internal follow-up does not extend prior deadlines; check the existing portal records promptly.
- WRENG-8084: reconcile the actual manuscript Data Availability Statement with the portal selection, verify prior formatting/byline and authorship checks, rebuild and inspect the existing PDF. The separate measured testbed evidence above does not retroactively change the originally submitted simulation paper or its data availability.
- WRENG-8097: editorial-office inquiry about the declined ASCE manuscript number/journal was sent 28 December; the new automated reminder is not a substantive response. Do not guess the ID, upload incomplete material, or approve before the exact prior submission and one exclusive journal route are confirmed. If unresolved at the checkpoint, inspect correspondence and seek clarification/extension as appropriate.
