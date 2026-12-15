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

/-- Each compact subset gives a lower bound on the open value. -/
private theorem CompactContent.mass_le_openValue (c : CompactContent X) (K : CompactSet X)
    {U : Set X} (hKU : K.val ⊆ U) : (c.mass K : ℝ≥0∞) ≤ c.openValue U :=
  (le_iSup (fun _ : K.val ⊆ U => (c.mass K : ℝ≥0∞)) hKU).trans
    (le_iSup (fun L : CompactSet X => ⨆ _ : L.val ⊆ U, (c.mass L : ℝ≥0∞)) K)

/-- The compact-content supremum is monotone under inclusion. -/
theorem CompactContent.openValue_mono (c : CompactContent X) {U V : Set X}
    (hUV : U ⊆ V) : c.openValue U ≤ c.openValue V := by
  exact iSup_le fun K => iSup_le fun hKU => c.mass_le_openValue K (hKU.trans hUV)

/-- The content of a finite union of compact sets is bounded by the sum of their contents. -/
private theorem CompactContent.mass_finset_union_le {ι : Type*} (c : CompactContent X)
    (t : Finset ι) (K : ι → CompactSet X) (L : CompactSet X)
    (hL : L.val = ⋃ i ∈ t, (K i).val) :
    (c.mass L : ℝ≥0∞) ≤ ∑ i ∈ t, (c.mass (K i) : ℝ≥0∞) := by
  classical
  induction t using Finset.induction_on generalizing L with
  | empty =>
    change L.val = ⋃ i ∈ (↑(∅ : Finset ι) : Set ι), (K i).val at hL
    rw [Finset.coe_empty, Set.biUnion_empty] at hL
    rw [show L = ⟨∅, compact_empty⟩ from Subtype.ext hL, c.empty, Finset.sum_empty]
    exact le_refl 0
  | insert i t hi ih =>
    let J : CompactSet X :=
      ⟨⋃ j ∈ t, (K j).val,
        compact_finset_union t (fun j => (K j).val) (fun j _ => (K j).property)⟩
    change L.val = ⋃ j ∈ (↑(insert i t) : Set ι), (K j).val at hL
    rw [Finset.coe_insert, Set.biUnion_insert] at hL
    have h : L = ⟨(K i).val ∪ J.val, compact_union (K i).property J.property⟩ :=
      Subtype.ext hL
    rw [h, Finset.sum_insert hi]
    calc
      _ ≤ (c.mass (K i) : ℝ≥0∞) + c.mass J := by
        rw [← ENNReal.coe_add]
        exact ENNReal.coe_le_coe.mpr (c.union_le (K i) J)
      _ ≤ _ := add_le_add_right (ih J rfl) _

/-- The open value is subadditive on countable unions of open sets. -/
theorem CompactContent.openValue_subadditive [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) (U : ℕ → Set X) (hU : ∀ n, IsOpen (U n)) :
    c.openValue (⋃ n, U n) ≤ ∑' n, c.openValue (U n) := by
  classical
  refine iSup_le fun K => iSup_le fun hKU => ?_
  obtain ⟨t, L, hL, hcover⟩ := finite_compact_cover K.property U hU hKU
  let C (i : ℕ) : CompactSet X :=
    if hi : i ∈ t then ⟨L i, (hL i hi).1⟩ else ⟨∅, compact_empty⟩
  have hC (i : ℕ) (hi : i ∈ t) : (C i).val = L i := by
    simp only [C, dite_eq_left hi]
  have hUnion : K.val = ⋃ i ∈ t, (C i).val := by
    rw [hcover]
    ext x
    exact ⟨fun hx => by
      obtain ⟨i, hi, hxL⟩ := Set.mem_iUnion₂.mp hx
      exact Set.mem_iUnion₂.mpr ⟨i, hi, (hC i hi).symm ▸ hxL⟩,
      fun hx => by
        obtain ⟨i, hi, hxC⟩ := Set.mem_iUnion₂.mp hx
        exact Set.mem_iUnion₂.mpr ⟨i, hi, hC i hi ▸ hxC⟩⟩
  calc
    (c.mass K : ℝ≥0∞) ≤ ∑ i ∈ t, (c.mass (C i) : ℝ≥0∞) :=
      c.mass_finset_union_le t C K hUnion
    _ ≤ ∑ i ∈ t, c.openValue (U i) := Finset.sum_le_sum fun i hi => by
      have hsub : (C i).val ⊆ U i := by
        rw [hC i hi]
        exact fun _ hx => ((hL i hi).2 hx).2
      exact c.mass_le_openValue (C i) hsub
    _ ≤ ∑' i, c.openValue (U i) := by
      rw [ennreal_tsum_eq_finset_sup]
      exact le_iSup (fun s : Finset ℕ => ∑ i ∈ s, c.openValue (U i)) t

/-- An open superset gives an upper bound on the outer value. -/
private theorem CompactContent.outerValue_le_openValue (c : CompactContent X)
    {A U : Set X} (hAU : A ⊆ U) (hU : IsOpen U) : c.outerValue A ≤ c.openValue U :=
  iInf_le_of_le U (iInf_le_of_le hAU (iInf_le (fun _ : IsOpen U => c.openValue U) hU))

/-- A lower bound on the costs of all open supersets bounds the outer value below. -/
private theorem CompactContent.le_outerValue (c : CompactContent X) {A : Set X} {b : ℝ≥0∞}
    (h : ∀ U : Set X, A ⊆ U → IsOpen U → b ≤ c.openValue U) : b ≤ c.outerValue A :=
  le_iInf fun U => le_iInf fun hAU => le_iInf fun hU => h U hAU hU

/-- The outer value at the empty set is zero. -/
theorem CompactContent.outerValue_empty (c : CompactContent X) :
    c.outerValue ∅ = 0 := by
  have hOpen : IsOpen (∅ : Set X) :=
    isOpen_of_open_subsets fun _ hx => False.elim hx
  apply le_antisymm _ bot_le
  refine (c.outerValue_le_openValue (fun _ hx => hx) hOpen).trans ?_
  refine iSup_le fun K => iSup_le fun hK => ?_
  have he : K = ⟨∅, compact_empty⟩ := Subtype.ext (Set.ext fun _ =>
    ⟨fun hx => hK hx, fun hx => False.elim hx⟩)
  rw [he, c.empty]
  exact le_refl 0

/-- The outer value is monotone on arbitrary sets. -/
theorem CompactContent.outerValue_mono (c : CompactContent X) {A B : Set X}
    (hAB : A ⊆ B) : c.outerValue A ≤ c.outerValue B := by
  exact c.le_outerValue fun _ hBU hU => c.outerValue_le_openValue (hAB.trans hBU) hU

/-- A strict upper bound on the infimum admits an open superset below that bound. -/
private theorem CompactContent.exists_open_superset_lt (c : CompactContent X)
    {A : Set X} {b : ℝ≥0∞} (hb : c.outerValue A < b) :
    ∃ U : Set X, A ⊆ U ∧ IsOpen U ∧ c.openValue U < b := by
  classical
  by_contra h
  exact (not_lt_of_ge (c.le_outerValue fun U hAU hU =>
    le_of_not_gt fun hcost => h ⟨U, hAU, hU, hcost⟩)) hb

/-- The remaining error budget after taking successive halves. -/
private noncomputable def halvingRemainder (ε : ℝ≥0∞) : ℕ → ℝ≥0∞
  | 0 => ε
  | n + 1 => halvingRemainder ε n / 2

private theorem halvingRemainder_pos {ε : ℝ≥0∞} (hε : 0 < ε) (n : ℕ) :
    0 < halvingRemainder ε n := by
  induction n with
  | zero => exact hε
  | succ n ih => exact ENNReal.half_pos (ne_of_gt ih)

/-- Each finite expenditure plus the remaining half equals the starting budget. -/
private theorem sum_halvingRemainder_add (ε : ℝ≥0∞) (n : ℕ) :
    (∑ i ∈ Finset.range n, halvingRemainder ε (i + 1)) + halvingRemainder ε n = ε := by
  induction n with
  | zero => rw [Finset.sum_range_zero, zero_add]; rfl
  | succ n ih =>
    rw [Finset.sum_range_succ, add_assoc]
    change (∑ i ∈ Finset.range n, halvingRemainder ε (i + 1)) +
      (halvingRemainder ε n / 2 + halvingRemainder ε n / 2) = ε
    rw [ENNReal.add_halves, ih]

/-- Open approximations of the terms give a cover with at most the prescribed excess. -/
private theorem CompactContent.outerValue_iUnion_le_add [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) (A : ℕ → Set X) (ε : ℝ≥0∞)
    (hε : 0 < ε) (hfinite : (∑' n, c.outerValue (A n)) < ∞) :
    c.outerValue (⋃ n, A n) ≤ (∑' n, c.outerValue (A n)) + ε := by
  classical
  have hterm (n : ℕ) : c.outerValue (A n) ≤ ∑' i, c.outerValue (A i) := by
    rw [ennreal_tsum_eq_finset_sup]
    exact le_iSup_of_le ({n} : Finset ℕ) (by rw [Finset.sum_singleton])
  have hlt (n : ℕ) : c.outerValue (A n) <
      c.outerValue (A n) + halvingRemainder ε (n + 1) := by
    have hn : c.outerValue (A n) ≠ ∞ := ne_of_lt (lt_of_le_of_lt (hterm n) hfinite)
    simpa only [add_zero] using
      (ENNReal.add_lt_add_iff_left hn).mpr (halvingRemainder_pos hε (n + 1))
  choose U hAU hU hcost using fun n => c.exists_open_superset_lt (hlt n)
  have hcover : (⋃ n, A n) ⊆ ⋃ n, U n := by
    intro x hx
    obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hx
    exact Set.mem_iUnion.mpr ⟨n, hAU n hxn⟩
  have hopen : IsOpen (⋃ n, U n) := isOpen_of_open_subsets fun x hx => by
    obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hx
    exact ⟨U n, hU n, hxn, fun _ hy => Set.mem_iUnion.mpr ⟨n, hy⟩⟩
  refine (c.outerValue_le_openValue hcover hopen).trans
    ((c.openValue_subadditive U hU).trans ?_)
  rw [ennreal_tsum_eq_range_sup (fun n => c.openValue (U n))]
  refine iSup_le fun n => ?_
  calc
    (∑ i ∈ Finset.range n, c.openValue (U i))
      ≤ ∑ i ∈ Finset.range n, (c.outerValue (A i) + halvingRemainder ε (i + 1)) :=
        Finset.sum_le_sum fun i _ => le_of_lt (hcost i)
    _ = (∑ i ∈ Finset.range n, c.outerValue (A i)) +
        ∑ i ∈ Finset.range n, halvingRemainder ε (i + 1) := Finset.sum_add_distrib
    _ ≤ (∑' i, c.outerValue (A i)) + ε := by
      apply add_le_add
      · rw [ennreal_tsum_eq_range_sup]
        exact le_iSup (fun j => ∑ i ∈ Finset.range j, c.outerValue (A i)) n
      · exact le_self_add.trans_eq (sum_halvingRemainder_add ε n)

/-- The outer value is subadditive on countable unions of arbitrary sets. -/
theorem CompactContent.outerValue_subadditive [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) (A : ℕ → Set X) :
    c.outerValue (⋃ n, A n) ≤ ∑' n, c.outerValue (A n) := by
  apply le_of_not_gt
  intro h
  obtain ⟨b, hsum, hb⟩ := exists_between h
  obtain ⟨ε, hgap⟩ := exists_add_of_le (le_of_lt hsum)
  have hε : 0 < ε := by
    apply lt_of_le_of_ne (show (0 : ℝ≥0∞) ≤ ε from bot_le)
    intro he
    rw [← he, add_zero] at hgap
    exact (ne_of_gt hsum) hgap
  exact (not_lt_of_ge ((c.outerValue_iUnion_le_add A ε hε
    (lt_of_lt_of_le hsum le_top)).trans_eq hgap.symm)) hb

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
  change c.outerValue U = c.openValue U
  exact le_antisymm (c.outerValue_le_openValue (fun _ hx => hx) hU)
    (c.le_outerValue fun _ hUV _ => c.openValue_mono hUV)

/-- Adding a fixed value to an open value amounts to adding it to every compact test. -/
private theorem CompactContent.add_openValue_le (c : CompactContent X) (U : Set X)
    {a b : ℝ≥0∞}
    (h : ∀ K : CompactSet X, K.val ⊆ U → a + (c.mass K : ℝ≥0∞) ≤ b) :
    a + c.openValue U ≤ b := by
  let S := {K : CompactSet X // K.val ⊆ U}
  let : Nonempty S := ⟨⟨⟨∅, compact_empty⟩, fun _ hx => False.elim hx⟩⟩
  have hs : c.openValue U = ⨆ K : S, (c.mass K.val : ℝ≥0∞) :=
    le_antisymm (iSup_le fun K => iSup_le fun hKU =>
      le_iSup (fun L : S => (c.mass L.val : ℝ≥0∞)) ⟨K, hKU⟩)
      (iSup_le fun K => c.mass_le_openValue K.val K.property)
  rw [hs, ennreal_add_sup]
  exact iSup_le fun K : S => h K.val K.property

/-- A compact subset and the open value of its complement in the ambient set fit inside
the ambient value. -/
private theorem CompactContent.mass_add_openValue_sdiff_le (c : CompactContent X)
    (K : CompactSet X) {W : Set X} (hKW : K.val ⊆ W) :
    (c.mass K : ℝ≥0∞) + c.openValue (W \ K.val) ≤ c.openValue W := by
  apply c.add_openValue_le
  intro J hJ
  have hd : Disjoint K.val J.val :=
    Set.disjoint_left.mpr fun _ hxK hxJ => (hJ hxJ).2 hxK
  have hsub : K.val ∪ J.val ⊆ W := fun x hx =>
    ((Set.mem_union x _ _).mp hx).elim (fun hxK => hKW hxK) (fun hxJ => (hJ hxJ).1)
  let L : CompactSet X := ⟨K.val ∪ J.val, compact_union K.property J.property⟩
  rw [← ENNReal.coe_add, ← c.union_disjoint K J hd]
  exact c.mass_le_openValue L hsub

/-- Every open set splits the outer measure of a compact content. -/
theorem CompactContent.opens_split [T2Space X] [LocallyCompactSpace X]
    (c : CompactContent X) {U : Set X} (hU : IsOpen U) :
    SplitsOuter c.outerMeasure U := by
  apply splitsOuter_of_le
  intro A
  change c.outerValue (A ∩ U) + c.outerValue (A \ U) ≤ c.outerValue A
  apply c.le_outerValue
  intro W hAW hW
  have hleft : c.outerValue (A ∩ U) ≤ c.openValue (W ∩ U) :=
    c.outerValue_le_openValue (fun _ hx => ⟨hAW hx.1, hx.2⟩)
      (TopologicalSpace.isOpen_inter _ _ hW hU)
  rw [add_comm]
  refine (add_le_add_right hleft _).trans (c.add_openValue_le _ fun K hK => ?_)
  have hdiff : IsOpen (W \ K.val) := by
    rw [Set.sdiff_eq]
    exact TopologicalSpace.isOpen_inter _ _ hW (compact_isClosed K.property).isOpen_compl
  have hright : c.outerValue (A \ U) ≤ c.openValue (W \ K.val) :=
    c.outerValue_le_openValue (fun _ hx => ⟨hAW hx.1, fun hxK => hx.2 (hK hxK).2⟩) hdiff
  rw [add_comm]
  exact (add_le_add_right hright _).trans (c.mass_add_openValue_sdiff_le K fun _ hx => (hK hx).1)

/-- The splitting sigma-algebra contains the Borel sets and gives the restriction there. -/
private theorem CompactContent.exists_borel_extension [T2Space X] [LocallyCompactSpace X]
    [mX : MeasurableSpace X] [BorelSpace X] (c : CompactContent X) :
    ∃ μ : Measure X, ∀ A : Set X, MeasurableSet A → μ A = c.outerValue A := by
  have hMeasEq : mX = borel X := BorelSpace.measurable_eq (α := X)
  obtain ⟨S, hS⟩ := exists_split_sigmaAlgebra c.outerMeasure
  have hB : borel X ≤ S := borel_le_of_opens S fun U hU => (hS U).mpr (c.opens_split hU)
  have hs (A : Set X) (hA : @MeasurableSet X mX A) : SplitsOuter c.outerMeasure A := by
    have hA' : @MeasurableSet X (borel X) A := hMeasEq ▸ hA
    exact (hS A).mp (hB A hA')
  exact @measure_of_outer X mX c.outerMeasure hs

/-- A compact set has outer value between its content and a finite upper bound. -/
private theorem CompactContent.compact_outerValue_bounds [LocallyCompactSpace X]
    (c : CompactContent X) (K : CompactSet X) :
    (c.mass K : ℝ≥0∞) ≤ c.outerValue K.val ∧ c.outerValue K.val < ∞ := by
  refine ⟨c.le_outerValue fun _ hKU _ => c.mass_le_openValue K hKU, ?_⟩
  obtain ⟨L, hKL, _⟩ := compact_inside_open K.property
    (TopologicalSpace.isOpen_univ : IsOpen (Set.univ : Set X)) (fun _ _ => trivial)
  calc
    c.outerValue K.val ≤ c.openValue (interior L.val) :=
      c.outerValue_le_openValue hKL (isOpen_interior _)
    _ ≤ (c.mass L : ℝ≥0∞) := iSup_le fun J => iSup_le fun hJL =>
      ENNReal.coe_le_coe.mpr (c.mono J L (hJL.trans interior_subset))
    _ < ∞ := ENNReal.coe_lt_top

/-- Agreement on Borel sets gives outer regularity there. -/
private theorem CompactContent.measure_outer_regular [T2Space X] [LocallyCompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (c : CompactContent X) (μ : Measure X)
    (hμ : ∀ A : Set X, MeasurableSet A → μ A = c.outerValue A)
    {A : Set X} (hA : MeasurableSet A) :
    μ A = ⨅ (U : Set X) (_ : A ⊆ U) (_ : IsOpen U), μ U := by
  have h (U : Set X) (hU : IsOpen U) : μ U = c.openValue U :=
    (hμ U (measurable_open hU)).trans (c.outerMeasure_apply_open hU)
  rw [hμ A hA]
  apply le_antisymm
  · exact le_iInf fun U => le_iInf fun hAU => le_iInf fun hU =>
      (c.outerValue_le_openValue hAU hU).trans_eq (h U hU).symm
  · exact c.le_outerValue fun U hAU hU =>
      (iInf_le_of_le U (iInf_le_of_le hAU (iInf_le (fun _ : IsOpen U => μ U) hU))).trans_eq
        (h U hU)

/-- Agreement on Borel sets gives compact inner regularity on opens. -/
private theorem CompactContent.measure_inner_regular [T2Space X] [LocallyCompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (c : CompactContent X) (μ : Measure X)
    (hμ : ∀ A : Set X, MeasurableSet A → μ A = c.outerValue A)
    {U : Set X} (hU : IsOpen U) :
    μ U = ⨆ (K : Set X) (_ : K ⊆ U) (_ : IsCompact K), μ K := by
  apply le_antisymm
  · rw [hμ U (measurable_open hU), show c.outerValue U = c.openValue U from
      c.outerMeasure_apply_open hU]
    refine iSup_le fun K => iSup_le fun hKU => ?_
    have hmass : (c.mass K : ℝ≥0∞) ≤ μ K.val :=
      (c.compact_outerValue_bounds K).1.trans_eq (hμ K.val (measurable_compact K.property)).symm
    exact le_iSup_of_le K.val (le_iSup_of_le hKU (le_iSup_of_le K.property hmass))
  · exact iSup_le fun K => iSup_le fun hKU => iSup_le fun hK =>
      measure_mono_on_measurable μ (measurable_compact hK) (measurable_open hU) hKU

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
  obtain ⟨μ, hμ⟩ := c.exists_borel_extension
  refine ⟨μ, hμ, fun K => ?_, fun _ => c.measure_outer_regular μ hμ,
    fun _ => c.measure_inner_regular μ hμ⟩
  rw [hμ K.val (measurable_compact K.property)]
  exact c.compact_outerValue_bounds K

end Haar
