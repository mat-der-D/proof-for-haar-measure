module

public import Mathlib.MeasureTheory.Group.Defs
public import Mathlib.MeasureTheory.Measure.Regular
public import Mathlib.Topology.Algebra.Group.Defs

/-! # Existence and uniqueness of regular Haar measure -/

@[expose] public section

open MeasureTheory
open scoped NNReal

namespace Haar

/-- A nonzero, left-invariant measure that is finite on compact sets, outer regular on
measurable sets, and inner regular on open sets with respect to compact sets. -/
def IsRegularHaarMeasure {G : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G]
    (μ : Measure G) : Prop :=
  μ ≠ 0 ∧ μ.IsMulLeftInvariant ∧ μ.Regular

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [LocallyCompactSpace G] [MeasurableSpace G] [BorelSpace G]

/-- Every locally compact Hausdorff topological group admits a regular Haar measure
on its Borel sets. -/
theorem exists_regularHaarMeasure : ∃ μ : Measure G, IsRegularHaarMeasure μ := by
  sorry

/-- Any two regular Haar measures on a locally compact Hausdorff topological group differ
by a positive real factor. -/
theorem regularHaarMeasure_eq_smul {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) :
    ∃ c : ℝ≥0, 0 < c ∧ ν = c • μ := by
  sorry

end Haar
