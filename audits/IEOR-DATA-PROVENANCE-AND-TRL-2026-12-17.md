# iEOR — technical readiness and data provenance audit

**Repository inspected:** https://github.com/Ai-ithub/iEOR  
**Inspection date:** 17 December 2026  
**Assessment:** TRL 2–3 provisional proof-of-concept ceiling; no TRL 4/5 claim supported.

## Repository evidence

- README is a draft SRS for an AI-assisted EOR system; it describes injection optimisation and automatic gas/chemical/steam control as requirements, not implemented capabilities.
- The notebook reads /content/drive/MyDrive/oil2.csv from a personal Google Colab path. That source CSV is absent from the repository.
- The notebook output shows 10,000 rows, a datetime field, gas/steam/chemical injection types, and location labels South Iran / North Iran. No source owner, field/well IDs, data dictionary, source URL, licence, measurement provenance or data-use permission is documented. It cannot be labelled verified field data on this evidence alone.
- daatasets/dfs.csv: 6,015 rows, 24 columns, with most numeric variables already standardised (roughly zero mean and unit standard deviation); physical units are lost.
- daatasets/new_dfs.csv: 6,015 rows, 20 columns, mixed transformations and an entirely empty date column (6,015/6,015 empty).
- daatasets/dataset.py explicitly generates 1,000,000 synthetic rows from random distributions and a hypothetical recovery formula. This is synthetic and separate from the missing oil2.csv.
- models/model.onnx and models/my_dnn_model.onnx exist, but no manifest records the training dataset hash, notebook version, feature order, target transform, units, validation split or model version.
- bafckend and frontend contain only placeholder information files; no service/API/UI implementation was found.
- requirements.txt contained contribution instructions, not installable package requirements.

## Historical model evidence and limitations

The DNN notebook reports MAE=0.13, MSE=0.03 and R²=0.97 after standardising the complete dataset and then splitting. It also fits QuantileTransformers before splitting. The displayed row sequence is not in chronological order, so shuffle=False does not establish a forward-time holdout. The feature set uses Injection Rate, Cumulative Oil Production and Flow Rate to predict Oil Production Rate, but prediction-time availability is undefined and potential target/cumulative leakage has not been ruled out. BinaryAccuracy, Precision and Recall were configured for a continuous regression target. The output metrics are in transformed space and cannot be translated into production-rate accuracy in physical units.

A team note separately reported R²=0.92, MAE=1.5 and MSE=2.7 without a compatible unit, split or reproducibility record. The two metric sets are not reconciled.

## Commercial and operational claims

The historical README claimed a 15% recovery increase and 20–30% operating-cost reduction. No field pilot, controlled reservoir simulation comparison or traceable calculation supporting these figures was found. Do not present them as achieved outcomes in an RFP, catalogue, patent specification or investor material.

No PLC/DCS/SCADA connection, interlock, operating limit, simulator-coupled optimisation loop or operator acceptance test is present. The product must remain advisory/read-only. Automatic injection control is outside the current evidence and requires a separate safety case.

## Required remediation

1. Obtain the original oil2.csv with provenance, data owner, usage permission, data dictionary, units, stable well/field identifiers and timestamp semantics.
2. Keep raw data immutable and version it with SHA-256, source, retrieval date and access rights.
3. Rebuild a raw-to-clean pipeline. Do not infer units or dates from standardised exports; do not impute values silently.
4. Sort by true timestamp and split by well/field and time before fitting any imputer, scaler, feature selector or quantile transform.
5. Define a true forecast decision time. Exclude cumulative and contemporaneous signals not available at that time.
6. Compare against transparent regression baselines and reservoir-engineering baselines; report MAE, RMSE, R² and bias in physical units with per-well uncertainty.
7. Version both ONNX files with source notebook commit, training data hash, feature schema, target definition, preprocessing artefacts and validation report.
8. Build an advisory shadow-mode prototype only after data integrity and model validity are established; require independent reservoir-engineer review before a field trial.

## Source-repository write restriction

An attempt to update Ai-ithub/iEOR through the currently connected GitHub integration returned HTTP 403 (Resource not accessible by integration), including branch creation. No source files in Ai-ithub/iEOR were changed. The audit and recommended changes are documented here; direct source-repository write access remains a blocker.
