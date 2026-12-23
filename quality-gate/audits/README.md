# MIG audit records

This directory stores one JSON audit record per manuscript **only after the source version and SHA-256 have been captured**. Do not copy manuscript text, reviewer correspondence, patient-level data, credentials, or confidential source datasets into audit JSON.

- Start from `../audit-record.template.json`.
- Preserve the original DOCX/PDF unchanged; write proposed edits to a separate revision copy.
- Use the exact manuscript ID and editorial status from i-Petro.
- A presence/keyword scan is only a candidate flag. It is not proof of scientific adequacy.
- Every PASS check needs an evidence reference. `PASS_WITH_NOTES` requires named human sign-off.
- Never mark an unrun check as PASS, and never infer real-world validation from simulation or synthetic data.
- The authoritative editorial state remains in i-Petro; these records do not update a journal portal.

Validate all records with:

```bash
python scripts/validate_mig_audits.py
python -m unittest discover -s tests -v
```

The archive is currently configured as a public GitHub repository. Do not add unpublished manuscript contents, private editor emails, author personal data, or sensitive raw data here. Restrict repository visibility before storing any confidential review artifact.
