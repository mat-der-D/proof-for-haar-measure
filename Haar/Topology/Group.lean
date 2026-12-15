module

public import Haar.Topology.Compact
public import Mathlib.Topology.Algebra.Group.Defs

/-! Translates and the uniform neighborhood estimates for compact sets in a group. -/

@[expose] public section

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- Left multiplication of a set by a group element. -/
def leftTranslate (g : G) (A : Set G) : Set G := (fun x => g * x) '' A

/-- All products with first entry in one set and second entry in the other. -/
def setProduct (A B : Set G) : Set G := {z | ∃ x ∈ A, ∃ y ∈ B, x * y = z}

/-- An open set containing the identity and closed under inversion. -/
def SymmetricOpenOne (V : Set G) : Prop :=
  IsOpen V ∧ (1 : G) ∈ V ∧ ∀ x ∈ V, x⁻¹ ∈ V

variable [IsTopologicalGroup G]

/-- The left translate of a compact set is compact. -/
theorem compact_leftTranslate (g : G) {K : Set G} (hK : IsCompact K) :
    IsCompact (leftTranslate g K) := by
  sorry

/-- Left translate a bundled compact set. -/
def translateCompact (g : G) (K : CompactSet G) : CompactSet G :=
  ⟨leftTranslate g K.val, compact_leftTranslate g K.property⟩

/-- Compact sets admit finite left-translate covers by sets with nonempty interior. -/
theorem finite_translate_cover {K V : Set G} (hK : IsCompact K)
    (hV : (interior V).Nonempty) :
    ∃ t : Finset G, K ⊆ ⋃ g ∈ t, leftTranslate g V := by
  sorry

/-- Uniformly thicken a compact set on the right within a specified open set. -/
theorem exists_right_thickening {K O : Set G} (hK : IsCompact K) (hO : IsOpen O)
    (hKO : K ⊆ O) :
    ∃ V : Set G, SymmetricOpenOne V ∧ setProduct K V ⊆ O := by
  sorry

/-- A small open identity neighborhood moves a compact set on the left within an open set. -/
theorem exists_left_thickening {K O : Set G} (hK : IsCompact K) (hO : IsOpen O)
    (hKO : K ⊆ O) :
    ∃ W : Set G, SymmetricOpenOne W ∧ setProduct W K ⊆ O := by
  sorry

/-- Translates of a sufficiently small identity neighborhood cannot meet two disjoint compacts. -/
theorem exists_separating_neighborhood [T2Space G] {K L : Set G} (hK : IsCompact K)
    (hL : IsCompact L) (hKL : Disjoint K L) :
    ∃ V : Set G, SymmetricOpenOne V ∧
      ∀ U ⊆ V, ∀ g : G,
        ¬ ((leftTranslate g U ∩ K).Nonempty ∧ (leftTranslate g U ∩ L).Nonempty) := by
  sorry

end Haar
