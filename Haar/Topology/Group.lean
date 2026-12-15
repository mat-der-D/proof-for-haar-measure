module

public import Haar.Topology.Compact
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Homeomorph.Defs

/-! Translates and the uniform neighborhood estimates for compact sets in a group. -/

@[expose] public section

open Set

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
  apply Set.ext
  intro x
  constructor
  · rintro ⟨y, hy, rfl⟩
    change g⁻¹ * (g * y) ∈ A
    rwa [inv_mul_cancel_left]
  · intro hx
    exact ⟨g⁻¹ * x, hx, mul_inv_cancel_left g x⟩

variable [IsTopologicalGroup G]

/-- An open set containing a product contains all products from some open rectangle. -/
private theorem exists_mul_rectangle {O : Set G} (hO : IsOpen O) {a b : G}
    (hab : a * b ∈ O) :
    ∃ A B : Set G, IsOpen A ∧ IsOpen B ∧ a ∈ A ∧ b ∈ B ∧ setProduct A B ⊆ O := by
  let mul : G × G → G := fun p => p.1 * p.2
  have hpre : IsOpen (mul ⁻¹' O) := ContinuousMul.continuous_mul.isOpen_preimage _ hO
  obtain ⟨A, B, hA, hB, ha, hb, hrect⟩ := open_prod_basis.mp hpre (a, b) hab
  refine ⟨A, B, hA, hB, ha, hb, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact hrect (show (x, y) ∈ A ×ˢ B from ⟨hx, hy⟩)

/-- Left multiplication by a fixed group element is continuous. -/
theorem continuous_leftMul (g : G) : Continuous (fun x : G => g * x) := by
  constructor
  intro O hO
  apply isOpen_of_open_subsets
  intro x hx
  obtain ⟨A, B, _, hB, hg, hxB, hAB⟩ := exists_mul_rectangle hO (a := g) (b := x) hx
  exact ⟨B, hB, hxB, fun y hy => hAB ⟨g, hg, y, hy, rfl⟩⟩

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
  rw [leftTranslate_eq_preimage]
  exact (continuous_leftMul g⁻¹).isOpen_preimage _ hU

/-- The left translate of a compact set is compact. -/
theorem compact_leftTranslate (g : G) {K : Set G} (hK : IsCompact K) :
    IsCompact (leftTranslate g K) := by
  exact compact_image hK (leftTranslateHomeomorph g).continuous_toFun

/-- Left translate a bundled compact set. -/
def translateCompact (g : G) (K : CompactSet G) : CompactSet G :=
  ⟨leftTranslate g K.val, compact_leftTranslate g K.property⟩

/-- Compact sets admit finite left-translate covers by sets with nonempty interior. -/
theorem finite_translate_cover {K V : Set G} (hK : IsCompact K)
    (hV : (interior V).Nonempty) :
    ∃ t : Finset G, K ⊆ ⋃ g ∈ t, leftTranslate g V := by
  obtain ⟨v, hv⟩ := hV
  have hcover : K ⊆ ⋃ g : G, leftTranslate g (interior V) := by
    intro x _
    exact mem_iUnion.mpr ⟨x * v⁻¹, v, hv, inv_mul_cancel_right x v⟩
  obtain ⟨t, ht⟩ := compact_subcover hK (fun g => leftTranslate g (interior V))
    (fun g => isOpen_leftTranslate g (Haar.isOpen_interior V)) hcover
  refine ⟨t, fun x hx => ?_⟩
  obtain ⟨g, hg, v', hv', hgv'⟩ := mem_iUnion₂.mp (ht hx)
  exact mem_iUnion₂.mpr ⟨g, hg, v', Haar.interior_subset hv', hgv'⟩

/-- An open identity neighborhood covers a compact set by finitely many translates centered in it. -/
theorem finite_centered_translate_cover {K W : Set G} (hK : IsCompact K)
    (hW : IsOpen W) (hOne : (1 : G) ∈ W) :
    ∃ (n : ℕ) (center : Fin n → K), K ⊆ ⋃ i, leftTranslate (center i).val W := by
  have hcover : K ⊆ ⋃ c : K, leftTranslate c.val W := by
    intro x hx
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, 1, hOne, mul_one x⟩
  obtain ⟨t, ht⟩ := compact_subcover hK (fun c : K => leftTranslate c.val W)
    (fun c => isOpen_leftTranslate c.val hW) hcover
  let e := Fintype.equivFin (↥t)
  refine ⟨_, fun i => (e.symm i).val, fun x hx => ?_⟩
  obtain ⟨c, hct, hxc⟩ := mem_iUnion₂.mp (ht hx)
  refine mem_iUnion.mpr ⟨e ⟨c, hct⟩, ?_⟩
  change x ∈ leftTranslate (e.symm (e ⟨c, hct⟩)).val.val W
  rw [e.symm_apply_apply]
  exact hxc

/-- Intersect an open identity neighborhood with its inverse image under inversion. -/
private theorem exists_symmetric_open_one_subset {S : Set G} (hS : IsOpen S)
    (hOne : (1 : G) ∈ S) : ∃ V : Set G, SymmetricOpenOne V ∧ V ⊆ S := by
  have hInv : IsOpen ((fun x : G => x⁻¹) ⁻¹' S) :=
    ContinuousInv.continuous_inv.isOpen_preimage _ hS
  refine ⟨S ∩ (fun x : G => x⁻¹) ⁻¹' S, ?_, fun _ hx => hx.1⟩
  refine ⟨TopologicalSpace.isOpen_inter _ _ hS hInv, ⟨hOne, ?_⟩, ?_⟩
  · change (1 : G)⁻¹ ∈ S
    rwa [inv_one]
  · intro x hx
    refine ⟨hx.2, ?_⟩
    change (x⁻¹)⁻¹ ∈ S
    rw [inv_inv]
    exact hx.1

/-- Every open identity neighborhood contains the square of a symmetric one. -/
theorem exists_sym_square_subset {U : Set G} (hU : IsOpen U) (hOne : (1 : G) ∈ U) :
    ∃ V : Set G, SymmetricOpenOne V ∧ setProduct V V ⊆ U := by
  have hProduct : (1 : G) * 1 ∈ U := by rwa [one_mul]
  obtain ⟨A, B, hA, hB, hOneA, hOneB, hAB⟩ := exists_mul_rectangle hU hProduct
  obtain ⟨V, hV, hVAB⟩ :=
    exists_symmetric_open_one_subset (TopologicalSpace.isOpen_inter _ _ hA hB) ⟨hOneA, hOneB⟩
  refine ⟨V, hV, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  exact hAB ⟨a, (hVAB ha).1, b, (hVAB hb).2, rfl⟩

/-- Open rectangles in both factor orders give a common pair of neighborhoods. -/
private theorem exists_mul_rectangles_near_one {O : Set G} (hO : IsOpen O) {x : G}
    (hx : x ∈ O) :
    ∃ A B : Set G, IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ (1 : G) ∈ B ∧
      setProduct A B ⊆ O ∧ setProduct B A ⊆ O := by
  have hxRight : x * 1 ∈ O := by rwa [mul_one]
  have hxLeft : 1 * x ∈ O := by rwa [one_mul]
  obtain ⟨P, Q, hP, hQ, hxP, hOneQ, hPQ⟩ := exists_mul_rectangle hO hxRight
  obtain ⟨R, S, hR, hS, hOneR, hxS, hRS⟩ := exists_mul_rectangle hO hxLeft
  refine ⟨P ∩ S, Q ∩ R, TopologicalSpace.isOpen_inter _ _ hP hS,
    TopologicalSpace.isOpen_inter _ _ hQ hR, ⟨hxP, hxS⟩, ⟨hOneQ, hOneR⟩, ?_, ?_⟩
  · rintro _ ⟨a, ha, b, hb, rfl⟩
    exact hPQ ⟨a, ha.1, b, hb.1, rfl⟩
  · rintro _ ⟨b, hb, a, ha, rfl⟩
    exact hRS ⟨b, hb.2, a, ha.2, rfl⟩

/-- One finite subcover supplies a neighborhood that thickens on both sides. -/
private theorem exists_two_sided_thickening {K O : Set G} (hK : IsCompact K) (hO : IsOpen O)
    (hKO : K ⊆ O) :
    ∃ V : Set G, SymmetricOpenOne V ∧ setProduct K V ⊆ O ∧ setProduct V K ⊆ O := by
  have hrect (x : K) := exists_mul_rectangles_near_one hO (hKO x.property)
  choose A B hA hB hxA hOneB hAB hBA using hrect
  obtain ⟨t, ht⟩ := compact_subcover hK A hA fun x hx =>
    mem_iUnion.mpr ⟨⟨x, hx⟩, hxA ⟨x, hx⟩⟩
  let S := ⋂ c ∈ t, B c
  have hS : IsOpen S := open_finset_inter t B fun c _ => hB c
  have hOneS : (1 : G) ∈ S := mem_iInter₂.mpr fun c _ => hOneB c
  obtain ⟨V, hV, hVS⟩ := exists_symmetric_open_one_subset hS hOneS
  refine ⟨V, hV, ?_, ?_⟩
  · rintro _ ⟨x, hx, v, hv, rfl⟩
    obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.mp (ht hx)
    exact hAB c ⟨x, hxc, v, mem_iInter₂.mp (hVS hv) c hc, rfl⟩
  · rintro _ ⟨v, hv, x, hx, rfl⟩
    obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.mp (ht hx)
    exact hBA c ⟨v, mem_iInter₂.mp (hVS hv) c hc, x, hxc, rfl⟩

/-- Uniformly thicken a compact set on the right within a specified open set. -/
theorem exists_right_thickening {K O : Set G} (hK : IsCompact K) (hO : IsOpen O)
    (hKO : K ⊆ O) :
    ∃ V : Set G, SymmetricOpenOne V ∧ setProduct K V ⊆ O := by
  obtain ⟨V, hV, hright, _⟩ := exists_two_sided_thickening hK hO hKO
  exact ⟨V, hV, hright⟩

/-- A small open identity neighborhood moves a compact set on the left within an open set. -/
theorem exists_left_thickening {K O : Set G} (hK : IsCompact K) (hO : IsOpen O)
    (hKO : K ⊆ O) :
    ∃ W : Set G, SymmetricOpenOne W ∧ setProduct W K ⊆ O := by
  obtain ⟨W, hW, _, hleft⟩ := exists_two_sided_thickening hK hO hKO
  exact ⟨W, hW, hleft⟩

/-- Translates of a sufficiently small identity neighborhood cannot meet two disjoint compacts. -/
theorem exists_separating_neighborhood [T2Space G] {K L : Set G} (hK : IsCompact K)
    (hL : IsCompact L) (hKL : Disjoint K L) :
    ∃ V : Set G, SymmetricOpenOne V ∧
      ∀ U ⊆ V, ∀ g : G,
        ¬ ((leftTranslate g U ∩ K).Nonempty ∧ (leftTranslate g U ∩ L).Nonempty) := by
  have hKcompl : K ⊆ Lᶜ := fun _ hk hl => (Set.disjoint_left.mp hKL) hk hl
  obtain ⟨T, hT, hKT⟩ := exists_right_thickening hK (compact_isClosed hL).isOpen_compl hKcompl
  obtain ⟨V, hV, hVV⟩ := exists_sym_square_subset hT.1 hT.2.1
  refine ⟨V, hV, ?_⟩
  rintro U hUV g ⟨⟨k, ⟨hkg, hk⟩⟩, ⟨l, ⟨hlg, hl⟩⟩⟩
  obtain ⟨u, hu, rfl⟩ := hkg
  obtain ⟨v, hv, rfl⟩ := hlg
  have huv : u⁻¹ * v ∈ T := hVV ⟨u⁻¹, hV.2.2 u (hUV hu), v, hUV hv, rfl⟩
  have hprod : (g * u) * (u⁻¹ * v) = g * v := by
    rw [mul_assoc, mul_inv_cancel_left]
  exact hKT ⟨g * u, hk, u⁻¹ * v, huv, hprod⟩ hl

end Haar
