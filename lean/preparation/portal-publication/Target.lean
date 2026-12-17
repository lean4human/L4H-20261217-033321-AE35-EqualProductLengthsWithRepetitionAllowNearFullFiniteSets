import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∃ A : Finset ℕ,
        A ⊆ Finset.Icc 1 N ∧
        (1 - ε) * (N : ℝ) ≤ (A.card : ℝ) ∧
        ∀ xs ys : List ℕ,
          xs ≠ [] → ys ≠ [] →
          (∀ a ∈ xs, a ∈ A) → (∀ b ∈ ys, b ∈ A) →
          xs.prod = ys.prod → xs.length = ys.length
