import StrongFreeness.Network
import StrongFreeness.Chain
import StrongFreeness.Saving
import StrongFreeness.SignedPerm
import StrongFreeness.Fourier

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

end StrongFreeness
