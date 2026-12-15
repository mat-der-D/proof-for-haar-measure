module

public import Haar.Construction.Covering
public import Haar.Uniqueness.Rectangles

/-! The existence and uniqueness statements for regular left Haar measure. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal NNReal

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- Left translation preserves the compact-content supremum. -/
theorem CompactContent.openValue_leftInvariant [IsTopologicalGroup G]
    (c : CompactContent G) (hc : c.LeftInvariant) (g : G) (U : Set G) :
    c.openValue (leftTranslate g U) = c.openValue U := by
  sorry

/-- The outer value is invariant under translation preimages on all sets. -/
theorem CompactContent.outerValue_leftInvariant [IsTopologicalGroup G]
    (c : CompactContent G) (hc : c.LeftInvariant) (g : G) (A : Set G) :
    c.outerValue ((fun x => g * x) ⁻¹' A) = c.outerValue A := by
  sorry

variable [MeasurableSpace G]

/-- Every locally compact Hausdorff topological group has a regular left Haar measure. -/
theorem exists_regularHaarMeasure [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] : ∃ μ : Measure G, IsRegularHaarMeasure μ := by
  sorry

/-- Agreement on compacts up to a positive finite factor determines the second measure. -/
theorem regular_eq_smul_of_compact [T2Space G] [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) (c : ℝ≥0) (hc : 0 < c)
    (hCompact : ∀ K : CompactSet G, ν K.val = (c : ℝ≥0∞) * μ K.val) :
    ν = c • μ := by
  sorry

/-- Two regular left Haar measures differ by multiplication by a positive real constant. -/
theorem regularHaarMeasure_unique [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) :
    ∃ c : ℝ≥0, 0 < c ∧ ν = c • μ := by
  sorry

end Haar
