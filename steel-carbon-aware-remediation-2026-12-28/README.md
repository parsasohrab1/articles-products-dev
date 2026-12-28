# Evidence upgrade — APEN-D-26-33173 (2026-12-28)

Existing manuscript: “Forecast-Driven Carbon-Aware Decision Support for Industrial Facilities: Public Validation on the UCI Steel Industry Energy Consumption Dataset.” Existing Applied Energy submission was rejected; this is a remediation record, not another submission. Product repository as matched in i-Petro article registry: [iEMS research commit](https://github.com/parsasohrab1/khalij-Intelligent-Energy-Carbon-and-Sustainability-Management-System/commit/a57ee04febf8a16bae92201506656991a736796d).

## Proposed narrower title (not submitted)
Leakage-Aware Hour-Ahead Electricity Load Forecasting in a Steel Facility: Chronological Baselines, Error Intervals, and Peak-Warning Limits.

## Methods replacement
Official UCI Steel Industry Energy Consumption dataset (ID 851, DOI 10.24432/C52G8C; CC BY 4.0) contains 35,040 measured 15-minute observations in 2018. After unique timestamp and interval checks, sort chronologically and aggregate complete hours. Predict next-hour electricity use with strictly past load lags, moving averages and calendar inputs. Exclude contemporaneous reactive power, load categories, target usage and CO2. Split Jan–Aug for fitting, September for model selection, October for empirical residual calibration, Nov–Dec for untouched test. Compare Ridge, histogram gradient boosting, ExtraTrees, last-hour, daily and weekly persistence. Quantify paired weekly-block bootstrap MAE differences and peak-warning precision/recall. The selected model is ExtraTrees based on September MAE.

## Results replacement
The 1,464-hour held-out result: MAE 19.59 kWh, RMSE 39.04 kWh and WAPE 19.69%; last-hour/day/week MAEs 41.12/54.03/48.19 kWh. Paired seven-day-block bootstrap interval for MAE difference versus weekly persistence [-34.71, -22.82] kWh. Nominal 95% residual interval achieved 96.86% coverage, with half-width 111.92 kWh. Peak warning precision 0.773 and recall 0.60, including 34 missed peaks. Report all candidates and the negative operational implications of forecast uncertainty, not only the best model.

## Scientific claim and remaining gate
This is public measured electricity-load prediction at one historic facility. It does not show real-time grid carbon intensity, realized carbon or cost savings, causal intervention, independent industrial site validation, or TRL-5. A carbon-aware decision claim requires measured or time-aligned credible carbon data, explicit feasible decision model, comparison against schedule-only/persistence policies with leakage-safe evaluation and externally validated operating constraints. Do not claim achieved savings or submit until these are strengthened and the original manuscript and references are reviewed. Before selecting a journal, verify subscription/no-APC route, scope and red list. Existing manuscript ID and status must remain unchanged, no duplicate registration.

## Reproducibility
Full source, hashes, dependency versions and training instructions are in linked product commit; results.json is the actual run. Raw and fitted data assets are local/reproducible, not committed. 
