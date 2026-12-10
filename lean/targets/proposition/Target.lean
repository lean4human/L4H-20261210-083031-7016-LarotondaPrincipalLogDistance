import Mathlib

open scoped Matrix.Norms.L2Operator ENNReal ContDiff
open MeasureTheory

/-- The norm is defined on ambient matrices. Its norm laws apply on the skew-Hermitian subspace. -/
def LarotondaPrincipalLogDistanceTarget.IsAdInvariantFinsler {n : ℕ} (F : (Matrix (Fin n) (Fin n) ℂ) → ℝ) : Prop :=
  F 0 = 0 ∧
  (∀ z : (Matrix (Fin n) (Fin n) ℂ), z ∈ skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) → 0 ≤ F z) ∧
  (∀ z : (Matrix (Fin n) (Fin n) ℂ), z ∈ skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) → (F z = 0 ↔ z =
      0)) ∧
  (∀ x y : (Matrix (Fin n) (Fin n) ℂ), x ∈ skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) → y ∈
      skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) →
    F (x + y) ≤ F x + F y) ∧
  (∀ (r : ℝ) (z : (Matrix (Fin n) (Fin n) ℂ)), 0 ≤ r → z ∈ skewAdjoint ((Matrix (Fin n) (Fin n)
      ℂ)) →
    F (r • z) = r * F z) ∧
  (∀ (u z : (Matrix (Fin n) (Fin n) ℂ)), u ∈ Matrix.unitaryGroup (Fin n) ℂ →
    z ∈ skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) → F (u * z * star u) = F z) ∧
  (∀ z : (Matrix (Fin n) (Fin n) ℂ), z ∈ skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) →
      ‖Matrix.toEuclideanCLM (n := Fin n) (𝕜 := ℂ) z‖ ≤ F z)

/-- The curve is continuous on the unit interval and smooth on each piece of a finite partition. -/
def LarotondaPrincipalLogDistanceTarget.PiecewiseSmooth {n : ℕ} (γ : ℝ → (Matrix (Fin n) (Fin n) ℂ)) : Prop :=
  ContinuousOn γ (Set.Icc (0 : ℝ) 1) ∧
  ∃ (m : ℕ) (τ : Fin (m + 1) → ℝ),
    τ 0 = 0 ∧ τ (Fin.last m) = 1 ∧ StrictMono τ ∧
    ∀ j : Fin m, ContDiffOn ℝ ∞ γ (Set.Icc (τ j.castSucc) (τ j.succ))

/-- The indicated endpoints and unitarity hold on the unit interval. -/
def LarotondaPrincipalLogDistanceTarget.IsCurve {n : ℕ} (u v : (Matrix (Fin n) (Fin n) ℂ)) (γ : ℝ → (Matrix (Fin n) (Fin n) ℂ)) : Prop
    :=
  LarotondaPrincipalLogDistanceTarget.PiecewiseSmooth γ ∧ γ 0 = u ∧ γ 1 = v ∧
  ∀ t : ℝ, t ∈ Set.Icc (0 : ℝ) 1 → γ t ∈ Matrix.unitaryGroup (Fin n) ℂ

/-- Integrate the norm of the left logarithmic velocity. The adjoint is the inverse along a unitary curve. -/
noncomputable def LarotondaPrincipalLogDistanceTarget.curveLength {n : ℕ} (F : (Matrix (Fin n) (Fin n) ℂ) → ℝ) (γ : ℝ → (Matrix (Fin
    n) (Fin n) ℂ)) : ℝ≥0∞ :=
  ∫⁻ t in Set.Icc (0 : ℝ) 1,
    ENNReal.ofReal (F (star (γ t) * deriv γ t))

/-- Take the infimum of all admissible lengths in the direction from u to v. -/
noncomputable def LarotondaPrincipalLogDistanceTarget.rectifiableDistance {n : ℕ} (F : (Matrix (Fin n) (Fin n) ℂ) → ℝ) (u v : (Matrix
    (Fin n) (Fin n) ℂ)) : ℝ≥0∞ :=
  sInf {L : ℝ≥0∞ | ∃ γ : ℝ → (Matrix (Fin n) (Fin n) ℂ), LarotondaPrincipalLogDistanceTarget.IsCurve u v γ ∧ L = LarotondaPrincipalLogDistanceTarget.curveLength F γ}

/-- The conjecture after Proposition 4.3 in Larotonda, arXiv:2610.31535v1, p. 7. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∀ F : (Matrix (Fin n) (Fin n) ℂ) → ℝ, LarotondaPrincipalLogDistanceTarget.IsAdInvariantFinsler F →
      ∀ z : (Matrix (Fin n) (Fin n) ℂ), z ∈ skewAdjoint ((Matrix (Fin n) (Fin n) ℂ)) →
          ‖Matrix.toEuclideanCLM (n := Fin n) (𝕜 := ℂ) z‖ ≤ Real.pi →
        LarotondaPrincipalLogDistanceTarget.rectifiableDistance F 1 (NormedSpace.exp z) = ENNReal.ofReal (F z)
