import Mathlib.Tactic
import Mathlib

/-!
# Shared imports and definitions for the Tier A formalization
-/

open scoped BigOperators

namespace StrongFreeness

section Norms

variable {m n : Type*} [Fintype m] [Fintype n]

/-- Operator norm of a complex matrix for the Euclidean (L2) norms on both sides. This is the norm
`Matrix.instL2OpNormedAddCommGroup`, used without opening the scoped instance, so that it can sit
next to the Frobenius norm. -/
noncomputable def opNorm [DecidableEq n] (A : Matrix m n ℂ) : ℝ :=
  letI : NormedAddCommGroup (Matrix m n ℂ) := Matrix.instL2OpNormedAddCommGroup
  ‖A‖

/-- Frobenius norm of a complex matrix: `sqrt (∑ |A i j|^2)`. -/
noncomputable def frobNorm (A : Matrix m n ℂ) : ℝ :=
  Real.sqrt (∑ i, ∑ j, ‖A i j‖ ^ 2)

/-- Euclidean norm of a complex vector: `sqrt (∑ |v i|^2)`. -/
noncomputable def vecNorm (v : m → ℂ) : ℝ :=
  Real.sqrt (∑ i, ‖v i‖ ^ 2)

end Norms

section Fourier

/-- `ω = exp (2 π i / n)`. -/
noncomputable def omega (n : ℕ) : ℂ := Complex.exp (2 * Real.pi * Complex.I / n)

/-- The unitary discrete Fourier matrix `F j k = n^(-1/2) ω^(j k)`, indices `Fin n` (0-based). -/
noncomputable def dft (n : ℕ) : Matrix (Fin n) (Fin n) ℂ :=
  fun j k => ((Real.sqrt n : ℝ) : ℂ)⁻¹ * omega n ^ ((j : ℕ) * (k : ℕ))

/-- The normalized all-ones vector `n^(-1/2) (1, ..., 1)`. -/
noncomputable def onesVec (n : ℕ) : Fin n → ℂ := fun _ => ((Real.sqrt n : ℝ) : ℂ)⁻¹

/-- The coordinate projection onto the first `n / 4` coordinates (`m = ⌊n/4⌋`), as a diagonal
0/1 matrix. -/
def quarterProj (n : ℕ) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.diagonal fun i => if (i : ℕ) < n / 4 then 1 else 0

/-- Permutation matrix with the convention `permW σ *ᵥ e_k = e_(σ k)`, that is
`permW σ i k = 1` iff `i = σ k`. (Mathlib's `Equiv.Perm.permMatrix σ` has `e_k ↦ e_(σ⁻¹ k)`, so
we use `σ⁻¹`.) -/
def permW {n : ℕ} (σ : Equiv.Perm (Fin n)) : Matrix (Fin n) (Fin n) ℂ :=
  (σ⁻¹).permMatrix ℂ

end Fourier

/-- The sign `±1` attached to a `Bool`. -/
def sgn (b : Bool) : ℝ := if b then 1 else -1

/-- Number of distinct labels used by `x`: the cardinality of its image. -/
def numValues {E : Type*} [Fintype E] {n : ℕ} (x : E → Fin n) : ℕ :=
  (Finset.univ.image x).card

end StrongFreeness
