module

public import Haar.Topology.Compact
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Homeomorph.Defs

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

omit [TopologicalSpace G] in
/-- An image under left translation is the preimage under the inverse translation. -/
theorem leftTranslate_eq_preimage (g : G) (A : Set G) :
    leftTranslate g A = (fun x => g⁻¹ * x) ⁻¹' A := by
  sorry

variable [IsTopologicalGroup G]

/-- Left multiplication by a fixed group element is continuous. -/
theorem continuous_leftMul (g : G) : Continuous (fun x : G => g * x) := by
  sorry

/-- Left translation and its inverse as a homeomorphism. -/
def leftTranslateHomeomorph (g : G) : G ≃ₜ G where
  toFun x := g * x
  invFun x := g⁻¹ * x
  left_inv := inv_mul_cancel_left g
  right_inv := mul_inv_cancel_left g
  continuous_toFun := continuous_leftMul g
  continuous_invFun := continuous_leftMul g⁻¹

/-- A left translate of an open set is open. -/
theorem isOpen_leftTranslate (g : G) {U : Set G} (hU : IsOpen U) :
    IsOpen (leftTranslate g U) := by
  sorry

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

/-- An open identity neighborhood covers a compact set by finitely many translates centered in it. -/
theorem finite_centered_translate_cover {K W : Set G} (hK : IsCompact K)
    (hW : IsOpen W) (hOne : (1 : G) ∈ W) :
    ∃ (n : ℕ) (center : Fin n → K), K ⊆ ⋃ i, leftTranslate (center i).val W := by
  sorry

/-- Every open identity neighborhood contains the square of a symmetric one. -/
theorem exists_sym_square_subset {U : Set G} (hU : IsOpen U) (hOne : (1 : G) ∈ U) :
    ∃ V : Set G, SymmetricOpenOne V ∧ setProduct V V ⊆ U := by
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
