-- trureturing-ref: 8e62f57e9b701cb7f412e5dbda1405bc62fd836e
import Target
import HetyeiTarget.Bridge

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn
  simp only [HetyeiTarget.count_eq]
  exact Hetyei.flatBernoulli_sharp_threshold.1 n hn
