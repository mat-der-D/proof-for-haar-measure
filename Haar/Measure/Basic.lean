module

public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Haar.Topology.Compact

/-! The measure identities used in the construction and uniqueness arguments. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal NNReal BigOperators

namespace Haar

variable {X : Type*} [MeasurableSpace X]

/-- A sigma-algebra containing the open sets contains the Borel sigma-algebra. -/
theorem borel_le_of_opens [TopologicalSpace X] (S : MeasurableSpace X)
    (hS : ∀ U : Set X, IsOpen U → @MeasurableSet X S U) : borel X ≤ S := by
  sorry

/-- A finite disjoint measurable partition adds its masses. -/
theorem measure_fin_partition (μ : Measure X) {n : ℕ} (A : Fin n → Set X)
    (hA : ∀ i, MeasurableSet (A i)) (hd : Pairwise (fun i j => Disjoint (A i) (A j))) :
    μ (⋃ i, A i) = ∑ i, μ (A i) := by
  sorry

/-- Every open set is measurable for the Borel structure. -/
theorem measurable_open [TopologicalSpace X] [BorelSpace X] {U : Set X} (hU : IsOpen U) :
    MeasurableSet U := by
  sorry

/-- Every compact set in a Hausdorff space is measurable for the Borel structure. -/
theorem measurable_compact [TopologicalSpace X] [T2Space X] [BorelSpace X]
    {K : Set X} (hK : IsCompact K) : MeasurableSet K := by
  sorry

/-- The inverse image of a Borel set under a continuous map is Borel. -/
theorem measurable_preimage_continuous {Y : Type*}
    [TopologicalSpace X] [BorelSpace X] [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {f : X → Y} (hf : Continuous f) {A : Set Y} (hA : MeasurableSet A) :
    MeasurableSet (f ⁻¹' A) := by
  sorry

/-- Package a function whose measure laws have already been proved on the measurable sets. -/
theorem exists_measure_of_measurable_values (m : Set X → ℝ≥0∞)
    (h0 : m ∅ = 0)
    (hadd : ∀ (A : ℕ → Set X), (∀ n, MeasurableSet (A n)) →
      Pairwise (fun i j => Disjoint (A i) (A j)) → m (⋃ n, A n) = ∑' n, m (A n)) :
    ∃ μ : Measure X, ∀ A : Set X, MeasurableSet A → μ A = m A := by
  let measure := Measure.ofMeasurable (fun A _ => m A) h0
    (fun {A} hA hd => hadd A hA hd)
  exact ⟨measure, fun A hA => Measure.ofMeasurable_apply A hA⟩

/-- A measure is determined by its values on measurable sets. -/
theorem measure_ext_on_measurable {μ ν : Measure X}
    (h : ∀ A : Set X, MeasurableSet A → μ A = ν A) : μ = ν := by
  exact Measure.ext h

/-- Scaling by a finite nonnegative real scales every set value. -/
theorem measure_scale_apply (μ : Measure X) (c : ℝ≥0) (A : Set X) :
    (c • μ) A = (c : ℝ≥0∞) * μ A := by
  sorry

end Haar
