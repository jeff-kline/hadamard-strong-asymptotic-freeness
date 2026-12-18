import StrongFreeness.Statements
import StrongFreeness.Prop4

/-! Final named theorems: each restates a headline pinned statement. -/

open scoped Matrix

namespace StrongFreeness

/-- A2, final name. -/
theorem merge_step {ι ι' κ κ' : Type*} [Fintype ι] [Fintype ι'] [Fintype κ] [Fintype κ']
    [DecidableEq ι] [DecidableEq ι'] [DecidableEq κ] [DecidableEq κ']
    (A : Matrix ι κ ℂ) (P : Matrix κ κ' ℂ) (B : Matrix κ' ι' ℂ) :
    frobNorm (A * P * B) ≤ frobNorm A * opNorm P * frobNorm B :=
  frobNorm_mul_mul_le A P B

/-- B3, final name (row sums). -/
theorem chain_product {n : Type*} [Fintype n] [DecidableEq n] (k : ℕ) (hk : 0 < k) (c : ℝ)
    (hc : 0 ≤ c) (M : Fin k → Matrix n n ℝ) (hnn : ∀ i a b, 0 ≤ M i a b)
    (hrow : ∀ i a, ∑ b, M i a b ≤ 1) (hent : ∀ i a b, M i a b ≤ c) :
    (∀ a, ∑ b, (List.ofFn M).prod a b ≤ 1) ∧ (∀ a b, (List.ofFn M).prod a b ≤ c) :=
  chain_product_row k hk c hc M hnn hrow hent

/-- C2, final name. -/
theorem sqrt_saving {n : Type*} [Fintype n] [DecidableEq n] (U : Matrix n n ℂ)
    (hU : U ∈ Matrix.unitaryGroup n ℂ) (f g : n → ℂ) (α β : ℝ)
    (hf : ∀ x, ‖f x‖ ≤ α) (hg : ∀ y, ‖g y‖ ≤ β) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ (Fintype.card n : ℝ) * α * β :=
  unitary_bilinear_le_card U hU f g α β hf hg

open Classical in
/-- D4, final name. -/
theorem signed_perm_factorization {E : Type*} [Fintype E] {n : ℕ} (F G : (E → Fin n) → ℂ) :
    (1 / (n.factorial : ℂ)) * ∑ σ : Equiv.Perm (Fin n), ∑ x : E → Fin n, F x * G (σ ∘ x)
      = ∑ x : E → Fin n, F x * ((1 / (n.descFactorial (numValues x) : ℂ)) *
          ∑ y ∈ Finset.univ.filter (fun y : E → Fin n => Setoid.ker y = Setoid.ker x), G y) :=
  perm_factorization F G

/-- E3, final name. -/
theorem fourier_counterexample (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (σ : Equiv.Perm (Fin n))
    (hσ : ∃ k : Fin n, (k : ℕ) < n / 4 ∧ σ k = ⟨0, by omega⟩) :
    ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)
    ∧ 1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) :=
  fourier_assembly n hn B hB σ hσ

/-- E4, final name (arithmetic identity). -/
theorem three_quarters :
    let α : ℝ := 1 / 4
    let β : ℝ := 1 / 4
    α + β - 2 * α * β + 2 * Real.sqrt (α * (1 - α) * β * (1 - β)) = 3 / 4 :=
  three_quarters_identity

/-- Proposition 4 corollary, final name: when `B` is an orthogonal projection the norm is exactly one. -/
theorem fourier_counterexample_norm_eq_one (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (σ : Equiv.Perm (Fin n))
    (hσ : ∃ k : Fin n, (k : ℕ) < n / 4 ∧ σ k = ⟨0, by omega⟩)
    (hBh : B.IsHermitian) (hBi : B * B = B) :
    opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) = 1 :=
  fourier_norm_eq_one_aux n hn B hB σ hσ hBh hBi

open Classical in
/-- Proposition 4 corollary, final name: the event count. -/
theorem fourier_counterexample_probability (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) :
    (n / 4) * (n - 1).factorial ≤ Fintype.card {σ : Equiv.Perm (Fin n) //
      1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ))} :=
  fourier_event_count_aux n hn B hB

open Classical in
/-- Proposition 4 corollary, final name: the event count in real-division form. -/
theorem fourier_counterexample_probability_real (n : ℕ) (hn : 4 ≤ n)
    (B : Matrix (Fin n) (Fin n) ℂ) (hB : B.mulVec (onesVec n) = onesVec n) :
    (((n / 4 : ℕ) : ℝ) / (n : ℝ)) ≤ (Fintype.card {σ : Equiv.Perm (Fin n) //
      1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ))} : ℝ) / (n.factorial : ℝ) :=
  fourier_event_prob_aux n hn B hB

open Classical in
/-- Combined Proposition 4 corollary, final name: for a projection `B`, with probability at least
`⌊n/4⌋/n` the norm equals one. -/
theorem fourier_counterexample_probability_eq_one (n : ℕ) (hn : 4 ≤ n)
    (B : Matrix (Fin n) (Fin n) ℂ) (hB : B.mulVec (onesVec n) = onesVec n)
    (hBh : B.IsHermitian) (hBi : B * B = B) :
    (((n / 4 : ℕ) : ℝ) / (n : ℝ)) ≤ (Fintype.card {σ : Equiv.Perm (Fin n) //
      opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) = 1} : ℝ) / (n.factorial : ℝ) :=
  fourier_eq_one_prob_aux n hn B hB hBh hBi

end StrongFreeness
