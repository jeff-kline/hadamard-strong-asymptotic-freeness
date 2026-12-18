import StrongFreeness.Basic
import StrongFreeness.Network
import StrongFreeness.Chain
import StrongFreeness.Saving
import StrongFreeness.SignedPerm
import StrongFreeness.Fourier

/-!
# Pinned statements

Paper: "Strong asymptotic freeness with less randomness". Item IDs refer to the Lean brief.
-/

open scoped BigOperators

open scoped Matrix

namespace StrongFreeness

/-! ## A. Tensor-network merge (paper: Preliminaries, Lemma 2.1) -/

section A

variable {ι ι' κ κ' ℓ ℓ' : Type*}
  [Fintype ι] [Fintype ι'] [Fintype κ] [Fintype κ'] [Fintype ℓ] [Fintype ℓ']
  [DecidableEq ι] [DecidableEq ι'] [DecidableEq κ] [DecidableEq κ'] [DecidableEq ℓ]
  [DecidableEq ℓ']

/-- A1 (Kronecker contraction): `‖P ⊗ Q‖ ≤ ‖P‖ ‖Q‖` in the L2 operator norm. -/
theorem kronecker_opNorm_le (P : Matrix κ κ' ℂ) (Q : Matrix ℓ ℓ' ℂ) :
    opNorm (Matrix.kroneckerMap (· * ·) P Q) ≤ opNorm P * opNorm Q := by
  exact kronecker_opNorm_le_aux P Q

/-- A2 (merge step): `‖A P B‖_F ≤ ‖A‖_F ‖P‖_op ‖B‖_F`. -/
theorem frobNorm_mul_mul_le (A : Matrix ι κ ℂ) (P : Matrix κ κ' ℂ) (B : Matrix κ' ι' ℂ) :
    frobNorm (A * P * B) ≤ frobNorm A * opNorm P * frobNorm B := by
  exact frobNorm_mul_mul_le_aux A P B

/-- A2 (transpose variant): `‖Aᵀ‖_F = ‖A‖_F`. -/
theorem frobNorm_transpose (A : Matrix ι κ ℂ) : frobNorm Aᵀ = frobNorm A := by
  exact frobNorm_transpose_aux A

/-- A2 (transposed-middle variant): `‖A Pᵀ B‖_F ≤ ‖A‖_F ‖P‖_op ‖B‖_F`, with
`A : ι × κ'`, `P : κ × κ'`, `B : κ × ι'`. -/
theorem frobNorm_mul_transpose_mul_le (A : Matrix ι κ' ℂ) (P : Matrix κ κ' ℂ)
    (B : Matrix κ ι' ℂ) :
    frobNorm (A * Pᵀ * B) ≤ frobNorm A * opNorm P * frobNorm B := by
  exact frobNorm_mul_transpose_mul_le_aux A P B

/-- A3 (two-array network scalar): `|∑ c_α P_αβ c'_β| ≤ ‖c‖₂ ‖P‖_op ‖c'‖₂`. -/
theorem bilinear_le (P : Matrix κ κ' ℂ) (c : κ → ℂ) (c' : κ' → ℂ) :
    ‖∑ a, ∑ b, c a * P a b * c' b‖ ≤ vecNorm c * opNorm P * vecNorm c' := by
  exact bilinear_le_aux P c c'

end A

/-! ## B. Chain kernels (paper: closed-walk estimate, Bound paragraph) -/

section B

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- B1 (unit rows): for unitary `U`, `∑_b |U a b|² = 1`. -/
theorem unitary_row_sum (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ) (a : n) :
    ∑ b, ‖U a b‖ ^ 2 = 1 := by
  exact unitary_row_sum_aux U hU a

/-- B1 (unit columns): for unitary `U`, `∑_a |U a b|² = 1`. -/
theorem unitary_col_sum (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ) (b : n) :
    ∑ a, ‖U a b‖ ^ 2 = 1 := by
  exact unitary_col_sum_aux U hU b

/-- B2 (kernel row sums): if rows of `X` and `Y` have `∑_b |·|² ≤ 1`, then the rows of
`M a b = |X a b| |Y a b|` sum to at most 1. -/
theorem kernel_row_sum_le (X Y : Matrix n n ℂ) (hX : ∀ a, ∑ b, ‖X a b‖ ^ 2 ≤ 1)
    (hY : ∀ a, ∑ b, ‖Y a b‖ ^ 2 ≤ 1) (a : n) :
    ∑ b, ‖X a b‖ * ‖Y a b‖ ≤ 1 := by
  exact kernel_row_sum_le_aux X Y hX hY a

/-- B2 (kernel column sums): same for columns. -/
theorem kernel_col_sum_le (X Y : Matrix n n ℂ) (hX : ∀ b, ∑ a, ‖X a b‖ ^ 2 ≤ 1)
    (hY : ∀ b, ∑ a, ‖Y a b‖ ^ 2 ≤ 1) (b : n) :
    ∑ a, ‖X a b‖ * ‖Y a b‖ ≤ 1 := by
  exact kernel_col_sum_le_aux X Y hX hY b

/-- B2 (kernel entries): if `|X a b|, |Y a b| ≤ κ` then `|X a b| |Y a b| ≤ κ²`. -/
theorem kernel_entry_le (X Y : Matrix n n ℂ) (κ : ℝ) (hX : ∀ a b, ‖X a b‖ ≤ κ)
    (hY : ∀ a b, ‖Y a b‖ ≤ κ) (a b : n) :
    ‖X a b‖ * ‖Y a b‖ ≤ κ ^ 2 := by
  exact kernel_entry_le_aux X Y κ hX hY a b

/-- B2 (corollary): for unitary `U` and `V ∈ {U, Uᵀ, U*, Ū}`, all row and column sums of
`|U a b| |V a b|` are at most 1. -/
theorem kernel_unitary_pair (U V : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ)
    (hV : V = U ∨ V = Uᵀ ∨ V = Uᴴ ∨ V = U.map star) :
    (∀ a, ∑ b, ‖U a b‖ * ‖V a b‖ ≤ 1) ∧ (∀ b, ∑ a, ‖U a b‖ * ‖V a b‖ ≤ 1) := by
  exact kernel_unitary_pair_aux U V hU hV

/-- B3 (chain product, row sums and entries). For `k ≥ 1` nonnegative real square matrices with
row sums at most 1 and entries at most `c ≥ 0`, the ordered product has the same properties.
Hypothesis added: `0 < k` (for `k = 0` the empty product is `1`, whose entries exceed `c < 1`). -/
theorem chain_product_row (k : ℕ) (hk : 0 < k) (c : ℝ) (hc : 0 ≤ c)
    (M : Fin k → Matrix n n ℝ) (hnn : ∀ i a b, 0 ≤ M i a b)
    (hrow : ∀ i a, ∑ b, M i a b ≤ 1) (hent : ∀ i a b, M i a b ≤ c) :
    (∀ a, ∑ b, (List.ofFn M).prod a b ≤ 1) ∧ (∀ a b, (List.ofFn M).prod a b ≤ c) := by
  exact chain_product_row_aux k hk c hc M hnn hrow hent

/-- B3 (chain product, column sums and entries). -/
theorem chain_product_col (k : ℕ) (hk : 0 < k) (c : ℝ) (hc : 0 ≤ c)
    (M : Fin k → Matrix n n ℝ) (hnn : ∀ i a b, 0 ≤ M i a b)
    (hcol : ∀ i b, ∑ a, M i a b ≤ 1) (hent : ∀ i a b, M i a b ≤ c) :
    (∀ b, ∑ a, (List.ofFn M).prod a b ≤ 1) ∧ (∀ a b, (List.ofFn M).prod a b ≤ c) := by
  exact chain_product_col_aux k hk c hc M hnn hcol hent

end B

/-! ## C. Square-root saving (paper: closed-walk proof, Bound; Lemma 4.2) -/

section C

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- C1: `|∑ f_x U_xy g_y| ≤ ‖f‖₂ ‖g‖₂` for unitary `U`. -/
theorem unitary_bilinear_le (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ)
    (f g : n → ℂ) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ vecNorm f * vecNorm g := by
  exact unitary_bilinear_le_aux U hU f g

/-- C2: if `|f_x| ≤ α` and `|g_y| ≤ β` then `|∑ f_x U_xy g_y| ≤ |n| α β`. -/
theorem unitary_bilinear_le_card (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ)
    (f g : n → ℂ) (α β : ℝ) (hf : ∀ x, ‖f x‖ ≤ α) (hg : ∀ y, ‖g y‖ ≤ β) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ (Fintype.card n : ℝ) * α * β := by
  exact unitary_bilinear_le_card_aux U hU f g α β hf hg

/-- C2 (optional comparison): the naive bound `n² α β κ` when `|U_xy| ≤ κ`. -/
theorem naive_bilinear_le (U : Matrix n n ℂ) (f g : n → ℂ) (α β κ : ℝ)
    (hf : ∀ x, ‖f x‖ ≤ α) (hg : ∀ y, ‖g y‖ ≤ β) (hU : ∀ x y, ‖U x y‖ ≤ κ) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ (Fintype.card n : ℝ) ^ 2 * α * β * κ := by
  exact naive_bilinear_le_aux U f g α β κ hf hg hU

end C

/-! ## D. Signed-permutation factorization (paper: Section 4.1, Exact expansion, equation (2)) -/

section D

variable {E : Type*} [Fintype E] {n : ℕ}

/-- D1 (transport count, equal kernels): `#{σ : σ ∘ x = y} = (n - v x)!`. -/
theorem transport_count_eq (x y : E → Fin n) (h : Setoid.ker x = Setoid.ker y) :
    Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} = (n - numValues x).factorial := by
  exact transport_count_eq_aux x y h

/-- D1 (transport count, different kernels): the count is `0`. -/
theorem transport_count_ne (x y : E → Fin n) (h : Setoid.ker x ≠ Setoid.ker y) :
    Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} = 0 := by
  exact transport_count_ne_aux x y h

/-- D2 (averaged form, equal kernels): `(1/n!) #{σ : σ ∘ x = y} = 1 / (n)_{v x}`. -/
theorem transport_avg_eq (x y : E → Fin n) (h : Setoid.ker x = Setoid.ker y) :
    (Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} : ℝ) / (n.factorial : ℝ)
      = 1 / (n.descFactorial (numValues x) : ℝ) := by
  exact transport_avg_eq_aux x y h

/-- D2 (averaged form, different kernels): `0`. -/
theorem transport_avg_ne (x y : E → Fin n) (h : Setoid.ker x ≠ Setoid.ker y) :
    (Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} : ℝ) / (n.factorial : ℝ) = 0 := by
  exact transport_avg_ne_aux x y h

section Sign

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- D3 (sign test, even case): the uniform average over `ε : S → Fin n → {±1}` of
`∏_e ∏_{s ∈ T e} ε_s(x_e)` is `1` when every (label, sign coordinate) pair is carried an even
number of times. -/
theorem sign_avg_of_even (T : E → Finset S) (x : E → Fin n)
    (h : ∀ (ℓ : Fin n) (s : S), Even (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card) :
    (1 / (2 : ℝ) ^ (Fintype.card S * n)) *
      ∑ ε : S → Fin n → Bool, ∏ e, ∏ s ∈ T e, sgn (ε s (x e)) = 1 := by
  exact sign_avg_of_even_aux T x h

/-- D3 (sign test, odd case): the average is `0` otherwise. -/
theorem sign_avg_of_not_even (T : E → Finset S) (x : E → Fin n)
    (h : ¬ ∀ (ℓ : Fin n) (s : S),
      Even (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card) :
    (1 / (2 : ℝ) ^ (Fintype.card S * n)) *
      ∑ ε : S → Fin n → Bool, ∏ e, ∏ s ∈ T e, sgn (ε s (x e)) = 0 := by
  exact sign_avg_of_not_even_aux T x h

end Sign

open Classical in
/-- D4 (factorization identity): `(1/n!) ∑_σ ∑_x F x G (σ ∘ x)
  = ∑_x F x (1/(n)_{v x}) ∑_{y : ker y = ker x} G y`. -/
theorem perm_factorization (F G : (E → Fin n) → ℂ) :
    (1 / (n.factorial : ℂ)) * ∑ σ : Equiv.Perm (Fin n), ∑ x : E → Fin n, F x * G (σ ∘ x)
      = ∑ x : E → Fin n, F x * ((1 / (n.descFactorial (numValues x) : ℂ)) *
          ∑ y ∈ Finset.univ.filter (fun y : E → Fin n => Setoid.ker y = Setoid.ker x), G y) := by
  exact perm_factorization_aux F G

end D

/-! ## E. Fourier counterexample, finite part (paper: Proposition 4, "The signs are necessary").
Indices are `Fin n`; label `0` is the paper's first coordinate (`e_1` in 1-based indexing). -/

section E

/-- E1: `F 𝟏 = e₀` for the DFT matrix and the normalized constant vector (`n ≠ 0`). -/
theorem dft_mulVec_ones (n : ℕ) [NeZero n] :
    (dft n).mulVec (onesVec n) = Pi.single (0 : Fin n) (1 : ℂ) := by
  exact dft_mulVec_ones_aux n

/-- E1 (optional): the DFT matrix is unitary (`n ≠ 0`). -/
theorem dft_unitary (n : ℕ) [NeZero n] : dft n ∈ Matrix.unitaryGroup (Fin n) ℂ := by
  exact dft_unitary_aux n

/-- E2: a common fixed nonzero vector forces `PQP v = v` and `‖PQP‖ ≥ 1`. -/
theorem fixed_vector_norm_ge_one {m : Type*} [Fintype m] [DecidableEq m]
    (P Q : Matrix m m ℂ) (v : m → ℂ) (hv : v ≠ 0) (hP : P.mulVec v = v) (hQ : Q.mulVec v = v) :
    (P * Q * P).mulVec v = v ∧ 1 ≤ opNorm (P * Q * P) := by
  exact fixed_vector_norm_ge_one_aux P Q v hv hP hQ

/-- E2 (projections): if moreover `P, Q` are orthogonal projections, `‖PQP‖ = 1`. -/
theorem fixed_vector_norm_eq_one {m : Type*} [Fintype m] [DecidableEq m]
    (P Q : Matrix m m ℂ) (v : m → ℂ) (hv : v ≠ 0) (hP : P.mulVec v = v) (hQ : Q.mulVec v = v)
    (hPh : P.IsHermitian) (hPi : P * P = P) (hQh : Q.IsHermitian) (hQi : Q * Q = Q) :
    opNorm (P * Q * P) = 1 := by
  exact fixed_vector_norm_eq_one_aux P Q v hv hP hQ hPh hPi hQh hQi

/-- E3 (assembly): for `n ≥ 4`, `m = ⌊n/4⌋`, `A` the projection onto coordinates `< m`, `B` with
`B 𝟏 = 𝟏`, and `σ` with `0 ∈ σ({0,…,m-1})`, `W = permW σ` (so `W e_k = e_{σ k}`),
`P = W A Wᵀ` and `Q = F W B Wᵀ F*` satisfy `P Q P e₀ = e₀` and `‖P Q P‖ ≥ 1`. -/
theorem fourier_assembly (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (σ : Equiv.Perm (Fin n))
    (hσ : ∃ k : Fin n, (k : ℕ) < n / 4 ∧ σ k = ⟨0, by omega⟩) :
    ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)
    ∧ 1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) := by
  exact fourier_assembly_aux n hn B hB σ hσ

/-- E4 (count): `#{σ : 0 ∈ σ(S)} = |S| (n-1)!` (`n ≠ 0`). -/
theorem perm_hits_zero_count (n : ℕ) [NeZero n] (S : Finset (Fin n)) :
    Fintype.card {σ : Equiv.Perm (Fin n) // (0 : Fin n) ∈ S.image σ}
      = S.card * (n - 1).factorial := by
  exact perm_hits_zero_count_aux n S

/-- E4 (probability): the proportion is `|S| / n`. -/
theorem perm_hits_zero_prob (n : ℕ) [NeZero n] (S : Finset (Fin n)) :
    (Fintype.card {σ : Equiv.Perm (Fin n) // (0 : Fin n) ∈ S.image σ} : ℝ) / (n.factorial : ℝ)
      = (S.card : ℝ) / n := by
  exact perm_hits_zero_prob_aux n S

/-- E4 (arithmetic identity): the constant `3/4` at `α = β = 1/4`. -/
theorem three_quarters_identity :
    let α : ℝ := 1 / 4
    let β : ℝ := 1 / 4
    α + β - 2 * α * β + 2 * Real.sqrt (α * (1 - α) * β * (1 - β)) = 3 / 4 := by
  exact three_quarters_aux

/-- E5 (non-vacuity): the hypotheses of `fourier_assembly` are satisfiable at `n = 4`
(`m = 1`, `σ = 1`, `B = 𝟏𝟏*`), with `B` an orthogonal projection. -/
theorem fourier_assembly_nonvacuous :
    ∃ (B : Matrix (Fin 4) (Fin 4) ℂ) (σ : Equiv.Perm (Fin 4)),
      B.mulVec (onesVec 4) = onesVec 4 ∧ B.IsHermitian ∧ B * B = B ∧
      ∃ k : Fin 4, (k : ℕ) < 4 / 4 ∧ σ k = ⟨0, by omega⟩ := by
  exact fourier_assembly_nonvacuous_aux

end E

end StrongFreeness
