module

public import Haar.Construction.Covering
public import Haar.Uniqueness.Rectangles

/-! The existence and uniqueness statements for regular left Haar measure. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal NNReal

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G]

/-- Every locally compact Hausdorff topological group has a regular left Haar measure. -/
theorem exists_regularHaarMeasure [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] : ∃ μ : Measure G, IsRegularHaarMeasure μ := by
  sorry

/-- Two regular left Haar measures differ by multiplication by a positive real constant. -/
theorem regularHaarMeasure_unique [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) :
    ∃ c : ℝ≥0, 0 < c ∧ ν = c • μ := by
  sorry

end Haar
