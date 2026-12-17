# HydroGate — measured results and patentability (preliminary, NOT legal advice)
Train 2000-2014, test 2015-2024, 7-day-ahead log-flow, HistGradientBoosting; NSE on log flow (`results/usgs_7day.json`).
| Gauge | persistence | global model | state-gated | low-flow RMSE global / gated |
|---|---|---|---|---|
| Potomac | 0.507 | 0.573 | 0.548 | 0.456 / 0.514 |
| Vermilion | 0.425 | 0.537 | 0.515 | 0.759 / 0.754 |
| Yellowstone | 0.923 | 0.945 | 0.942 | 0.106 / 0.110 |
| Colorado (Lees Ferry) | 0.536 | 0.619 | 0.556 | 0.193 / 0.208 |
| Green | 0.661 | 0.720 | 0.689 | 0.147 / 0.180 |
**Result: state gating did NOT help — the global model was better than the gated one on all 5 gauges, and both beat persistence.** The honest paper is a negative result
("does hydrograph-state gating help ML flow forecasting?"), or the product must pivot (soft gating/mixture-of-experts, physics-informed recession features, probabilistic forecasts) — **[to be measured]**.
Single split, 5 US rivers, one learner; no hyper-parameter tuning; not a regional study; nothing about Iranian catchments (data from Iran's water authorities needed).

## Patentability (preliminary)
Switching models by hydrograph state is long established (e.g. threshold/regime models, recession-curve analysis); with a negative result there is nothing to claim. Patentability: very low. A patentable
direction would need a real technical effect (e.g. calibrated flood-warning decision rule); not established. A Google Patents search was blocked after the first queries (CAPTCHA) — a full prior-art search remains to be done by a professional.

## Independent USGS 7-gauge protocol (2010–2024; retrieved 17 December 2026)

A second, separately implemented protocol is available in [articles-hydrogate-streamflow](https://github.com/parsasohrab1/articles-hydrogate-streamflow). It downloads USGS daily mean discharge (`00060`, statistic `00003`) from the modern USGS Water Data OGC API for seven gauges across 2010–2024, totalling 38,353 station-days. An eighth requested station returned no daily observations and was not replaced with synthetic data. Each station uses a chronological 70%/30% train/test split and a seven-day forecast horizon.

| Model | Median RMSE (ft³/s) | Median NSE |
|---|---:|---:|
| Persistence | 8,966.82 | -0.337 |
| Raw global | 7,302.99 | 0.082 |
| Raw hard gate | 7,493.59 | 0.018 |
| Raw soft gate | 7,326.84 | 0.067 |
| Log1p global | 6,940.78 | 0.215 |
| Log1p hard gate | 6,982.10 | 0.184 |
| Log1p soft gate | 6,965.14 | 0.194 |

The log1p global model lowered median RMSE by about 5% and improved over the raw global model at 6/7 gauges. Raw hard and soft gates improved over raw global at only 1/7 and 2/7 gauges respectively. Neither log1p gated variant improved median RMSE over log1p global; log1p soft gate won at 4/7 sites, a station-dependent rather than consistent result.

This result supports evaluating a transformed-target global baseline but does not support a general advantage for state gating. Retain TRL 4. Do not combine this protocol with the distinct five-gauge 2000–2014 / 2015–2024 protocol earlier in this file: station sets, learner and split differ.

Reproduction: https://github.com/parsasohrab1/articles-hydrogate-streamflow (downloader, manifest, station CSVs, model variants and CI).