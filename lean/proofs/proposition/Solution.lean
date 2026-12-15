import Target
import Erdos289Split
import Erdos289Positive

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 Erdos289.erdos_289
  refine ⟨max N 2, ?_⟩
  intro k hk
  obtain ⟨I, hlen, hsep, hsum⟩ := hN k (le_trans (le_max_left _ _) hk)
  have hp := positiveStarts (le_trans (le_max_right _ _) hk) I hlen hsum
  refine ⟨I, fun i => ⟨hp i, hlen i⟩, hsep, ?_⟩
  simpa only [one_div] using hsum
