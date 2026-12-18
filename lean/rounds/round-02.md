# Round 2: proofs of all pinned statements

Every pinned declaration of round 1 is now proved. `ALLOW_SORRY` is removed, so the CI placeholder
and axiom check is strict.

## Layout

- Helper proofs sit in `Network.lean` (A), `Chain.lean` (B), `Saving.lean` (C), `SignedPerm.lean` (D)
  and `Fourier.lean` (E), under names ending in `_aux`.
- Import graph: `Chain` and `SignedPerm` import `Basic` only; `Network` imports `Basic`; `Saving`
  imports `Network`; `Fourier` imports `Network` and `SignedPerm` (it uses the D1 transport count for
  the E4 count). `Statements` imports all helper files; `Theorems` imports `Statements`.
- In `Statements.lean` and `Theorems.lean` only proof bodies, import lines and the module-doc
  heading changed. `Basic.lean` is unchanged.

## Proved declarations

All 40 audited declarations: A1 `kronecker_opNorm_le`; A2 `frobNorm_mul_mul_le`,
`frobNorm_transpose`, `frobNorm_mul_transpose_mul_le`; A3 `bilinear_le`; B1 `unitary_row_sum`,
`unitary_col_sum`; B2 `kernel_row_sum_le`, `kernel_col_sum_le`, `kernel_entry_le`,
`kernel_unitary_pair`; B3 `chain_product_row`, `chain_product_col`; C1 `unitary_bilinear_le`; C2
`unitary_bilinear_le_card`, `naive_bilinear_le`; D1 `transport_count_eq`, `transport_count_ne`; D2
`transport_avg_eq`, `transport_avg_ne`; D3 `sign_avg_of_even`, `sign_avg_of_not_even`; D4
`perm_factorization`; E1 `dft_mulVec_ones`, `dft_unitary`; E2 `fixed_vector_norm_ge_one`,
`fixed_vector_norm_eq_one`; E3 `fourier_assembly`; E4 `perm_hits_zero_count`,
`perm_hits_zero_prob`, `three_quarters_identity`; E5 `fourier_assembly_nonvacuous`; and the final
names `merge_step`, `chain_product`, `sqrt_saving`, `signed_perm_factorization`,
`fourier_counterexample`, `three_quarters`.

## Main routes

- Operator norm: `opNorm` equals the scoped L2 operator norm by `rfl`. `vecNorm_mulVec_le` and
  `opNorm_le_of` transfer between it and Euclidean vectors.
- A1 by an explicit two-step vector estimate; A2 through column-wise `‖XY‖_F ≤ ‖X‖_op ‖Y‖_F`, the
  conjugate-transpose trick, and `‖X‖_op ≤ ‖X‖_F`; A3 and C1 by Cauchy-Schwarz with `‖U‖_op ≤ 1`
  from `‖UᴴU‖ = ‖U‖²`.
- D1 through `Equiv.extendSubtype` and `Equiv.Perm.subtypeEquivSubtypePerm`; D3 by regrouping the
  product by (label, sign coordinate) and factorizing the sum over `Bool` signs; D4 by fibres of
  `σ ↦ σ ∘ x`.
- E1 by the geometric sum at `ω^j`; E2 equality case from `‖Pᴴ P‖ = ‖P‖²`.

## CI runs (round 2)

| Run id | Commit | Duration | Outcome |
|---|---|---|---|
| 50232562784 | helper files, Statements still stubbed | 3m37s | failure: three errors in `SignedPerm` |
| 50233325351 | Statements wired, `SignedPerm` fixed | 3m24s | failure: `permW_mulVec` statement parse |
| 50234071230 | `permW_mulVec` fixed | 4m33s | success, every audited declaration lists only propext, Classical.choice, Quot.sound |

The strict run after removing `ALLOW_SORRY` is recorded in the hand-off report. Round 2 CI so far:
about 11.5 minutes.
