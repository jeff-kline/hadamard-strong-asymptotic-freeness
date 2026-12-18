# Round 3: Proposition 4 corollaries

New file `lean/StrongFreeness/Prop4.lean` (imports `Statements`); `Theorems.lean` imports it.
The only change to an earlier file is in `Fourier.lean`: the proof of `fourier_assembly_aux` is split
into `fourier_fixed_aux` (the fixed-vector facts) plus a one-line application. No pinned statement
changed.

## Declarations

| Item | Helper (`Prop4.lean`) | Final name (`Theorems.lean`) |
|---|---|---|
| Norm equals one when `B` is also an orthogonal projection | `fourier_norm_eq_one_aux` | `fourier_counterexample_norm_eq_one` |
| Event count `(n/4) (n-1)! ≤ #{σ : 1 ≤ ‖Π Q Π‖}` | `fourier_event_count_aux` | `fourier_counterexample_probability` |
| Real-division form `(n/4)/n ≤ #{…}/n!` | `fourier_event_prob_aux` | `fourier_counterexample_probability_real` |

Supporting lemmas: `permW_conjTranspose`, `permW_transpose_mul`, `herm_idem_conj`,
`quarterProj_herm_idem`, `dft_conjTranspose_mul`.

Routes: `Π = W A Wᴴ` and `Q = (F W) B (F W)ᴴ` are Hermitian idempotents because `Wᴴ W = 1` and
`(F W)ᴴ (F W) = 1`; the exact norm then follows from `fixed_vector_norm_eq_one`. For the count,
`S = {k : k < n/4}` has `n/4` elements (image of `Fin (n/4)` under `Fin.castLE`), the subtype for
`0 ∈ σ(S)` injects into the norm-event subtype by `fourier_assembly`, and `perm_hits_zero_count`
gives its size.

## CI runs (round 3)

| Run id | Commit | Duration | Outcome |
|---|---|---|---|
| 50235739865 | Prop4 first version | 4m29s | failure: syntax and goal errors in `Prop4` |
| 50236360314 | syntax fixes | 5m10s | failure: rewrite targets in `Prop4` |
| 50237129564 | rewrite fix | 5m34s | success (strict: no placeholders, standard axioms only) |

Round 3 CI: about 15.2 minutes.
