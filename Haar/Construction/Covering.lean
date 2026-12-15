module

public import Haar.Measure.CompactContent
public import Haar.Topology.Group
public import Haar.Topology.Pointwise

/-! The covering-number construction of invariant compact content. -/

@[expose] public section

open scoped NNReal

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- Minimum size of a finite cover of `K` by left translates of `U` when such a cover exists. -/
noncomputable def coverNumber (K U : Set G) : ℕ :=
  sInf {n | ∃ t : Finset G, t.card = n ∧ K ⊆ ⋃ g ∈ t, leftTranslate g U}

variable [IsTopologicalGroup G]

/-- A minimum cover exists, its count bounds all cover sizes, and it is zero exactly for the
empty set. -/
theorem coverNumber_attained {K U : Set G} (hK : IsCompact K)
    (hU : (interior U).Nonempty) :
    (∃ t : Finset G, t.card = coverNumber K U ∧ K ⊆ ⋃ g ∈ t, leftTranslate g U) ∧
    (∀ t : Finset G, (K ⊆ ⋃ g ∈ t, leftTranslate g U) → coverNumber K U ≤ t.card) ∧
    (coverNumber K U = 0 ↔ K = ∅) := by
  classical
  obtain ⟨t, ht⟩ := finite_translate_cover hK hU
  let sizes : Set ℕ := {n | ∃ t : Finset G, t.card = n ∧ K ⊆ ⋃ g ∈ t, leftTranslate g U}
  have hne : sizes.Nonempty := ⟨t.card, t, rfl, ht⟩
  have hmin : coverNumber K U ∈ sizes := by
    change sInf sizes ∈ sizes
    rw [Nat.sInf_def hne]
    exact Nat.find_spec hne
  have hle (s : Finset G) (hs : K ⊆ ⋃ g ∈ s, leftTranslate g U) :
      coverNumber K U ≤ s.card := by
    change sInf sizes ≤ s.card
    rw [Nat.sInf_def hne]
    exact Nat.find_min' hne (show s.card ∈ sizes from ⟨s, rfl, hs⟩)
  refine ⟨hmin, hle, ?_⟩
  constructor
  · intro hzero
    obtain ⟨s, hcard, hs⟩ := hmin
    have hsEmpty : s = ∅ := Finset.card_eq_zero.mp (hcard.trans hzero)
    subst s
    apply Set.ext
    intro x
    constructor
    · intro hx
      obtain ⟨g, hg, _⟩ := Set.mem_iUnion₂.mp (hs hx)
      exact (Finset.notMem_empty g hg).elim
    · intro hx
      exact (Set.notMem_empty x hx).elim
  · rintro rfl
    exact Nat.le_zero.mp (hle ∅ (fun x hx => (Set.notMem_empty x hx).elim))

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Translating the centers of a cover covers the translated set without increasing the size. -/
private theorem translate_finset_cover {K U : Set G} {t : Finset G}
    (ht : K ⊆ ⋃ a ∈ t, leftTranslate a U) (g : G) :
    ∃ s : Finset G, s.card ≤ t.card ∧ leftTranslate g K ⊆ ⋃ a ∈ s, leftTranslate a U := by
  classical
  refine ⟨t.image (fun a => g * a), Finset.card_image_le, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨a, ha, u, hu, rfl⟩ := Set.mem_iUnion₂.mp (ht hx)
  exact Set.mem_iUnion₂.mpr
    ⟨g * a, Finset.mem_image.mpr ⟨a, ha, rfl⟩, u, hu, mul_assoc g a u⟩

/-- Applying the center translation in both directions preserves the minimum size. -/
private theorem coverNumber_translate {K U : Set G} (hK : IsCompact K)
    (hU : (interior U).Nonempty) (g : G) :
    coverNumber (leftTranslate g K) U = coverNumber K U := by
  have translate_le {A : Set G} (hA : IsCompact A) (a : G) :
      coverNumber (leftTranslate a A) U ≤ coverNumber A U := by
    obtain ⟨t, hcard, ht⟩ := (coverNumber_attained hA hU).1
    obtain ⟨s, hsCard, hs⟩ := translate_finset_cover ht a
    exact le_trans ((coverNumber_attained (compact_leftTranslate a hA) hU).2.1 s hs)
      (hcard ▸ hsCard)
  have hinverse : leftTranslate g⁻¹ (leftTranslate g K) = K := by
    apply Set.ext
    intro x
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      change g⁻¹ * (g * y) ∈ K
      rwa [inv_mul_cancel_left]
    · intro hx
      exact ⟨g * x, ⟨x, hx, rfl⟩, inv_mul_cancel_left g x⟩
  apply le_antisymm (translate_le hK g)
  have hback := translate_le (compact_leftTranslate g hK) g⁻¹
  rwa [hinverse] at hback

/-- Joining two minimizing covers bounds the count of the union from above. -/
private theorem coverNumber_union_le {K L U : Set G} (hK : IsCompact K) (hL : IsCompact L)
    (hU : (interior U).Nonempty) : coverNumber (K ∪ L) U ≤ coverNumber K U + coverNumber L U := by
  classical
  obtain ⟨s, hsCard, hs⟩ := (coverNumber_attained hK hU).1
  obtain ⟨t, htCard, ht⟩ := (coverNumber_attained hL hU).1
  have hcover : K ∪ L ⊆ ⋃ a ∈ s ∪ t, leftTranslate a U := by
    intro x hx
    rcases hx with hxK | hxL
    · obtain ⟨a, ha, hxa⟩ := Set.mem_iUnion₂.mp (hs hxK)
      exact Set.mem_iUnion₂.mpr ⟨a, Finset.mem_union.mpr (Or.inl ha), hxa⟩
    · obtain ⟨a, ha, hxa⟩ := Set.mem_iUnion₂.mp (ht hxL)
      exact Set.mem_iUnion₂.mpr ⟨a, Finset.mem_union.mpr (Or.inr ha), hxa⟩
  calc
    coverNumber (K ∪ L) U ≤ (s ∪ t).card :=
      (coverNumber_attained (compact_union hK hL) hU).2.1 _ hcover
    _ ≤ s.card + t.card := Finset.card_union_le s t
    _ = coverNumber K U + coverNumber L U := by rw [hsCard, htCard]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- The translates meeting a set still cover it after the unused centers are removed. -/
private theorem covers_filter_meets {A U : Set G} {t : Finset G}
    [DecidablePred (fun a : G => (leftTranslate a U ∩ A).Nonempty)]
    (ht : A ⊆ ⋃ a ∈ t, leftTranslate a U) :
    A ⊆ ⋃ a ∈ t.filter (fun a => (leftTranslate a U ∩ A).Nonempty), leftTranslate a U := by
  intro x hx
  obtain ⟨a, ha, hxa⟩ := Set.mem_iUnion₂.mp (ht hx)
  exact Set.mem_iUnion₂.mpr ⟨a, Finset.mem_filter.mpr ⟨ha, x, hxa, hx⟩, hxa⟩

/-- For a separated pair, the two groups of centers give the reverse union inequality. -/
private theorem coverNumber_separated_le {K L U : Set G} (hK : IsCompact K) (hL : IsCompact L)
    (hU : (interior U).Nonempty)
    (hsep : ∀ g : G, ¬ ((leftTranslate g U ∩ K).Nonempty ∧ (leftTranslate g U ∩ L).Nonempty)) :
    coverNumber K U + coverNumber L U ≤ coverNumber (K ∪ L) U := by
  classical
  obtain ⟨t, htCard, ht⟩ := (coverNumber_attained (compact_union hK hL) hU).1
  let sK := t.filter (fun a => (leftTranslate a U ∩ K).Nonempty)
  let sL := t.filter (fun a => (leftTranslate a U ∩ L).Nonempty)
  have hcoverK : K ⊆ ⋃ a ∈ sK, leftTranslate a U :=
    covers_filter_meets (fun _ hx => ht (Or.inl hx))
  have hcoverL : L ⊆ ⋃ a ∈ sL, leftTranslate a U :=
    covers_filter_meets (fun _ hx => ht (Or.inr hx))
  have hdis : Disjoint sK sL := Finset.disjoint_left.mpr
    (fun {_} haK haL => hsep _ ⟨(Finset.mem_filter.mp haK).2, (Finset.mem_filter.mp haL).2⟩)
  have hsub : sK ∪ sL ⊆ t := by
    intro a ha
    rcases Finset.mem_union.mp ha with haK | haL
    · exact (Finset.mem_filter.mp haK).1
    · exact (Finset.mem_filter.mp haL).1
  calc
    coverNumber K U + coverNumber L U ≤ sK.card + sL.card :=
      Nat.add_le_add ((coverNumber_attained hK hU).2.1 _ hcoverK)
        ((coverNumber_attained hL hU).2.1 _ hcoverL)
    _ = (sK ∪ sL).card := (Finset.card_union_of_disjoint hdis).symm
    _ ≤ t.card := Finset.card_le_card hsub
    _ = coverNumber (K ∪ L) U := htCard

/-- Covering counts are monotone, left invariant, subadditive and additive on separated pairs. -/
theorem coverNumber_laws {K L U : Set G} (hK : IsCompact K) (hL : IsCompact L)
    (hU : (interior U).Nonempty) :
    (K ⊆ L → coverNumber K U ≤ coverNumber L U) ∧
    (∀ g : G, coverNumber (leftTranslate g K) U = coverNumber K U) ∧
    (coverNumber (K ∪ L) U ≤ coverNumber K U + coverNumber L U) ∧
    ((∀ g : G, ¬ ((leftTranslate g U ∩ K).Nonempty ∧ (leftTranslate g U ∩ L).Nonempty)) →
      coverNumber (K ∪ L) U = coverNumber K U + coverNumber L U) := by
  have hunion := coverNumber_union_le hK hL hU
  refine ⟨fun hsub => ?_, coverNumber_translate hK hU, hunion, fun hsep => ?_⟩
  · obtain ⟨t, hcard, ht⟩ := (coverNumber_attained hL hU).1
    exact hcard ▸ (coverNumber_attained hK hU).2.1 t (fun _ hx => ht (hsub hx))
  · exact le_antisymm hunion (coverNumber_separated_le hK hL hU hsep)

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Refining a translate cover uses at most one center for each pair of original centers. -/
private theorem refine_finset_cover {K L U : Set G} {s t : Finset G}
    (hs : K ⊆ ⋃ a ∈ s, leftTranslate a L) (ht : L ⊆ ⋃ b ∈ t, leftTranslate b U) :
    ∃ r : Finset G, r.card ≤ s.card * t.card ∧ K ⊆ ⋃ c ∈ r, leftTranslate c U := by
  classical
  let pairs := s ×ˢ t
  let center (p : G × G) := p.1 * p.2
  refine ⟨pairs.image center, le_trans Finset.card_image_le (Finset.card_product s t).le, ?_⟩
  intro x hx
  obtain ⟨a, ha, y, hy, rfl⟩ := Set.mem_iUnion₂.mp (hs hx)
  obtain ⟨b, hb, z, hz, rfl⟩ := Set.mem_iUnion₂.mp (ht hy)
  exact Set.mem_iUnion₂.mpr
    ⟨a * b, Finset.mem_image.mpr ⟨(a, b), Finset.mem_product.mpr ⟨ha, hb⟩, rfl⟩,
      z, hz, mul_assoc a b z⟩

/-- Composing two finite translate covers bounds the minimum size of the refined cover. -/
theorem coverNumber_refinement {K L U : Set G} (hK : IsCompact K) (hL : IsCompact L)
    (hLInterior : (interior L).Nonempty) (hU : (interior U).Nonempty) :
    coverNumber K U ≤ coverNumber K L * coverNumber L U := by
  obtain ⟨s, hsCard, hs⟩ := (coverNumber_attained hK hLInterior).1
  obtain ⟨t, htCard, ht⟩ := (coverNumber_attained hL hU).1
  obtain ⟨r, hrCard, hr⟩ := refine_finset_cover hs ht
  calc
    coverNumber K U ≤ r.card := (coverNumber_attained hK hU).2.1 r hr
    _ ≤ s.card * t.card := hrCard
    _ = coverNumber K L * coverNumber L U := by rw [hsCard, htCard]

omit [IsTopologicalGroup G] in
/-- Covering counts divided in the reals by the count for a fixed reference compact. -/
noncomputable def normalizedCover (K₀ : CompactSet G)
    (U : {V : Set G // SymmetricOpenOne V}) (K : CompactSet G) : ℝ :=
  (coverNumber K.val U.val : ℝ) / (coverNumber K₀.val U.val : ℝ)

omit [IsTopologicalGroup G] in
/-- Each neighborhood index has nonempty interior because it is open and contains the identity. -/
private theorem neighborhood_interior (U : {V : Set G // SymmetricOpenOne V}) :
    (interior U.val).Nonempty :=
  ⟨1, subset_interior_of_isOpen U.property.1 U.property.2.1⟩

/-- The reference compact has a positive covering count at every neighborhood index. -/
private theorem reference_count_pos (K₀ : CompactSet G) (hK₀ : (interior K₀.val).Nonempty)
    (U : {V : Set G // SymmetricOpenOne V}) :
    0 < (coverNumber K₀.val U.val : ℝ) := by
  apply Nat.cast_pos.mpr
  apply Nat.pos_of_ne_zero
  intro hzero
  have hempty := (coverNumber_attained K₀.property (neighborhood_interior U)).2.2.mp hzero
  obtain ⟨x, hx⟩ := hK₀
  have hxK : x ∈ K₀.val := interior_subset hx
  rw [hempty] at hxK
  exact Set.notMem_empty x hxK

/-- The ratios have a coordinatewise bound independent of the neighborhood index. -/
theorem normalizedCover_bounds (K₀ : CompactSet G) (hK₀ : (interior K₀.val).Nonempty)
    (U : {V : Set G // SymmetricOpenOne V}) :
    (∀ K : CompactSet G, normalizedCover K₀ U K ∈ Set.Icc 0 (coverNumber K.val K₀.val : ℝ)) ∧
    normalizedCover K₀ U K₀ = 1 := by
  have hpos := reference_count_pos K₀ hK₀ U
  refine ⟨fun K => ⟨div_nonneg (Nat.cast_nonneg _) hpos.le, ?_⟩, div_self hpos.ne'⟩
  apply (div_le_iff₀ hpos).mpr
  rw [← Nat.cast_mul]
  exact Nat.mono_cast
    (coverNumber_refinement K.property K₀.property hK₀ (neighborhood_interior U))

/-- Dividing by the common positive denominator preserves the covering count laws. -/
private theorem normalizedCover_laws (K₀ : CompactSet G) (hK₀ : (interior K₀.val).Nonempty)
    (U : {V : Set G // SymmetricOpenOne V}) (K L : CompactSet G) :
    let KL : CompactSet G := ⟨K.val ∪ L.val, compact_union K.property L.property⟩
    (K.val ⊆ L.val → normalizedCover K₀ U K ≤ normalizedCover K₀ U L) ∧
    (∀ g, normalizedCover K₀ U (translateCompact g K) = normalizedCover K₀ U K) ∧
    (normalizedCover K₀ U KL ≤ normalizedCover K₀ U K + normalizedCover K₀ U L) ∧
    ((∀ g : G, ¬ ((leftTranslate g U.val ∩ K.val).Nonempty ∧
      (leftTranslate g U.val ∩ L.val).Nonempty)) →
      normalizedCover K₀ U KL = normalizedCover K₀ U K + normalizedCover K₀ U L) := by
  obtain ⟨hmono, htranslate, hunion, hdis⟩ :=
    coverNumber_laws K.property L.property (neighborhood_interior U)
  have hden := (reference_count_pos K₀ hK₀ U).le
  dsimp only [normalizedCover, translateCompact]
  refine ⟨fun hsub => div_le_div_of_nonneg_right (Nat.mono_cast (hmono hsub)) hden,
    fun g => ?_, ?_, fun hsep => ?_⟩
  · rw [htranslate g]
  · rw [← add_div, ← Nat.cast_add]
    exact div_le_div_of_nonneg_right (Nat.mono_cast hunion) hden
  · rw [hdis hsep, Nat.cast_add, add_div]

omit [IsTopologicalGroup G] in
/-- The tail cut out by a symmetric open identity neighborhood consists of its subneighborhoods. -/
def neighborhoodTails : Set (Set {V : Set G // SymmetricOpenOne V}) :=
  {T | ∃ V : {V : Set G // SymmetricOpenOne V}, T = {U | U.val ⊆ V.val}}

omit [IsTopologicalGroup G] in
/-- The whole group is a symmetric open identity neighborhood. -/
private def wholeNeighborhood : {V : Set G // SymmetricOpenOne V} :=
  ⟨Set.univ, TopologicalSpace.isOpen_univ, trivial, fun _ _ => trivial⟩

omit [IsTopologicalGroup G] in
/-- The family of neighborhood tails has the finite-intersection property. -/
theorem neighborhood_tails_fip : HasFiniteIntersections (neighborhoodTails (G := G)) := by
  classical
  intro t ht
  have chooseNeighborhood (T : Set {V : Set G // SymmetricOpenOne V}) :
      ∃ V : {V : Set G // SymmetricOpenOne V}, T ∈ t → T = {U | U.val ⊆ V.val} := by
    by_cases hT : T ∈ t
    · obtain ⟨V, hV⟩ := ht T hT
      exact ⟨V, fun _ => hV⟩
    · exact ⟨wholeNeighborhood, fun h => (hT h).elim⟩
  choose V hV using chooseNeighborhood
  let W : Set G := ⋂ T ∈ t, (V T).val
  have hW : SymmetricOpenOne W :=
    ⟨open_finset_inter t (fun T => (V T).val) (fun T _ => (V T).property.1),
      Set.mem_iInter₂.mpr (fun T _ => (V T).property.2.1),
      fun x hx => Set.mem_iInter₂.mpr (fun T hT =>
        (V T).property.2.2 x (Set.mem_iInter₂.mp hx T hT))⟩
  refine ⟨⟨W, hW⟩, fun T hT => ?_⟩
  rw [hV T hT]
  exact fun _ hx => Set.mem_iInter₂.mp hx T hT

/-- Left invariance of compact content checks left translates of compact sets. -/
def CompactContent.LeftInvariant (c : CompactContent G) : Prop :=
  ∀ (g : G) (K : CompactSet G), c.mass (translateCompact g K) = c.mass K

/-- On the test coordinates, errors less than half the tolerance suffice for this expression. -/
private def CoordinateErrorBound {J : Type*} (s : Finset J) (F : (J → ℝ) → ℝ) : Prop :=
  ∀ {q h : J → ℝ} {ε : ℝ}, 0 < ε →
    (∀ j ∈ s, |q j - h j| < ε / 2) → |F q - F h| < ε

/-- Constants satisfy every coordinate error test. -/
private theorem coordinateError_const {J : Type*} (s : Finset J) (b : ℝ) :
    CoordinateErrorBound s (fun _ => b) := by
  intro q h ε hε _
  rwa [sub_self, abs_zero]

/-- A tested coordinate changes by less than the tolerance. -/
private theorem coordinateError_eval {J : Type*} {s : Finset J} {j : J} (hj : j ∈ s) :
    CoordinateErrorBound s (fun q => q j) := by
  intro q h ε hε htest
  exact lt_trans (htest j hj) (half_lt_self hε)

/-- The errors of two tested coordinates add to less than the tolerance. -/
private theorem coordinateError_add {J : Type*} {s : Finset J} {j k : J}
    (hj : j ∈ s) (hk : k ∈ s) : CoordinateErrorBound s (fun q => q j + q k) := by
  intro q h ε _ htest
  calc
    |(q j + q k) - (h j + h k)| = |(q j - h j) + (q k - h k)| := by rw [add_sub_add_comm]
    _ ≤ |q j - h j| + |q k - h k| := abs_add_le _ _
    _ < ε / 2 + ε / 2 := add_lt_add (htest j hj) (htest k hk)
    _ = ε := by
      have htwo : (0 : ℝ) < 2 := Nat.cast_pos.mpr (by decide : (0 : ℕ) < 2)
      exact @add_halves ℝ _ ⟨htwo.ne'⟩ ε

/-- A pointwise cluster preserves comparisons on a tail when both sides have finite error tests. -/
private theorem cluster_comparisons {I J : Type*} {tails : Set (Set I)}
    {f : I → J → ℝ} {h : J → ℝ} (hc : IsPointwiseCluster tails f h)
    {T : Set I} (hT : T ∈ tails) (s : Finset J) {l r : (J → ℝ) → ℝ}
    (hl : CoordinateErrorBound s l) (hr : CoordinateErrorBound s r) :
    ((∀ i ∈ T, l (f i) ≤ r (f i)) → l h ≤ r h) ∧
    ((∀ i ∈ T, l (f i) = r (f i)) → l h = r h) := by
  have transfer {l r : (J → ℝ) → ℝ}
      (hl : CoordinateErrorBound s l) (hr : CoordinateErrorBound s r)
      (hle : ∀ i ∈ T, l (f i) ≤ r (f i)) : l h ≤ r h := by
    by_contra hnot
    let ε := (l h - r h) / 2
    have hε : 0 < ε := half_pos (sub_pos.mpr (lt_of_not_ge hnot))
    obtain ⟨i, hi, htest⟩ := hc T hT s (ε / 2) (half_pos hε)
    have hleft : l h < l (f i) + ε :=
      sub_lt_iff_lt_add'.mp (abs_sub_lt_iff.mp (hl hε htest)).2
    have hright : r (f i) < r h + ε :=
      sub_lt_iff_lt_add'.mp (abs_sub_lt_iff.mp (hr hε htest)).1
    have hstrict : l h < l h := calc
      l h < l (f i) + ε := hleft
      _ ≤ r (f i) + ε := add_le_add_left (hle i hi) ε
      _ < (r h + ε) + ε := add_lt_add_left hright ε
      _ = l h := by
        have htwo : (0 : ℝ) < 2 := Nat.cast_pos.mpr (by decide : (0 : ℕ) < 2)
        have hgap : ε + ε = l h - r h := @add_halves ℝ _ ⟨htwo.ne'⟩ _
        rw [add_assoc, hgap, add_comm (r h), sub_add_cancel]
    exact (lt_irrefl _ hstrict)
  exact ⟨transfer hl hr, fun heq =>
    le_antisymm (transfer hl hr (fun i hi => (heq i hi).le))
      (transfer hr hl (fun i hi => (heq i hi).symm.le))⟩

/-- A nonnegative cluster point of the normalized counts is an invariant content of mass one
on the reference compact. -/
theorem normalized_cluster_laws [T2Space G] (K₀ : CompactSet G)
    (hK₀ : (interior K₀.val).Nonempty) {h : CompactSet G → ℝ}
    (hnonneg : ∀ K, 0 ≤ h K)
    (hcluster : IsPointwiseCluster neighborhoodTails (normalizedCover K₀) h) :
    ∃ c : CompactContent G, (∀ K, (c.mass K : ℝ) = h K) ∧
      c.LeftInvariant ∧ c.mass K₀ = 1 := by
  classical
  have hAll : (Set.univ : Set {V : Set G // SymmetricOpenOne V}) ∈ neighborhoodTails :=
    ⟨wholeNeighborhood, Set.ext (fun _ => ⟨fun _ _ _ => trivial, fun _ => trivial⟩)⟩
  have constant_eq (K : CompactSet G) (b : ℝ)
      (heq : ∀ U, normalizedCover K₀ U K = b) : h K = b :=
    (cluster_comparisons hcluster hAll {K}
      (coordinateError_eval (Finset.mem_singleton_self K))
      (coordinateError_const {K} b)).2 (fun U _ => heq U)
  let Kempty : CompactSet G := ⟨∅, compact_empty⟩
  have hempty : h Kempty = 0 := by
    apply constant_eq
    intro U
    have hcount := (coverNumber_attained Kempty.property (neighborhood_interior U)).2.2.mpr rfl
    rw [normalizedCover, hcount, Nat.cast_zero, zero_div]
  have href : h K₀ = 1 := constant_eq K₀ 1 (fun U => (normalizedCover_bounds K₀ hK₀ U).2)
  have hmono (K L : CompactSet G) (hsub : K.val ⊆ L.val) : h K ≤ h L :=
    (cluster_comparisons hcluster hAll {K, L}
      (coordinateError_eval (Finset.mem_insert_self K {L}))
      (coordinateError_eval (Finset.mem_insert_of_mem (Finset.mem_singleton_self L)))).1
      (fun U _ => (normalizedCover_laws K₀ hK₀ U K L).1 hsub)
  have hinv (g : G) (K : CompactSet G) : h (translateCompact g K) = h K :=
    (cluster_comparisons hcluster hAll {translateCompact g K, K}
      (coordinateError_eval (Finset.mem_insert_self (translateCompact g K) {K}))
      (coordinateError_eval (Finset.mem_insert_of_mem (Finset.mem_singleton_self K)))).2
      (fun U _ => (normalizedCover_laws K₀ hK₀ U K K).2.1 g)
  have unionComparisons (K L : CompactSet G) {T : Set {V : Set G // SymmetricOpenOne V}}
      (hT : T ∈ neighborhoodTails) :=
    let KL : CompactSet G := ⟨K.val ∪ L.val, compact_union K.property L.property⟩
    cluster_comparisons hcluster hT {KL, K, L}
      (coordinateError_eval (Finset.mem_insert_self KL {K, L}))
      (coordinateError_add (Finset.mem_insert_of_mem (Finset.mem_insert_self K {L}))
        (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_singleton_self L))))
  let mass (K : CompactSet G) : ℝ≥0 := ⟨h K, hnonneg K⟩
  let c : CompactContent G :=
    { mass := mass
      empty := Subtype.ext hempty
      mono := hmono
      union_le := fun K L => (unionComparisons K L hAll).1
        (fun U _ => (normalizedCover_laws K₀ hK₀ U K L).2.2.1)
      union_disjoint := by
        intro K L hKL
        obtain ⟨V, hV, hsep⟩ := exists_separating_neighborhood K.property L.property hKL
        let V₀ : {V : Set G // SymmetricOpenOne V} := ⟨V, hV⟩
        have hT : {U : {V : Set G // SymmetricOpenOne V} | U.val ⊆ V₀.val} ∈ neighborhoodTails :=
          ⟨V₀, rfl⟩
        exact Subtype.ext ((unionComparisons K L hT).2
          (fun U hU => (normalizedCover_laws K₀ hK₀ U K L).2.2.2 (hsep U.val hU))) }
  exact ⟨c, fun _ => rfl, fun g K => Subtype.ext (hinv g K), Subtype.ext href⟩

/-- Every reference compact set with interior admits an invariant content of mass one. -/
theorem exists_normalizedContent [T2Space G] (K₀ : CompactSet G)
    (hK₀ : (interior K₀.val).Nonempty) :
    ∃ c : CompactContent G, c.LeftInvariant ∧ c.mass K₀ = 1 := by
  obtain ⟨h, hbounds, hcluster⟩ := exists_pointwise_cluster (neighborhood_tails_fip (G := G))
    (fun K : CompactSet G => (coverNumber K.val K₀.val : ℝ)) (normalizedCover K₀)
    (fun U => (normalizedCover_bounds K₀ hK₀ U).1)
  obtain ⟨c, _, hinv, href⟩ := normalized_cluster_laws K₀ hK₀ (fun K => (hbounds K).1) hcluster
  exact ⟨c, hinv, href⟩

end Haar
