# HydroGate and FlowCover: station audit, 1 January 2027

**Two of the five HydroGate test stations appeared in the earlier FlowCover study.** The five are held out of the current model fit and interval calibration. They are not five previously unstudied sites. This is a research audit, not a manuscript or a submission clearance.

## Identity check

The [FlowCover roster](https://github.com/parsasohrab1/articles-Advances-in-Water-Resources-claude/blob/f385a9de4ca79c10a33c2bc01ce2c0c57872508b/results/gauges.csv) and [per-station results](https://github.com/parsasohrab1/articles-Advances-in-Water-Resources-claude/blob/f385a9de4ca79c10a33c2bc01ce2c0c57872508b/results/results.json) contain the same 120 unique site IDs. The recorded static mean coverage is 0.893568 and high-state coverage is 0.843393. These agree with the rounded figures in the [earlier audit](../../wreng-8097-asce-hold/STATUS.md); the numbers alone cannot authenticate a portal file. The source branch, not the default README, contains the experiment. No new 120-station run is asserted.

Compare eight-digit station IDs as text, preserving leading zeros. Remove the USGS_ prefix in the [HydroGate station table](https://github.com/parsasohrab1/articles-hydrogate-streamflow/blob/fa88ca676d1f0787cca124b8a91cf2bf1e208e95/results/external_replay/per_gauge.csv), take unique sites by group, and intersect with the roster. All seven development IDs are outside that roster.

| Test site | In FlowCover | Normalized MAE: boosted / persistence | Classifier / persistence recall |
|---|---|---:|---:|
| 01013500 | Yes | 0.5298 / 0.4017 | 0.5686 / 0.6209 |
| 01573560 | No | 0.7812 / 0.9461 | 0.1043 / 0.1304 |
| 02177000 | No | 0.7051 / 0.8628 | 0.2094 / 0.2607 |
| 02358000 | No | 1.2997 / 1.3424 | 0.2488 / 0.5431 |
| 09380000 | Yes | 0.1959 / 0.0465 | 0 / 0 |

## Sensitivity of the reported result

Use independent medians of the per-site columns, not pooled time steps. For point forecasts use boosted_pooled; for warnings use calibrated_classifier from the [separate warning outputs](https://github.com/parsasohrab1/articles-hydrogate-streamflow/blob/fa88ca676d1f0787cca124b8a91cf2bf1e208e95/results/external_replay/warning_by_gauge.csv). False-positive fraction is false alerts divided by non-events. In each pair the second value is persistence.

| Test set | Normalized MAE | NSE | Warning recall | False-positive fraction |
|---|---:|---:|---:|---:|
| All five (primary) | 0.7051 / 0.8628 | 0.0667 / 0.1775 | 0.2094 / 0.2607 | 0.0798 / 0.0587 |
| Three not listed in FlowCover (post hoc) | 0.7812 / 0.9461 | 0.0667 / −0.5919 | 0.2094 / 0.2607 | 0.1053 / 0.1091 |

The model had lower normalized MAE at three sites, but warning recall was worse at four and tied at the fifth, where there were just four positives. The NSE and false-positive comparisons change direction in the smaller subset. Keep all five as the primary result. The subset is descriptive only, with no refitting, threshold adjustment or claim of independent replication. Historical local reference values are required; this is not ungauged forecasting. Shared IDs do not by themselves establish leakage or duplicate publication.

## Checks before reuse

- Separate [FlowCover's per-site model selection](https://github.com/parsasohrab1/articles-Advances-in-Water-Resources-claude/blob/f385a9de4ca79c10a33c2bc01ce2c0c57872508b/src/flowcover/run.py) and log-scale errors from [HydroGate's pooled, date-purged experiment](https://github.com/parsasohrab1/articles-hydrogate-streamflow/blob/fa88ca676d1f0787cca124b8a91cf2bf1e208e95/src/hydrogate/external_replay.py). Do not combine their metrics.
- Check time ordering in [FlowCover preprocessing](https://github.com/parsasohrab1/articles-Advances-in-Water-Resources-claude/blob/f385a9de4ca79c10a33c2bc01ce2c0c57872508b/src/flowcover/features.py) before reporting prospective results: interpolation can use a later observation, and splitting by origin alone need not separate seven-day targets from the next period. Quantify affected rows and rerun with causal features and purged boundaries before attributing any effect. The historical benchmark is unchanged.
- Verify the actual submitted files, data-availability selections and status of each related journal record. Do not substitute site IDs for a previous manuscript number. Do not describe the research deposit as absent solely because the default branch has only a README. Check permissions and reconcile the version actually cited before any publication.
