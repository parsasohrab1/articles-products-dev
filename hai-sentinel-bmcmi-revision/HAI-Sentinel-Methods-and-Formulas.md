# HAI Sentinel — Methods and Formulas (as actually implemented)

All formulas below correspond line-by-line to `src/inno_medical_hai/core.py` (v0.5). Symbols: stratum = (ward w, organism o); window length w ∈ {5, 7, 14}; evaluation day t.

## 1. Data representation

Daily isolate counts `c_{t}` per ward–organism stratum. Isolate records carry ward, organism, collection date, S/I/R result per antibiotic, and an optional patient pseudonymous ID.

## 2. Baseline (expected count)

For a window of length w ending on day t, the baseline rate is estimated from the B = 90 days immediately preceding the window, so the tested window cannot contaminate its own expected count:

- λ̂ = (1/B) Σ_{i=t−w+1−B}^{t−w} c_i, requiring at least 30 usable baseline days;
- μ = max(λ̂ · w, 0.05 · w)  (floor prevents zero-expected windows).

## 3. Poisson likelihood ratio (Kulldorff-style)

H0: window count ~ Poisson(μ) (no elevation). H1: expected count equals the observed count k (MLE under H1).

LLR(k, μ) = k · ln(k/μ) − (k − μ)  if k > μ, else 0.

p-value = P(X ≥ k | X ~ Poisson(μ)) computed by the analytic Poisson survival function (`poisson_sf`), not Monte Carlo.

## 4. Candidate alerts

A candidate alert is raised for (stratum, t, w) if LLR > 0 **and** p < p_thr (default 10⁻⁴). The alert score is the LLR — explicitly **not** a probability of infection or outbreak.

## 5. Alert fusion across windows

Within a stratum, candidates whose intervals overlap (tolerance gap = 3 days) are collapsed into one fused alert:
- score = max LLR over contributing candidates;
- p = min p-value;
- `windows` = sorted list of contributing window lengths; `n_windows` = concordance count (1–3).

Non-overlapping candidates remain separate alerts.

## 6. Multiple testing

Each evaluation day tests 24 strata × 3 windows = 72 hypotheses; per year ≈ 26,000. An optional **global Benjamini–Hochberg FDR** (q = 0.01) is applied across all fused alerts of all strata: sort p ascending, keep alert i if its BH-adjusted q = min over ranks ≥ i of (p·m/r) < q. Empirically non-binding at the default threshold (see Validation Report §8).

## 7. Baseline detectors (comparison only)

- **Fixed count threshold:** alert while 7-day rolling count ≥ θ (θ calibrated to match the proposed method's alert volume on seed 0, then frozen).
- **Moving-average control limit:** alert when c_t > mean(prior 30 days) + z·√(mean + 1), z calibrated likewise.
- **Single-window scan:** the §3–§5 pipeline restricted to w = 7.
- **Multi-window without fusion:** every (t, w) candidate is an alert (no collapsing).

## 8. Antibiogram (CLSI M39-style)

1. **First isolate per patient per analysis period:** if patient IDs are supplied, keep the earliest isolate per (patient, organism) inside the reporting period (`first_isolate_filter`). If IDs are absent the rule is **not** applied and `dedup_applied = False` is reported; no dedup claim may be made in that case.
2. **Cell definition:** ward × organism × antibiotic; denominator n = isolates with a recorded result for that antibiotic (missing results excluded from that cell only).
3. **Reported quantity:** susceptible proportion p̂ = n_S / n (S = susceptible; I and R count as non-susceptible for the MDR flag but are excluded from the numerator).
4. **Wilson score 95% CI** (z = 1.96):

  center c = (p̂ + z²/2n) / (1 + z²/n);
  half-width h = z·√( p̂(1−p̂)/n + z²/4n² ) / (1 + z²/n);
  CI = (c − h, c + h), bounded to [0, 1].

5. **Normal-approximation comparison CI:** p̂ ± z·√(p̂(1−p̂)/n) (kept only to demonstrate its small-sample failure).
6. **Small cells:** n < 10 → `reportable = False`; the report suppresses or annotates them rather than quoting unstable percentages.
7. **MDR flag (Magiorakos-style):** non-susceptible (I or R) to ≥ 1 agent in ≥ 3 antibiotic classes; with only 3 classes tested this equals non-susceptibility to all 3. **XDR/PDR are not assessable** with a 3-class panel and are never claimed.

## 9. Evaluation metrics

- Alert matches a ground-truth cluster if same stratum and intervals overlap with ±5-day tolerance.
- **Recall** = detected distinct clusters / injected clusters; **precision** = distinct detected clusters / all alerts (redundant alerts for an already-detected cluster count against precision — the quantity fusion suppresses); F1 from these.
- **Redundant alerts per year** = unmatched or duplicate alerts × 365 / series length.
- **Detection delay** = max(0, first matching alert start − cluster start).
- Per-seed rows plus mean ± SD over 10 seeds; fixed seeds for full reproducibility.

## 10. Interval coverage simulation

For n ∈ {5, 10, 20, 50, 100} × p ∈ {0.05, …, 0.95}, 3000 binomial trials each (seed 20260101): empirical coverage of Wilson vs. normal intervals, plus the frequency with which the normal interval leaves [0, 1].
