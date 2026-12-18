import StrongFreeness.Basic

/-! Helper lemmas for the tensor-network group (A1, A2, A3). Imports `Basic` only. -/

open scoped Matrix BigOperators

namespace StrongFreeness

section Core

open scoped Matrix.Norms.L2Operator

variable {m n l ι : Type*} [Fintype m] [Fintype n] [Fintype l] [Fintype ι]

theorem opNorm_eq [DecidableEq n] (A : Matrix m n ℂ) : opNorm A = ‖A‖ := rfl

theorem opNorm_nonneg [DecidableEq n] (A : Matrix m n ℂ) : 0 ≤ opNorm A := by
  rw [opNorm_eq]; exact norm_nonneg _

theorem vecNorm_nonneg (v : ι → ℂ) : 0 ≤ vecNorm v := Real.sqrt_nonneg _

theorem vecNorm_sq (v : ι → ℂ) : vecNorm v ^ 2 = ∑ i, ‖v i‖ ^ 2 :=
  Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)

theorem frobNorm_nonneg (A : Matrix m n ℂ) : 0 ≤ frobNorm A := Real.sqrt_nonneg _

theorem frobNorm_sq (A : Matrix m n ℂ) : frobNorm A ^ 2 = ∑ i, ∑ j, ‖A i j‖ ^ 2 :=
  Real.sq_sqrt (Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _)

theorem le_of_sq_le_sq_aux {a b : ℝ} (hb : 0 ≤ b) (h : a ^ 2 ≤ b ^ 2) : a ≤ b := by
  by_contra hlt
  push_neg at hlt
  have h2 : 0 < a + b := by linarith
  nlinarith [mul_pos (sub_pos.2 hlt) h2]

theorem vecNorm_eq_norm (v : ι → ℂ) :
    vecNorm v = ‖(WithLp.toLp 2 v : EuclideanSpace ℂ ι)‖ :=
  (EuclideanSpace.norm_eq _).symm

theorem vecNorm_mulVec_le [DecidableEq n] (A : Matrix m n ℂ) (x : n → ℂ) :
    vecNorm (A.mulVec x) ≤ opNorm A * vecNorm x := by
  have h := Matrix.l2_opNorm_mulVec A (WithLp.toLp 2 x)
  have e1 := vecNorm_eq_norm (A.mulVec x)
  have e2 := vecNorm_eq_norm x
  rw [e1, e2, opNorm_eq]
  first
    | exact h
    | simpa using h

theorem opNorm_le_of [DecidableEq n] (A : Matrix m n ℂ) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ x : n → ℂ, vecNorm (A.mulVec x) ≤ c * vecNorm x) : opNorm A ≤ c := by
  rw [opNorm_eq, Matrix.l2_opNorm_def]
  refine ContinuousLinearMap.opNorm_le_bound _ hc fun x => ?_
  have hx := h x.ofLp
  rw [vecNorm_eq_norm (A.mulVec x.ofLp), vecNorm_eq_norm x.ofLp] at hx
  first
    | exact hx
    | simpa [Matrix.toLpLin_apply] using hx

theorem norm_sum_mul_le (f g : ι → ℂ) : ‖∑ i, f i * g i‖ ≤ vecNorm f * vecNorm g := by
  have h1 : ‖∑ i, f i * g i‖ ≤ ∑ i, ‖f i‖ * ‖g i‖ :=
    (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => (norm_mul _ _).le)
  have h2 : (∑ i, ‖f i‖ * ‖g i‖) ^ 2 ≤ (vecNorm f * vecNorm g) ^ 2 := by
    rw [mul_pow, vecNorm_sq, vecNorm_sq]
    exact Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => ‖f i‖) (fun i => ‖g i‖)
  exact h1.trans (le_of_sq_le_sq_aux (mul_nonneg (vecNorm_nonneg _) (vecNorm_nonneg _)) h2)

theorem opNorm_conjTranspose [DecidableEq m] [DecidableEq n] (A : Matrix m n ℂ) :
    opNorm Aᴴ = opNorm A := by
  rw [opNorm_eq, opNorm_eq]
  exact Matrix.l2_opNorm_conjTranspose A

theorem frobNorm_mul_le_op [DecidableEq n] [DecidableEq l] (X : Matrix m n ℂ) (Y : Matrix n l ℂ) :
    frobNorm (X * Y) ≤ opNorm X * frobNorm Y := by
  have key : frobNorm (X * Y) ^ 2 ≤ (opNorm X * frobNorm Y) ^ 2 := by
    calc frobNorm (X * Y) ^ 2
        = ∑ j, vecNorm (X.mulVec (fun k => Y k j)) ^ 2 := by
          rw [frobNorm_sq, Finset.sum_comm]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [vecNorm_sq]
          refine Finset.sum_congr rfl fun i _ => ?_
          have : (X * Y) i j = (X.mulVec fun k => Y k j) i := by
            simp [Matrix.mul_apply, Matrix.mulVec, dotProduct]
          rw [this]
      _ ≤ ∑ j, (opNorm X * vecNorm (fun k => Y k j)) ^ 2 :=
          Finset.sum_le_sum fun j _ =>
            pow_le_pow_left₀ (vecNorm_nonneg _) (vecNorm_mulVec_le X _) 2
      _ = (opNorm X * frobNorm Y) ^ 2 := by
          rw [mul_pow, frobNorm_sq, Finset.sum_comm, Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [mul_pow, vecNorm_sq]
  exact le_of_sq_le_sq_aux (mul_nonneg (opNorm_nonneg _) (frobNorm_nonneg _)) key

theorem frobNorm_conjTranspose (A : Matrix m n ℂ) : frobNorm Aᴴ = frobNorm A := by
  unfold frobNorm
  congr 1
  rw [Finset.sum_comm]
  simp [Matrix.conjTranspose_apply]

theorem frobNorm_transpose_aux (A : Matrix m n ℂ) : frobNorm Aᵀ = frobNorm A := by
  unfold frobNorm
  congr 1
  rw [Finset.sum_comm]
  simp [Matrix.transpose_apply]

theorem frobNorm_mul_op [DecidableEq m] [DecidableEq n] [DecidableEq l]
    (X : Matrix m n ℂ) (Y : Matrix n l ℂ) :
    frobNorm (X * Y) ≤ frobNorm X * opNorm Y := by
  have h := frobNorm_mul_le_op Yᴴ Xᴴ
  rw [← Matrix.conjTranspose_mul, frobNorm_conjTranspose, frobNorm_conjTranspose,
    opNorm_conjTranspose] at h
  linarith

theorem opNorm_le_frobNorm [DecidableEq n] (X : Matrix m n ℂ) : opNorm X ≤ frobNorm X := by
  refine opNorm_le_of X (frobNorm_nonneg X) fun x => ?_
  have hrow : ∀ i, ‖(X.mulVec x) i‖ ^ 2 ≤ (∑ j, ‖X i j‖ ^ 2) * vecNorm x ^ 2 := by
    intro i
    have h := norm_sum_mul_le (fun j => X i j) x
    have e : (X.mulVec x) i = ∑ j, X i j * x j := by simp [Matrix.mulVec, dotProduct]
    rw [e]
    calc ‖∑ j, X i j * x j‖ ^ 2 ≤ (vecNorm (fun j => X i j) * vecNorm x) ^ 2 :=
          pow_le_pow_left₀ (norm_nonneg _) h 2
      _ = (∑ j, ‖X i j‖ ^ 2) * vecNorm x ^ 2 := by rw [mul_pow, vecNorm_sq]
  have h2 : vecNorm (X.mulVec x) ^ 2 ≤ (frobNorm X * vecNorm x) ^ 2 := by
    rw [vecNorm_sq, mul_pow, frobNorm_sq, Finset.sum_mul]
    exact Finset.sum_le_sum fun i _ => hrow i
  exact le_of_sq_le_sq_aux (mul_nonneg (frobNorm_nonneg _) (vecNorm_nonneg _)) h2

theorem vecNorm_star (w : ι → ℂ) : vecNorm (fun i => star (w i)) = vecNorm w := by
  unfold vecNorm
  simp

theorem opNorm_map_star_le [DecidableEq n] (P : Matrix m n ℂ) :
    opNorm (P.map star) ≤ opNorm P := by
  refine opNorm_le_of _ (opNorm_nonneg P) fun x => ?_
  have e : (P.map star).mulVec x = fun i => star ((P.mulVec fun j => star (x j)) i) := by
    funext i
    simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, star_sum, star_mul', star_star]
  rw [e, vecNorm_star]
  have h := vecNorm_mulVec_le P (fun j => star (x j))
  rwa [vecNorm_star] at h

theorem opNorm_map_star [DecidableEq n] (P : Matrix m n ℂ) :
    opNorm (P.map star) = opNorm P := by
  refine le_antisymm (opNorm_map_star_le P) ?_
  have h := opNorm_map_star_le (P.map star)
  have h2 : (P.map star).map star = P := by ext i j; simp
  rwa [h2] at h

theorem opNorm_transpose_aux [DecidableEq m] [DecidableEq n] (P : Matrix m n ℂ) :
    opNorm Pᵀ = opNorm P := by
  have : Pᵀ = (P.map star)ᴴ := by ext i j; simp [Matrix.conjTranspose_apply]
  rw [this, opNorm_conjTranspose, opNorm_map_star]

theorem frobNorm_mul_mul_le_aux {κ κ' ι' : Type*} [Fintype κ] [Fintype κ'] [Fintype ι']
    [DecidableEq ι] [DecidableEq κ] [DecidableEq κ'] [DecidableEq ι']
    (A : Matrix ι κ ℂ) (P : Matrix κ κ' ℂ) (B : Matrix κ' ι' ℂ) :
    frobNorm (A * P * B) ≤ frobNorm A * opNorm P * frobNorm B := by
  calc frobNorm (A * P * B) ≤ opNorm (A * P) * frobNorm B := frobNorm_mul_le_op _ _
    _ ≤ (frobNorm A * opNorm P) * frobNorm B :=
        mul_le_mul_of_nonneg_right
          ((opNorm_le_frobNorm _).trans (frobNorm_mul_op _ _)) (frobNorm_nonneg _)

theorem frobNorm_mul_transpose_mul_le_aux {κ κ' ι' : Type*} [Fintype κ] [Fintype κ']
    [Fintype ι'] [DecidableEq ι] [DecidableEq κ] [DecidableEq κ'] [DecidableEq ι']
    (A : Matrix ι κ' ℂ) (P : Matrix κ κ' ℂ) (B : Matrix κ ι' ℂ) :
    frobNorm (A * Pᵀ * B) ≤ frobNorm A * opNorm P * frobNorm B := by
  have h := frobNorm_mul_mul_le_aux A Pᵀ B
  rwa [opNorm_transpose_aux] at h

theorem bilinear_le_aux {κ κ' : Type*} [Fintype κ] [Fintype κ'] [DecidableEq κ']
    (P : Matrix κ κ' ℂ) (c : κ → ℂ) (c' : κ' → ℂ) :
    ‖∑ a, ∑ b, c a * P a b * c' b‖ ≤ vecNorm c * opNorm P * vecNorm c' := by
  have e : ∑ a, ∑ b, c a * P a b * c' b = ∑ a, c a * (P.mulVec c') a := by
    refine Finset.sum_congr rfl fun a _ => ?_
    simp [Matrix.mulVec, dotProduct, Finset.mul_sum, mul_assoc]
  rw [e]
  calc ‖∑ a, c a * (P.mulVec c') a‖ ≤ vecNorm c * vecNorm (P.mulVec c') := norm_sum_mul_le _ _
    _ ≤ vecNorm c * (opNorm P * vecNorm c') :=
        mul_le_mul_of_nonneg_left (vecNorm_mulVec_le P c') (vecNorm_nonneg c)
    _ = vecNorm c * opNorm P * vecNorm c' := by ring

theorem kronecker_opNorm_le_aux {κ κ' ℓ ℓ' : Type*} [Fintype κ] [Fintype κ'] [Fintype ℓ]
    [Fintype ℓ'] [DecidableEq κ'] [DecidableEq ℓ']
    (P : Matrix κ κ' ℂ) (Q : Matrix ℓ ℓ' ℂ) :
    opNorm (Matrix.kroneckerMap (· * ·) P Q) ≤ opNorm P * opNorm Q := by
  refine opNorm_le_of _ (mul_nonneg (opNorm_nonneg P) (opNorm_nonneg Q)) fun x => ?_
  set K := Matrix.kroneckerMap (· * ·) P Q with hKdef
  set y : κ' → ℓ → ℂ := fun k j => ∑ l, Q j l * x (k, l) with hy
  have hyk : ∀ k, y k = Q.mulVec (fun l => x (k, l)) := fun k => by
    funext j; rfl
  have hy_norm : ∀ k, vecNorm (y k) ≤ opNorm Q * vecNorm (fun l => x (k, l)) := fun k => by
    rw [hyk]; exact vecNorm_mulVec_le Q _
  have hK : ∀ i j, (K.mulVec x) (i, j) = ∑ k, P i k * y k j := by
    intro i j
    simp only [Matrix.mulVec, dotProduct, Fintype.sum_prod_type, hKdef,
      Matrix.kroneckerMap_apply, hy]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    ring
  have hcol : ∀ j, vecNorm (fun i => (K.mulVec x) (i, j))
      ≤ opNorm P * vecNorm (fun k => y k j) := fun j => by
    have h := vecNorm_mulVec_le P (fun k => y k j)
    have e : (fun i => (K.mulVec x) (i, j)) = P.mulVec (fun k => y k j) := by
      funext i; rw [hK]; rfl
    rw [e]; exact h
  have s1 : vecNorm (K.mulVec x) ^ 2 = ∑ j, vecNorm (fun i => (K.mulVec x) (i, j)) ^ 2 := by
    rw [vecNorm_sq, Fintype.sum_prod_type, Finset.sum_comm]
    exact Finset.sum_congr rfl fun j _ => (vecNorm_sq _).symm
  have s2 : ∑ j, vecNorm (fun k => y k j) ^ 2 = ∑ k, vecNorm (y k) ^ 2 := by
    simp_rw [vecNorm_sq]
    rw [Finset.sum_comm]
  have s3 : vecNorm x ^ 2 = ∑ k, vecNorm (fun l => x (k, l)) ^ 2 := by
    rw [vecNorm_sq, Fintype.sum_prod_type]
    simp_rw [vecNorm_sq]
  have key : vecNorm (K.mulVec x) ^ 2 ≤ (opNorm P * opNorm Q * vecNorm x) ^ 2 := by
    calc vecNorm (K.mulVec x) ^ 2
        = ∑ j, vecNorm (fun i => (K.mulVec x) (i, j)) ^ 2 := s1
      _ ≤ ∑ j, (opNorm P * vecNorm (fun k => y k j)) ^ 2 :=
          Finset.sum_le_sum fun j _ => pow_le_pow_left₀ (vecNorm_nonneg _) (hcol j) 2
      _ = opNorm P ^ 2 * ∑ k, vecNorm (y k) ^ 2 := by
          rw [← s2, Finset.mul_sum]
          exact Finset.sum_congr rfl fun j _ => mul_pow _ _ _
      _ ≤ opNorm P ^ 2 * ∑ k, (opNorm Q * vecNorm (fun l => x (k, l))) ^ 2 :=
          mul_le_mul_of_nonneg_left
            (Finset.sum_le_sum fun k _ => pow_le_pow_left₀ (vecNorm_nonneg _) (hy_norm k) 2)
            (sq_nonneg _)
      _ = (opNorm P * opNorm Q * vecNorm x) ^ 2 := by
          rw [mul_pow, mul_pow, s3]
          simp_rw [mul_pow]
          simp only [← Finset.mul_sum]
          ring
  exact le_of_sq_le_sq_aux
    (mul_nonneg (mul_nonneg (opNorm_nonneg P) (opNorm_nonneg Q)) (vecNorm_nonneg _)) key

end Core

end StrongFreeness
