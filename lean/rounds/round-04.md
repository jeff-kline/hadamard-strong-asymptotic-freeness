# Round 4: combined Proposition 4 corollary

Added `fourier_eq_one_count_aux` and `fourier_eq_one_prob_aux` to `Prop4.lean`, the final name
`fourier_counterexample_probability_eq_one` to `Theorems.lean`, and one `#print axioms` line to the
audit file. No existing statement changed; strict mode kept.

Route: the set of permutations with `0 ∈ σ({k : k < n/4})` has at least `(n/4) (n-1)!` elements
(`perm_hits_zero_count`); it injects into the set where the norm equals one by
`fourier_norm_eq_one_aux`, which needs `B` Hermitian and idempotent. Dividing by `n!` gives
`⌊n/4⌋/n`.

| Run id | Commit | Duration | Outcome |
|---|---|---|---|
| 50239073884 | combined corollary | 4m24s | success, strict, standard axioms only |

Round 4 CI: about 4.4 minutes (plus the run triggered by this log commit).
