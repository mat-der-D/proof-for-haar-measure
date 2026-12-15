module

public import Haar.Measure.Basic
public import Haar.Measure.Regularity
public import Haar.Topology.Group

/-! Compare the mass of pairs of compact sets using finite partitions. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal

namespace Haar

/-- Summing the sections of finitely many rectangles bounds the rectangle sum. -/
theorem finite_rectangle_bound {X : Type*} [MeasurableSpace X]
    {Y : Type*} [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) {n : ℕ}
    (E : Fin n → Set X) (F : Fin n → Set Y) {O : Set Y} {b : ℝ≥0∞}
    (hE : ∀ i, MeasurableSet (E i)) (hDisjoint : Pairwise (fun i j => Disjoint (E i) (E j)))
    (hF : ∀ i, MeasurableSet (F i)) (hFO : ∀ i, F i ⊆ O) (hO : MeasurableSet O)
    (hSection : ∀ y ∈ O, μ (⋃ i, ⋃ (_ : y ∈ F i), E i) ≤ b) :
    (∑ i, μ (E i) * ν (F i)) ≤ b * ν O := by
  sorry

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

section

variable [MeasurableSpace G] [BorelSpace G]

/-- The preimage convention for left invariance also gives invariance of image masses. -/
theorem regular_leftTranslate {μ : Measure G} (hμ : IsRegularHaarMeasure μ)
    (g : G) {A : Set G} (hA : MeasurableSet A) :
    μ (leftTranslate g A) = μ A := by
  sorry

variable [T2Space G]

omit [IsTopologicalGroup G] in
/-- A regular Haar measure assigns positive finite mass to some compact set. -/
theorem positive_compact_mass {μ : Measure G} (hμ : IsRegularHaarMeasure μ) :
    ∃ K : CompactSet G, 0 < μ K.val ∧ μ K.val < ∞ := by
  sorry

/-- Every nonempty open set has positive mass. -/
theorem regular_positive_open {μ : Measure G} (hμ : IsRegularHaarMeasure μ)
    {U : Set G} (hU : IsOpen U) (hNonempty : U.Nonempty) : 0 < μ U := by
  sorry

/-- One common neighborhood gives the bound for one compact set and one open set. -/
theorem compact_open_mass_bound {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K : CompactSet G) {O V : Set G}
    (hO : IsOpen O) (hV : SymmetricOpenOne V) (hKV : setProduct K.val V ⊆ O) :
    μ K.val * ν V ≤ ν O * μ V := by
  sorry

end

variable [T2Space G] [LocallyCompactSpace G] [MeasurableSpace G] [BorelSpace G]

/-- The two cross products of compact masses for two regular left Haar measures are equal. -/
theorem compact_cross_mass {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K L : CompactSet G) :
    μ K.val * ν L.val = ν K.val * μ L.val := by
  sorry

end Haar
