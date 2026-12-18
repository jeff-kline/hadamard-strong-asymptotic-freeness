import StrongFreeness.Statements

/-! Proposition 4 corollaries: the exact norm of `Π Q Π` and the probability of the event. -/

open scoped Matrix BigOperators

namespace StrongFreeness

section Algebra

variable {n : ℕ}

theorem permW_conjTranspose (σ : Equiv.Perm (Fin n)) : (permW σ)ᴴ = (permW σ)ᵀ := by
  unfold permW
  rw [Matrix.conjTranspose_permMatrix, Matrix.transpose_permMatrix]

theorem permW_transpose_mul (σ : Equiv.Perm (Fin n)) : (permW σ)ᵀ * permW σ = 1 := by
  have h : (permW σ)ᵀ * permW σ = ((σ⁻¹ * σ : Equiv.Perm (Fin n))).permMatrix ℂ := by
    unfold permW
    rw [Matrix.transpose_permMatrix, inv_inv, Matrix.permMatrix_mul]
  rw [h, inv_mul_cancel, Matrix.permMatrix_one]

theorem herm_idem_conj {m k : Type*} [Fintype m] [Fintype k] [DecidableEq m] [DecidableEq k]
    (V : Matrix m k ℂ) (B : Matrix k k ℂ) (hV : Vᴴ * V = 1) (hBh : B.IsHermitian)
    (hBi : B * B = B) :
    (V * B * Vᴴ).IsHermitian ∧ (V * B * Vᴴ) * (V * B * Vᴴ) = V * B * Vᴴ := by
  constructor
  · unfold Matrix.IsHermitian
    rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      hBh.eq, Matrix.mul_assoc]
  · calc (V * B * Vᴴ) * (V * B * Vᴴ) = V * B * (Vᴴ * V) * B * Vᴴ := by
          simp only [Matrix.mul_assoc]
      _ = V * (B * B) * Vᴴ := by
          rw [hV, Matrix.mul_one]
          simp only [Matrix.mul_assoc]
      _ = V * B * Vᴴ := by rw [hBi]

theorem quarterProj_herm_idem (n : ℕ) :
    (quarterProj n).IsHermitian ∧ quarterProj n * quarterProj n = quarterProj n := by
  constructor
  · unfold Matrix.IsHermitian quarterProj
    rw [Matrix.diagonal_conjTranspose]
    refine congrArg Matrix.diagonal (funext fun i => ?_)
    by_cases h : (i : ℕ) < n / 4 <;> simp [h]
  · unfold quarterProj
    rw [Matrix.diagonal_mul_diagonal]
    refine congrArg Matrix.diagonal (funext fun i => ?_)
    by_cases h : (i : ℕ) < n / 4 <;> simp [h]

theorem dft_conjTranspose_mul (n : ℕ) [NeZero n] : (dft n)ᴴ * dft n = 1 := by
  simpa [Matrix.star_eq_conjTranspose] using Matrix.mem_unitaryGroup_iff'.1 (dft_unitary_aux n)

end Algebra

/-- Proposition 4 corollary: the norm is exactly one when `B` is also an orthogonal projection. -/
theorem fourier_norm_eq_one_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (σ : Equiv.Perm (Fin n))
    (hσ : ∃ k : Fin n, (k : ℕ) < n / 4 ∧ σ k = ⟨0, by omega⟩)
    (hBh : B.IsHermitian) (hBi : B * B = B) :
    opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) = 1 := by
  haveI : NeZero n := ⟨by omega⟩
  obtain ⟨hv, hP, hQ⟩ := fourier_fixed_aux n hn B hB σ hσ
  have hW : (permW σ)ᴴ * permW σ = 1 := by rw [permW_conjTranspose]; exact permW_transpose_mul σ
  have hWV : (dft n * permW σ)ᴴ * (dft n * permW σ) = 1 := by
    rw [Matrix.conjTranspose_mul]
    calc (permW σ)ᴴ * (dft n)ᴴ * (dft n * permW σ)
        = (permW σ)ᴴ * ((dft n)ᴴ * dft n) * permW σ := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [dft_conjTranspose_mul, Matrix.mul_one, hW]
  obtain ⟨hAh, hAi⟩ := quarterProj_herm_idem n
  obtain ⟨hPh2, hPi2⟩ := herm_idem_conj (permW σ) (quarterProj n) hW hAh hAi
  obtain ⟨hQh, hQi⟩ := herm_idem_conj (dft n * permW σ) B hWV hBh hBi
  have eP : permW σ * quarterProj n * (permW σ)ᵀ = permW σ * quarterProj n * (permW σ)ᴴ := by
    rw [permW_conjTranspose]
  have eQ : dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ
      = (dft n * permW σ) * B * (dft n * permW σ)ᴴ := by
    rw [Matrix.conjTranspose_mul, permW_conjTranspose]
    simp only [Matrix.mul_assoc]
  rw [eP] at hP ⊢
  rw [eQ] at hQ ⊢
  exact fixed_vector_norm_eq_one_aux _ _ _ hv hP hQ hPh2 hPi2 hQh hQi

open Classical in
/-- Proposition 4 corollary: at least `(n/4) (n-1)!` permutations make the norm at least one. -/
theorem fourier_event_count_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) :
    (n / 4) * (n - 1).factorial ≤ Fintype.card {σ : Equiv.Perm (Fin n) //
      1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ))} := by
  haveI : NeZero n := ⟨by omega⟩
  have hz : (⟨0, by omega⟩ : Fin n) = 0 := Fin.ext (by simp)
  let S : Finset (Fin n) := Finset.univ.filter (fun k : Fin n => (k : ℕ) < n / 4)
  have hS : S.card = n / 4 := by
    have hle : n / 4 ≤ n := Nat.div_le_self n 4
    have h : S = (Finset.univ : Finset (Fin (n / 4))).image (Fin.castLE hle) := by
      ext k
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
      constructor
      · intro hk
        exact ⟨⟨k, hk⟩, Fin.ext rfl⟩
      · rintro ⟨j, rfl⟩
        exact j.2
    rw [h, Finset.card_image_of_injective _ (Fin.castLE_injective hle)]
    simp
  have hc := perm_hits_zero_count_aux n S
  rw [hS] at hc
  rw [← hc]
  refine Fintype.card_le_of_injective (fun σ => ⟨σ.1, ?_⟩) ?_
  · obtain ⟨s, hs, hs0⟩ := Finset.mem_image.1 σ.2
    have hk : (s : ℕ) < n / 4 := (Finset.mem_filter.1 hs).2
    exact (fourier_assembly_aux n hn B hB σ.1 ⟨s, hk, hs0.trans hz.symm⟩).2
  · intro a b h
    apply Subtype.ext
    have h' := congrArg Subtype.val h
    exact h'

open Classical in
/-- Real-division form of the event count. -/
theorem fourier_event_prob_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) :
    (((n / 4 : ℕ) : ℝ) / (n : ℝ)) ≤ (Fintype.card {σ : Equiv.Perm (Fin n) //
      1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ))} : ℝ) / (n.factorial : ℝ) := by
  haveI : NeZero n := ⟨by omega⟩
  have h := fourier_event_count_aux n hn B hB
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hf : (((n - 1).factorial : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  have e : (((n / 4 : ℕ) : ℝ) / (n : ℝ))
      = ((((n / 4) * (n - 1).factorial : ℕ) : ℝ)) / (n.factorial : ℝ) := by
    rw [← Nat.mul_factorial_pred (NeZero.ne n)]
    push_cast
    field_simp
  rw [e]
  exact div_le_div_of_nonneg_right (by exact_mod_cast h) (Nat.cast_nonneg _)

open Classical in
/-- Count of permutations for which the norm equals one (projection `B`). -/
theorem fourier_eq_one_count_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (hBh : B.IsHermitian) (hBi : B * B = B) :
    (n / 4) * (n - 1).factorial ≤ Fintype.card {σ : Equiv.Perm (Fin n) //
      opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) = 1} := by
  haveI : NeZero n := ⟨by omega⟩
  have hz : (⟨0, by omega⟩ : Fin n) = 0 := Fin.ext (by simp)
  let S : Finset (Fin n) := Finset.univ.filter (fun k : Fin n => (k : ℕ) < n / 4)
  have hS : S.card = n / 4 := by
    have hle : n / 4 ≤ n := Nat.div_le_self n 4
    have h : S = (Finset.univ : Finset (Fin (n / 4))).image (Fin.castLE hle) := by
      ext k
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
      constructor
      · intro hk
        exact ⟨⟨k, hk⟩, Fin.ext rfl⟩
      · rintro ⟨j, rfl⟩
        exact j.2
    rw [h, Finset.card_image_of_injective _ (Fin.castLE_injective hle)]
    simp
  have hc := perm_hits_zero_count_aux n S
  rw [hS] at hc
  rw [← hc]
  refine Fintype.card_le_of_injective (fun σ => ⟨σ.1, ?_⟩) ?_
  · obtain ⟨s, hs, hs0⟩ := Finset.mem_image.1 σ.2
    have hk : (s : ℕ) < n / 4 := (Finset.mem_filter.1 hs).2
    exact fourier_norm_eq_one_aux n hn B hB σ.1 ⟨s, hk, hs0.trans hz.symm⟩ hBh hBi
  · intro a b h
    apply Subtype.ext
    have h' := congrArg Subtype.val h
    exact h'

open Classical in
/-- Probability form of the combined corollary. -/
theorem fourier_eq_one_prob_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (hBh : B.IsHermitian) (hBi : B * B = B) :
    (((n / 4 : ℕ) : ℝ) / (n : ℝ)) ≤ (Fintype.card {σ : Equiv.Perm (Fin n) //
      opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) = 1} : ℝ) / (n.factorial : ℝ) := by
  haveI : NeZero n := ⟨by omega⟩
  have h := fourier_eq_one_count_aux n hn B hB hBh hBi
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hf : (((n - 1).factorial : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  have e : (((n / 4 : ℕ) : ℝ) / (n : ℝ))
      = ((((n / 4) * (n - 1).factorial : ℕ) : ℝ)) / (n.factorial : ℝ) := by
    rw [← Nat.mul_factorial_pred (NeZero.ne n)]
    push_cast
    field_simp
  rw [e]
  exact div_le_div_of_nonneg_right (by exact_mod_cast h) (Nat.cast_nonneg _)

end StrongFreeness
