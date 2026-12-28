# Editorial remediation audit — 2026-12-28

Scope: 342 recent publisher-message metadata records; 291 retrospective decision-search results; 57 primary message bodies inspected. Searches overlap and no all-time completeness or live portal mutation is claimed. Metadata and manuscript IDs are operational records; no original correspondence or account details are published.

## Immediate gates
- WRENG-8097: clarification request sent to the editorial office on 28 December; answer the previous-submission question with the verified prior ID, not a guessed one. Deadline from earlier reminder: 30 December; duplicate-route hold.
- WRENG-8084: match data availability statement to form exactly, confirm exclusive manuscript route before approval.
- Waste Management: institutional email or truthful explanation; page/line numbering and PDF rebuild after duplicate reconciliation. Earlier notice suggests 13 January 2027 as conservative deadline.
- IJID / JHI: received a JHI confirmation for the same title lineage; examine exact versions and current state before revised submission. IJID reminder: 14 January 2027.
- No automatic acceptance of transfers or APC commitments, no new submissions, no withdrawal, no portal approval. Red-list rules retained.

## Verified executable product developments

### iEMS Steel
- [Commit](https://github.com/parsasohrab1/khalij-Intelligent-Energy-Carbon-and-Sustainability-Management-System/commit/c7eaddc950cb559561b63bf89440f31704de5056) — UCI Steel Industry Energy Consumption, 35,040 samples. Real observed steel consumption; original archive checked in.
- Measured results: {"test_origins":5852,"mae":17.1636,"baseline_mae":31.814,"mae_improvement_pct":46.05,"rmse":33.2208,"baseline_rmse":66.4259,"test_90_interval_coverage_pct":92.04}. Tests: 5 passed.
- Evidence ceiling TRL 4; remaining gate: Relevant facility independent validation, carbon measurements and real-world operator/integration evidence.

### ControlTune
- [Commit](https://github.com/parsasohrab1/articles-ControlTune/commit/c1403f692d54d80a21d128b621d376d89e43be9f) — KU Leuven DaISy laboratory dryer, 1,000 samples. Measured lab dryer; official sources and checksums, archives downloaded locally; not redistributed because redistribution license unverified. Other datasets not treated as measured.
- Measured results: {"test_predictions":191,"arx_order":8,"delay":2,"rmse":0.0376176,"baseline_rmse":0.2060187,"rmse_improvement_pct":81.74,"free_run_rmse":0.0990019}. Tests: 5 targeted + 2 smoke passed.
- Evidence ceiling TRL 4; remaining gate: Independent operating loops and closed-loop controlled relevant environment validation; no full TRL5 claim.

## Editorial record actions

58 distinct record-level items, not unique article products. See [structured action register](editorial-audit-2026-12-28.json). Older case states are not evidence of later portal changes. For technical rejections, the experimental work queue is open unless a measured, reproducible result and required independent validation are established.

## Supplemental 28 December validation

- [ClinCal cross-site study](https://github.com/parsasohrab1/articles-ClinCal/commit/f4dbcdd946b2e185d911ab3c7041a22ac72ea9dc): 920 real observations, four leave-one-site-out source models and independent within-target calibration/test samples. At calibration n=20, macro Brier 0.16768 unchanged, 0.13320 intercept-only, 0.14606 shrunk. At n=50: 0.16744, 0.12903, 0.13401 respectively. Simple baseline wins; no general superiority or TRL5 claim. Three new unit tests and four existing test functions pass; four artifacts reloaded.
- Five additional historical decisions were read in full and corrected. 13 historical source conflicts remain for exact portal/email verification. The register now contains 63 record-level items.
- [ControlTune main pointer](https://github.com/parsasohrab1/articles-ControlTune/commit/3a7e81026f58912ce36ea99a5986c1eb4cd68ad0) links the complementary measured-dryer study without overwriting heat-exchanger work.

## Continuation — three additional real-data remediation studies

- **Smart Triage** — [validated product commit](https://github.com/parsasohrab1/inno-medical-triage/commit/8d2529f692e642fa4980a50bddc8d021475f22a9). MIMIC-IV-ED Demo v2.2 (real retrospective ED encounters): 222 source records; 3 unit tests; five trained artifact reloads passed. Only 64 total / 56 labeled patients at one center; low singleton yield 18.84%; external clinical validation and relevant-environment safety required. Not a clinical tool.
- **OmicsGuard** — [validated product commit](https://github.com/parsasohrab1/articles-OmicsGuard/commit/e8b27b9ecb175ac1f11bda292cf5424460b70c28). mixOmics breast.TCGA real curated expression subset (150 train/70 holdout): 220 source records; 2 protocol tests and five artifact reloads passed. mRNA-only outperforms multi-omics fusion; upstream preprocessing independence unknown, original holdout from same source, not independent hospital. No validated biomarker claim. Require external multi-center data and relevant environment.
- **TeleCare-AI** — [validated product commit](https://github.com/parsasohrab1/inno-medical-telecare/commit/e99d4aa4434c35c118d5cb92573e2b97fbfb46e4). UCI Diabetes, AIM 1994 longitudinal patient logs: 13531 source records; 2 protocol tests and two artifact reloads passed. Historical patient logs with scheduled logical timestamps, large absolute error; no deterioration label or fixed forecast horizon, no clinical deployment. Independent real home-monitoring workflow/safety needed.

- Smart Triage: patient-disjoint 207 labeled visits / 56 labeled patients; AUROC 0.6799, Brier 0.22833 vs 0.25445 prevalence baseline. Patient-all-visits coverage 91.07%; singleton yield 18.84%.
- OmicsGuard: 150 train/70 holdout; mRNA-only 97.14% accuracy vs common fusion 94.29%; no multi-omics superiority claim.
- TeleCare: 70 patients, 14 test patients/2,838 next-record forecasts; MAE 57.56 vs persistence 69.82 mg/dL; absolute errors large and not clinical.
- LeakGraph: official physical testbed source metadata and SHA manifest acquired; Hydrophone download HTTP 403, no numeric data or training. [Access gate](https://github.com/parsasohrab1/articles-LeakGraph-/commit/56d75d77dabf4b412d9eef7f1596499af2198daf).

### New verified scope decisions
- GEOEN48048: not a technical rejection; scope rebranding. Candidate Computers & Chemical Engineering; Subscription; publisher states no publication fee. [Publisher](https://www.sciencedirect.com/science/journal/00981354). Check actual manuscript, match product repository and confirm no duplicate active filing; strengthen process-monitoring comparisons and candidate journal scope; no new submission yet.
- GEOEN48047: not a technical rejection; scope rebranding. Candidate Petroleum Research; Open access; publisher explicitly fully waives APC for submissions before 31 December 2033, verify at submission. [Publisher](https://www.keaipublishing.com/en/journals/petroleum-research/open-access/). Match product repository, check manuscript versions/active host, verify fee waiver and field-level validation prior to any submission.

Raw person-level records are downloaded locally, not redistributed in public repositories; checksummed reproducibility and aggregate model evidence are included. None of the three proves TRL5. No portal submission or transfer performed.
