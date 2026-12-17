# StratGuard — revised abstract and resubmission checklist (17 December 2026)

**Working title:** Well-Disjoint Conformal Facies Interpretation: Coverage Heterogeneity, Sequence Constraints and Geologist Referral on FORCE 2020

**Active editorial record:** CAGEO-D-26-02428 (Computers and Geosciences). The prior Energy Geoscience track ENGEOS-D-26-00436 is superseded; do not run parallel submissions.

## Evidence-aligned abstract draft

Machine-learning facies interpretation is commonly summarized by aggregate accuracy, which can conceal differences between wells and lithology classes. We evaluate a workflow combining Random Forest classification, split-conformal prediction sets, stratigraphic-grammar-constrained decoding and referral to a geologist on a curated subset of the FORCE 2020 well-log dataset. In a seeded well-disjoint experiment, 20 repository LAS files were available, 10 were selected, and 7 passed quality filters, yielding 72,285 labelled depth points. Three wells were used for training, two for calibration and two for held-out testing. Empirical set coverage was 88.6% against a 90% target, with coverage ranging down to 80.8% on a held-out well. Class-wise coverage was 84.7% for Sand, 98.9% for ShalySand, 97.5% for Shale and 67.0% for Dolomite; Limestone had no held-out test support. Grammar-constrained decoding removed 464 forbidden transitions but reduced accuracy from 70.8% to 68.0%. The cost-aware referral rule directed 76.2% of test depths for human review. These results show that aggregate uncertainty metrics can obscure important well- and class-level failures, but they do not yet establish operational readiness. The current evidence is limited to one seeded split with two held-out wells and requires repeated leave-one-well-out evaluation and geologist review.

## Submission checklist

- [ ] Add a detailed Computer Code Availability section with repository URL, exact version/tag, licence, installation and reproduction instructions.
- [ ] Ensure the repository README and release permit an independent reviewer to run the analysis.
- [ ] Complete journal requirements: highlights, cover letter, authorship statement, manuscript length, single-column layout, line numbering, reference format, embedded tables/figures.
- [ ] Update all tables and figures to the latest FORCE run; remove superseded figures or claims.
- [ ] Add repeated seeds and leave-one-well-out validation, including worst-well/class-wise uncertainty metrics.
- [ ] Resolve the Dolomite/Sand under-coverage, missing Limestone test support, decoder accuracy loss and high referral rate.
- [ ] Do not claim TRL 5. Retain TRL 4 until an appropriate geologist-in-the-loop relevant-environment pilot is documented.
- [ ] Check the current journal template, aims/scope and any transfer options before owner submits.

**Status:** Abstract/checklist revised in Markdown only. The binary DOCX manuscript has not yet been rewritten with the new results; that requires reauthoring and regenerating the DOCX from the validated analysis.