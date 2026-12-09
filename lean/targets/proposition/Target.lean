import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open scoped Matrix

/-- The matrix `I - W` in Liu's equation (3), at a binary non-edge matrix `N`. -/
noncomputable def liuCtlnMatrix {n : ℕ} (N : Matrix (Fin n) (Fin n) ℝ) (ε δ : ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  ε • (1 : Matrix (Fin n) (Fin n) ℝ) + Matrix.of (fun _ _ => 1 - ε) + (δ + ε) • N

/-- Global nondegeneracy with unit drive, including the Cramer determinants. -/
def liuCtlnNondegenerate {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ s : Finset (Fin n), s.Nonempty →
    let B : Matrix ↥s ↥s ℝ := A.submatrix (fun i : ↥s => i.val) (fun j : ↥s => j.val)
    B.det ≠ 0 ∧ ∀ j : ↥s, (B.updateCol j (fun _ => 1)).det ≠ 0

/-- The complex spectrum lies in the open right half-plane. -/
def liuCtlnPositiveStable {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∀ z : ℂ, z.re ≤ 0 → (z • (1 : Matrix (Fin n) (Fin n) ℂ) - A).det ≠ 0

/-- An exact-size, nondegenerate, non-clique CTLN with a stable full-support fixed point. -/
def liuCtlnHasWitness (n : ℕ) (q : ℝ) : Prop :=
  1 < q ∧
    ∃ N : Matrix (Fin n) (Fin n) ℝ,
      (∀ i j, N i j = 0 ∨ N i j = 1) ∧
      (∀ i, N i i = 0) ∧
      (∃ target source, target ≠ source ∧ N target source = 1) ∧
      ∃ ε δ : ℝ, 0 < ε ∧ ε < 1 ∧ 0 < δ ∧ ε < δ / (1 + δ) ∧
        δ * (1 - ε) / ε = q ∧
        let A := liuCtlnMatrix N ε δ
        (∃ x : Fin n → ℝ, (∀ i, 0 < x i) ∧ A *ᵥ x = 1) ∧
        liuCtlnPositiveStable (A.map Complex.ofReal) ∧ liuCtlnNondegenerate A

/-- Section 5 of arXiv:2612.00072v2, the logarithmic lower-bound question. -/
def wishpool_target_prop : Prop :=
  ∃ a : ℝ, 0 < a ∧ ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
    ∃ q : ℝ, a * Real.log (n : ℝ) ≤ q ∧ liuCtlnHasWitness n q
