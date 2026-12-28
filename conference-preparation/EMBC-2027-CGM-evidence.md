# EMBC 2027 — CGM candidate: evidence handoff (not a manuscript)

This is a technical preparation/checklist record, not manuscript text, a submission, or evidence of acceptance. The i-Petro Articles tab remains the status system. No draft paper is generated here.

## Venue and timing

- [IEEE EMBC 2027 call](https://embc.embs.org/2027/papers/), wearable biomedical sensors / systems or another track confirmed by the author.
- [Official dates](https://embc.embs.org/2027/important-dates/): full paper deadline January 24, 2027, 23:59 AoE; 1-page poster deadline April 23 (not an IEEE Xplore paper).
- [Author rules](https://embc.embs.org/2027/author-guidelines/) and [submission portal guidelines](https://cmsworkshops.com/EMBC2027/papers.php).
- Full paper length: up to four pages of technical material, fifth page only acknowledgments/references, at most 20 references. Author must prepare original manuscript text, not use an LLM to generate sections or significant components.

## Verifiable engineering evidence

- Product: [EndoMind360 GlycoAI change, PR #3](https://github.com/parsasohrab1/inno-endme-sorush/pull/3), [commit 29d67d4](https://github.com/parsasohrab1/inno-endme-sorush/commit/29d67d436dc4ea8055109911faa34a862e87cc3c) (push and pull-request CI succeeded; merged to main as [cddf278](https://github.com/parsasohrab1/inno-endme-sorush/commit/cddf2783eff1436721b874762abad787de04bc4e)).
- [Aggregate evidence and provenance](https://github.com/parsasohrab1/inno-endme-sorush/blob/29d67d436dc4ea8055109911faa34a862e87cc3c/docs/validation/cgm_forecast_evidence.json).
- [Reproducible script](https://github.com/parsasohrab1/inno-endme-sorush/blob/29d67d436dc4ea8055109911faa34a862e87cc3c/scripts/evaluate_cgm_forecast.py).
- Dataset: [BIG IDEAs Lab Glycemic Variability and Wearable Device Data v1.1.3](https://doi.org/10.13026/aw6y-fc44), ODC Attribution v1.0; 16 participants, 36,898 readings, 36,382 contiguous eligible forecast windows. All 17 source file checksums matched the publisher.
- Thirty-minute history and forecast horizon; leave-one-participant-out folds, fixed parameters; means weighted equally by participant; no clinical treatment claims.

| Model | Participant-macro MAE (mg/dL) | Participant-macro RMSE (mg/dL) | Paired MAE difference to persistence | Participants improved |
|---|---:|---:|---:|---:|
| Persistence | 10.574451 | 16.117262 | 0 | — |
| Ridge | 9.366542 | 13.686004 | -1.207909 | 15/16 |
| Histogram gradient boosting | 9.710440 | 14.221569 | -0.864011 | 15/16 |

- Local verification: 4 research boundary tests, 12 API tests, TypeScript/Vite build.
- Internal participant holdout only. External cohort, intended-use review, relevant clinical-environment validation and responsible clinician sign-off remain outstanding; TRL 5 not demonstrated.

## Author-owned work before any submission

- [ ] Verify novelty against published CGM forecasting and participant-heldout studies, including work citing this exact dataset. Current benchmark evidence alone is not a novelty claim.
- [ ] Reconcile the candidate against all existing submissions and coauthor work (including result overlap rather than only titles); no clearance from a negative keyword search.
- [ ] Confirm author list, affiliations, identity, author-qualified reciprocal reviewer or genuine exception, and in-person presenter before submitting.
- [ ] Confirm applicable research governance/ethics determination and dataset attribution; check restrictions before sharing any source-level data.
- [ ] Independently review and run the code, inspect actual errors, independently evaluate a locked approach on a suitable external cohort if available.
- [ ] Author writes the manuscript in the official template and applies venue AI policy. Author checks all empirical claims, methods and cited references. No placeholder/fabricated claims.
- [ ] Perform manuscript integrity gate and check all author approvals; only then use official submission portal.

Do not re-submit any overlapping wearable or neuroplatform manuscript while its earlier venue status is unresolved. A separate NER 2027 candidate needs its own contribution and verified results.
