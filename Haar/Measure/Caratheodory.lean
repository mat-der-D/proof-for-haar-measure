module

public import Haar.Measure.Basic

/-! From splitting sets for an outer measure to a bundled measure. -/

@[expose] public section

open MeasureTheory

namespace Haar

variable {X : Type*}

/-- Cutting any test set by a splitting set preserves its outer mass. -/
def SplitsOuter (m : OuterMeasure X) (A : Set X) : Prop :=
  ∀ E : Set X, m E = m (E ∩ A) + m (E \ A)

/-- The splitting sets for an outer measure form a sigma-algebra. -/
theorem exists_split_sigmaAlgebra (m : OuterMeasure X) :
    ∃ S : MeasurableSpace X, ∀ A : Set X, @MeasurableSet X S A ↔ SplitsOuter m A := by
  sorry

/-- Restrict an outer measure to a sigma-algebra of splitting sets. -/
theorem measure_of_outer [MeasurableSpace X] (m : OuterMeasure X)
    (hs : ∀ A : Set X, MeasurableSet A → SplitsOuter m A) :
    ∃ μ : Measure X, ∀ A : Set X, MeasurableSet A → μ A = m A := by
  sorry

end Haar
