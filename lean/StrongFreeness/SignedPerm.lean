import StrongFreeness.Basic

/-! Helper lemmas for the signed-permutation group (D1 to D4). Imports `Basic` only. -/

open scoped BigOperators

namespace StrongFreeness

section D

variable {E : Type*} [Fintype E] {n : ℕ}

theorem numValues_le (x : E → Fin n) : numValues x ≤ n := by
  have := Finset.card_le_univ (Finset.univ.image x)
  simpa [numValues] using this

theorem ker_eq_iff_aux (x y : E → Fin n) :
    Setoid.ker x = Setoid.ker y ↔ ∀ e e', (x e = x e' ↔ y e = y e') := by
  constructor
  · intro h e e'
    have h1 : Setoid.ker x e e' ↔ Setoid.ker y e e' := by rw [h]
    simpa [Setoid.ker_def] using h1
  · intro h
    refine Setoid.ext fun e e' => ?_
    rw [Setoid.ker_def, Setoid.ker_def]
    exact h e e'

theorem exists_perm_aux (x y : E → Fin n) (h : Setoid.ker x = Setoid.ker y) :
    ∃ σ : Equiv.Perm (Fin n), σ ∘ x = y := by
  classical
  have hk := (ker_eq_iff_aux x y).1 h
  let I : Finset (Fin n) := Finset.univ.image x
  have hex : ∀ i : {i // i ∈ I}, ∃ e, x e = i.1 := fun i => by
    obtain ⟨e, _, he⟩ := Finset.mem_image.1 i.2
    exact ⟨e, he⟩
  let g : {i // i ∈ I} → Fin n := fun i => y (Classical.choose (hex i))
  have hg_spec : ∀ e (hi : x e ∈ I), g ⟨x e, hi⟩ = y e := by
    intro e hi
    have := Classical.choose_spec (hex ⟨x e, hi⟩)
    exact (hk _ e).1 this
  have hg_inj : Function.Injective g := by
    intro i j hij
    apply Subtype.ext
    have hi := Classical.choose_spec (hex i)
    have hj := Classical.choose_spec (hex j)
    have : x (Classical.choose (hex i)) = x (Classical.choose (hex j)) := (hk _ _).2 hij
    rw [← hi, ← hj]
    exact this
  let ee : {i // i ∈ I} ≃ ↥(Set.range g) := Equiv.ofInjective g hg_inj
  refine ⟨Equiv.extendSubtype (p := fun i => i ∈ I) (q := fun j => j ∈ Set.range g) ee, ?_⟩
  funext e'
  have hmem : x e' ∈ I := Finset.mem_image_of_mem x (Finset.mem_univ _)
  show (Equiv.extendSubtype (p := fun i => i ∈ I) (q := fun j => j ∈ Set.range g) ee) (x e') = y e'
  rw [Equiv.extendSubtype_apply_of_mem ee (x e') hmem]
  exact hg_spec e' hmem

theorem fix_count_aux (x : E → Fin n) :
    Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = x} = (n - numValues x).factorial := by
  classical
  let I : Finset (Fin n) := Finset.univ.image x
  have h1 : Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = x}
      = Fintype.card {σ : Equiv.Perm (Fin n) // ∀ a, ¬ (a ∉ I) → σ a = a} := by
    apply Fintype.card_congr
    refine Equiv.subtypeEquivRight fun σ => ?_
    constructor
    · intro h a ha
      have ha' : a ∈ I := not_not.1 ha
      obtain ⟨e, _, rfl⟩ := Finset.mem_image.1 ha'
      exact congrFun h e
    · intro h
      funext e
      exact h (x e) (not_not.2 (Finset.mem_image_of_mem x (Finset.mem_univ e)))
  have hc : Fintype.card {a : Fin n // a ∉ I} = n - numValues x := by
    rw [Fintype.card_subtype_compl, Fintype.card_fin, Fintype.card_coe]
    rfl
  rw [h1, ← Fintype.card_congr (Equiv.Perm.subtypeEquivSubtypePerm (fun a => a ∉ I)),
    Fintype.card_perm, hc]

theorem transport_count_eq_aux (x y : E → Fin n) (h : Setoid.ker x = Setoid.ker y) :
    Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} = (n - numValues x).factorial := by
  obtain ⟨σ0, h0⟩ := exists_perm_aux x y h
  rw [← fix_count_aux x]
  apply Fintype.card_congr
  refine Equiv.subtypeEquiv (Equiv.mulLeft σ0⁻¹) fun σ => ?_
  have key : ∀ e, ((σ0⁻¹ * σ) (x e) = x e ↔ σ (x e) = y e) := by
    intro e
    have h2 : σ0 (x e) = y e := congrFun h0 e
    rw [Equiv.Perm.mul_apply, Equiv.Perm.inv_eq_iff_eq, h2]
  constructor
  · intro hσ
    funext e
    exact (key e).2 (congrFun hσ e)
  · intro hσ
    funext e
    exact (key e).1 (congrFun hσ e)

theorem transport_count_ne_aux (x y : E → Fin n) (h : Setoid.ker x ≠ Setoid.ker y) :
    Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} = 0 := by
  refine Fintype.card_eq_zero_iff.2 ⟨fun ⟨σ, hσ⟩ => h ?_⟩
  subst hσ
  exact (ker_eq_iff_aux _ _).2 fun e e' => σ.injective.eq_iff.symm

theorem fact_mul_desc_aux (x : E → Fin n) :
    ((n - numValues x).factorial : ℝ) * (n.descFactorial (numValues x) : ℝ) = n.factorial := by
  exact_mod_cast Nat.factorial_mul_descFactorial (numValues_le x)

theorem transport_avg_eq_aux (x y : E → Fin n) (h : Setoid.ker x = Setoid.ker y) :
    (Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} : ℝ) / (n.factorial : ℝ)
      = 1 / (n.descFactorial (numValues x) : ℝ) := by
  rw [transport_count_eq_aux x y h, ← fact_mul_desc_aux x]
  have h1 : ((n - numValues x).factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  have h2 : (n.descFactorial (numValues x) : ℝ) ≠ 0 := by
    intro h0
    have := fact_mul_desc_aux x
    rw [h0, mul_zero] at this
    exact (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero n)) this.symm
  field_simp

theorem transport_avg_ne_aux (x y : E → Fin n) (h : Setoid.ker x ≠ Setoid.ker y) :
    (Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} : ℝ) / (n.factorial : ℝ) = 0 := by
  rw [transport_count_ne_aux x y h]
  simp

section Sign

variable {S : Type*} [Fintype S] [DecidableEq S]

theorem prod_regroup_aux (T : E → Finset S) (x : E → Fin n) (F : S → Fin n → ℝ) :
    ∏ e, ∏ s ∈ T e, F s (x e) = ∏ s, ∏ ℓ : Fin n,
      F s ℓ ^ (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card := by
  classical
  have h1 : ∀ e, ∏ s ∈ T e, F s (x e) = ∏ s, (if s ∈ T e then F s (x e) else 1) := by
    intro e
    rw [Finset.prod_ite_mem, Finset.univ_inter]
  simp_rw [h1]
  rw [Finset.prod_comm]
  refine Finset.prod_congr rfl fun s _ => ?_
  refine (Finset.prod_fiberwise Finset.univ x
    (fun e => if s ∈ T e then F s (x e) else 1)).symm.trans ?_
  refine Finset.prod_congr rfl fun ℓ _ => ?_
  have h2 : ∏ e ∈ Finset.univ.filter (fun e => x e = ℓ), (if s ∈ T e then F s (x e) else 1)
      = ∏ e ∈ Finset.univ.filter (fun e => x e = ℓ), (if s ∈ T e then F s ℓ else 1) :=
    Finset.prod_congr rfl fun e he => by rw [(Finset.mem_filter.1 he).2]
  rw [h2, Finset.prod_ite, Finset.prod_const_one, mul_one, Finset.prod_const, Finset.filter_filter]

theorem bool_sum_aux (k : ℕ) : ∑ b : Bool, sgn b ^ k = 1 + (-1 : ℝ) ^ k := by
  rw [Fintype.sum_bool]
  simp [sgn]

theorem sign_sum_aux (c : S → Fin n → ℕ) :
    ∑ ε : S → Fin n → Bool, ∏ s, ∏ ℓ, sgn (ε s ℓ) ^ c s ℓ
      = ∏ s, ∏ ℓ : Fin n, (1 + (-1 : ℝ) ^ c s ℓ) := by
  classical
  have h1 : ∀ s, ∏ ℓ : Fin n, ∑ b : Bool, sgn b ^ c s ℓ
      = ∑ ε' : Fin n → Bool, ∏ ℓ, sgn (ε' ℓ) ^ c s ℓ := by
    intro s
    have := Finset.prod_univ_sum (fun _ : Fin n => (Finset.univ : Finset Bool))
      (fun ℓ b => sgn b ^ c s ℓ)
    rw [Fintype.piFinset_univ] at this
    exact this
  have h2 := Finset.prod_univ_sum (fun _ : S => (Finset.univ : Finset (Fin n → Bool)))
    (fun s ε' => ∏ ℓ, sgn (ε' ℓ) ^ c s ℓ)
  simp only [Fintype.piFinset_univ] at h2
  calc ∑ ε : S → Fin n → Bool, ∏ s, ∏ ℓ, sgn (ε s ℓ) ^ c s ℓ
      = ∏ s, ∑ ε' : Fin n → Bool, ∏ ℓ, sgn (ε' ℓ) ^ c s ℓ := h2.symm
    _ = ∏ s, ∏ ℓ : Fin n, ∑ b : Bool, sgn b ^ c s ℓ :=
        Finset.prod_congr rfl fun s _ => (h1 s).symm
    _ = ∏ s, ∏ ℓ : Fin n, (1 + (-1 : ℝ) ^ c s ℓ) := by
        refine Finset.prod_congr rfl fun s _ => Finset.prod_congr rfl fun ℓ _ => ?_
        exact bool_sum_aux _

theorem sign_avg_of_even_aux (T : E → Finset S) (x : E → Fin n)
    (h : ∀ (ℓ : Fin n) (s : S), Even (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card) :
    (1 / (2 : ℝ) ^ (Fintype.card S * n)) *
      ∑ ε : S → Fin n → Bool, ∏ e, ∏ s ∈ T e, sgn (ε s (x e)) = 1 := by
  classical
  have e1 : ∑ ε : S → Fin n → Bool, ∏ e, ∏ s ∈ T e, sgn (ε s (x e))
      = ∑ ε : S → Fin n → Bool, ∏ s, ∏ ℓ : Fin n, sgn (ε s ℓ) ^
          (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card :=
    Finset.sum_congr rfl fun ε _ => prod_regroup_aux T x (fun s ℓ => sgn (ε s ℓ))
  rw [e1, sign_sum_aux (fun s ℓ => (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card)]
  have e2 : ∀ s : S, ∀ ℓ : Fin n,
      (1 + (-1 : ℝ) ^ (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card) = 2 := by
    intro s ℓ
    rw [(h ℓ s).neg_one_pow]
    norm_num
  simp only [e2, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [← pow_mul, mul_comm n, one_div, inv_mul_cancel₀ (pow_ne_zero _ two_ne_zero)]

theorem sign_avg_of_not_even_aux (T : E → Finset S) (x : E → Fin n)
    (h : ¬ ∀ (ℓ : Fin n) (s : S),
      Even (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card) :
    (1 / (2 : ℝ) ^ (Fintype.card S * n)) *
      ∑ ε : S → Fin n → Bool, ∏ e, ∏ s ∈ T e, sgn (ε s (x e)) = 0 := by
  classical
  push_neg at h
  obtain ⟨ℓ, s, hodd⟩ := h
  have e1 : ∑ ε : S → Fin n → Bool, ∏ e, ∏ s ∈ T e, sgn (ε s (x e))
      = ∑ ε : S → Fin n → Bool, ∏ s, ∏ ℓ : Fin n, sgn (ε s ℓ) ^
          (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card :=
    Finset.sum_congr rfl fun ε _ => prod_regroup_aux T x (fun s ℓ => sgn (ε s ℓ))
  have hz : ∏ s, ∏ ℓ : Fin n,
      (1 + (-1 : ℝ) ^ (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card) = 0 := by
    refine Finset.prod_eq_zero (Finset.mem_univ s) (Finset.prod_eq_zero (Finset.mem_univ ℓ) ?_)
    rw [(show Odd _ from by first | exact hodd | exact Nat.not_even_iff_odd.1 hodd).neg_one_pow]
    norm_num
  rw [e1, sign_sum_aux (fun s ℓ => (Finset.univ.filter (fun e => x e = ℓ ∧ s ∈ T e)).card), hz]
  simp

end Sign

open Classical in
theorem perm_factorization_aux (F G : (E → Fin n) → ℂ) :
    (1 / (n.factorial : ℂ)) * ∑ σ : Equiv.Perm (Fin n), ∑ x : E → Fin n, F x * G (σ ∘ x)
      = ∑ x : E → Fin n, F x * ((1 / (n.descFactorial (numValues x) : ℂ)) *
          ∑ y ∈ Finset.univ.filter (fun y : E → Fin n => Setoid.ker y = Setoid.ker x), G y) := by
  have hper : ∀ x : E → Fin n, ∑ σ : Equiv.Perm (Fin n), G (σ ∘ x)
      = ((n - numValues x).factorial : ℂ) *
        ∑ y ∈ Finset.univ.filter (fun y : E → Fin n => Setoid.ker y = Setoid.ker x), G y := by
    intro x
    have e1 : ∑ σ : Equiv.Perm (Fin n), G (σ ∘ x)
        = ∑ y : E → Fin n, ((Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} : ℕ) : ℂ) * G y := by
      refine (Finset.sum_fiberwise Finset.univ (fun σ : Equiv.Perm (Fin n) => σ ∘ x)
        (fun σ => G (σ ∘ x))).symm.trans ?_
      refine Finset.sum_congr rfl fun y _ => ?_
      have hc : ∑ σ ∈ Finset.univ.filter (fun σ : Equiv.Perm (Fin n) => σ ∘ x = y), G (σ ∘ x)
          = ∑ σ ∈ Finset.univ.filter (fun σ : Equiv.Perm (Fin n) => σ ∘ x = y), G y :=
        Finset.sum_congr rfl fun σ hσ => by
          have h' : σ ∘ x = y := (Finset.mem_filter.1 hσ).2
          rw [h']
      refine hc.trans ?_
      rw [Finset.sum_const, nsmul_eq_mul, Fintype.card_subtype]
    have e2 : ∀ y : E → Fin n, ((Fintype.card {σ : Equiv.Perm (Fin n) // σ ∘ x = y} : ℕ) : ℂ) * G y
        = if Setoid.ker y = Setoid.ker x then ((n - numValues x).factorial : ℂ) * G y else 0 := by
      intro y
      by_cases h : Setoid.ker y = Setoid.ker x
      · rw [if_pos h, transport_count_eq_aux x y h.symm]
      · rw [if_neg h, transport_count_ne_aux x y (fun h' => h h'.symm)]
        simp
    rw [e1]
    simp_rw [e2]
    rw [← Finset.sum_filter, Finset.mul_sum]
  have hratio : ∀ x : E → Fin n, (1 / (n.factorial : ℂ)) * ((n - numValues x).factorial : ℂ)
      = 1 / (n.descFactorial (numValues x) : ℂ) := by
    intro x
    have hc : ((n.factorial : ℕ) : ℂ)
        = ((n - numValues x).factorial : ℂ) * (n.descFactorial (numValues x) : ℂ) := by
      exact_mod_cast (Nat.factorial_mul_descFactorial (numValues_le x)).symm
    have hne1 : ((n - numValues x).factorial : ℂ) ≠ 0 :=
      Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
    have hne2 : (n.descFactorial (numValues x) : ℂ) ≠ 0 := by
      intro h0
      rw [h0, mul_zero] at hc
      exact (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero n)) hc
    rw [hc]
    field_simp
  rw [Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [← Finset.mul_sum, hper x, ← hratio x]
  ring

end D

end StrongFreeness
