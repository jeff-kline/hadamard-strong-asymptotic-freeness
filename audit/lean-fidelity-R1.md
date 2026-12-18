# Lean statement-fidelity audit, round 1 (statements)

Copied unchanged below the rule from the review workspace. The frozen inputs it names are `lean/StrongFreeness/Basic.lean`, `Statements.lean` and `Theorems.lean` at commit 573cfc8 of branch `lean`; "this folder" and `mathlib-src/` refer to that workspace, not to this repository. Later rounds left every audited statement unchanged (see `lean/rounds/round-02-03-review.md` and `round-04-review.md`). The audit refers to equation (2) of Section 4.1 of the paper as "(4.1)". Findings 1 and 2 of Section 3 were closed in rounds 3 and 4; see [`lean-fidelity-R2.md`](lean-fidelity-R2.md).

---

# Statement fidelity audit: Lean Tier A vs paper

Auditor: cold, read-only. Date: 2026-12-17.
Inputs: `Basic-573cfc8.lean`, `Statements-573cfc8.lean`, `Theorems-573cfc8.lean` (frozen copies, this folder);
paper `paper/main.tex` at commit d172d6b (working copy identical to `git show d172d6b:paper/main.tex`);
Mathlib source v4.36.0 in `mathlib-src/mathlib4-4.36.0`.
Judgement was formed from the Lean text and the paper before reading `BRIEF.md`; the brief was read afterwards only to confirm every brief item (A1–E5) has a pinned declaration. It does.

Classification convention. EQUAL: the Lean statement is the paper's claim, or its standard quantitative form (for example "norm at most one" written as "at most the product of the norms"), or an implicit proof step stated exactly. STRONGER/WEAKER: Lean strictly implies / is strictly implied by the paper's claim in a substantive way. DIFFERENT: incomparable.

## 1. Definitions (Basic)

| Definition | Meaning in Lean | Paper meaning | Edge cases | Verdict |
|---|---|---|---|---|
| `opNorm` | `‖A‖` under `letI` of `Matrix.instL2OpNormedAddCommGroup`; by `Matrix.l2_opNorm_def` this is the norm of `toEuclideanLin A` as a continuous linear map between `EuclideanSpace`s. Local instances are tried before global ones, and Mathlib has no global norm instance on `Matrix`, so the L2 operator norm is the one used. | operator norm `‖·‖` (Preliminaries, "Matrices") | Empty `m` or `n`: 0. Requires `[DecidableEq n]` only, as Mathlib's instance does. | OK |
| `frobNorm` | `sqrt (∑ i, ∑ j, ‖A i j‖^2)` | Hilbert norm `‖c‖₂` of a flattened array (Preliminaries) | Empty index: 0 | OK |
| `vecNorm` | `sqrt (∑ i, ‖v i‖^2)` | `‖c‖₂` | Empty: 0 | OK |
| `omega` | `exp (2πi / n)` with `n` cast to ℂ | `ω = e^{2πi/n}` (Sec. 9) | `n = 0`: Lean division by zero gives `ω = 1`; harmless because `dft 0` is the empty matrix and every use has `n ≥ 1` or `n ≥ 4`. | OK |
| `dft` | `F j k = (√n)⁻¹ ω^(j k)`, 0-based `Fin n` | `(U_n)_{jk} = n^{-1/2} ω^{(j-1)(k-1)}`, 1-based (Sec. 9) | Index shift `j ↦ j-1` is exact. | OK |
| `onesVec` | constant `(√n)⁻¹` | `𝟏 = n^{-1/2}(1,…,1)` (Sec. 9) | `n = 0`: empty vector | OK |
| `quarterProj` | `diagonal (i < n/4 ? 1 : 0)`, ℕ division = floor | `A_n`, projection onto first `⌊n/4⌋` coordinates (Prop. 4) | `n < 4`: zero matrix; only used with `n ≥ 4`. 0-based `{0,…,m-1}` = 1-based `{1,…,m}`. | OK |
| `permW` | `(σ⁻¹).permMatrix ℂ` | `P_σ e_k = e_{σ(k)}` (Sec. 9) | See check below. | OK |
| `sgn` | `true ↦ 1`, `false ↦ -1` | fair sign; uniform `Bool` = fair `±1` | — | OK |
| `numValues` | `card (image x)` | `v`, the number of blocks of `π = ker x` (Sec. 4.1) | `E` empty: 0, so `(n)_0 = 1`. Always `≤ n`, so `n.descFactorial (numValues x) ≥ 1`; no division by zero. | OK |

`permW` convention, verified from Mathlib source. `Equiv.Perm.permMatrix R σ` is the abbrev `σ.toPEquiv.toMatrix` (`Mathlib/LinearAlgebra/Matrix/Permutation.lean:36`), and `PEquiv.toMatrix f i j = if j ∈ f i then 1 else 0` (`Mathlib/Data/Matrix/PEquiv.lean:54`). So `σ.permMatrix i j = 1 ↔ j = σ i`, hence `σ.permMatrix *ᵥ e_k = e_{σ⁻¹ k}` (consistent with Mathlib's `permMatrix_mulVec : σ.permMatrix R *ᵥ v = v ∘ σ`). Therefore `permW σ i k = (σ⁻¹).permMatrix i k = 1 ↔ k = σ⁻¹ i ↔ i = σ k`, so `permW σ *ᵥ e_k = e_{σ k}`, as claimed and as in the paper. Entries are real 0/1, so `(permW σ)ᵀ = (permW σ)ᴴ = W*`, matching the paper's `W_n^*`.

Other Mathlib names checked: `Matrix.unitaryGroup n α` is `unitary (Matrix n n α)` (both `star U * U = 1` and `U * star U = 1`); `Setoid.ker f` is the relation `f a = f b`, so `Setoid.ker x = Setoid.ker y` says the two labelings induce the same partition; `Nat.descFactorial n k = n(n-1)…(n-k+1)` by the recursion `(n-k) * descFactorial n k`, equal to `(n)_k`; `List.ofFn M` is `[M 0, …, M (k-1)]`, so `.prod` is the ordered product `M 0 * ⋯ * M (k-1)`.

**DEFINITIONS: OK.**

## 2. Statements

All 38 pinned declarations (32 in Statements, 6 in Theorems). "Vacuous?" asks whether any hypothesis is unsatisfiable or makes the statement trivially true; an informal satisfying instance is given where relevant.

### A. Tensor-network merge (Lemma 2.1, Preliminaries, `lem:network`, main.tex l.149–155)

| Lean name | Paper text | Rel. | True? | Vacuous? |
|---|---|---|---|---|
| `kronecker_opNorm_le` | Proof of Lemma 2.1: "this tensor product is a contraction" (tensor product of pairing maps of norm ≤ 1) | EQUAL (quantitative form; binary, iterate for several legs) | TRUE (in fact equality) | no hypotheses |
| `frobNorm_mul_mul_le` | Proof of Lemma 2.1: "the contracted array is then a matrix product with the tensor product of the pairing maps between the two matrices … Hilbert norm of the merged array is at most `‖c‖₂‖c'‖₂`" | EQUAL (with `‖P‖_op` explicit; paper's form when `‖P‖ ≤ 1`) | TRUE (`‖APB‖_F ≤ ‖A‖_F‖PB‖_op ≤ ‖A‖_F‖P‖_op‖B‖_op ≤ ‖A‖_F‖P‖_op‖B‖_F`) | no hypotheses |
| `frobNorm_transpose` | implicit (flattening either way; "for bilinear pairings … as well") | EQUAL (step) | TRUE | — |
| `frobNorm_mul_transpose_mul_le` | as above, transposed pairing | EQUAL (step) | TRUE (`‖Pᵀ‖_op = ‖P‖_op`) | — |
| `bilinear_le` | Lemma 2.1 with two arrays, one bilinear pairing: `|Λ| ≤ ‖c‖₂‖c'‖₂` | EQUAL (two-array case; sesquilinear case follows by replacing `c` with `conj c`, same norm) | TRUE | — |

### B. Chain kernels (Sec. 3, proof of Lemma 3.1, paragraph "Bound", l.192)

| Lean name | Paper text | Rel. | True? | Vacuous? |
|---|---|---|---|---|
| `unitary_row_sum` | implicit: rows of a unitary have unit norm | EQUAL (step) | TRUE | `U = 1` |
| `unitary_col_sum` | same, columns | EQUAL (step) | TRUE | `U = 1` |
| `kernel_row_sum_le` | "By the Cauchy–Schwarz inequality this matrix has row and column sums at most one" | EQUAL | TRUE (Cauchy–Schwarz) | `X = Y = 0` |
| `kernel_col_sum_le` | same, columns | EQUAL | TRUE | `X = Y = 0` |
| `kernel_entry_le` | "its entries are at most `K²/n`" (with `κ = K/√n`) | EQUAL | TRUE (if `n` is nonempty the hypothesis forces `κ ≥ 0`; if empty there are no `a b`) | none |
| `kernel_unitary_pair` | "… even if the two orientations of the transitions differ" | EQUAL. The set `{U, Uᵀ, Uᴴ, Ū}` is closed under the substitutions arising from `Θ, Θ' ∈ {U, U*}` traversed in either direction. | TRUE (row `a` of `U` against row or column `a` of `U`, Cauchy–Schwarz) | `U = 1` |
| `chain_product_row` | "Hence summing the interior labels of any chain with fixed endpoints costs at most `K²/n`" (with row sums ≤ 1 preserved) | EQUAL (with `c = K²/n`; `k ≥ 1` double edges). The added `0 < k` is necessary: `k = 0` gives the identity, whose diagonal exceeds `c < 1`. | TRUE (`(M₁M₂)_{ab} ≤ c ∑_x (M₁)_{ax} ≤ c`; row sums by Fubini) | `M = 0, c = 0` |
| `chain_product_col` | same, columns | EQUAL | TRUE (`(M₁M₂)_{ab} ≤ c ∑_x (M₂)_{xb}`) | `M = 0, c = 0` |

### C. Square-root saving (Sec. 3, "Bound"; also used in Lemma 4.2)

| Lean name | Paper text | Rel. | True? | Vacuous? |
|---|---|---|---|---|
| `unitary_bilinear_le` | "Since the transition on the matched edge has operator norm one" | EQUAL (step) | TRUE | `U = 1` |
| `unitary_bilinear_le_card` | "the sum over the two labels is at most `n(K/√n)^γ`" | EQUAL as the abstract inequality with `αβ = (K/√n)^γ`. The reduction to separated vectors `f, g` ("the six other incidences at a matched pair give separate vectors") is not formalized. | TRUE (`≤ ‖f‖‖g‖ ≤ √n α √n β`; empty `n` gives `0 ≤ 0`) | `U = 1` |
| `naive_bilinear_le` | "in place of the naive `n²(K/√n)^{γ+1}`" | EQUAL (comparison) | TRUE (termwise; hypotheses force `α, β, κ ≥ 0` when `n` is nonempty) | none |

### D. Signed-permutation factorization (Sec. 4.1 "Exact expansion", eq. (4.1), l.211–217)

| Lean name | Paper text | Rel. | True? | Vacuous? |
|---|---|---|---|---|
| `transport_count_eq` | implicit in "`1/(n)_v` is the probability that the uniform permutation carries the first injection to the second" | EQUAL (step) | TRUE: `σ` is forced on `image x` (well defined and injective since kernels agree), free bijection on the `n − v` remaining points | `x = y` |
| `transport_count_ne` | "This partition is the same before and after the permutation" | EQUAL (contrapositive form: `ker (σ ∘ x) = ker x`) | TRUE | need two labelings with different kernels; exist for `n ≥ 2`, `|E| ≥ 2` |
| `transport_avg_eq` | "`1/(n)_v` is the probability …" | EQUAL | TRUE (`(n−v)!/n! = 1/(n)_v` since `v ≤ n`) | `x = y` |
| `transport_avg_ne` | same, zero case | EQUAL | TRUE | as above |
| `sign_avg_of_even` | "By the signs of `W`, every vertex must contain an even number of endpoints. By the signs of the `D_k`, the sum in `F_2^b` of the characters … must be zero." (survival case) | EQUAL as a generic lemma: take `S = {s_W, 1, …, b}`, `s_W ∈ T e` for all endpoints, `k ∈ T(i,−) ⇔ a_i = k`, `k ∈ T(i,+) ⇔ b_i = k`; then "∀ ℓ s, even count" is exactly both tests on `π = ker x`. The instantiation to the paper's endpoints is not stated in Lean. | TRUE (product factorizes over `(s, ℓ)`; `E[sgn^N] = 1` for even `N`) | `E` empty |
| `sign_avg_of_not_even` | the same tests (vanishing case) | EQUAL (generic) | TRUE (an odd exponent gives a factor `E[sgn] = 0`) | `E = S = Unit`, `T = univ`, `n ≥ 1` |
| `perm_factorization` | eq. (4.1): contribution `(1/(n)_v)(∑_{x:π↪[n]} …)(∑_{y:π↪[n]} …)` | EQUAL (equivalent regrouping): `∑_x ∑_{y: ker y = ker x}` is `∑_π ∑_{x injective on π} ∑_{y injective on π}`, with `π = ker x` and `v = numValues x`. Stated for arbitrary `F, G`, without signs; the specialization to `F = ∏ C_i[…]`, `G = ∏ Θ_i[…]` and the combination with the sign tests are not formalized. | TRUE (from D1/D2) | no hypotheses |

### E. Fourier counterexample (Prop. 4, l.112–114; proof Sec. 9, l.502–508)

| Lean name | Paper text | Rel. | True? | Vacuous? |
|---|---|---|---|---|
| `dft_mulVec_ones` | "maps `𝟏` to the first coordinate vector `e_1`" | EQUAL (0-based `e₀`) | TRUE (`n⁻¹ ∑_k ω^{jk}` = 1 at `j = 0`, else 0 since `ω^j ≠ 1` is an `n`-th root of unity) | `NeZero n` satisfiable |
| `dft_unitary` | implicit ("normalized discrete Fourier matrix", used as unitary `U_n`) | EQUAL (step) | TRUE | — |
| `fixed_vector_norm_ge_one` | "On that event `Π_nQ_nΠ_ne_1 = e_1`" (first half of "so … has norm one") | EQUAL (step) | TRUE (`‖v‖ = ‖PQPv‖ ≤ ‖PQP‖‖v‖`, `v ≠ 0`) | `P = Q = 1` |
| `fixed_vector_norm_eq_one` | "… so the compression `Π_nQ_nΠ_n` has norm one" | EQUAL (abstract) | TRUE (`‖PQP‖ ≤ ‖P‖‖Q‖‖P‖ ≤ 1` for orthogonal projections) | `P = Q = 1` |
| `fourier_assembly` | Prop. 4: "with probability at least `⌊n/4⌋/n` … the norm of the compression … equals one"; Sec. 9 first paragraph | **DIFFERENT** (incomparable). Hypotheses are more general: `B` is any matrix with `B𝟏 = 𝟏` (no projection or rank condition). Conclusion is weaker: `ΠQΠe₀ = e₀` and `‖ΠQΠ‖ ≥ 1`, not `= 1`. For the paper's projection `B`, equality needs `fixed_vector_norm_eq_one` plus "`Π` and `Q` are orthogonal projections", which no pinned statement asserts. `≥ 1` suffices for the counterexample's logic (`1 > 3/4`). Event `∃ k < n/4, σ k = 0` = paper's `1 ∈ σ({1,…,m})` (0-based). | TRUE (`Wᵀe₀ = e_{σ⁻¹0}`, a coordinate `< m`; `Fᴴe₀ = 𝟏`; `W, Wᵀ, B` fix `𝟏`; `F𝟏 = e₀`) | instance: `fourier_assembly_nonvacuous` |
| `perm_hits_zero_count` | Sec. 9: "its range contains `e_1` with probability `m/n`" (count form) | EQUAL (general `S`) | TRUE (choose the preimage of 0 in `S`, then `(n−1)!`) | none |
| `perm_hits_zero_prob` | same, probability form | EQUAL (general `S`; exact). Specialization to `S = {k : k < n/4}` with `|S| = ⌊n/4⌋`, and its identification with the event of `fourier_assembly`, are not stated. | TRUE | none |
| `three_quarters_identity` | Sec. 9: "… `α+β−2αβ+2√(αβ(1−α)(1−β))`, which equals `3/8+3/8 = 3/4` for `α = β = 1/4`" | EQUAL for the arithmetic only. The two-projection law and the free-limit norm are cited ([Ku]), not formalized. | TRUE (`3/8 + 2·(3/16) = 3/4`) | — |
| `fourier_assembly_nonvacuous` | no direct sentence; corresponds to the existence of a `B_n` as in Prop. 4 | **WEAKER** than the implicit "Prop. 4 is non-vacuous for every `n ≥ 4`": only `n = 4`, and `rank B = m` is not stated (the docstring witness `𝟏𝟏*` has rank 1 = m, but the statement is existential). Adequate as a non-vacuity witness for `fourier_assembly`. | TRUE (`B = 𝟏𝟏*`, `σ = 1`, `k = 0`) | — |

### Theorems (final names)

Each restates a pinned statement with textually identical type (checked side by side) and is proved by `exact`-application of a proof-module lemma, so its explicit type is what was audited.

| Lean name | Restates | Rel. | True? |
|---|---|---|---|
| `merge_step` | `frobNorm_mul_mul_le` | EQUAL | TRUE |
| `chain_product` | `chain_product_row` | EQUAL | TRUE |
| `sqrt_saving` | `unitary_bilinear_le_card` | EQUAL | TRUE |
| `signed_perm_factorization` | `perm_factorization` | EQUAL | TRUE |
| `fourier_counterexample` | `fourier_assembly` | **DIFFERENT** (as above: conclusion `≥ 1`, not `= 1`; general `B`). The name invites a reader to take it as the whole Proposition 4; a README must scope it as the finite fixed-vector step. | TRUE |
| `three_quarters` | `three_quarters_identity` | EQUAL (arithmetic only) | TRUE |

Tally: 35 EQUAL, 1 WEAKER (`fourier_assembly_nonvacuous`), 0 STRONGER, 2 DIFFERENT (`fourier_assembly`, `fourier_counterexample`). FALSE: none. No unsatisfiable hypotheses found.


## 3. Quantifiers ("any", "for every", "may")

Checked and consistent:
- Lemma 2.1 "every leg is paired … through a bilinear or sesquilinear form of norm at most one": A1–A3 quantify over all matrices `P`, with `‖P‖_op` explicit; this covers every pairing of norm ≤ 1. Sesquilinear pairings reduce to bilinear by conjugating one array (Frobenius norm unchanged); this one-line reduction is not stated in Lean.
- "any chain with fixed endpoints": `chain_product_row/col` quantify over every `k ≥ 1` and every endpoint pair `(a, b)`.
- "even if the two orientations of the transitions differ": `kernel_unitary_pair` covers all four orientation cases.
- Prop. 4 "`B_n` any projection of the same rank whose range contains the constant vector": `fourier_assembly` is universally quantified over a larger class (every `B` with `B𝟏 = 𝟏`; for an orthogonal projection, `B𝟏 = 𝟏` iff `𝟏 ∈ range B`). Rank is not needed for the finite part; it is used only for the free limit (trace 1/4).
- Prop. 4 "`W_n` a uniform permutation matrix without signs": `permW σ` is unsigned; uniformity is modelled by counting over `Equiv.Perm (Fin n)`, as in `perm_hits_zero_prob`.
- (4.1) factor `1/(n)_v`: `n.descFactorial (numValues x)`, nonzero because `numValues x ≤ n`; the identity holds for every `F, G` and all labelings, including `E` empty and `n = 0`.
- (4.1) sign tests: "every vertex must contain an even number of endpoints" and "the sum … of the characters at every vertex must be zero" become `∀ ℓ s, Even #{e : x e = ℓ ∧ s ∈ T e}`; for a labeling with kernel `π`, "∀ labels ℓ" is "∀ vertices of π". Both directions (survive = 1, fail = 0) are stated. "Signs are tested only on π" holds because the test depends on `x` only through `ker x`.

Findings (coverage gaps in Proposition 4; none is a false or mis-quantified Lean statement):
1. **Norm-one event.** The paper says the compression's norm "equals one" on the event. Lean gives `≥ 1` (`fourier_assembly`). Equality for the paper's projection `B` is not pinned: it would need `fixed_vector_norm_eq_one` applied with "`W A Wᵀ` and `F W B Wᵀ Fᴴ` are Hermitian idempotents", which is not stated.
2. **Probability `≥ ⌊n/4⌋/n`.** No pinned statement gives `#{σ : ‖ΠQΠ‖ ≥ 1}/n! ≥ ⌊n/4⌋/n`. The pieces are present (`fourier_assembly` for each σ in the event; `perm_hits_zero_prob` for general `S`), but `S = {k | k < n/4}`, `S.card = n/4`, and `0 ∈ S.image σ ↔ ∃ k, k < n/4 ∧ σ k = 0` are not stated, and the monotonicity step (event ⊆ norm event) is assembled only on paper.
3. **Value 3/4.** Only the arithmetic identity is formalized. That `3/4` is `‖pqp‖` for free projections of trace 1/4, and the strong convergence of `A_n, B_n` to such projections, are cited, not formalized (as the brief scopes).

## 4. Coverage: claims in the audited passages that are not formalized

Suitable for a README "Not formalized" list:

- Lemma 2.1 for general tensor networks: the induction over merges, the claim that merging never creates a self-paired leg, and the component-by-component bound `|Λ| ≤ ∏_t ‖c_t‖₂`. Only the Kronecker bound, the single merge step (with transposed variants) and the two-array scalar case are formalized.
- The sesquilinear-to-bilinear reduction in Lemma 2.1 (conjugating one array).
- Lemma 3.1 (closed-walk estimate) as a whole: parts (i) partition count `(2L)^{O(j)}`, (ii) marking `O(j)` visits, and (iii) the bound `|Ω(π)| ≤ K^{O(j)} n^{-d/2-s/64}`.
- The "Matching" paragraph: existence of an induced matching of size at least `s/32` among the single edges, marking of neighbours, and absorbing loops into endpoint vectors.
- The "Bound" paragraph's reduction steps: separating the other incidences at a matched pair into vectors on its two endpoints, the absence of coupling between selected pairs, the count of `O(j)` remaining edge occurrences, and the exponent bookkeeping `n^{|π|-r/2} = n^{-d/2}` with a `√n` saving per selected pair. Only the abstract inequalities (unit rows/columns, kernel sums and entries, chain products, the bilinear `n αβ` bound and the naive comparison) are formalized.
- The expansion of `E Tr ∏_i (D_{a_i} W C_i W* D_{b_i} Θ_i)` into partitions of the `2r` endpoints, and equation (4.1) for those specific products: Lean proves the factorization for arbitrary `F, G` and the sign test for an arbitrary carrier map `T`, but neither the instantiation to the paper's endpoints and characters nor the combination of signs and permutation in one identity.
- The rest of Section 4.1 after (4.1): replacing inputs by off-diagonal/diagonal parts, removal of injectivity by partition inversion, the Möbius coefficient bound `(2L)^{a+e}`, discarding `ρ` that merge the ends of a nonloop input edge, and the count `(2L)^{2(a+e)}` of pairs `(ρ, σ)`.
- Proposition 4: equality `‖ΠQΠ‖ = 1` for the paper's projection `B` (Lean has `≥ 1`); the probability bound `≥ ⌊n/4⌋/n` for the norm event (Lean has the exact count for a general set `S` and the fixed-vector step separately); existence of a rank-`⌊n/4⌋` projection whose range contains `𝟏` for every `n ≥ 4` (witness given only at `n = 4`); strong convergence of `A_n, B_n` to projections of trace 1/4; the two-projection law giving `‖pqp‖ = 3/4`; and the failure of norm convergence in probability.

## 5. Non-vacuity

- `fourier_assembly_nonvacuous` exhibits, at `n = 4`, a `B` and `σ` satisfying exactly the hypotheses `hB : B *ᵥ onesVec 4 = onesVec 4` and `hσ : ∃ k : Fin 4, k < 4/4 ∧ σ k = ⟨0, _⟩` of `fourier_assembly` (the remaining hypothesis `4 ≤ 4` is trivial). It additionally asserts `B` Hermitian and idempotent, so the instance is a genuine instance of the paper's setting; it does not assert `rank B = 1 = m`, which `fourier_assembly` does not need. Verdict: adequate.
- Other conditional statements: every hypothesis set is satisfiable by an evident instance (listed in the "Vacuous?" column: `U = 1`, `X = Y = 0`, `M = 0` with `c = 0`, `P = Q = 1` with any `v ≠ 0`, `x = y`, `E` empty, `E = S = Unit` with `T = univ` and `n ≥ 1`). None is unsatisfiable, and none needs a formal instance. Optional: if `fourier_assembly` is advertised as Proposition 4 for every `n ≥ 4`, a family instance (`B = 𝟏𝟏*` is rank 1, so a rank-`m` instance needs, for example, `𝟏𝟏*` plus `m − 1` orthonormal vectors orthogonal to `𝟏`) would close the "same rank" gap; not required for non-vacuity.

## 6. Recommendations (non-blocking)

- README: describe `fourier_counterexample` as "the finite fixed-vector step of Proposition 4: on the event `1 ∈ σ({1,…,⌊n/4⌋})`, `ΠQΠ e₁ = e₁` and `‖ΠQΠ‖ ≥ 1`, for every `B` fixing the constant vector", not as Proposition 4.
- Optional additions that would close findings 1–2 cheaply: a corollary giving `‖ΠQΠ‖ = 1` when `B` is a Hermitian idempotent, and a corollary giving the counting bound `#{σ | 1 ≤ ‖ΠQΠ‖} * n ≥ ⌊n/4⌋ * n!`.
- README: state that (4.1) is formalized in generic form (`perm_factorization` for arbitrary `F, G`; `sign_avg_*` for an arbitrary carrier map `T`), with the instantiation to the trace expansion done on paper.

DEFINITIONS: OK
STATEMENTS: 35 EQUAL / 1 WEAKER / 0 STRONGER / 2 DIFFERENT; FALSE: none
QUANTIFIERS: FINDINGS (3)
NONVACUITY: OK
OVERALL: ACCEPT WITH NOTES
