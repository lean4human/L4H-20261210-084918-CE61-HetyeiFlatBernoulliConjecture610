import Mathlib

/-- Index `i` represents position `i + 1`. Each digit is stored one below its paper value. -/
private abbrev FlatBernoulliWord (n : ℕ) := (i : Fin n) → Fin (i.val + 1)

/-- A losing word has no legal move to a losing prefix. -/
private def flatBernoulliKernel (n : ℕ) (u : FlatBernoulliWord n) : Prop :=
  ∀ m : Fin n, 0 < m.val →
    (∀ j : Fin n, m.val < j.val → (u m).val < (u j).val) →
    ¬ flatBernoulliKernel m.val (fun i => u ⟨i.val, i.isLt.trans m.isLt⟩)
termination_by n
decreasing_by exact m.isLt

private noncomputable def flatBernoulliKernelCount (n : ℕ) : ℕ :=
  Nat.card {u : FlatBernoulliWord n // flatBernoulliKernel n u}

/-- Hetyei's Conjecture 6.10 for every rank at least twelve. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 12 ≤ n → n * flatBernoulliKernelCount (n - 1) > flatBernoulliKernelCount n
