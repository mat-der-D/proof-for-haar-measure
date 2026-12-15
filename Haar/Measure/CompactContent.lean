module

public import Haar.Measure.Caratheodory

/-! Extend a finite-valued content on compact sets to a Borel measure. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal NNReal

namespace Haar

variable {X : Type*} [TopologicalSpace X]

/-- A nonnegative finite-valued function on compact sets with the needed union laws. -/
structure CompactContent (X : Type*) [TopologicalSpace X] where
  mass : CompactSet X → ℝ≥0
  empty : mass ⟨∅, compact_empty⟩ = 0
  mono : ∀ K L, K.val ⊆ L.val → mass K ≤ mass L
  union_le : ∀ K L : CompactSet X,
    mass ⟨K.val ∪ L.val, compact_union K.property L.property⟩ ≤ mass K + mass L
  union_disjoint : ∀ K L : CompactSet X, Disjoint K.val L.val →
    mass ⟨K.val ∪ L.val, compact_union K.property L.property⟩ = mass K + mass L

/-- Supremum of the content over compact subsets, used on open sets. -/
noncomputable def CompactContent.openValue (c : CompactContent X) (U : Set X) : ℝ≥0∞ :=
  ⨆ (K : CompactSet X) (_ : K.val ⊆ U), (c.mass K : ℝ≥0∞)

/-- Infimum of the open values over open supersets. -/
noncomputable def CompactContent.outerValue (c : CompactContent X) (A : Set X) : ℝ≥0∞ :=
  ⨅ (U : Set X) (_ : A ⊆ U) (_ : IsOpen U), c.openValue U

/-- The compact-content supremum is monotone under inclusion. -/
theorem CompactContent.openValue_mono (c : CompactContent X) {U V : Set X}
    (hUV : U ⊆ V) : c.openValue U ≤ c.openValue V := by
  sorry

/-- The open value is subadditive on countable unions of open sets. -/
theorem CompactContent.openValue_subadditive [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) (U : ℕ → Set X) (hU : ∀ n, IsOpen (U n)) :
    c.openValue (⋃ n, U n) ≤ ∑' n, c.openValue (U n) := by
  sorry

/-- The outer value at the empty set is zero. -/
theorem CompactContent.outerValue_empty (c : CompactContent X) :
    c.outerValue ∅ = 0 := by
  sorry

/-- The outer value is monotone on arbitrary sets. -/
theorem CompactContent.outerValue_mono (c : CompactContent X) {A B : Set X}
    (hAB : A ⊆ B) : c.outerValue A ≤ c.outerValue B := by
  sorry

/-- The outer value is subadditive on countable unions of arbitrary sets. -/
theorem CompactContent.outerValue_subadditive [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) (A : ℕ → Set X) :
    c.outerValue (⋃ n, A n) ≤ ∑' n, c.outerValue (A n) := by
  sorry

/-- Bundle the outer value as an outer measure on all sets. -/
noncomputable def CompactContent.outerMeasure [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) : OuterMeasure X where
  measureOf := c.outerValue
  empty := c.outerValue_empty
  mono := c.outerValue_mono
  iUnion_nat A _ := c.outerValue_subadditive A

/-- On an open set the two envelopes agree. -/
theorem CompactContent.outerMeasure_apply_open [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) {U : Set X} (hU : IsOpen U) :
    c.outerMeasure U = c.openValue U := by
  sorry

/-- Every open set splits the outer measure of a compact content. -/
theorem CompactContent.opens_split [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) {U : Set X} (hU : IsOpen U) :
    SplitsOuter c.outerMeasure U := by
  sorry

/-- Open suprema and outer infima turn a compact content into a regular Borel measure.
Its mass on a compact set is at least the original content on that set. -/
theorem CompactContent.exists_regular_extension [T2Space X] [LocallyCompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (c : CompactContent X) :
    ∃ μ : Measure X,
      (∀ A : Set X, MeasurableSet A → μ A = c.outerValue A) ∧
      (∀ K : CompactSet X, (c.mass K : ℝ≥0∞) ≤ μ K.val ∧ μ K.val < ∞) ∧
      (∀ A : Set X, MeasurableSet A →
        μ A = ⨅ (U : Set X) (_ : A ⊆ U) (_ : IsOpen U), μ U) ∧
      (∀ U : Set X, IsOpen U →
        μ U = ⨆ (K : Set X) (_ : K ⊆ U) (_ : IsCompact K), μ K) := by
  sorry

end Haar
