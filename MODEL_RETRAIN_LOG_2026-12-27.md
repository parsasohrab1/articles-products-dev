# Reproducible model and data verification — 2026-12-27

This run log records model/data pipelines re-executed on the local Windows workstation. It is an evidence index, not a claim of customer-site validation or TRL 5.

## Petroleum and industrial-energy projects

### EORScreen
- Dataset: Mendeley Data DOI 10.17632/8wfntyb7v4.1, CC BY 4.0; 36 field/project groups, 36 rows; SHA-256 recorded in `data/DATA_LICENSE.md`.
- Pipeline: six field-grouped, stratified folds; L2 multinomial logistic regression; split-conformal sets at nominal 90%; comparison against the numeric limits in Taber, Martin & Seright (1997).
- Re-run: `python research/run_study.py`; tests: **8 passed**.
- Reproduced results: conformal set contains the historical implemented EOR family in 33/36 cases (0.9167); mean set size 1.8333; point-family match 26/36 (0.7222); 1997 numeric rule contains the historical family in 27/36 (0.7500).
- Limitation: small processed historical table; labels describe the method implemented, not the best method; no operator/site trial.

### LeakGraph
- Dataset: BattLeDIM L-Town, Zenodo DOI 10.5281/zenodo.4017659, CC BY 4.0; **EPANET hydraulic simulation**, not field measurements; 33 simulated leak events, 17,184 hours, 33 pressure sensors.
- Re-run: `python research/run_study.py --check` reported results match a fresh run; tests: **15 passed**.
- 2019 hourly conformal rule: recall 0.402, false-alarm rate 0.258; calibration false-alarm rate 0.100. The fixed threshold has recall 0.793 but false-alarm rate 0.642.
- Limitation: the benchmark is simulated; the separate localisation study is synthetic. No real water-network deployment or customer trial is established.

### Gas-turbine NOx adaptive conformal study
- Dataset: UCI Gas Turbine CO/NOx, DOI 10.24432/C5WC95, CC BY 4.0; 36,733 real operating measurements from 2011–2015. The local ZIP is retained in the project data folder and its SHA-256 is recorded in `outputs/results.json`.
- Re-run: `python src/gt_aci_study.py` completed successfully.
- Split: fit 5,187 / calibration 2,224 / streaming test 29,322.
- NOx prediction RMSE on the streaming test: ridge 9.40 mg/m3; gradient boosting 9.19 mg/m3.
- Adaptive conformal interval coverage: ridge 0.900 at g=0.005 (median width 20.4 mg/m3); boosting 0.899 at g=0.005 (median width 21.8 mg/m3). Under 1% label availability, coverage was 0.885 for ridge and 0.834 for boosting.
- Limitation: this is a public benchmark, not a customer turbine; no component run-to-failure labels, fault diagnosis, or RUL validation.

## i-Petro reproducibility run (local data/artifacts)

- Gas turbine: UCI-551, 36,733 rows; chronological train 22,191 / holdout 14,542. Best TEY model HistGradientBoosting: R² 0.9866, MAE 1.346, RMSE 1.733. CO ExtraTrees: R² 0.6036, MAE 0.797, RMSE 1.378. NOx remains weak (best R² -0.3014); do not use as a validated NOx soft sensor.
- Microturbine UCI-994: separate 3-kW asset class, 52,940 train / 18,285 test; R² 0.7864. Not merged with industrial-turbine data.
- CBM / System1: UTK-ASL, 21,099 usable rows, six states; temporal-within-state split 14,692 / 6,407. ExtraTrees accuracy 0.9671, macro-F1 0.9710; HistGradientBoosting accuracy 0.9674, macro-F1 0.9694.
- iEMS proxy: UCI CCPP, 9,568 observations; 7,654 train / 1,914 test; HistGradientBoosting R² 0.9656, RMSE 3.1587, MAE 2.2967. No source timestamp; random holdout only.

## Verification and limits
- EORScreen: 8 tests passed.
- LeakGraph: fresh-run comparison passed; 15 tests passed.
- Gas turbine ACI pipeline: completed successfully.
- i-Petro model pipelines: gas turbine, CBM/System1 and CCPP completed successfully; portfolio evidence dashboard rebuilt for all 23 products / 48 dataset sources.
- i-Petro local research datasets and serialized model artifacts remain under the repository's ignored `research-data/` folder; this report does not bundle raw datasets or binary model artifacts.
- Public benchmark performance does not establish TRL 5. Customer-site historian/BMS data, representative labels, external asset validation, operator review and a relevant-environment pilot remain necessary.
