import Mathlib

def euclideanRamseyAvoidance (redLength blueLength : ℕ) (blueSpacing : ℝ) : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ color : EuclideanSpace ℝ (Fin n) → Bool,
      (∀ a d, ‖d‖ = 1 → ∃ j : Fin redLength, color (a + j.val • d) = false) ∧
      (∀ a d, ‖d‖ = blueSpacing → ∃ j : Fin blueLength, color (a + j.val • d) = true)

def ramseyTwentyOne : Prop :=
  ∀ α : ℝ, 0 < α →
    α^2 ≠ 1/4 → α^2 ≠ 1/9 → α^2 ≠ 2/15 → α^2 ≠ 3/4 →
    euclideanRamseyAvoidance 3 21 α

def wishpool_target_prop : Prop :=
  ramseyTwentyOne
