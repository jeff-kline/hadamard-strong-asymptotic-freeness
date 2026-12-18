import StrongFreeness.Network
import StrongFreeness.SignedPerm

/-! Helper lemmas for the Fourier counterexample group (E1 to E5). -/

open scoped Matrix BigOperators

namespace StrongFreeness

section Fourier

theorem sqrt_cast_ne (n : ℕ) [NeZero n] : ((Real.sqrt n : ℝ) : ℂ) ≠ 0 := by
  have h : (0 : ℝ) < Real.sqrt n :=
    Real.sqrt_pos.2 (by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n))
  exact_mod_cast h.ne'

theorem sqrt_cast_mul (n : ℕ) :
    ((Real.sqrt n : ℝ) : ℂ) * ((Real.sqrt n : ℝ) : ℂ) = n := by
  rw [← Complex.ofReal_mul, Real.mul_self_sqrt (Nat.cast_nonneg n)]
  simp

theorem inv_cast_eq (n : ℕ) :
    (n : ℂ)⁻¹ = ((Real.sqrt n : ℝ) : ℂ)⁻¹ * ((Real.sqrt n : ℝ) : ℂ)⁻¹ := by
  rw [← mul_inv, sqrt_cast_mul]

theorem omega_prim (n : ℕ) [NeZero n] : IsPrimitiveRoot (omega n) n :=
  Complex.isPrimitiveRoot_exp n (NeZero.ne n)

theorem sum_pow_fin (z : ℂ) (n : ℕ) (hz : z ^ n = 1) (hz1 : z ≠ 1) :
    ∑ k : Fin n, z ^ (k : ℕ) = 0 := by
  rw [Fin.sum_univ_eq_sum_range (fun k => z ^ k) n, geom_sum_eq hz1, hz]
  simp

theorem omega_pow_pow (n : ℕ) [NeZero n] (i : ℕ) : (omega n ^ i) ^ n = 1 := by
  rw [← pow_mul, mul_comm, pow_mul, (omega_prim n).pow_eq_one, one_pow]

theorem dft_mulVec_ones_aux (n : ℕ) [NeZero n] :
    (dft n).mulVec (onesVec n) = Pi.single (0 : Fin n) (1 : ℂ) := by
  have hprim := omega_prim n
  have hn : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  funext j
  have e : (dft n).mulVec (onesVec n) j
      = (n : ℂ)⁻¹ * ∑ k : Fin n, (omega n ^ (j : ℕ)) ^ (k : ℕ) := by
    simp only [Matrix.mulVec, dotProduct, dft, onesVec]
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← pow_mul, inv_cast_eq n]
    ring
  rw [e]
  by_cases hj : j = 0
  · subst hj
    simp [Pi.single_apply, hn]
  · have hjn : (j : ℕ) ≠ 0 := fun h => hj (Fin.ext (by rw [h]; simp))
    have hne : omega n ^ (j : ℕ) ≠ 1 := hprim.pow_ne_one_of_pos_of_lt hjn j.2
    rw [sum_pow_fin _ n (omega_pow_pow n _) hne]
    simp [Pi.single_apply, hj]

theorem dft_unitary_aux (n : ℕ) [NeZero n] : dft n ∈ Matrix.unitaryGroup (Fin n) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff]
  have hprim := omega_prim n
  have hω0 : omega n ≠ 0 := hprim.ne_zero (NeZero.ne n)
  have hω1 : ‖omega n‖ = 1 := hprim.norm'_eq_one (NeZero.ne n)
  have hn : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hconj : starRingEnd ℂ (omega n) = (omega n)⁻¹ := by
    have h := Complex.conj_mul' (omega n)
    rw [hω1] at h
    simp only [Complex.ofReal_one, one_pow] at h
    exact eq_inv_of_mul_eq_one_left h
  ext j l
  have e : (dft n * star (dft n)) j l
      = (n : ℂ)⁻¹ * ∑ k : Fin n, (omega n ^ (j : ℕ) * ((omega n)⁻¹) ^ (l : ℕ)) ^ (k : ℕ) := by
    simp only [Matrix.mul_apply, Matrix.star_apply, dft, Complex.star_def, map_mul, map_inv₀,
      map_pow, Complex.conj_ofReal, hconj]
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [inv_cast_eq n, mul_pow, ← pow_mul, ← pow_mul]
    ring
  rw [e]
  by_cases hjl : j = l
  · subst hjl
    have hz : omega n ^ (j : ℕ) * ((omega n)⁻¹) ^ (j : ℕ) = 1 := by
      rw [← mul_pow, mul_inv_cancel₀ hω0, one_pow]
    simp only [hz, one_pow, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      mul_one, Matrix.one_apply_eq]
    exact inv_mul_cancel₀ hn
  · have hz1 : omega n ^ (j : ℕ) * ((omega n)⁻¹) ^ (l : ℕ) ≠ 1 := by
      intro h1
      apply hjl
      rw [inv_pow] at h1
      have h2 : omega n ^ (j : ℕ) = omega n ^ (l : ℕ) := (mul_inv_eq_one₀ (pow_ne_zero _ hω0)).1 h1
      exact Fin.ext (hprim.pow_inj j.2 l.2 h2)
    have hzn : (omega n ^ (j : ℕ) * ((omega n)⁻¹) ^ (l : ℕ)) ^ n = 1 := by
      rw [inv_pow, mul_pow, inv_pow, omega_pow_pow, omega_pow_pow]
      simp
    rw [sum_pow_fin _ n hzn hz1, mul_zero, Matrix.one_apply_ne hjl]

end Fourier

section Proj

open scoped Matrix.Norms.L2Operator

variable {m : Type*} [Fintype m] [DecidableEq m]

theorem opNorm_mul_le_aux (A B : Matrix m m ℂ) : opNorm (A * B) ≤ opNorm A * opNorm B := by
  rw [opNorm_eq, opNorm_eq, opNorm_eq]
  exact Matrix.l2_opNorm_mul A B

theorem vecNorm_pos_of_ne {ι : Type*} [Fintype ι] (v : ι → ℂ) (hv : v ≠ 0) : 0 < vecNorm v := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
  unfold vecNorm
  apply Real.sqrt_pos.2
  have h0 : 0 < ‖v i‖ := norm_pos_iff.2 hi
  calc (0 : ℝ) < ‖v i‖ ^ 2 := by positivity
    _ ≤ ∑ j, ‖v j‖ ^ 2 :=
        Finset.single_le_sum (f := fun j => ‖v j‖ ^ 2) (fun j _ => sq_nonneg _)
          (Finset.mem_univ i)

theorem fixed_vector_norm_ge_one_aux (P Q : Matrix m m ℂ) (v : m → ℂ) (hv : v ≠ 0)
    (hP : P.mulVec v = v) (hQ : Q.mulVec v = v) :
    (P * Q * P).mulVec v = v ∧ 1 ≤ opNorm (P * Q * P) := by
  have hPQP : (P * Q * P).mulVec v = v := by
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hP, hQ, hP]
  refine ⟨hPQP, ?_⟩
  have h := vecNorm_mulVec_le (P * Q * P) v
  rw [hPQP] at h
  have hp := vecNorm_pos_of_ne v hv
  by_contra hlt
  push_neg at hlt
  have := mul_lt_mul_of_pos_right hlt hp
  linarith

theorem opNorm_proj_le (P : Matrix m m ℂ) (hPh : P.IsHermitian) (hPi : P * P = P) :
    opNorm P ≤ 1 := by
  have h1 : Pᴴ * P = P := by rw [hPh.eq]; exact hPi
  have h2 := Matrix.l2_opNorm_conjTranspose_mul_self P
  rw [h1] at h2
  have h3 : opNorm P = opNorm P * opNorm P := by rw [opNorm_eq]; exact h2
  have h4 := opNorm_nonneg P
  nlinarith

theorem fixed_vector_norm_eq_one_aux (P Q : Matrix m m ℂ) (v : m → ℂ) (hv : v ≠ 0)
    (hP : P.mulVec v = v) (hQ : Q.mulVec v = v)
    (hPh : P.IsHermitian) (hPi : P * P = P) (hQh : Q.IsHermitian) (hQi : Q * Q = Q) :
    opNorm (P * Q * P) = 1 := by
  refine le_antisymm ?_ (fixed_vector_norm_ge_one_aux P Q v hv hP hQ).2
  have hP1 := opNorm_proj_le P hPh hPi
  have hQ1 := opNorm_proj_le Q hQh hQi
  calc opNorm (P * Q * P) ≤ opNorm (P * Q) * opNorm P := opNorm_mul_le_aux _ _
    _ ≤ 1 := mul_le_one₀
        ((opNorm_mul_le_aux P Q).trans (mul_le_one₀ hP1 (opNorm_nonneg Q) hQ1))
        (opNorm_nonneg P) hP1

end Proj

section Assembly

variable {n : ℕ}

theorem permW_mulVec (σ : Equiv.Perm (Fin n)) (v : Fin n → ℂ) :
    (permW σ).mulVec v = v ∘ ⇑(σ⁻¹) := by
  unfold permW
  exact Matrix.permMatrix_mulVec (σ⁻¹)

theorem permW_transpose_mulVec (σ : Equiv.Perm (Fin n)) (v : Fin n → ℂ) :
    (permW σ)ᵀ.mulVec v = v ∘ σ := by
  have h : (permW σ)ᵀ = σ.permMatrix ℂ := by
    unfold permW
    rw [Matrix.transpose_permMatrix, inv_inv]
  rw [h]
  exact Matrix.permMatrix_mulVec σ

theorem fourier_fixed_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (σ : Equiv.Perm (Fin n))
    (hσ : ∃ k : Fin n, (k : ℕ) < n / 4 ∧ σ k = ⟨0, by omega⟩) :
    (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) : Fin n → ℂ) ≠ 0 ∧
    (permW σ * quarterProj n * (permW σ)ᵀ).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) ∧
    (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) := by
  haveI : NeZero n := ⟨by omega⟩
  obtain ⟨k, hk, hσk⟩ := hσ
  have hz : (⟨0, by omega⟩ : Fin n) = 0 := Fin.ext (by simp)
  have key : ∀ i, σ i = (⟨0, by omega⟩ : Fin n) ↔ i = k := fun i => by
    rw [← hσk]
    exact σ.apply_eq_iff_eq
  have hv : (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) : Fin n → ℂ) ≠ 0 := by
    intro h
    have := congrFun h ⟨0, by omega⟩
    simp at this
  have h1 : (permW σ)ᵀ.mulVec (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ))
      = Pi.single k (1 : ℂ) := by
    rw [permW_transpose_mulVec]
    funext i
    simp only [Function.comp, Pi.single_apply, key]
  have h2 : (quarterProj n).mulVec (Pi.single k (1 : ℂ)) = Pi.single k (1 : ℂ) := by
    funext i
    unfold quarterProj
    rw [Matrix.mulVec_diagonal]
    by_cases hi : i = k
    · subst hi
      simp [hk]
    · simp [hi, Pi.single_apply]
  have h3 : (permW σ).mulVec (Pi.single k (1 : ℂ))
      = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) := by
    rw [permW_mulVec]
    funext i
    have : σ⁻¹ i = k ↔ i = (⟨0, by omega⟩ : Fin n) := by
      rw [Equiv.Perm.inv_eq_iff_eq, hσk]
    simp only [Function.comp, Pi.single_apply, this]
  have hP : (permW σ * quarterProj n * (permW σ)ᵀ).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) := by
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, h1, h2, h3]
  have hF : (dft n)ᴴ.mulVec (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = onesVec n := by
    funext k'
    simp [Matrix.mulVec, dotProduct, Matrix.conjTranspose_apply, dft, onesVec, Pi.single_apply,
      Complex.star_def, Complex.conj_ofReal]
  have hWt1 : (permW σ)ᵀ.mulVec (onesVec n) = onesVec n := by
    rw [permW_transpose_mulVec]; rfl
  have hW1 : (permW σ).mulVec (onesVec n) = onesVec n := by
    rw [permW_mulVec]; rfl
  have hF1 : (dft n).mulVec (onesVec n) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) := by
    rw [dft_mulVec_ones_aux, hz]
  have hQ : (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ) := by
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      ← Matrix.mulVec_mulVec, hF, hWt1, hB, hW1, hF1]
  exact ⟨hv, hP, hQ⟩

theorem fourier_assembly_aux (n : ℕ) (hn : 4 ≤ n) (B : Matrix (Fin n) (Fin n) ℂ)
    (hB : B.mulVec (onesVec n) = onesVec n) (σ : Equiv.Perm (Fin n))
    (hσ : ∃ k : Fin n, (k : ℕ) < n / 4 ∧ σ k = ⟨0, by omega⟩) :
    ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)).mulVec
      (Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)) = Pi.single (⟨0, by omega⟩ : Fin n) (1 : ℂ)
    ∧ 1 ≤ opNorm ((permW σ * quarterProj n * (permW σ)ᵀ) *
        (dft n * permW σ * B * (permW σ)ᵀ * (dft n)ᴴ) *
        (permW σ * quarterProj n * (permW σ)ᵀ)) := by
  obtain ⟨hv, hP, hQ⟩ := fourier_fixed_aux n hn B hB σ hσ
  exact fixed_vector_norm_ge_one_aux _ _ _ hv hP hQ

end Assembly

section Count

theorem perm_hits_zero_count_aux (n : ℕ) [NeZero n] (S : Finset (Fin n)) :
    Fintype.card {σ : Equiv.Perm (Fin n) // (0 : Fin n) ∈ S.image σ}
      = S.card * (n - 1).factorial := by
  classical
  rw [Fintype.card_subtype]
  have hmaps : ∀ σ ∈ Finset.univ.filter (fun σ : Equiv.Perm (Fin n) => (0 : Fin n) ∈ S.image σ),
      σ⁻¹ 0 ∈ S := by
    intro σ hσ
    obtain ⟨s, hs, hs0⟩ := Finset.mem_image.1 (Finset.mem_filter.1 hσ).2
    have : σ⁻¹ 0 = s := Equiv.Perm.inv_eq_iff_eq.2 hs0.symm
    rw [this]
    exact hs
  rw [Finset.card_eq_sum_card_fiberwise (f := fun σ : Equiv.Perm (Fin n) => σ⁻¹ 0) (t := S)
    (s := Finset.univ.filter (fun σ : Equiv.Perm (Fin n) => (0 : Fin n) ∈ S.image σ))
    (fun σ hσ => Finset.mem_coe.2 (hmaps σ (Finset.mem_coe.1 hσ)))]
  have hterm : ∀ b ∈ S,
      ((Finset.univ.filter (fun σ : Equiv.Perm (Fin n) => (0 : Fin n) ∈ S.image σ)).filter
        (fun σ => σ⁻¹ 0 = b)).card = (n - 1).factorial := by
    intro b hb
    have hset : ((Finset.univ.filter (fun σ : Equiv.Perm (Fin n) => (0 : Fin n) ∈ S.image σ)).filter
        (fun σ => σ⁻¹ 0 = b))
        = Finset.univ.filter (fun σ : Equiv.Perm (Fin n) =>
            σ ∘ (fun _ : Unit => b) = fun _ => (0 : Fin n)) := by
      ext σ
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
      constructor
      · rintro ⟨_, h⟩
        funext u
        exact (Equiv.Perm.inv_eq_iff_eq.1 h).symm
      · intro h
        have h0 : σ b = 0 := congrFun h ()
        exact ⟨⟨b, hb, h0⟩, Equiv.Perm.inv_eq_iff_eq.2 h0.symm⟩
    rw [hset, ← Fintype.card_subtype]
    have hker : Setoid.ker (fun _ : Unit => b) = Setoid.ker (fun _ : Unit => (0 : Fin n)) :=
      (ker_eq_iff_aux _ _).2 fun _ _ => by simp
    rw [transport_count_eq_aux _ _ hker]
    have : numValues (fun _ : Unit => b) = 1 := by simp [numValues]
    rw [this]
  rw [Finset.sum_congr rfl hterm]
  simp

theorem perm_hits_zero_prob_aux (n : ℕ) [NeZero n] (S : Finset (Fin n)) :
    (Fintype.card {σ : Equiv.Perm (Fin n) // (0 : Fin n) ∈ S.image σ} : ℝ) / (n.factorial : ℝ)
      = (S.card : ℝ) / n := by
  rw [perm_hits_zero_count_aux, ← Nat.mul_factorial_pred (NeZero.ne n)]
  have hn : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne n)
  have hf : (((n - 1).factorial : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  push_cast
  field_simp

end Count

theorem three_quarters_aux :
    let α : ℝ := 1 / 4
    let β : ℝ := 1 / 4
    α + β - 2 * α * β + 2 * Real.sqrt (α * (1 - α) * β * (1 - β)) = 3 / 4 := by
  intro α β
  have h : Real.sqrt ((1 / 4 : ℝ) * (1 - 1 / 4) * (1 / 4) * (1 - 1 / 4)) = 3 / 16 := by
    rw [show ((1 / 4 : ℝ) * (1 - 1 / 4) * (1 / 4) * (1 - 1 / 4)) = (3 / 16) ^ 2 by norm_num]
    exact Real.sqrt_sq (by norm_num)
  show (1 / 4 : ℝ) + 1 / 4 - 2 * (1 / 4) * (1 / 4)
    + 2 * Real.sqrt ((1 / 4 : ℝ) * (1 - 1 / 4) * (1 / 4) * (1 - 1 / 4)) = 3 / 4
  rw [h]
  norm_num

theorem fourier_assembly_nonvacuous_aux :
    ∃ (B : Matrix (Fin 4) (Fin 4) ℂ) (σ : Equiv.Perm (Fin 4)),
      B.mulVec (onesVec 4) = onesVec 4 ∧ B.IsHermitian ∧ B * B = B ∧
      ∃ k : Fin 4, (k : ℕ) < 4 / 4 ∧ σ k = ⟨0, by omega⟩ := by
  refine ⟨Matrix.of fun _ _ => (1 / 4 : ℂ), 1, ?_, ?_, ?_, 0, by decide, rfl⟩
  · funext i
    simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, onesVec, Fin.sum_univ_four]
    ring
  · show (Matrix.of fun (_ _ : Fin 4) => (1 / 4 : ℂ))ᴴ = Matrix.of fun _ _ => (1 / 4 : ℂ)
    ext i j
    simp [Matrix.conjTranspose_apply, Complex.star_def]
  · ext i j
    simp only [Matrix.mul_apply, Matrix.of_apply, Fin.sum_univ_four]
    norm_num

end StrongFreeness
