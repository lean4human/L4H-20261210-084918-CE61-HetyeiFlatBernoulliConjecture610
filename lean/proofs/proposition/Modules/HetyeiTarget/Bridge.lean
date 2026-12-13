import Target
import D5.S3.Combinatorics.Games.HetyeiFlatBernoulli.Threshold

open private flatBernoulliKernel flatBernoulliKernel.eq_def flatBernoulliKernelCount from Target

namespace HetyeiTarget

private theorem losing_iff_kernel (n : ℕ) (u : (i : Fin n) → Fin (i.val + 1)) :
    Hetyei.Losing n u ↔ flatBernoulliKernel n u := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [Hetyei.Losing.eq_def n u, flatBernoulliKernel.eq_def n u]
    constructor
    · intro h m hm hcmp hkernel
      have hlegal : Hetyei.Legal u m.val := by
        refine ⟨hm, m.isLt, fun j hj hjn => ?_⟩
        simpa [Hetyei.digit, m.isLt, hjn] using hcmp ⟨j, hjn⟩ hj
      exact h m.val hlegal ((ih m.val m.isLt _).mpr hkernel)
    · intro h m hm hlose
      have hcmp (j : Fin n) (hj : m < j.val) :
          (u ⟨m, hm.2.1⟩).val < (u j).val := by
        simpa [Hetyei.digit, hm.2.1, j.isLt] using hm.2.2 j.val hj j.isLt
      exact h ⟨m, hm.2.1⟩ hm.1 hcmp ((ih m hm.2.1 _).mp hlose)

theorem count_eq (n : ℕ) : flatBernoulliKernelCount n = Hetyei.kappa n := by
  classical
  rw [Hetyei.kappa, ← Nat.card_eq_fintype_card]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun u => (losing_iff_kernel n u).symm)

end HetyeiTarget
