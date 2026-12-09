import Mathlib

open MvPolynomial

/-- Alternation under permutations of the vector arguments, with coordinates fixed. -/
def RouleuxAffineDeterminant.IsAlternating {r d : ℕ}
    (f : MvPolynomial (Fin r × Fin d) ℂ) : Prop :=
  ∀ σ : Equiv.Perm (Fin r),
    rename (Equiv.prodCongr σ (Equiv.refl _)) f = (((Equiv.Perm.sign σ : ℤ) : ℂ)) • f

/-- The determinant whose columns are the differences from the first vector. -/
noncomputable def RouleuxAffineDeterminant.affineDet (d : ℕ) :
    MvPolynomial (Fin (d + 1) × Fin d) ℂ :=
  Matrix.det (fun j k : Fin d => X (k.succ, j) - X (0, j))

/-- Vanishing for every first vector bounds the affine dimension of the remaining family. -/
def RouleuxAffineDeterminant.IsNondegenerate (d : ℕ)
    (ω : (Fin (d + 1) → Fin d → ℂ) → ℂ) : Prop :=
  ∀ x : Fin d → (Fin d → ℂ),
    (∀ x₀, ω (Fin.cons x₀ x) = 0) →
      Module.finrank ℂ (affineSpan ℂ (Set.range x)).direction ≤ d - 2

/-- Rouleux's two affine-determinant clauses in the bounded-total-degree polynomial reading. -/
def wishpool_target_prop : Prop :=
  (∀ d r, d + 2 ≤ r → ∀ f : MvPolynomial (Fin r × Fin d) ℂ,
    RouleuxAffineDeterminant.IsAlternating f → f.totalDegree ≤ d → f = 0) ∧
  (∀ d, RouleuxAffineDeterminant.IsAlternating (RouleuxAffineDeterminant.affineDet d) ∧
    (RouleuxAffineDeterminant.affineDet d).totalDegree ≤ d) ∧
  (∀ d (f : MvPolynomial (Fin (d + 1) × Fin d) ℂ),
    RouleuxAffineDeterminant.IsAlternating f → f.totalDegree ≤ d →
      ∃ c : ℂ, f = c • RouleuxAffineDeterminant.affineDet d) ∧
  (∀ d, 2 ≤ d →
    RouleuxAffineDeterminant.IsNondegenerate d
      (fun y => eval (fun p => y p.1 p.2) (RouleuxAffineDeterminant.affineDet d)))
