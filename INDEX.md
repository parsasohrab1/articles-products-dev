# Article products - consolidated index

Generated 2026-10-23. All repos are local; nothing was pushed unless stated. Private until patent review.

| Repo folder | Branch | Last commit | Origin |
|---|---|---|---|
| articles-hydrogate-streamflow | develop | a613a74 HydroGate: features, hard/soft gating, evaluation, negative-result report, CLI, tests, USGS data | https://github.com/parsasohrab1/articles-hydrogate-streamflow.git |
| articles-qgrid-part | develop | dfb12a3 QGrid-Part: edge-list and MATPOWER loaders, objectives, QAOA with resources, comparison CLI, tests | https://github.com/parsasohrab1/articles-qgrid-part.git |
| articles-qrng-audit | develop | dd97408 QRNG-Audit: seven tests, device audit with BH, CSV I/O, CLI, calibration, fixtures and tests | https://github.com/parsasohrab1/articles-qrng-audit.git |
| articles-stratguard-facies | develop | e220a87 StratGuard: data loaders, pipeline, conformal sets, constrained decoding, cost-aware referral, CLI, evaluation and tests | https://github.com/parsasohrab1/articles-stratguard-facies.git |
| articles-stretchwatch-vqe | develop | 45851f3 StretchWatch: first development pass - analysis layer, CLI, tests and example results | https://github.com/parsasohrab1/articles-stretchwatch-vqe.git |
| fidps | paper/log-zonation | a547407 Paper extension: well-log zonation benchmark on real Hugoton wells | https://github.com/parsasohrab1/FIDPS---Intelligent-Formation-Integrity-damage-prevention-system- |
| gas-turbine | paper/pems-drift-monitoring | be9824aa Paper extension: drift-aware conformal intervals for gas-turbine emissions soft sensor (UCI data) | https://github.com/parsasohrab1/digital-twine-gas-turbine |
| HQCA-Hybrid-Quantum-Classical-Drug-Discovery | paper/mondrian-conformal-affinity | 028ecb0 Add partial patent/literature prior-art search notes | https://github.com/parsasohrab1/HQCA-Hybrid-Quantum-Classical-Drug-Discovery |
| hydrogate | main | 36a8ba5 HydroGate: state-gated streamflow forecasting benchmark on USGS data (negative result) |  |
| iems | main | 2b89341 Translate documentation, comments and UI text to English | https://github.com/parsasohrab1/khalij-Intelligent-Energy-Carbon-and-Sustainability-Management-System |
| ilift | paper/alarm-lead-time | 4408398 Paper extension: conformal alarm calibration on Petrobras 3W real well instances | https://github.com/parsasohrab1/i-lift---AI-Powered-Artificial-Lift-Management-Dashboard |
| inno---inteligent---ref---park-naft | paper/rul-lower-bound-alerts | c05cdb5 Add partial patent/literature prior-art search notes | https://github.com/parsasohrab1/inno---inteligent---ref---park-naft |
| lnp | paper/cis-trans-stereo | 34e47b5 Paper extension: stereo-aware featurisation on LANTERN AGILE/CisTrans | https://github.com/parsasohrab1/barekat-gen-therapy |
| N---Barekat---IPIND---Intelligent-Platform-for-Integrated-Nanocarrier-Design | paper/applicability-domain | acbeb14 Add partial patent/literature prior-art search notes | https://github.com/parsasohrab1/N---Barekat---IPIND---Intelligent-Platform-for-Integrated-Nanocarrier-Design |
| nuclear | paper/open-set-accident-id | 9021e10 Paper extension: open-set accident identification with conformal reject on NPPAD | https://github.com/parsasohrab1/Digital-twin---nuc---reac |
| pgx | paper/cpic-actionable-equity | 53bd9e3 Paper extension: CPIC-based ancestry equity analysis of pharmacogene panels | https://github.com/parsasohrab1/barekat-Genomics |
| process-twin | paper/mi-soft-sensor | d1b3e34 Note adjacent patent 3869 | https://github.com/parsasohrab1/inno-Khalij-AryaSasol-MultiGrade-PE-Transition-Optimization-System- |
| qgrid | main | eda6990 QGrid-Part: QAOA vs classical baselines on IEEE 14-bus topology |  |
| qrng-audit | main | a2063a1 QRNG-Audit: calibrated health audit evaluated on real IBM QPU random bits |  |
| qshot-lab | main | b6d8a6d Add partial patent/literature prior-art search notes |  |
| stratguard | main | 432cdf2 Add Google Patents prior-art search log and update novelty assessment |  |
| stretchwatch | main | bad833b Correct HF-overlap threshold values (interpolated) |  |
| terminals | paper/inventory-forecast-intervals | b66785f Paper extension: conformal inventory forecasts on EIA weekly crude stocks | https://github.com/parsasohrab1/inno-terminals-tanks |

## Paper drafts (paper-drafts/)
- CBM-ISIE2027-abstract-and-checklist.md
- FIDPS-IAI2027-abstract-and-checklist.md
- GASTURBINE-MIMAR2027-abstract-and-checklist.md
- HQCA-IQIM2027-abstract-and-checklist.md
- HYDROGATE-Hydrology-abstract-and-checklist.md
- ILIFT-Petroleum-abstract-and-checklist.md
- IPIND-ICMHI2027-abstract-and-checklist.md
- LNP-AiMH2027-abstract-and-checklist.md
- NEW-PRODUCTS-names-descriptions-and-README.md
- NUCLEAR-Frontiers-abstract-and-checklist.md
- PGX-JImaging-abstract-and-checklist.md
- PROCESSTWIN-PetroleumScience-abstract-and-checklist.md
- QGRID-IQICSA2027-abstract-and-checklist.md
- QRNGAUDIT-QUANTICS2027-abstract-and-checklist.md
- QSHOT-QIP2027-abstract-and-checklist.md
- STRATGUARD-EnergyGeoscience-abstract-and-checklist.md
- STRETCHWATCH-ICQE2027-abstract-and-checklist.md
- TERMINALS-JPSE-abstract-and-checklist.md

Status/evidence of every product (TRL, real-data source, validation): dashboard tab Articles > Evidence.

## Editorial and TRL reconciliation — 17 December 2026

- `articles-stratguard-facies` main contains the FORCE 2020 class-conditional calibration, per-well/per-class audit metrics, CI and revised evidence. Current readiness is TRL 4, not TRL 5; see `stratguard-facies-energy-geoscience/TECHNICAL-STATUS-2026-12-17.md`.
- The current StratGuard active editorial record is CAGEO-D-26-02428 (desk-rejected for missing a detailed Code Availability section and incomplete code/format checklist). ENGEOS-D-26-00436 is marked superseded; do not create a parallel submission.
- `articles-hydrogate-streamflow` main contains real USGS data (7 gauges, 38,353 daily station-observations, 2010–2024), reproducible manifest and model comparison. Log1p global improves median RMSE; hydrograph-state gating has no consistent aggregate benefit. Current readiness remains TRL 4.
- Two HydroGate public-data protocols are documented separately: the original five-gauge 2000–2014 / 2015–2024 evaluation and the new seven-gauge 2010–2024 evaluation. Do not pool their metrics.
- `audits/2026-12-17-article-editorial-review.md` contains 49 verified Gmail editorial decision/transfer records from 29 Nov to 17 Dec 2026. This is an incremental verified set, not a complete historical review of every Gmail thread.
- `scripts/migrate-articles-manuscripts-snapshot.ps1` provides a guarded source-archive migration path, but it refuses to run until the destination is private and checksum validation is enabled. No manuscript archive content was copied and no repository was deleted.
- Both `articles-products-dev` and `articles-manuscripts` currently show Public visibility in GitHub; the source README says unpublished manuscripts must not be copied to a public destination. i-Petro's `articles/` Git submodule still points to `articles-manuscripts`.
- External Google Sheet `1zHST0gALGMD8_cvnoCGHRGhCAn6j_feE` is recorded in i-Petro config, but the live sheet was not edited because Google Drive/Sheets connector access remains disabled by administrator. Import-ready CSV is under `i-petro/exports/articles/gmail_decision_audit_2026-12-17.csv`.

## Visibility and data handling

This repository currently reports Public visibility. Before archiving unpublished manuscripts or exposing reviewer/editorial correspondence, confirm the repository's intended audience and access policy. The 49-record report in `audits/` contains editorial decision summaries but no full email bodies.
- iEOR (Ai-ithub/iEOR) was inspected read-only. Source oil2.csv is missing from the repository; the committed CSVs are already transformed and new_dfs.csv has an empty date column in all 6,015 rows. Notebook metrics contain preprocessing leakage and no validated field-performance basis. Current readiness is provisionally TRL 2–3; see audits/IEOR-DATA-PROVENANCE-AND-TRL-2026-12-17.md. Direct write to Ai-ithub/iEOR returned 403; no code was changed there.
- EORScreen manuscript lineage is now corrected: GEOEN47559 was declined on 24 Nov due to post-rebranding scope change; same-title follow-up EGYR-D-26-05440 was received by Energy Reports on 7 Dec and returned on 16 Dec for author corrections, not rejected. Complete corrections in the active EGYR record only.


### 2026-12-28 editorial reconciliation and verified remediation

- [Editorial action register](audits/editorial-audit-2026-12-28.md) and [machine-readable audit](audits/editorial-audit-2026-12-28.json).
- [iEMS steel benchmark](https://github.com/parsasohrab1/khalij-Intelligent-Energy-Carbon-and-Sustainability-Management-System/commit/c7eaddc950cb559561b63bf89440f31704de5056) — real-data trained model and temporal test, no false TRL5 claim.
- [ControlTune measured dryer benchmark](https://github.com/parsasohrab1/articles-ControlTune/commit/c1403f692d54d80a21d128b621d376d89e43be9f) — independent chronological holdout; see remediation gate before creating a submission pack.
