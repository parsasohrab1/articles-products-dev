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
