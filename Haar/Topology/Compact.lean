module

public import Mathlib.Topology.Separation.Hausdorff

/-! Compact sets and finite covers in locally compact Hausdorff spaces. -/

@[expose] public section

namespace Haar

/-- A compact set bundled with its compactness proof. -/
abbrev CompactSet (X : Type*) [TopologicalSpace X] := {K : Set X // IsCompact K}

variable {X : Type*} [TopologicalSpace X]

/-- The empty set is compact. -/
theorem compact_empty : IsCompact (∅ : Set X) := by
  sorry

/-- The union of two compact sets is compact. -/
theorem compact_union {K L : Set X} (hK : IsCompact K) (hL : IsCompact L) :
    IsCompact (K ∪ L) := by
  sorry

/-- Compact sets are closed in a Hausdorff space. -/
theorem compact_isClosed [T2Space X] {K : Set X} (hK : IsCompact K) : IsClosed K := by
  sorry

/-- A compact set in an open cover lies in the union of a finite subfamily. -/
theorem compact_subcover {ι : Type*} {K : Set X} (hK : IsCompact K)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcover : K ⊆ ⋃ i, U i) :
    ∃ t : Finset ι, K ⊆ ⋃ i ∈ t, U i := by
  sorry

/-- An open neighborhood of a compact set contains a compact neighborhood of it. -/
theorem compact_inside_open [LocallyCompactSpace X] {K U : Set X}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ L : CompactSet X, K ⊆ interior L.val ∧ L.val ⊆ U := by
  sorry

/-- A finite subfamily of an open cover can be shrunk to compact pieces of the covered set. -/
theorem finite_compact_cover [T2Space X] [LocallyCompactSpace X] {ι : Type*}
    {K : Set X} (hK : IsCompact K) (U : ι → Set X) (hU : ∀ i, IsOpen (U i))
    (hcover : K ⊆ ⋃ i, U i) :
    ∃ (t : Finset ι) (L : ι → Set X),
      (∀ i ∈ t, IsCompact (L i) ∧ L i ⊆ K ∩ U i) ∧ K = ⋃ i ∈ t, L i := by
  sorry

end Haar
