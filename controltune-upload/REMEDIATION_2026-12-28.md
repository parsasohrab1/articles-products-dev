# ControlTune — scientific remediation evidence (2026-12-28)

The previous record is rejected for insufficient contribution to process control. Do not send the previous reconstructed copy unchanged; remove submission-record and reconstruction boilerplate when preparing the next manuscript.

## Executed product work
- [Product commit](https://github.com/parsasohrab1/articles-ControlTune/commit/25c3c77b7b1d1d15fef0d814134e5ec58ae19e31): measured DaISy heat exchanger experiment, 4,000 sequential points, checksum-verified.
- 2,390 training, 400 model selection, 400 interval calibration, 800 final test windows. Compared persistence, linear ARX and quadratic NARX. The selected model's test MAE is 0.386451 vs 0.438482 for persistence (11.9% reduction); test RMSE 0.479392 vs 0.530918; empirical interval coverage 89.75% at nominal 90%. Four unit/integration tests passed.
- Reproducible downloader, source manifest, scripts, trained coefficients, and results are in the product repo. Raw data is not redistributed because explicit redistribution permission was not established.

## Manuscript gate (not upload-ready)
This is a new **one-step process identification benchmark**, not evidence that uncertainty-aware PI tuning changes outcomes. No closed-loop control benefits, plant deployment, TRL 5 or strict serial-data conformal guarantees may be claimed. To address novelty, implement independent measured loop benchmarks, pre-specified comparisons against accepted tuning rules, closed-loop stability and constraints tests, independent replay, and evidence of acceptance in a relevant environment. Review existing and new experiments for overlap. Only then rebuild figures, methods/results, abstract, cover letter, declaration, and check references and author metadata. Choose one suitable non-mandatory-APC destination after checking exclusivity.

Status: real-data offline training completed; TRL 5 remains unverified; no portal submit, transfer, or withdrawal.
