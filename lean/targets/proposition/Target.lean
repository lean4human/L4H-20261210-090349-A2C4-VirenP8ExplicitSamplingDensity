import Mathlib

open MeasureTheory Set

/-- The complex adjacency matrix of the path on the vertices `0, …, 7`. -/
def VirenP8DensityTarget.adjacency : Matrix (Fin 8) (Fin 8) ℂ :=
  Matrix.of fun u v => if u.val + 1 = v.val ∨ v.val + 1 = u.val then 1 else 0

/-- The explicit density, its cosine moments, and uniform average mixing on the path. -/
def wishpool_target_prop : Prop :=
  ∃ (a b eta : ℝ) (density : ℝ → ℝ),
    a = 2 * Real.cos (2 * Real.pi / 9) ∧
    b = 2 * Real.cos (4 * Real.pi / 9) ∧
    eta = 1 / 1024 ∧
    (∀ t : ℝ, density t =
      2 * ((1 / 1024 : ℝ) / Real.pi) * Real.sinc ((1 / 1024 : ℝ) * t) ^ 2 *
        ((1 - (Real.cos (2 * (a * t) + b * t) + Real.cos (a * t + 2 * (b * t)) +
                 Real.cos (a * t - b * t)) / 4) *
         (1 - (Real.cos (a * t + b * t - t) + Real.cos (a * t + t) +
                 Real.cos (b * t + t)) / 3))) ∧
    (∀ t : ℝ, 0 ≤ density t) ∧
    ContDiffOn ℝ ⊤ density (Ioi 0) ∧
    IntegrableOn density (Ioi 0) ∧
    (∫ t in Ioi (0 : ℝ), density t) = 1 ∧
    (∀ r s : Fin 8, (∫ t in Ioi (0 : ℝ), density t *
      Real.cos ((2 * Real.cos (((r.val : ℝ) + 1) * Real.pi / 9) -
                 2 * Real.cos (((s.val : ℝ) + 1) * Real.pi / 9)) * t)) =
      if r = s then 1 else if r.val % 2 = s.val % 2 then -(1 / 8 : ℝ) else 0) ∧
    (∀ u v : Fin 8, (∫ t in Ioi (0 : ℝ), density t *
      Complex.normSq ((NormedSpace.exp (((t : ℂ) * Complex.I) • VirenP8DensityTarget.adjacency)) u v)) =
        1 / 8)
