module

public import Haar.Measure.Basic
public import Haar.Measure.Regularity
public import Haar.Topology.Group

/-! Compare the mass of pairs of compact sets using finite partitions. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal

namespace Haar

/-- The cell of points in `O` with membership pattern `P` among the right sides. -/
private def rectanglePatternCell {Y : Type*} {n : ℕ} (F : Fin n → Set Y)
    (O : Set Y) (P : Finset (Fin n)) : Set Y :=
  {y | y ∈ O ∧ ∀ i, i ∈ P ↔ y ∈ F i}

/-- The cells of the membership patterns form a measurable partition of `O`. -/
private theorem rectanglePatternCell_partition {Y : Type*} [MeasurableSpace Y] {n : ℕ}
    (F : Fin n → Set Y) (O : Set Y) (hF : ∀ i, MeasurableSet (F i)) (hO : MeasurableSet O)
    {m : ℕ} (pattern : Fin m ≃ Finset (Fin n)) :
    (∀ p, MeasurableSet (rectanglePatternCell F O (pattern p))) ∧
      Pairwise (fun p q => Disjoint (rectanglePatternCell F O (pattern p))
        (rectanglePatternCell F O (pattern q))) ∧
      (⋃ p, rectanglePatternCell F O (pattern p)) = O := by
  classical
  refine ⟨fun p => ?_, ?_, ?_⟩
  · let bad (i : Fin n) := if i ∈ pattern p then (F i)ᶜ else F i
    have hbad : ∀ i, MeasurableSet (bad i) := fun i => by
      by_cases hi : i ∈ pattern p
      · dsimp only [bad]
        rw [ite_eq_left hi]
        exact MeasurableSpace.measurableSet_compl (inferInstance : MeasurableSpace Y) _ (hF i)
      · dsimp only [bad]
        rw [ite_eq_right hi]
        exact hF i
    have heq : rectanglePatternCell F O (pattern p) = O \ ⋃ i ∈ (Finset.univ : Finset (Fin n)), bad i := by
      ext y
      simp only [rectanglePatternCell, Set.mem_ofPred_eq, Set.mem_sdiff, Set.mem_iUnion,
        Finset.mem_univ, true_and, exists_prop, not_exists]
      refine and_congr Iff.rfl (forall_congr' fun i => ?_)
      by_cases hi : i ∈ pattern p <;> simp only [bad, hi, ite_true, ite_false, true_iff,
        false_iff, Set.mem_compl_iff, not_not]
    rw [heq]
    exact measurable_sdiff_pair hO (measurable_finset_union _ bad fun i _ => hbad i)
  · intro p q hpq
    apply Set.disjoint_left.mpr
    intro y hyp hyq
    apply hpq
    apply pattern.injective
    exact Finset.ext fun i => (hyp.2 i).trans (hyq.2 i).symm
  · ext y
    refine Set.mem_iUnion.trans ⟨fun ⟨_, hy⟩ => hy.1, fun hy => ?_⟩
    let P := Finset.univ.filter (fun i => y ∈ F i)
    refine ⟨pattern.symm P, hy, ?_⟩
    intro i
    rw [pattern.apply_symm_apply, Finset.mem_filter]
    exact ⟨And.right, fun hi => ⟨Finset.mem_univ _, hi⟩⟩

/-- For either coordinate of the rectangle calculation, omitted sides contribute zero. -/
private theorem rectangle_selected_mass {Z : Type*} [MeasurableSpace Z] (m : Measure Z) {k : ℕ}
    (A : Fin k → Set Z) (hA : ∀ j, MeasurableSet (A j))
    (hd : Pairwise (fun j l => Disjoint (A j) (A l))) (select : Fin k → Prop)
    [DecidablePred select] :
    m (⋃ j, if select j then A j else ∅) = ∑ j, if select j then m (A j) else 0 := by
  rw [measure_fin_partition m (fun j => if select j then A j else ∅)]
  · exact Finset.sum_congr rfl fun j _ => by
      by_cases hj : select j
      · rw [ite_eq_left hj, ite_eq_left hj]
      · rw [ite_eq_right hj, ite_eq_right hj]
        exact m.toOuterMeasure.empty
  · intro j
    by_cases hj : select j
    · rw [ite_eq_left hj]
      exact hA j
    · rw [ite_eq_right hj]
      exact MeasurableSpace.measurableSet_empty (inferInstance : MeasurableSpace Z)
  · intro j l hjl
    apply Set.disjoint_left.mpr
    intro z hzj hzl
    by_cases hj : select j
    · rw [ite_eq_left hj] at hzj
      by_cases hl : select l
      · rw [ite_eq_left hl] at hzl
        exact Set.disjoint_left.mp (hd hjl) hzj hzl
      · rwa [ite_eq_right hl] at hzl
    · rwa [ite_eq_right hj] at hzj

/-- Summing the sections of finitely many rectangles bounds the rectangle sum. -/
theorem finite_rectangle_bound {X : Type*} [MeasurableSpace X]
    {Y : Type*} [MeasurableSpace Y] (μ : Measure X) (ν : Measure Y) {n : ℕ}
    (E : Fin n → Set X) (F : Fin n → Set Y) {O : Set Y} {b : ℝ≥0∞}
    (hE : ∀ i, MeasurableSet (E i)) (hDisjoint : Pairwise (fun i j => Disjoint (E i) (E j)))
    (hF : ∀ i, MeasurableSet (F i)) (hFO : ∀ i, F i ⊆ O) (hO : MeasurableSet O)
    (hSection : ∀ y ∈ O, μ (⋃ i, ⋃ (_ : y ∈ F i), E i) ≤ b) :
    (∑ i, μ (E i) * ν (F i)) ≤ b * ν O := by
  classical
  let pattern := (Fintype.equivFin (Finset (Fin n))).symm
  let D p := rectanglePatternCell F O (pattern p)
  obtain ⟨hD, hDisjointD, hUnionD⟩ := rectanglePatternCell_partition F O hF hO pattern
  let E' p i := if i ∈ pattern p then E i else ∅
  let D' i p := if i ∈ pattern p then D p else ∅
  have hRight (i : Fin n) : ν (F i) = ∑ p, if i ∈ pattern p then ν (D p) else 0 := by
    have heq : F i = ⋃ p, D' i p := by
      ext y
      rw [Set.mem_iUnion]
      constructor
      · intro hy
        have hyO : y ∈ ⋃ p, D p := hUnionD.symm ▸ hFO i hy
        obtain ⟨p, hp⟩ := Set.mem_iUnion.mp hyO
        exact ⟨p, by simpa only [D', ite_eq_left ((hp.2 i).mpr hy)] using hp⟩
      · rintro ⟨p, hp⟩
        by_cases hi : i ∈ pattern p
        · simp only [D', ite_eq_left hi] at hp
          exact (hp.2 i).mp hi
        · simp only [D', ite_eq_right hi] at hp
          exact False.elim hp
    rw [heq]
    exact rectangle_selected_mass ν D hD hDisjointD (fun p => i ∈ pattern p)
  let weight p := ∑ i, if i ∈ pattern p then μ (E i) else 0
  have hWeight (p) : weight p * ν (D p) ≤ b * ν (D p) := by
    by_cases h : (D p).Nonempty
    · obtain ⟨y, hy⟩ := h
      have heq : (⋃ i, E' p i) = ⋃ i, ⋃ (_ : y ∈ F i), E i := by
        ext x
        simp only [Set.mem_iUnion]
        refine exists_congr fun i => ?_
        by_cases hi : i ∈ pattern p
        · simp only [E', ite_eq_left hi]
          exact ⟨fun hx => ⟨(hy.2 i).mp hi, hx⟩, fun ⟨_, hx⟩ => hx⟩
        · simp only [E', ite_eq_right hi]
          exact ⟨False.elim, fun ⟨hi', _⟩ => hi ((hy.2 i).mpr hi')⟩
      have hmass := rectangle_selected_mass μ E hE hDisjoint (fun i => i ∈ pattern p)
      change μ (⋃ i, E' p i) = weight p at hmass
      rw [← hmass, heq]
      exact mul_le_mul_left (hSection y hy.1) _
    · have hempty : D p = ∅ := by
        ext y
        exact ⟨fun hy => h ⟨y, hy⟩, False.elim⟩
      have hzero : ν ∅ = 0 := ν.toOuterMeasure.empty
      rw [hempty, hzero, mul_zero, mul_zero]
  calc
    (∑ i, μ (E i) * ν (F i)) =
        ∑ i, ∑ p, μ (E i) * (if i ∈ pattern p then ν (D p) else 0) := by
      exact Finset.sum_congr rfl fun i _ => by rw [hRight i, Finset.mul_sum]
    _ = ∑ p, weight p * ν (D p) := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun p _ => ?_
      dsimp only [weight]
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun i _ => by
        by_cases hi : i ∈ pattern p
        · rw [ite_eq_left hi, ite_eq_left hi]
        · rw [ite_eq_right hi, ite_eq_right hi, mul_zero, zero_mul]
    _ ≤ ∑ p, b * ν (D p) := Finset.sum_le_sum fun p _ => hWeight p
    _ = b * ν O := by rw [← Finset.mul_sum, ← measure_fin_partition ν D hD hDisjointD, hUnionD]

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

section

variable [MeasurableSpace G] [BorelSpace G]

-- Keep the staged topological-group argument for callers of this interface.
set_option linter.unusedSectionVars false in
/-- The preimage convention for left invariance also gives invariance of image masses. -/
theorem regular_leftTranslate {μ : Measure G} (hμ : IsRegularHaarMeasure μ)
    (g : G) {A : Set G} (hA : MeasurableSet A) :
    μ (leftTranslate g A) = μ A := by
  rw [leftTranslate_eq_preimage]
  exact hμ.leftInvariant g⁻¹ A hA

variable [T2Space G]

-- Keep the staged Hausdorff argument for callers of this interface.
set_option linter.unusedSectionVars false in
omit [IsTopologicalGroup G] in
/-- A regular Haar measure assigns positive finite mass to some compact set. -/
theorem positive_compact_mass {μ : Measure G} (hμ : IsRegularHaarMeasure μ) :
    ∃ K : CompactSet G, 0 < μ K.val ∧ μ K.val < ∞ := by
  have hUniv := measurable_open (TopologicalSpace.isOpen_univ : IsOpen (Set.univ : Set G))
  have hTop : 0 < μ Set.univ := by
    by_contra h
    apply hμ.nonzero
    apply measure_ext_on_measurable
    intro A hA
    rw [measure_zero_apply]
    exact le_antisymm
      (le_trans (measure_mono_on_measurable μ hA hUniv (fun _ _ => trivial)) (le_of_not_gt h)) bot_le
  by_contra h
  have hzero (K : CompactSet G) : μ K.val ≤ 0 :=
    le_of_not_gt fun hK => h ⟨K, hK, hμ.finiteOnCompacts K.val K.property⟩
  have hle : μ Set.univ ≤ 0 := by
    rw [hμ.innerRegularOnOpens _ TopologicalSpace.isOpen_univ]
    exact iSup_le fun K => iSup_le fun _ => iSup_le fun hK => hzero ⟨K, hK⟩
  exact (not_le_of_gt hTop) hle

/-- Every nonempty open set has positive mass. -/
theorem regular_positive_open {μ : Measure G} (hμ : IsRegularHaarMeasure μ)
    {U : Set G} (hU : IsOpen U) (hNonempty : U.Nonempty) : 0 < μ U := by
  obtain ⟨K, hPositive, _⟩ := positive_compact_mass hμ
  obtain ⟨x, hx⟩ := hNonempty
  obtain ⟨t, ht⟩ := finite_translate_cover K.property ⟨x, subset_interior_of_isOpen hU hx⟩
  have hCover := measure_fin_cover_le μ t (fun g => leftTranslate g U)
    (measurable_compact K.property) (fun g _ => measurable_open (isOpen_leftTranslate g hU)) ht
  by_contra h
  have hZero : μ U = 0 := le_antisymm (le_of_not_gt h) bot_le
  have hSum : (∑ g ∈ t, μ (leftTranslate g U)) = 0 := by
    simp only [regular_leftTranslate hμ _ (measurable_open hU), hZero, Finset.sum_const_zero]
  rw [hSum] at hCover
  exact (not_le_of_gt hPositive) hCover

/-- Assign each point of the compact set to the first translate that contains it. -/
private theorem compact_translate_partition (K : CompactSet G) {W : Set G}
    (hW : IsOpen W) (hOne : (1 : G) ∈ W) :
    ∃ (n : ℕ) (center : Fin n → K.val) (E : Fin n → Set G),
      (∀ i, MeasurableSet (E i)) ∧ Pairwise (fun i j => Disjoint (E i) (E j)) ∧
      (⋃ i, E i) = K.val ∧ ∀ i, E i ⊆ leftTranslate (center i).val W := by
  classical
  obtain ⟨n, center, hCover⟩ := finite_centered_translate_cover K.property hW hOne
  let T (i : Fin n) := leftTranslate (center i).val W
  let earlier (i : Fin n) := Finset.univ.filter (fun j : Fin n => j < i)
  let E (i : Fin n) := (K.val ∩ T i) \ ⋃ j ∈ earlier i, T j
  have hT (i) : MeasurableSet (T i) := measurable_open (isOpen_leftTranslate _ hW)
  refine ⟨n, center, E, fun i => ?_, ?_, ?_, fun i _ hx => hx.1.2⟩
  · exact measurable_sdiff_pair (measurable_inter_pair (measurable_compact K.property) (hT i))
      (measurable_finset_union (earlier i) T fun j _ => hT j)
  · intro i j hij
    apply Set.disjoint_left.mpr
    intro x hxi hxj
    rcases lt_or_gt_of_ne hij with h | h
    · exact hxj.2 (Set.mem_iUnion₂.mpr ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩, hxi.1.2⟩)
    · exact hxi.2 (Set.mem_iUnion₂.mpr ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩, hxj.1.2⟩)
  · ext x
    refine Set.mem_iUnion.trans ⟨fun ⟨_, hx⟩ => hx.1.1, fun hx => ?_⟩
    obtain ⟨j, hj⟩ := Set.mem_iUnion.mp (hCover hx)
    let hits := Finset.univ.filter (fun i => x ∈ T i)
    have hHits : hits.Nonempty := ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩⟩
    let i := hits.min' hHits
    refine ⟨i, ⟨hx, (Finset.mem_filter.mp (Finset.min'_mem hits hHits)).2⟩, ?_⟩
    intro h
    obtain ⟨k, hk, hxk⟩ := Set.mem_iUnion₂.mp h
    have hkHits : k ∈ hits := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxk⟩
    exact (not_le_of_gt (Finset.mem_filter.mp hk).2) (hits.min'_le k hkHits)

omit [IsTopologicalGroup G] [T2Space G] [MeasurableSpace G] [BorelSpace G] in
/-- A rectangle based at a common left-translate center has its section in `yV`. -/
private theorem rectangle_section_subset {W Q V : Set G} (hW : SymmetricOpenOne W)
    (hV : SymmetricOpenOne V) (hWQ : setProduct W Q ⊆ V) (g : G) {x y : G}
    (hx : x ∈ leftTranslate g W) (hy : y ∈ leftTranslate g Q) :
    x ∈ leftTranslate y V := by
  obtain ⟨w, hw, rfl⟩ := hx
  obtain ⟨q, hq, rfl⟩ := hy
  have h : w⁻¹ * q ∈ V := hWQ ⟨w⁻¹, hW.2.2 w hw, q, hq, rfl⟩
  have hInv : q⁻¹ * w ∈ V := by
    simpa only [mul_inv_rev, inv_inv] using hV.2.2 _ h
  refine ⟨q⁻¹ * w, hInv, ?_⟩
  change (g * q) * (q⁻¹ * w) = g * w
  rw [mul_assoc, mul_inv_cancel_left]

/-- Compare using a compact subset of the right-side neighborhood. -/
private theorem compact_mass_bound_of_subset {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K Q : CompactSet G) {O V : Set G}
    (hO : IsOpen O) (hV : SymmetricOpenOne V) (hKV : setProduct K.val V ⊆ O)
    (hQV : Q.val ⊆ V) : μ K.val * ν Q.val ≤ ν O * μ V := by
  classical
  obtain ⟨W, hW, hWQ⟩ := exists_left_thickening Q.property hV.1 hQV
  obtain ⟨n, center, E, hE, hDisjoint, hUnionE, hET⟩ := compact_translate_partition K hW.1 hW.2.1
  let F (i : Fin n) := leftTranslate (center i).val Q.val
  have hQ := measurable_compact Q.property
  have hF (i) : MeasurableSet (F i) := measurable_compact (compact_leftTranslate (center i).val Q.property)
  have hFO (i) : F i ⊆ O := by
    rintro _ ⟨q, hq, rfl⟩
    exact hKV ⟨(center i).val, (center i).property, q, hQV hq, rfl⟩
  have hSections (y : G) (_ : y ∈ O) : μ (⋃ i, ⋃ (_ : y ∈ F i), E i) ≤ μ V := by
    let s := Finset.univ.filter (fun i => y ∈ F i)
    have hEq : (⋃ i, ⋃ (_ : y ∈ F i), E i) = ⋃ i ∈ s, E i := by
      ext x
      simp only [Set.mem_iUnion, Finset.mem_filter, Finset.mem_univ, true_and, exists_prop, s]
    have hMeas := measurable_finset_union s E (fun i _ => hE i)
    rw [hEq, ← regular_leftTranslate hμ y (measurable_open hV.1)]
    refine measure_mono_on_measurable μ hMeas (measurable_open (isOpen_leftTranslate y hV.1)) ?_
    intro x hx
    obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hx
    exact rectangle_section_subset hW hV hWQ _ (hET i hxi) (Finset.mem_filter.mp hi).2
  have h := finite_rectangle_bound μ ν E F hE hDisjoint hF hFO (measurable_open hO) hSections
  calc
    μ K.val * ν Q.val = (∑ i, μ (E i)) * ν Q.val := by
      rw [← measure_fin_partition μ E hE hDisjoint, hUnionE]
    _ = ∑ i, μ (E i) * ν (F i) := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun i _ => by
        rw [show ν (F i) = ν Q.val from regular_leftTranslate hν _ hQ]
    _ ≤ μ V * ν O := h
    _ = ν O * μ V := mul_comm _ _

/-- One common neighborhood gives the bound for one compact set and one open set. -/
theorem compact_open_mass_bound {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K : CompactSet G) {O V : Set G}
    (hO : IsOpen O) (hV : SymmetricOpenOne V) (hKV : setProduct K.val V ⊆ O) :
    μ K.val * ν V ≤ ν O * μ V := by
  by_cases hZero : μ K.val = 0
  · rw [hZero, zero_mul]
    exact bot_le
  let I := {Q : CompactSet G // Q.val ⊆ V}
  let mass (Q : I) := ν Q.val.val
  have hSup : ν V = ⨆ Q, mass Q := by
    rw [hν.innerRegularOnOpens _ hV.1]
    refine le_antisymm (iSup_le fun Q => iSup_le fun hQV => iSup_le fun hQ => ?_)
      (iSup_le fun Q => ?_)
    · exact le_iSup mass (⟨⟨Q, hQ⟩, hQV⟩ : I)
    · exact le_iSup_of_le Q.val.val (le_iSup_of_le Q.property
        (le_iSup (fun _ : IsCompact Q.val.val => ν Q.val.val) Q.val.property))
  have hFinite := ne_of_lt (hμ.finiteOnCompacts K.val K.property)
  have hScale := (ennreal_scale_bounds (μ K.val).toNNReal
    (ENNReal.toNNReal_pos hZero hFinite) mass).1
  rw [ENNReal.coe_toNNReal hFinite] at hScale
  rw [hSup, hScale]
  exact iSup_le fun Q => compact_mass_bound_of_subset hμ hν K Q.val hO hV hKV Q.property

end

variable [T2Space G] [LocallyCompactSpace G] [MeasurableSpace G] [BorelSpace G]

/-- A common small neighborhood cancels from the two compact-to-open comparisons. -/
private theorem compact_open_cross_bound {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K L : CompactSet G) {O P : Set G}
    (hO : IsOpen O) (hP : IsOpen P) (hKO : K.val ⊆ O) (hLP : L.val ⊆ P) :
    μ K.val * ν L.val ≤ ν O * μ P := by
  obtain ⟨U, hU, hKU⟩ := exists_right_thickening K.property hO hKO
  obtain ⟨T, hT, hLT⟩ := exists_right_thickening L.property hP hLP
  obtain ⟨C, hC, _⟩ := compact_nhds_inside_open
    (Set.mem_univ (1 : G)) TopologicalSpace.isOpen_univ
  obtain ⟨W, hW, hWW⟩ := exists_sym_square_subset (isOpen_interior C.val) hC
  let V := U ∩ (T ∩ W)
  have hV : SymmetricOpenOne V :=
    ⟨TopologicalSpace.isOpen_inter _ _ hU.1 (TopologicalSpace.isOpen_inter _ _ hT.1 hW.1),
      ⟨hU.2.1, hT.2.1, hW.2.1⟩, fun x hx => ⟨hU.2.2 x hx.1, hT.2.2 x hx.2.1, hW.2.2 x hx.2.2⟩⟩
  have hVC : V ⊆ C.val := by
    intro x hx
    exact interior_subset (hWW ⟨x, hx.2.2, 1, hW.2.1, mul_one x⟩)
  have finiteMass {m : Measure G} (hm : IsRegularHaarMeasure m) : m V ≠ ∞ :=
    ne_of_lt (lt_of_le_of_lt
      (measure_mono_on_measurable m (measurable_open hV.1) (measurable_compact C.property) hVC)
      (hm.finiteOnCompacts _ C.property))
  have posMass {m : Measure G} (hm : IsRegularHaarMeasure m) : m V ≠ 0 :=
    ne_of_gt (regular_positive_open hm hV.1 ⟨1, hV.2.1⟩)
  have hFirst := compact_open_mass_bound hμ hν K hO hV
    (fun _ ⟨k, hk, v, hv, e⟩ => hKU ⟨k, hk, v, hv.1, e⟩)
  have hSecond := compact_open_mass_bound hν hμ L hP hV
    (fun _ ⟨l, hl, v, hv, e⟩ => hLT ⟨l, hl, v, hv.2.1, e⟩)
  let c := μ V * ν V
  have hProduct : (μ K.val * ν L.val) * c ≤ (ν O * μ P) * c := by
    calc
      (μ K.val * ν L.val) * c = (μ K.val * ν V) * (ν L.val * μ V) := by
        dsimp only [c]
        rw [mul_comm (μ V) (ν V), mul_mul_mul_comm]
      _ ≤ (ν O * μ V) * (μ P * ν V) := mul_le_mul' hFirst hSecond
      _ = (ν O * μ P) * c := mul_mul_mul_comm _ _ _ _
  have hInv : c * c⁻¹ = 1 := by
    rw [mul_comm c]
    exact ENNReal.inv_mul_cancel (ne_of_gt (ENNReal.mul_pos (posMass hμ) (posMass hν)))
      (ENNReal.mul_ne_top (finiteMass hμ) (finiteMass hν))
  have hCancel := mul_le_mul_left hProduct c⁻¹
  simpa only [mul_assoc, hInv, mul_one] using hCancel

omit [IsTopologicalGroup G] in
/-- Interiors of compact neighborhoods are cofinal for the outer regularity formula. -/
private theorem compact_outerRegular_inf_interior {μ : Measure G} (hμ : IsRegularHaarMeasure μ)
    (K : CompactSet G) :
    μ K.val = ⨅ C : {C : CompactSet G // K.val ⊆ interior C.val}, μ (interior C.val.val) := by
  refine le_antisymm (le_iInf fun C => ?_) ?_
  · exact measure_mono_on_measurable μ (measurable_compact K.property)
      (measurable_open (isOpen_interior _)) C.property
  · rw [hμ.outerRegular _ (measurable_compact K.property)]
    refine le_iInf fun O => le_iInf fun hKO => le_iInf fun hO => ?_
    obtain ⟨C, hKC, hCO⟩ := compact_inside_open K.property hO hKO
    exact le_trans (iInf_le _ ⟨C, hKC⟩)
      (measure_mono_on_measurable μ (measurable_open (isOpen_interior _)) (measurable_open hO)
        (fun _ hx => hCO (interior_subset hx)))

omit [IsTopologicalGroup G] in
/-- Transfer a lower bound on scaled masses of compact interiors to the compact set. -/
private theorem compact_mass_mul_lower_bound {μ : Measure G} (hμ : IsRegularHaarMeasure μ)
    (K : CompactSet G) {a b : ℝ≥0∞} (ha : a ≠ ∞)
    (h : ∀ C : CompactSet G, K.val ⊆ interior C.val → b ≤ a * μ (interior C.val)) :
    b ≤ a * μ K.val := by
  by_cases hZero : a = 0
  · obtain ⟨C, hKC, _⟩ := compact_inside_open K.property TopologicalSpace.isOpen_univ
      (fun _ _ => trivial)
    rw [hZero, zero_mul]
    simpa only [hZero, zero_mul] using h C hKC
  let mass (C : {C : CompactSet G // K.val ⊆ interior C.val}) := μ (interior C.val.val)
  have hScale := (ennreal_scale_bounds a.toNNReal (ENNReal.toNNReal_pos hZero ha) mass).2
  rw [ENNReal.coe_toNNReal ha] at hScale
  rw [compact_outerRegular_inf_interior hμ K]
  change b ≤ a * (⨅ C, mass C)
  rw [hScale]
  exact le_iInf fun C => h C.val C.property

/-- Take the two outer infima in the compact-to-open cross bound. -/
private theorem compact_cross_mass_le {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K L : CompactSet G) :
    μ K.val * ν L.val ≤ ν K.val * μ L.val := by
  rw [mul_comm (ν K.val)]
  refine compact_mass_mul_lower_bound hν K (ne_of_lt (hμ.finiteOnCompacts _ L.property)) ?_
  intro C hKC
  rw [mul_comm (μ L.val)]
  refine compact_mass_mul_lower_bound hμ L ?_ ?_
  · exact ne_of_lt (lt_of_le_of_lt
      (measure_mono_on_measurable ν (measurable_open (isOpen_interior _))
        (measurable_compact C.property) interior_subset)
      (hν.finiteOnCompacts _ C.property))
  · intro D hLD
    exact compact_open_cross_bound hμ hν K L (isOpen_interior _) (isOpen_interior _) hKC hLD

/-- The two cross products of compact masses for two regular left Haar measures are equal. -/
theorem compact_cross_mass {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K L : CompactSet G) :
    μ K.val * ν L.val = ν K.val * μ L.val := by
  exact le_antisymm (compact_cross_mass_le hμ hν K L) (compact_cross_mass_le hν hμ K L)

end Haar
