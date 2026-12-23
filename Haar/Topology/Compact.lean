module

public import Mathlib.Topology.Separation.Hausdorff

/-! Compact sets and finite covers in locally compact Hausdorff spaces. -/

@[expose] public section

open Set Filter
open scoped Topology

namespace Haar

universe u

variable {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A neighborhood of a point contains an open set around that point. -/
theorem mem_nhds_iff_open_subset {x : X} {s : Set X} :
    s ∈ 𝓝 x ↔ ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ s := by
  let F : Filter X :=
    { sets := {s | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ s}
      univ_sets := ⟨univ, TopologicalSpace.isOpen_univ, trivial, fun _ _ => trivial⟩
      sets_of_superset := fun ⟨U, hU, hxU, hUs⟩ hst => ⟨U, hU, hxU, fun _ hy => hst (hUs hy)⟩
      inter_sets := fun ⟨U, hU, hxU, hUs⟩ ⟨V, hV, hxV, hVt⟩ =>
        ⟨U ∩ V, TopologicalSpace.isOpen_inter U V hU hV, ⟨hxU, hxV⟩,
          fun _ hy => ⟨hUs hy.1, hVt hy.2⟩⟩ }
  rw [nhds_def]
  constructor
  · intro hs
    have hF : F ≤ ⨅ U ∈ {U : Set X | x ∈ U ∧ IsOpen U}, 𝓟 U :=
      le_iInf fun U => le_iInf fun hU => fun _ hUs => ⟨U, hU.2, hU.1, hUs⟩
    exact hF hs
  · rintro ⟨U, hU, hxU, hUs⟩
    have hle : (⨅ V ∈ {V : Set X | x ∈ V ∧ IsOpen V}, 𝓟 V) ≤ 𝓟 U :=
      le_trans (iInf_le _ U) (iInf_le _ (show x ∈ U ∧ IsOpen U from ⟨hxU, hU⟩))
    exact hle hUs

omit [TopologicalSpace X] in
/-- A filter containing the empty set contains every set. -/
private theorem filter_empty_mem_iff_bot {F : Filter X} : ∅ ∈ F ↔ F = ⊥ := by
  constructor
  · intro h
    exact le_antisymm (fun _ _ => F.sets_of_superset h fun _ hx => hx.elim) (fun _ _ => trivial)
  · rintro rfl
    trivial

/-- The supersets of the finite intersections of a family, with a fixed set
included in every intersection. -/
def filterOfFip {ι : Type*} (K : Set X) (A : ι → Set X) : Filter X where
  sets := {s | ∃ t : Finset ι, ∀ x ∈ K, (∀ i ∈ t, x ∈ A i) → x ∈ s}
  univ_sets := ⟨∅, fun _ _ _ => trivial⟩
  sets_of_superset := fun ⟨t, ht⟩ hst => ⟨t, fun x hx hA => hst (ht x hx hA)⟩
  inter_sets := by
    classical
    rintro s u ⟨t, ht⟩ ⟨v, hv⟩
    exact ⟨t ∪ v, fun x hx hA =>
      ⟨ht x hx (fun i hi => hA i (Finset.mem_union.mpr (.inl hi))),
        hv x hx (fun i hi => hA i (Finset.mem_union.mpr (.inr hi)))⟩⟩

omit [TopologicalSpace X] in
/-- If every finite intersection with the fixed set has a point, the filter is proper. -/
private theorem filterOfFip_neBot {ι : Type*} {K : Set X} {A : ι → Set X}
    (h : ∀ t : Finset ι, ∃ x ∈ K, ∀ i ∈ t, x ∈ A i) : NeBot (filterOfFip K A) := by
  refine ⟨fun he => ?_⟩
  have hempty := filter_empty_mem_iff_bot.mpr he
  obtain ⟨t, ht⟩ := hempty
  obtain ⟨x, hx, hA⟩ := h t
  exact ht x hx hA

/-- A point clusters along a filter if every open neighborhood meets every filter member. -/
private theorem clusterPt_iff_open_inter {x : X} {F : Filter X} :
    ClusterPt x F ↔ ∀ U : Set X, IsOpen U → x ∈ U → ∀ A ∈ F, (U ∩ A).Nonempty := by
  classical
  constructor
  · intro h U hU hx A hA
    by_contra hdisj
    have hempty : (∅ : Set X) ∈ 𝓝 x ⊓ F := Filter.mem_inf_iff.mpr
      ⟨U, mem_nhds_iff_open_subset.mpr ⟨U, hU, hx, fun _ hy => hy⟩, A, hA, by
        ext y
        exact ⟨False.elim, fun hy => hdisj ⟨y, hy⟩⟩⟩
    exact h.ne' (filter_empty_mem_iff_bot.mp hempty)
  · intro h
    refine ⟨fun he => ?_⟩
    obtain ⟨V, hV, A, hA, heq⟩ := Filter.mem_inf_iff.mp (filter_empty_mem_iff_bot.mpr he)
    obtain ⟨U, hU, hxU, hUV⟩ := mem_nhds_iff_open_subset.mp hV
    obtain ⟨y, hyU, hyA⟩ := h U hU hxU A hA
    have hy : y ∈ (∅ : Set X) := by
      rw [heq]
      exact ⟨hUV hyU, hyA⟩
    exact hy

-- Generate the filter from the complements of a cover with no finite subcover.
private theorem compact_subcover_of_filter {ι : Type*} {K : Set X} (hK : IsCompact K)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcover : K ⊆ ⋃ i, U i) :
    ∃ t : Finset ι, K ⊆ ⋃ i ∈ t, U i := by
  classical
  by_contra hno
  let F := filterOfFip K (fun i => (U i)ᶜ)
  have hF : NeBot F := filterOfFip_neBot fun t => by
    by_contra h
    apply hno
    refine ⟨t, fun x hx => ?_⟩
    by_contra hxcover
    exact h ⟨x, hx, fun i hi hxi => hxcover (mem_iUnion₂.mpr ⟨i, hi, hxi⟩)⟩
  have hFK : F ≤ 𝓟 K := fun _ hKs => ⟨∅, fun _ hx _ => hKs hx⟩
  obtain ⟨x, hx, hcluster⟩ := hK hFK
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcover hx)
  have hcompl : (U i)ᶜ ∈ F :=
    ⟨{i}, fun _ _ hA => hA i (Finset.mem_singleton.mpr rfl)⟩
  obtain ⟨y, hy, hyc⟩ := clusterPt_iff_open_inter.mp hcluster (U i) (hU i) hxi _ hcompl
  exact hyc hy

/-- The filter definition of compactness is equivalent to the finite open subcover property. -/
theorem compact_iff_openCover {K : Set X} :
    IsCompact K ↔
      ∀ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) → K ⊆ ⋃ i, U i →
        ∃ t : Finset ι, K ⊆ ⋃ i ∈ t, U i := by
  classical
  constructor
  · intro hK ι
    exact compact_subcover_of_filter (ι := ι) hK
  · intro hcover F hF hFK
    by_contra hno
    have htest (x : K) : ∃ U : Set X, IsOpen U ∧ (x : X) ∈ U ∧ Uᶜ ∈ F := by
      by_contra h
      apply hno
      refine ⟨x, x.property, clusterPt_iff_open_inter.mpr fun U hU hx A hA => ?_⟩
      by_contra hdisj
      apply h
      exact ⟨U, hU, hx, F.sets_of_superset hA (fun y hy hyU => hdisj ⟨y, hyU, hy⟩)⟩
    choose U hU hxU hUF using htest
    obtain ⟨t, ht⟩ := hcover K U hU (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hxU ⟨x, hx⟩⟩)
    have havoid : ∀ t : Finset K, {x | ∀ i ∈ t, x ∉ U i} ∈ F := by
      intro t
      induction t using Finset.induction_on with
      | empty => exact F.sets_of_superset F.univ_sets fun x _ i hi =>
          False.elim (Finset.notMem_empty i hi)
      | insert i t _ ih =>
        exact F.sets_of_superset (F.inter_sets (hUF i) ih) fun x hx j hj =>
          (Finset.mem_insert.mp hj).elim (fun e => e.symm ▸ hx.1) (hx.2 j)
    have hKF : K ∈ F := hFK (show K ∈ 𝓟 K from fun _ hx => hx)
    have hempty : (∅ : Set X) ∈ F :=
      F.sets_of_superset (F.inter_sets hKF (havoid t)) fun x hx => by
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx.1)
        exact hx.2 i hi hxi
    exact hF.ne' (filter_empty_mem_iff_bot.mp hempty)

/-- A compact set in an open cover lies in the union of a finite subfamily. -/
theorem compact_subcover {ι : Type*} {K : Set X} (hK : IsCompact K)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcover : K ⊆ ⋃ i, U i) :
    ∃ t : Finset ι, K ⊆ ⋃ i ∈ t, U i :=
  compact_subcover_of_filter hK U hU hcover

/-- The empty set is compact. -/
theorem compact_empty : IsCompact (∅ : Set X) := by
  apply compact_iff_openCover.mpr
  exact fun _ _ _ _ => ⟨∅, fun _ hx => False.elim hx⟩

/-- The union of two compact sets is compact. -/
theorem compact_union {K L : Set X} (hK : IsCompact K) (hL : IsCompact L) :
    IsCompact (K ∪ L) := by
  classical
  apply compact_iff_openCover.mpr
  intro ι U hU hcover
  obtain ⟨s, hs⟩ := compact_subcover hK U hU fun _ hx => hcover (.inl hx)
  obtain ⟨t, ht⟩ := compact_subcover hL U hU fun _ hx => hcover (.inr hx)
  refine ⟨s ∪ t, fun x hx => ?_⟩
  rcases hx with hx | hx
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union.mpr (.inl hi), hxi⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union.mpr (.inr hi), hxi⟩

/-- A finite union of compact sets is compact. -/
theorem compact_finset_union {ι : Type*} (t : Finset ι) (C : ι → Set X)
    (hC : ∀ i ∈ t, IsCompact (C i)) : IsCompact (⋃ i ∈ t, C i) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    rw [show (⋃ i ∈ (∅ : Finset ι), C i) = ∅ from by
      ext x
      exact ⟨fun hx => by
        obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp hx
        exact Finset.notMem_empty i hi, False.elim⟩]
    exact compact_empty
  | insert i t _ ih =>
    rw [show (⋃ j ∈ insert i t, C j) = C i ∪ (⋃ j ∈ t, C j) from by
      ext x
      simp only [mem_iUnion₂, mem_union, Finset.mem_insert]
      constructor
      · rintro ⟨j, rfl | hj, hx⟩
        · exact .inl hx
        · exact .inr ⟨j, hj, hx⟩
      · rintro (hx | ⟨j, hj, hx⟩)
        · exact ⟨i, .inl rfl, hx⟩
        · exact ⟨j, .inr hj, hx⟩]
    exact compact_union (hC i (Finset.mem_insert.mpr (.inl rfl)))
      (ih fun j hj => hC j (Finset.mem_insert.mpr (.inr hj)))

/-- The intersection of a compact set and a closed set is compact. -/
theorem compact_inter_closed {K L : Set X} (hK : IsCompact K) (hL : IsClosed L) :
    IsCompact (K ∩ L) := by
  classical
  apply compact_iff_openCover.mpr
  intro ι U hU hcover
  let V := fun i => Option.elim i Lᶜ U
  have hV (i) : IsOpen (V i) := by
    cases i with
    | none => exact hL.isOpen_compl
    | some i => exact hU i
  obtain ⟨t, ht⟩ := compact_subcover hK V hV fun x hx => by
    by_cases hxL : x ∈ L
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (show x ∈ K ∩ L from ⟨hx, hxL⟩))
      exact mem_iUnion.mpr ⟨some i, hi⟩
    · exact mem_iUnion.mpr ⟨none, hxL⟩
  refine ⟨Finset.eraseNone t, fun x hx => ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx.1)
  cases i with
  | none => exact False.elim (hxi hx.2)
  | some i => exact mem_iUnion₂.mpr ⟨i, Finset.mem_eraseNone.mpr hi, hxi⟩

/-- A closed subset of a compact set is compact. -/
theorem compact_closedSubset {K L : Set X} (hK : IsCompact K) (hL : IsClosed L)
    (hLK : L ⊆ K) : IsCompact L := by
  rw [← inter_eq_right.mpr hLK]
  exact compact_inter_closed hK hL

/-- A continuous image of a compact set is compact. -/
theorem compact_image {K : Set X} (hK : IsCompact K) {f : X → Y}
    (hf : Continuous f) : IsCompact (f '' K) := by
  apply compact_iff_openCover.mpr
  intro ι U hU hcover
  obtain ⟨t, ht⟩ := compact_subcover hK (fun i => f ⁻¹' U i)
    (fun i => hf.isOpen_preimage _ (hU i)) fun x hx => by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (show f x ∈ f '' K from ⟨x, hx, rfl⟩))
      exact mem_iUnion.mpr ⟨i, hi⟩
  refine ⟨t, fun y hy => ?_⟩
  obtain ⟨x, hx, rfl⟩ := hy
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
  exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩

/-- A set is open if each of its points belongs to an open subset of it. -/
theorem isOpen_of_open_subsets {s : Set X}
    (h : ∀ x ∈ s, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ s) : IsOpen s := by
  let opens : Set (Set X) := {U | IsOpen U ∧ U ⊆ s}
  have hs : (⋃₀ opens) = s := by
    ext x
    constructor
    · intro hx
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
      exact hU.2 hxU
    · intro hx
      obtain ⟨U, hU, hxU, hUs⟩ := h x hx
      exact mem_sUnion.mpr ⟨U, ⟨hU, hUs⟩, hxU⟩
  rw [← hs]
  exact TopologicalSpace.isOpen_sUnion opens fun _ hU => hU.1

/-- Intersecting a finite family of opens gives an open set. -/
theorem open_finset_inter {ι : Type*} (t : Finset ι) (U : ι → Set X)
    (hU : ∀ i ∈ t, IsOpen (U i)) : IsOpen (⋂ i ∈ t, U i) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    rw [show (⋂ i ∈ (∅ : Finset ι), U i) = univ from by
      ext x
      exact ⟨fun _ => trivial, fun _ => mem_iInter₂.mpr fun i hi =>
        False.elim (Finset.notMem_empty i hi)⟩]
    exact TopologicalSpace.isOpen_univ
  | insert i t _ ih =>
    rw [show (⋂ j ∈ insert i t, U j) = U i ∩ (⋂ j ∈ t, U j) from by
      ext x
      simp only [mem_iInter₂, mem_inter_iff, Finset.mem_insert]
      exact ⟨fun h => ⟨h i (.inl rfl), fun j hj => h j (.inr hj)⟩,
        fun ⟨hi, ht⟩ j hj => hj.elim (fun e => e.symm ▸ hi) (ht j)⟩]
    exact TopologicalSpace.isOpen_inter _ _ (hU i (Finset.mem_insert.mpr (.inl rfl)))
      (ih fun j hj => hU j (Finset.mem_insert.mpr (.inr hj)))

/-- Compact sets are closed in a Hausdorff space. -/
theorem compact_isClosed [T2Space X] {K : Set X} (hK : IsCompact K) : IsClosed K := by
  classical
  refine ⟨isOpen_of_open_subsets fun x hx => ?_⟩
  have hsep (y : K) : ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ (y : X) ∈ U ∧ x ∈ V ∧ Disjoint U V :=
    T2Space.t2 (fun e => hx (e ▸ y.property))
  choose U V hU hV hyU hxV hdisj using hsep
  obtain ⟨t, ht⟩ := compact_subcover hK U hU fun y hy => mem_iUnion.mpr ⟨⟨y, hy⟩, hyU ⟨y, hy⟩⟩
  refine ⟨⋂ i ∈ t, V i, open_finset_inter t V (fun i _ => hV i),
    mem_iInter₂.mpr (fun i _ => hxV i), fun y hy hyK => ?_⟩
  obtain ⟨i, hi, hyUi⟩ := mem_iUnion₂.mp (ht hyK)
  exact (hdisj i).le_bot (show y ∈ U i ∩ V i from ⟨hyUi, mem_iInter₂.mp hy i hi⟩)

/-- A compact set bundled with its compactness proof. -/
abbrev CompactSet (X : Type*) [TopologicalSpace X] := {K : Set X // IsCompact K}

/-- The interior is open, by the union axiom. -/
theorem isOpen_interior (s : Set X) : IsOpen (interior s) :=
  TopologicalSpace.isOpen_sUnion _ fun _ hU => hU.1

/-- The interior lies in the original set. -/
theorem interior_subset {s : Set X} : interior s ⊆ s := by
  intro x hx
  obtain ⟨V, ⟨_, hVs⟩, hxV⟩ := mem_sUnion.mp hx
  exact hVs hxV

/-- An open set lies in its own interior. -/
theorem subset_interior_of_isOpen {U : Set X} (hU : IsOpen U) : U ⊆ interior U :=
  fun _ hx => mem_sUnion.mpr ⟨U, ⟨hU, fun _ hy => hy⟩, hx⟩

/-- A point in an open set has a compact neighborhood contained in that set. -/
theorem compact_nhds_inside_open [LocallyCompactSpace X] {x : X} {U : Set X}
    (hx : x ∈ U) (hU : IsOpen U) :
    ∃ C : CompactSet X, x ∈ interior C.val ∧ C.val ⊆ U := by
  obtain ⟨C, hCx, hCU, hC⟩ := LocallyCompactSpace.local_compact_nhds x U
    (mem_nhds_iff_open_subset.mpr ⟨U, hU, hx, fun _ hy => hy⟩)
  obtain ⟨V, hV, hxV, hVC⟩ := mem_nhds_iff_open_subset.mp hCx
  exact ⟨⟨C, hC⟩, mem_sUnion.mpr ⟨V, ⟨hV, hVC⟩, hxV⟩, hCU⟩

/-- An open neighborhood of a compact set contains a compact neighborhood of it. -/
theorem compact_inside_open [LocallyCompactSpace X] {K U : Set X}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ L : CompactSet X, K ⊆ interior L.val ∧ L.val ⊆ U := by
  classical
  choose C hxC hCU using fun x : K => compact_nhds_inside_open (hKU x.property) hU
  obtain ⟨t, ht⟩ := compact_subcover hK (fun x => interior (C x).val)
    (fun x => isOpen_interior _) (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hxC ⟨x, hx⟩⟩)
  let L := ⋃ i ∈ t, (C i).val
  refine ⟨⟨L, compact_finset_union t (fun i => (C i).val) (fun i _ => (C i).property)⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
    obtain ⟨V, ⟨hV, hVC⟩, hxV⟩ := mem_sUnion.mp hxi
    exact mem_sUnion.mpr ⟨V, ⟨hV, fun y hy => mem_iUnion₂.mpr ⟨i, hi, hVC hy⟩⟩, hxV⟩
  · intro x hx
    obtain ⟨i, _, hxi⟩ := mem_iUnion₂.mp hx
    exact hCU i hxi

/-- A finite subfamily of an open cover can be shrunk to compact pieces of the covered set. -/
theorem finite_compact_cover [T2Space X] [LocallyCompactSpace X] {ι : Type*}
    {K : Set X} (hK : IsCompact K) (U : ι → Set X) (hU : ∀ i, IsOpen (U i))
    (hcover : K ⊆ ⋃ i, U i) :
    ∃ (t : Finset ι) (L : ι → Set X),
      (∀ i ∈ t, IsCompact (L i) ∧ L i ⊆ K ∩ U i) ∧ K = ⋃ i ∈ t, L i := by
  classical
  choose index hxU using fun x : K => mem_iUnion.mp (hcover x.property)
  choose C hxC hCU using fun x : K => compact_nhds_inside_open (hxU x) (hU (index x))
  obtain ⟨s, hs⟩ := compact_subcover hK (fun x => interior (C x).val)
    (fun x => isOpen_interior _) (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hxC ⟨x, hx⟩⟩)
  let piece (x : K) := (C x).val ∩ K
  have hpiece (x : K) : IsCompact (piece x) :=
    compact_inter_closed (C x).property (compact_isClosed hK)
  let L (i : ι) := ⋃ x ∈ s.filter (fun x => index x = i), piece x
  have hL (i : ι) : L i ⊆ K ∩ U i := by
    intro y hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hy
    have hi := (Finset.mem_filter.mp hx).2
    exact ⟨hyx.2, hi ▸ hCU x hyx.1⟩
  refine ⟨s.image index, L, fun i _ => ⟨compact_finset_union _ piece (fun x _ => hpiece x), hL i⟩, ?_⟩
  ext y
  constructor
  · intro hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hs hy)
    exact mem_iUnion₂.mpr ⟨index x, Finset.mem_image.mpr ⟨x, hx, rfl⟩,
      mem_iUnion₂.mpr ⟨x, Finset.mem_filter.mpr ⟨hx, rfl⟩, ⟨interior_subset hyx, hy⟩⟩⟩
  · intro hy
    obtain ⟨i, _, hyi⟩ := mem_iUnion₂.mp hy
    exact (hL i hyi).1

/-- A singleton is compact. -/
theorem compact_singleton (x : X) : IsCompact ({x} : Set X) := by
  apply compact_iff_openCover.mpr
  intro ι U _ hcover
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (show x ∈ ({x} : Set X) from rfl))
  exact ⟨{i}, fun y hy => mem_iUnion₂.mpr ⟨i, Finset.mem_singleton.mpr rfl, hy.symm ▸ hi⟩⟩

/-- An open set in the product contains an open rectangle around each of its points. -/
theorem open_prod_basis {s : Set (X × Y)} :
    IsOpen s ↔ ∀ p ∈ s, ∃ U : Set X, ∃ V : Set Y,
      IsOpen U ∧ IsOpen V ∧ p.1 ∈ U ∧ p.2 ∈ V ∧ U ×ˢ V ⊆ s := by
  let tx := TopologicalSpace.induced (Prod.fst : X × Y → X) ‹TopologicalSpace X›
  let ty := TopologicalSpace.induced (Prod.snd : X × Y → Y) ‹TopologicalSpace Y›
  change @IsOpen _ (tx ⊓ ty) s ↔ _
  let rectangles : TopologicalSpace (X × Y) :=
    { IsOpen := fun s => ∀ p ∈ s, ∃ U : Set X, ∃ V : Set Y,
        IsOpen U ∧ IsOpen V ∧ p.1 ∈ U ∧ p.2 ∈ V ∧ U ×ˢ V ⊆ s
      isOpen_univ := fun _ _ => ⟨univ, univ, TopologicalSpace.isOpen_univ,
        TopologicalSpace.isOpen_univ, trivial, trivial, fun _ _ => trivial⟩
      isOpen_inter := by
        intro s t hs ht p hp
        obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ := hs p hp.1
        obtain ⟨P, Q, hP, hQ, hpP, hpQ, hPQ⟩ := ht p hp.2
        exact ⟨U ∩ P, V ∩ Q, TopologicalSpace.isOpen_inter _ _ hU hP,
          TopologicalSpace.isOpen_inter _ _ hV hQ, ⟨hpU, hpP⟩, ⟨hpV, hpQ⟩,
          fun _ hp => ⟨hUV ⟨hp.1.1, hp.2.1⟩, hPQ ⟨hp.1.2, hp.2.2⟩⟩⟩
      isOpen_sUnion := by
        intro S hS p hp
        obtain ⟨t, ht, hpt⟩ := mem_sUnion.mp hp
        obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ := hS t ht p hpt
        exact ⟨U, V, hU, hV, hpU, hpV, fun _ hq => mem_sUnion.mpr ⟨t, ht, hUV hq⟩⟩ }
  constructor
  · have hx : rectangles ≤ tx := by
      rintro _ ⟨U, hU, rfl⟩ p hp
      exact ⟨U, univ, hU, TopologicalSpace.isOpen_univ, hp, trivial, fun _ hq => hq.1⟩
    have hy : rectangles ≤ ty := by
      rintro _ ⟨V, hV, rfl⟩ p hp
      exact ⟨univ, V, TopologicalSpace.isOpen_univ, hV, trivial, hp, fun _ hq => hq.2⟩
    exact (le_inf hx hy) s
  · intro h
    apply @isOpen_of_open_subsets _ (tx ⊓ ty)
    intro p hp
    obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ := h p hp
    have hfirst : @IsOpen _ (tx ⊓ ty) (Prod.fst ⁻¹' U) :=
      (inf_le_left : tx ⊓ ty ≤ tx) _ ⟨U, hU, rfl⟩
    have hsecond : @IsOpen _ (tx ⊓ ty) (Prod.snd ⁻¹' V) :=
      (inf_le_right : tx ⊓ ty ≤ ty) _ ⟨V, hV, rfl⟩
    exact ⟨U ×ˢ V, @TopologicalSpace.isOpen_inter _ (tx ⊓ ty) _ _ hfirst hsecond, ⟨hpU, hpV⟩, hUV⟩

/-- Among the topologies on `X × Y` that make both projections continuous there is a least
one, the product topology, and its open sets are those that contain an open rectangle around
each of their points. -/
theorem product_topology_least :
    (Continuous (Prod.fst : X × Y → X) ∧ Continuous (Prod.snd : X × Y → Y)) ∧
    (∀ t : TopologicalSpace (X × Y),
      @Continuous _ _ t _ (Prod.fst : X × Y → X) → @Continuous _ _ t _ (Prod.snd : X × Y → Y) →
      ∀ s : Set (X × Y), @IsOpen _ instTopologicalSpaceProd s → @IsOpen _ t s) ∧
    (∀ s : Set (X × Y), IsOpen s ↔ ∀ p ∈ s, ∃ U : Set X, ∃ V : Set Y,
      IsOpen U ∧ IsOpen V ∧ p.1 ∈ U ∧ p.2 ∈ V ∧ U ×ˢ V ⊆ s) := by
  refine ⟨⟨⟨fun U hU => open_prod_basis.mpr fun p hp => ?_⟩,
      ⟨fun V hV => open_prod_basis.mpr fun p hp => ?_⟩⟩, ?_, fun s => open_prod_basis⟩
  · exact ⟨U, univ, hU, TopologicalSpace.isOpen_univ, hp, trivial, fun _ hq => hq.1⟩
  · exact ⟨univ, V, TopologicalSpace.isOpen_univ, hV, trivial, hp, fun _ hq => hq.2⟩
  · intro t hfst hsnd s hs
    apply @isOpen_of_open_subsets _ t
    intro p hp
    obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ := open_prod_basis.mp hs p hp
    exact ⟨U ×ˢ V, @TopologicalSpace.isOpen_inter _ t _ _
      (hfst.isOpen_preimage U hU) (hsnd.isOpen_preimage V hV), ⟨hpU, hpV⟩, hUV⟩

end Haar
