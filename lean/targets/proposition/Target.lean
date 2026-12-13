import Mathlib

def wishpool_target_prop : Prop := (
∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
  ∃ I : Fin k → ℕ × ℕ,
    (∀ i : Fin k, 0 < (I i).1 ∧ (I i).1 < (I i).2) ∧
    (∀ i j : Fin k, i ≠ j →
      (I i).2 + 1 < (I j).1 ∨ (I j).2 + 1 < (I i).1) ∧
    Finset.sum Finset.univ (fun i : Fin k =>
      Finset.sum (Finset.Icc (I i).1 (I i).2) (fun n : ℕ => (1 : ℚ) / (n : ℚ))) = 1
)
