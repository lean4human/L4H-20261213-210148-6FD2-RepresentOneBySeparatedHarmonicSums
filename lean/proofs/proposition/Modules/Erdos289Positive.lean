import Mathlib

open Finset

theorem positiveStarts {k : ℕ} (hk : 2 ≤ k) (I : Fin k → ℕ × ℕ)
    (hlen : ∀ i, (I i).1 < (I i).2)
    (hsum : ∑ i, ∑ n ∈ Icc (I i).1 (I i).2, (n⁻¹ : ℚ) = 1) :
    ∀ i, 0 < (I i).1 := by
  let w := fun i => ∑ n ∈ Icc (I i).1 (I i).2, (n⁻¹ : ℚ)
  have hw (j : Fin k) : 0 < w j := by
    have h := hlen j
    apply Finset.sum_pos' (fun _ _ => by positivity)
    exact ⟨(I j).2, Finset.mem_Icc.mpr ⟨h.le, le_rfl⟩,
      inv_pos.mpr (by exact_mod_cast Nat.zero_lt_of_lt h)⟩
  intro i
  by_contra hi
  have hl := hlen i
  have hone : 1 ≤ w i := by
    have hmem : 1 ∈ Icc (I i).1 (I i).2 := Finset.mem_Icc.mpr (by omega)
    simpa using (Finset.single_le_sum (f := fun n : ℕ => (n⁻¹ : ℚ))
      (fun _ _ => by positivity) hmem)
  let j : Fin k := if i.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩
  have hne : i ≠ j := by
    intro hij
    have he := congrArg Fin.val hij
    dsimp [j] at he
    split at he <;> simp at he <;> omega
  have hpair := Finset.sum_le_sum_of_subset_of_nonneg
    (f := w) (Finset.subset_univ ({i,j} : Finset (Fin k))) (fun a _ _ => (hw a).le)
  rw [Finset.sum_pair hne] at hpair
  change ∑ i, w i = 1 at hsum
  linarith [hw j]
