import Mathlib

def wishpool_target_prop : Prop :=
  ∃ f : ℂ → ℂ,
    let count : ℝ → ℕ := fun r =>
      Set.ncard {z : ℂ | ‖z‖ = r ∧ ∀ w : ℂ, ‖w‖ = r → ‖f w‖ ≤ ‖f z‖}
    Differentiable ℂ f ∧
      (¬ ∃ (c : ℂ) (n : ℕ), ∀ z : ℂ, f z = c * z ^ n) ∧
      (∀ (N : ℕ) (R : ℝ), ∃ r : ℝ, 0 < r ∧ R < r ∧ N ≤ count r)
