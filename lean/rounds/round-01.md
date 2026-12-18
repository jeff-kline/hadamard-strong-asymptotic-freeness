# Round 1: statements with `sorry` bodies

All declarations are in `lean/StrongFreeness/Statements.lean`, namespace `StrongFreeness`. Headline
restatements are in `Theorems.lean`. Proof files (`Network`, `Chain`, `Saving`, `SignedPerm`,
`Fourier`) are empty stubs. `ALLOW_SORRY` is present.

## Pinned declarations

| Brief item | Declaration |
|---|---|
| A1 | `kronecker_opNorm_le` |
| A2 | `frobNorm_mul_mul_le`, `frobNorm_transpose`, `frobNorm_mul_transpose_mul_le`; final name `merge_step` |
| A3 | `bilinear_le` |
| B1 | `unitary_row_sum`, `unitary_col_sum` |
| B2 | `kernel_row_sum_le`, `kernel_col_sum_le`, `kernel_entry_le`, `kernel_unitary_pair` |
| B3 | `chain_product_row`, `chain_product_col`; final name `chain_product` |
| C1 | `unitary_bilinear_le` |
| C2 | `unitary_bilinear_le_card` (final `sqrt_saving`), `naive_bilinear_le` (optional comparison) |
| D1 | `transport_count_eq`, `transport_count_ne` |
| D2 | `transport_avg_eq`, `transport_avg_ne` |
| D3 | `sign_avg_of_even`, `sign_avg_of_not_even` |
| D4 | `perm_factorization`; final name `signed_perm_factorization` |
| E1 | `dft_mulVec_ones`, `dft_unitary` |
| E2 | `fixed_vector_norm_ge_one`, `fixed_vector_norm_eq_one` |
| E3 | `fourier_assembly`; final name `fourier_counterexample` |
| E4 | `perm_hits_zero_count`, `perm_hits_zero_prob`, `three_quarters_identity` (final `three_quarters`) |
| E5 | `fourier_assembly_nonvacuous` |

## Choices and added hypotheses

- Norms are defined in `Basic.lean` (`opNorm`, `frobNorm`, `vecNorm`) so the L2 operator norm and the
  Frobenius norm do not need conflicting scoped instances. `opNorm` is Mathlib's
  `Matrix.instL2OpNormedAddCommGroup` norm; it needs `DecidableEq` on the column type.
- B3: added `0 < k`. For `k = 0` the empty product is `1`, whose entries exceed `c < 1`.
- E1: `[NeZero n]` (the label `0 : Fin n` must exist).
- E3: `4 ≤ n` (as in the brief); `hσ` is `∃ k, k < n/4 ∧ σ k = 0`, which is `0 ∈ σ({0,…,m-1})`.
  The permutation matrix is `permW σ = (σ⁻¹).permMatrix ℂ`, so `permW σ e_k = e_(σ k)`.
  Mathlib's `permMatrix σ` sends `e_k` to `e_(σ⁻¹ k)`.
- E4 count and probability: `[NeZero n]`.
- D1, D2, D3 are each split into an equal-kernel (resp. even) case and the complementary case, to
  avoid decidability instances on `Setoid` equality. D4 uses classical decidability for the filter.
- D3 uses `Bool` signs through `sgn : Bool → ℝ`, with sign average over `S → Fin n → Bool`.
- E5 is stated as an existence claim for the hypotheses of E3 at `n = 4` (with `B` a Hermitian
  idempotent).
- No other hypotheses were added. Degenerate cases checked: empty index types (B1, C1, C2, D3 hold
  vacuously or as `0 = 0`), `n = 0` in D (then `E` is empty; both sides are `1`).

## CI runs

| Run id | Commit | Duration | Outcome |
|---|---|---|---|
| 50227483646 | 8980e0f (statements) | 4m18s | failure: `DecidableEq` missing in `opNorm` |
| 50228129924 | 7b6dd62 | 4m08s | failure: `ᵀ`/`ᴴ` notation needs `open scoped Matrix` |
| 50228798913 | be5b02a | 4m00s | success (sorry warnings only) |

Total CI so far: about 12.5 minutes (plus the run triggered by the commit that adds this file).
