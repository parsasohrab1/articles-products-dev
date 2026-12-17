# HydroGate — revised abstract and resubmission checklist (17 December 2026)

**Working title:** Does Hydrograph-State Gating Improve Seven-Day Streamflow Forecasts? Two USGS Evaluation Protocols and a Log-Transformed Global Baseline

**Product code:** https://github.com/parsasohrab1/articles-hydrogate-streamflow

**Editorial history:** ADWR-D-26-02170 was declined because the editor expected a fundamental, broadly significant water-resources contribution rather than an applied operational benchmark. The current framing should target an applied hydrologic-engineering or forecasting venue, not a fundamental water-resources theory journal. Check the target venue's current scope and instructions before submission.

## Revised abstract draft

Hydrograph-state models are often used to represent different streamflow dynamics during rising, recession and relatively stable conditions. We examine whether hard and fuzzy state gating improves seven-day-ahead daily discharge forecasts over a global gradient-boosting baseline and persistence. In a reproducible USGS evaluation covering seven gauges and 38,353 station-days from 2010–2024, each station is split chronologically into training and test periods. A log1p-transformed global model attains a median RMSE of 6,940.78 ft³/s and median Nash–Sutcliffe efficiency (NSE) of 0.215, improving median RMSE by approximately 5% over a raw-target global model and winning at six of seven gauges. Raw hard and soft gates outperform the raw global model at only one and two gauges, respectively; log-transformed gated models do not improve median RMSE over the log1p global model. A separate five-gauge, 2000–2024 protocol in the project archive also finds no consistent benefit from hard or soft state gating, although it uses a distinct training/test period and learner and is not pooled with the seven-gauge results. The findings do not support a general performance claim for hydrograph-state gating. They instead identify target transformation and station-specific evaluation as more promising directions. Results are limited to public US gauges, one chronological split per station and one seven-day horizon; repeated rolling-origin tests, hydrologist review and operational pilot validation remain necessary.

## Changes required before resubmission

1. Keep the two USGS experiments separate and provide their station lists, periods, learners, forecast horizon and train/test split definitions.
2. Use per-station tables from the committed benchmark export; do not report only medians.
3. Add rolling-origin evaluation, seasonal-naïve/climatology and hydrological baselines; quantify peak-flow and low-flow errors separately.
4. Describe the log1p global baseline as the strongest result in the newer protocol; do not claim state-gating superiority.
5. Report every station, including sites where models underperform.
6. Keep the paper framed as applied forecasting/engineering evidence. ADWR-D-26-02170 was rejected for mismatch with a fundamental-research journal scope.
7. Include dataset provenance/API citations, software/code availability, versioned data manifest and an honest TRL 4 statement.
8. Obtain hydrologist review, verify all affiliations/author confirmations and choose the journal only after checking current scope, format and APC/subscription terms.

**Status:** Abstract and technical framing revised. The binary DOCX manuscript has not been replaced by this Markdown draft; a final manuscript must be assembled from the committed station-level exports and rechecked against the journal template.