# Inventory-Conformal — measured-data revision evidence, 2026-12-28

Existing title: *Conformal Forecast Intervals for Crude-Oil Inventories: Weekly US Data as a Proxy for Terminal-Level Monitoring*. This is a proposed revision insertion, not a submission-ready duplicate manuscript. The earlier quality/priority rejection did not specify a detailed reviewer defect; this evidence directly strengthens out-of-time comparisons and reports negative interval findings as well as positive point results.

## Reproducible product evidence
[Product implementation and trained coefficients](https://github.com/parsasohrab1/inno-terminals-tanks/commit/d60c61cdb47ae930409da8f8564f24ab0e6a5013).
Source: U.S. Energy Information Administration, published weekly commercial crude inventory (excludes SPR), [national series](https://www.eia.gov/dnav/pet/hist/LeafHandler.ashx?f=W&n=PET&s=WCESTUS1), [Gulf Coast PADD 3 series](https://www.eia.gov/dnav/pet/hist/LeafHandler.ashx?f=W&n=PET&s=WCESTP31), through 2026-10-02; archived October snapshots, provenance and SHA-256 in the product repository. Spot-checked against the official tables; no API re-download from EIA or original as-released vintage validation claimed.

## Proposed revised abstract
Forecast intervals can support aggregate inventory monitoring, but calibration under temporal change does not by itself establish terminal-level readiness. We compare direct ridge forecasts of one-, four-, and eight-week inventory changes with persistence and a 52-week seasonal anchor using weekly U.S. EIA commercial crude stocks and the Gulf Coast PADD 3 subset. The source comprises 4,215 published observations; 4,180 contiguous observations are eligible for modelling after excluding early gaps without interpolation. Model selection, calibration and evaluation are separated by chronological blocks with label-date embargoes. Across six series–horizon combinations, ridge reduces retrospective test mean absolute error by 1.66–15.93% relative to persistence. Fixed nominal 90% empirical intervals cover 92.19–99.47% of test targets, with potentially excessive width. Rolling residual windows reduce interval width but under-cover in four of six combinations; annual slices show coverage as low as 60%. These results identify a point forecasting benefit alongside a reliability–sharpness trade-off. Regional and national series are overlapping aggregates; an independent terminal sensor validation and as-released data vintages remain necessary. No formal serial-data conformal guarantee or operational deployment claim is made.

## Methods replacement
For each horizon h, forecast stock change relative to the most recently available weekly observation. Features are lagged changes (1, 2, 4, 8, 13, 26, 52 weeks) and annual calendar sine/cosine. Fit standardized ridge models, selecting the regularization parameter from 0.1, 1, 10 and 100 on validation MAE only. Fit final coefficients on training plus model-selection data. The training targets end 2014-12-26; validation ends 2018-12-28; calibration ends 2022-12-30; test origins begin in 2023. Previous blocks' final targets strictly precede next block origins. The early-gap observations are preserved in raw normalized files and not used for modelling. The persistence anchor predicts no change; seasonal anchor uses the observed stock 52 weeks before the target.
Intervals use absolute residuals and the corrected empirical 90% quantile (ceil((n+1)*0.9)). Fixed intervals use calibration residuals. Rolling intervals use the latest 104 resolved residuals only (labels no later than origin), not future test errors. Assess MAE, RMSE, empirical coverage, mean width and standard interval score; examine yearly strata. Correlated horizons and overlapping data preclude independent-sample inference or finite-sample exchangeability guarantees.

## Results replacement
All error and width units are thousand barrels.

| series | weeks | tests | ridge MAE | persistence MAE | fixed coverage | rolling coverage |
|---|---:|---:|---:|---:|---:|---:|
| National | 1 | 195 | 3895.0 | 4150.1 | 93.85% | 90.26% |
| National | 4 | 192 | 8508.7 | 9613.0 | 92.19% | 86.46% |
| National | 8 | 188 | 13105.5 | 15506.0 | 94.15% | 88.30% |
| PADD 3 | 1 | 195 | 3591.6 | 3652.4 | 92.82% | 89.23% |
| PADD 3 | 4 | 192 | 6864.4 | 7514.8 | 98.44% | 90.62% |
| PADD 3 | 8 | 188 | 9454.7 | 11246.5 | 99.47% | 89.36% |

For example, the PADD 3 eight-week fixed mean width is 54,264.7 and rolling mean width is 38,519.8; coverage drops from 99.47% to 89.36%. The US eight-week rolling interval score is worse (74,833.8 vs 70,740.3 fixed), while PADD 3 improves (50,390.0 vs 54,639.5). These opposing results temper claims of adaptive calibration superiority. Refer to complete model results for all six paths and yearly strata. Five automated integrity/temporal/causality/reload tests passed; the six stored coefficient artifacts are reloadable.

## Discussion and limitations
This is an offline component study; the target is commercial inventory reported at national/regional aggregation, not tank-level mass balance or sensor measurements. The PADD 3 series is a subset of the US series. Historical revisions and overlapping horizons may affect empirical performance. No independent facility, prospective evaluation, measurement-error propagation or operator acceptance test was conducted. The results are TRL 4-level evidence for the research module at most. A site-specific tank gauge and metered transfers, calibration, constraints and secure integration replay are required for relevant-environment validation.

## Data availability statement (draft; verify against portal selection)
The normalized aggregate EIA series, exact archived-source identifiers, dataset SHA-256 hashes, training code, fitted coefficients, test results and tests are publicly available in the linked product repository. Data originate from the U.S. Energy Information Administration, weekly series WCESTUS1 and WCESTP31; see [EIA reuse policy](https://www.eia.gov/about/copyrights_reuse.php). This does not include physical facility tank telemetry.

## Submission gate
- Preserve the original authorship, genuine declaration and source version; compare all original tables/figures/reference citations against this new analysis rather than inserting results indiscriminately.
- Check overlap with the original benchmark, source/data and published literature. The method is established; contribution is the conditional empirical reliability audit, not a newly invented calibration method.
- Check the existing Energy Reports same-title author-approval record, reconcile actual manuscript/version, fees and all author approvals. Do not approve the current PDF blindly and do not open a second route.
- No submission/transfer/withdrawal or TRL 5 certification has been performed.
