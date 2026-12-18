import StrongFreeness.Basic

/-! Helper lemmas for the chain-kernel group (B1, B2, B3). Imports `Basic` only. -/

open scoped Matrix BigOperators

namespace StrongFreeness

section B

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem unitary_row_sum_aux (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ) (a : n) :
    ∑ b, ‖U a b‖ ^ 2 = 1 := by
  have h := Matrix.mem_unitaryGroup_iff.1 hU
  have h2 := congrFun (congrFun h a) a
  simp only [Matrix.mul_apply, Matrix.star_apply, Matrix.one_apply_eq] at h2
  have h3 : ((∑ b, ‖U a b‖ ^ 2 : ℝ) : ℂ) = 1 := by
    rw [← h2]
    push_cast
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Complex.star_def, Complex.mul_conj']
  exact_mod_cast h3

theorem unitary_col_sum_aux (U : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ) (b : n) :
    ∑ a, ‖U a b‖ ^ 2 = 1 := by
  have h := Matrix.mem_unitaryGroup_iff'.1 hU
  have h2 := congrFun (congrFun h b) b
  simp only [Matrix.mul_apply, Matrix.star_apply, Matrix.one_apply_eq] at h2
  have h3 : ((∑ a, ‖U a b‖ ^ 2 : ℝ) : ℂ) = 1 := by
    rw [← h2]
    push_cast
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Complex.star_def, Complex.conj_mul']
  exact_mod_cast h3

theorem cs_le_one_aux (f g : n → ℝ) (hf : ∑ b, f b ^ 2 ≤ 1) (hg : ∑ b, g b ^ 2 ≤ 1) :
    ∑ b, f b * g b ≤ 1 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ f g
  have h1 : (∑ b, f b * g b) ^ 2 ≤ 1 := by
    calc (∑ b, f b * g b) ^ 2 ≤ (∑ b, f b ^ 2) * ∑ b, g b ^ 2 := h
      _ ≤ 1 * 1 := mul_le_mul hf hg (Finset.sum_nonneg fun _ _ => sq_nonneg _) zero_le_one
      _ = 1 := one_mul 1
  by_contra hlt
  push_neg at hlt
  nlinarith

theorem kernel_row_sum_le_aux (X Y : Matrix n n ℂ) (hX : ∀ a, ∑ b, ‖X a b‖ ^ 2 ≤ 1)
    (hY : ∀ a, ∑ b, ‖Y a b‖ ^ 2 ≤ 1) (a : n) :
    ∑ b, ‖X a b‖ * ‖Y a b‖ ≤ 1 :=
  cs_le_one_aux (fun b => ‖X a b‖) (fun b => ‖Y a b‖) (hX a) (hY a)

theorem kernel_col_sum_le_aux (X Y : Matrix n n ℂ) (hX : ∀ b, ∑ a, ‖X a b‖ ^ 2 ≤ 1)
    (hY : ∀ b, ∑ a, ‖Y a b‖ ^ 2 ≤ 1) (b : n) :
    ∑ a, ‖X a b‖ * ‖Y a b‖ ≤ 1 :=
  cs_le_one_aux (fun a => ‖X a b‖) (fun a => ‖Y a b‖) (hX b) (hY b)

theorem kernel_entry_le_aux (X Y : Matrix n n ℂ) (κ : ℝ) (hX : ∀ a b, ‖X a b‖ ≤ κ)
    (hY : ∀ a b, ‖Y a b‖ ≤ κ) (a b : n) :
    ‖X a b‖ * ‖Y a b‖ ≤ κ ^ 2 := by
  rw [sq]
  exact mul_le_mul (hX a b) (hY a b) (norm_nonneg _) ((norm_nonneg _).trans (hX a b))

theorem kernel_unitary_pair_aux (U V : Matrix n n ℂ) (hU : U ∈ Matrix.unitaryGroup n ℂ)
    (hV : V = U ∨ V = Uᵀ ∨ V = Uᴴ ∨ V = U.map star) :
    (∀ a, ∑ b, ‖U a b‖ * ‖V a b‖ ≤ 1) ∧ (∀ b, ∑ a, ‖U a b‖ * ‖V a b‖ ≤ 1) := by
  have hrow := unitary_row_sum_aux U hU
  have hcol := unitary_col_sum_aux U hU
  have hVr : (∀ a, ∑ b, ‖V a b‖ ^ 2 ≤ 1) ∧ (∀ b, ∑ a, ‖V a b‖ ^ 2 ≤ 1) := by
    rcases hV with rfl | rfl | rfl | rfl
    · exact ⟨fun a => (hrow a).le, fun b => (hcol b).le⟩
    · exact ⟨fun a => by simpa [Matrix.transpose_apply] using (hcol a).le,
        fun b => by simpa [Matrix.transpose_apply] using (hrow b).le⟩
    · exact ⟨fun a => by simpa [Matrix.conjTranspose_apply] using (hcol a).le,
        fun b => by simpa [Matrix.conjTranspose_apply] using (hrow b).le⟩
    · exact ⟨fun a => by simpa [Matrix.map_apply] using (hrow a).le,
        fun b => by simpa [Matrix.map_apply] using (hcol b).le⟩
  exact ⟨fun a => kernel_row_sum_le_aux U V (fun a => (hrow a).le) hVr.1 a,
    fun b => kernel_col_sum_le_aux U V (fun b => (hcol b).le) hVr.2 b⟩

/-- Product of two nonnegative matrices, row version. -/
theorem prod_row_aux (N R : Matrix n n ℝ) (c : ℝ) (hc : 0 ≤ c) (hN : ∀ a b, 0 ≤ N a b)
    (hNr : ∀ a, ∑ b, N a b ≤ 1) (hR : ∀ a b, 0 ≤ R a b) (hRr : ∀ a, ∑ b, R a b ≤ 1)
    (hRe : ∀ a b, R a b ≤ c) :
    (∀ a b, 0 ≤ (N * R) a b) ∧ (∀ a, ∑ b, (N * R) a b ≤ 1) ∧ (∀ a b, (N * R) a b ≤ c) := by
  refine ⟨fun a b => Finset.sum_nonneg fun x _ => mul_nonneg (hN a x) (hR x b), ?_, ?_⟩
  · intro a
    calc ∑ b, (N * R) a b = ∑ b, ∑ x, N a x * R x b := by simp [Matrix.mul_apply]
      _ = ∑ x, ∑ b, N a x * R x b := Finset.sum_comm
      _ = ∑ x, N a x * ∑ b, R x b := by simp [Finset.mul_sum]
      _ ≤ ∑ x, N a x * 1 :=
          Finset.sum_le_sum fun x _ => mul_le_mul_of_nonneg_left (hRr x) (hN a x)
      _ = ∑ x, N a x := by simp
      _ ≤ 1 := hNr a
  · intro a b
    calc (N * R) a b = ∑ x, N a x * R x b := by simp [Matrix.mul_apply]
      _ ≤ ∑ x, N a x * c :=
          Finset.sum_le_sum fun x _ => mul_le_mul_of_nonneg_left (hRe x b) (hN a x)
      _ = (∑ x, N a x) * c := by rw [Finset.sum_mul]
      _ ≤ 1 * c := mul_le_mul_of_nonneg_right (hNr a) hc
      _ = c := one_mul c

/-- Product of two nonnegative matrices, column version. -/
theorem prod_col_aux (N R : Matrix n n ℝ) (c : ℝ) (hc : 0 ≤ c) (hN : ∀ a b, 0 ≤ N a b)
    (hNc : ∀ b, ∑ a, N a b ≤ 1) (hNe : ∀ a b, N a b ≤ c) (hR : ∀ a b, 0 ≤ R a b)
    (hRc : ∀ b, ∑ a, R a b ≤ 1) :
    (∀ a b, 0 ≤ (N * R) a b) ∧ (∀ b, ∑ a, (N * R) a b ≤ 1) ∧ (∀ a b, (N * R) a b ≤ c) := by
  refine ⟨fun a b => Finset.sum_nonneg fun x _ => mul_nonneg (hN a x) (hR x b), ?_, ?_⟩
  · intro b
    calc ∑ a, (N * R) a b = ∑ a, ∑ x, N a x * R x b := by simp [Matrix.mul_apply]
      _ = ∑ x, ∑ a, N a x * R x b := Finset.sum_comm
      _ = ∑ x, (∑ a, N a x) * R x b := by simp [Finset.sum_mul]
      _ ≤ ∑ x, 1 * R x b :=
          Finset.sum_le_sum fun x _ => mul_le_mul_of_nonneg_right (hNc x) (hR x b)
      _ = ∑ x, R x b := by simp
      _ ≤ 1 := hRc b
  · intro a b
    calc (N * R) a b = ∑ x, N a x * R x b := by simp [Matrix.mul_apply]
      _ ≤ ∑ x, c * R x b :=
          Finset.sum_le_sum fun x _ => mul_le_mul_of_nonneg_right (hNe a x) (hR x b)
      _ = c * ∑ x, R x b := by rw [Finset.mul_sum]
      _ ≤ c * 1 := mul_le_mul_of_nonneg_left (hRc b) hc
      _ = c := mul_one c

theorem list_prod_row_aux (c : ℝ) (hc : 0 ≤ c) :
    ∀ L : List (Matrix n n ℝ), L ≠ [] →
      (∀ N ∈ L, (∀ a b, 0 ≤ N a b) ∧ (∀ a, ∑ b, N a b ≤ 1) ∧ (∀ a b, N a b ≤ c)) →
      (∀ a b, 0 ≤ L.prod a b) ∧ (∀ a, ∑ b, L.prod a b ≤ 1) ∧ (∀ a b, L.prod a b ≤ c) := by
  intro L
  induction L with
  | nil => intro h; exact absurd rfl h
  | cons N L ih =>
    intro _ hall
    by_cases hL : L = []
    · subst hL
      simpa using hall N (by simp)
    · have hN := hall N (by simp)
      have hR := ih hL (fun M hM => hall M (by simp [hM]))
      rw [List.prod_cons]
      exact prod_row_aux N L.prod c hc hN.1 hN.2.1 hR.1 hR.2.1 hR.2.2

theorem list_prod_col_aux (c : ℝ) (hc : 0 ≤ c) :
    ∀ L : List (Matrix n n ℝ), L ≠ [] →
      (∀ N ∈ L, (∀ a b, 0 ≤ N a b) ∧ (∀ b, ∑ a, N a b ≤ 1) ∧ (∀ a b, N a b ≤ c)) →
      (∀ a b, 0 ≤ L.prod a b) ∧ (∀ b, ∑ a, L.prod a b ≤ 1) ∧ (∀ a b, L.prod a b ≤ c) := by
  intro L
  induction L with
  | nil => intro h; exact absurd rfl h
  | cons N L ih =>
    intro _ hall
    by_cases hL : L = []
    · subst hL
      simpa using hall N (by simp)
    · have hN := hall N (by simp)
      have hR := ih hL (fun M hM => hall M (by simp [hM]))
      rw [List.prod_cons]
      exact prod_col_aux N L.prod c hc hN.1 hN.2.1 hN.2.2 hR.1 hR.2.1

theorem ofFn_ne_nil_aux {k : ℕ} (hk : 0 < k) (M : Fin k → Matrix n n ℝ) :
    List.ofFn M ≠ [] := by
  intro h
  have := congrArg List.length h
  simp at this
  omega

theorem chain_product_row_aux (k : ℕ) (hk : 0 < k) (c : ℝ) (hc : 0 ≤ c)
    (M : Fin k → Matrix n n ℝ) (hnn : ∀ i a b, 0 ≤ M i a b)
    (hrow : ∀ i a, ∑ b, M i a b ≤ 1) (hent : ∀ i a b, M i a b ≤ c) :
    (∀ a, ∑ b, (List.ofFn M).prod a b ≤ 1) ∧ (∀ a b, (List.ofFn M).prod a b ≤ c) := by
  have h := list_prod_row_aux c hc (List.ofFn M) (ofFn_ne_nil_aux hk M) (by
    intro N hN
    obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hN
    exact ⟨hnn i, hrow i, hent i⟩)
  exact ⟨h.2.1, h.2.2⟩

theorem chain_product_col_aux (k : ℕ) (hk : 0 < k) (c : ℝ) (hc : 0 ≤ c)
    (M : Fin k → Matrix n n ℝ) (hnn : ∀ i a b, 0 ≤ M i a b)
    (hcol : ∀ i b, ∑ a, M i a b ≤ 1) (hent : ∀ i a b, M i a b ≤ c) :
    (∀ b, ∑ a, (List.ofFn M).prod a b ≤ 1) ∧ (∀ a b, (List.ofFn M).prod a b ≤ c) := by
  have h := list_prod_col_aux c hc (List.ofFn M) (ofFn_ne_nil_aux hk M) (by
    intro N hN
    obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hN
    exact ⟨hnn i, hcol i, hent i⟩)
  exact ⟨h.2.1, h.2.2⟩

end B

end StrongFreeness
