import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-- The integer coefficient of √(-3) in the product over 0 ≤ k ≤ n, OEIS A363412. -/
def BalaA363412TypeTwo.coordinate (n : ℕ) : ℤ :=
  (∏ k ∈ Finset.range (n + 1), (⟨1, (k : ℤ)⟩ : ℤ√(-3))).im

/-- The valuation divided by the positive term index tends to a finite positive slope. -/
def BalaA363412TypeTwo.hasPositiveSlope (p : ℕ) : Prop :=
  ∃ c : ℝ, 0 < c ∧
    Filter.Tendsto
      (fun n : ℕ => (padicValInt p (BalaA363412TypeTwo.coordinate (n + 1)) : ℝ) /
        ((n : ℝ) + 1))
      Filter.atTop (nhds c)

/-- Bala's classification of the type 2 primes for A363412. -/
def wishpool_target_prop : Prop :=
  ∀ p : ℕ, Nat.Prime p →
    (BalaA363412TypeTwo.hasPositiveSlope p ↔ p = 2 ∨ p % 6 = 1)
