import Mathlib.Probability.Moments.Basic

open MeasureTheory

/-- The standardized moment of the mean-zero, variance-one two-point law on
`{-d, d⁻¹}`, with `d > 0`. This is Eq. (43) with `z = d⁻¹`. -/
noncomputable def MeerWeeks.twoPointMoment (n : ℕ) (d : ℝ) : ℝ :=
  ((-d) ^ n + d ^ 2 * (d⁻¹) ^ n) / (1 + d ^ 2)

/-- At every feasible standardized interval `[-a, b]`, a two-point law
attains a bound specified by `rel` against all laws with the same moments. -/
def MeerWeeks.HasTwoPointBound (n : ℕ) (rel : ℝ → ℝ → Prop) : Prop :=
  ∀ a b : ℝ, 0 < a → 0 < b → 1 ≤ a * b →
    ∃ d ∈ Set.Icc b⁻¹ a, ∀ (P : Measure ℝ) [IsProbabilityMeasure P],
      (∀ᵐ x ∂P, -a ≤ x ∧ x ≤ b) →
      (∫ x : ℝ, x ∂P) = 0 → (∫ x : ℝ, x ^ 2 ∂P) = 1 →
      rel (MeerWeeks.twoPointMoment n d) (∫ x : ℝ, x ^ n ∂P)

/-- Classify lower and upper two-point extremality in every order above skewness. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    MeerWeeks.HasTwoPointBound n (· ≤ ·) ∧
      (MeerWeeks.HasTwoPointBound n (· ≥ ·) ↔ Odd n)
