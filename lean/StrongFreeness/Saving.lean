import StrongFreeness.Network

/-! Helper lemmas for the square-root saving group (C1, C2). -/

open scoped Matrix BigOperators

namespace StrongFreeness

section C

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem opNorm_one_le : opNorm (1 : Matrix n n ℂ) ≤ 1 := by
  rw [opNorm_eq, ← Matrix.diagonal_one]
  rw [Matrix.l2_opNorm_diagonal]
  exact (pi_norm_le_iff_of_nonneg zero_le_one).2 fun i => by simp

theorem opNorm_unitary_le (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ) :
    opNorm U ≤ 1 := by
  have h1 : Uᴴ * U = 1 := by
    simpa [Matrix.star_eq_conjTranspose] using Matrix.mem_unitaryGroup_iff'.1 hU
  have h2 : opNorm U * opNorm U = opNorm (1 : Matrix n n ℂ) := by
    rw [← h1, opNorm_eq, opNorm_eq]
    exact (Matrix.l2_opNorm_conjTranspose_mul_self U).symm
  have h3 := opNorm_one_le (n := n)
  have h4 := opNorm_nonneg U
  nlinarith

theorem unitary_bilinear_le_aux (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ)
    (f g : n → ℂ) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ vecNorm f * vecNorm g := by
  have h := bilinear_le_aux U f g
  have h2 := opNorm_unitary_le U hU
  calc ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ vecNorm f * opNorm U * vecNorm g := h
    _ ≤ vecNorm f * 1 * vecNorm g :=
        mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left h2 (vecNorm_nonneg f)) (vecNorm_nonneg g)
    _ = vecNorm f * vecNorm g := by ring

theorem vecNorm_sq_le_card (f : n → ℂ) (α : ℝ) (hf : ∀ x, ‖f x‖ ≤ α) :
    vecNorm f ^ 2 ≤ (Fintype.card n : ℝ) * α ^ 2 := by
  rw [vecNorm_sq]
  calc ∑ x, ‖f x‖ ^ 2 ≤ ∑ _x : n, α ^ 2 :=
        Finset.sum_le_sum fun x _ => pow_le_pow_left₀ (norm_nonneg _) (hf x) 2
    _ = (Fintype.card n : ℝ) * α ^ 2 := by simp

theorem unitary_bilinear_le_card_aux (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ)
    (f g : n → ℂ) (α β : ℝ) (hf : ∀ x, ‖f x‖ ≤ α) (hg : ∀ y, ‖g y‖ ≤ β) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ (Fintype.card n : ℝ) * α * β := by
  rcases isEmpty_or_nonempty n with hne | ⟨⟨x0⟩⟩
  · simp
  · have hα : 0 ≤ α := (norm_nonneg _).trans (hf x0)
    have hβ : 0 ≤ β := (norm_nonneg _).trans (hg x0)
    have h1 := vecNorm_sq_le_card f α hf
    have h2 := vecNorm_sq_le_card g β hg
    have hN : (0 : ℝ) ≤ Fintype.card n := Nat.cast_nonneg _
    have h3 : (vecNorm f * vecNorm g) ^ 2 ≤ ((Fintype.card n : ℝ) * α * β) ^ 2 := by
      calc (vecNorm f * vecNorm g) ^ 2 = vecNorm f ^ 2 * vecNorm g ^ 2 := by rw [mul_pow]
        _ ≤ ((Fintype.card n : ℝ) * α ^ 2) * ((Fintype.card n : ℝ) * β ^ 2) :=
            mul_le_mul h1 h2 (sq_nonneg _) (mul_nonneg hN (sq_nonneg _))
        _ = ((Fintype.card n : ℝ) * α * β) ^ 2 := by ring
    exact (unitary_bilinear_le_aux U hU f g).trans
      (le_of_sq_le_sq_aux (mul_nonneg (mul_nonneg hN hα) hβ) h3)

theorem naive_bilinear_le_aux (U : Matrix n n ℂ) (f g : n → ℂ) (α β κ : ℝ)
    (hf : ∀ x, ‖f x‖ ≤ α) (hg : ∀ y, ‖g y‖ ≤ β) (hU : ∀ x y, ‖U x y‖ ≤ κ) :
    ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ (Fintype.card n : ℝ) ^ 2 * α * β * κ := by
  rcases isEmpty_or_nonempty n with hne | ⟨⟨x0⟩⟩
  · simp
  · have hα : 0 ≤ α := (norm_nonneg _).trans (hf x0)
    have hβ : 0 ≤ β := (norm_nonneg _).trans (hg x0)
    have hκ : 0 ≤ κ := (norm_nonneg _).trans (hU x0 x0)
    have hterm : ∀ x y, ‖f x * U x y * g y‖ ≤ α * κ * β := fun x y => by
      rw [norm_mul, norm_mul]
      exact mul_le_mul (mul_le_mul (hf x) (hU x y) (norm_nonneg _) hα) (hg y)
        (norm_nonneg _) (mul_nonneg hα hκ)
    calc ‖∑ x, ∑ y, f x * U x y * g y‖ ≤ ∑ x, ‖∑ y, f x * U x y * g y‖ := norm_sum_le _ _
      _ ≤ ∑ x : n, ∑ _y : n, α * κ * β :=
          Finset.sum_le_sum fun x _ =>
            (norm_sum_le _ _).trans (Finset.sum_le_sum fun y _ => hterm x y)
      _ = (Fintype.card n : ℝ) ^ 2 * α * β * κ := by
          simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
          ring

end C

end StrongFreeness
