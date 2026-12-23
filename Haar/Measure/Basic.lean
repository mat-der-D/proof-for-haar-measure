module

public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Haar.Topology.Compact

/-! The measure identities used in the construction and uniqueness arguments. -/

@[expose] public section

open MeasureTheory Set Filter SummationFilter
open scoped ENNReal NNReal BigOperators Topology

namespace Haar

private theorem finset_eventually_atTop {ι : Type*} {P : Finset ι → Prop} :
    (∀ᶠ s in atTop, P s) ↔ ∃ s, ∀ t, s ⊆ t → P t := by
  classical
  let tails : Filter (Finset ι) :=
    { sets := {U | ∃ s, ∀ t, s ⊆ t → t ∈ U}
      univ_sets := ⟨∅, fun _ _ => trivial⟩
      sets_of_superset := fun ⟨s, hs⟩ h => ⟨s, fun t ht => h (hs t ht)⟩
      inter_sets := fun ⟨s, hs⟩ ⟨t, ht⟩ =>
        ⟨s ∪ t, fun u hu => ⟨hs u (Finset.subset_union_left.trans hu),
          ht u (Finset.subset_union_right.trans hu)⟩⟩ }
  have heq : tails = (atTop : Filter (Finset ι)) := by
    change tails = ⨅ s : Finset ι, 𝓟 (Ici s)
    apply le_antisymm
    · exact le_iInf fun s => Filter.le_principal_iff.mpr ⟨s, fun _ h => h⟩
    · intro U hU
      obtain ⟨s, hs⟩ := (show ∃ s : Finset ι, ∀ t, s ⊆ t → t ∈ U from hU)
      exact Filter.mem_of_superset (mem_iInf_of_mem s (show Ici s ∈ 𝓟 (Ici s) from fun _ h => h))
        (fun t ht => hs t ht)
  rw [← heq]
  rfl

/-- A limit of finite subsums is characterized by its upper and lower ray tests. -/
private theorem ennreal_hasSum_iff_rays {ι : Type*} (f : ι → ℝ≥0∞) (a : ℝ≥0∞) :
    HasSum f a ↔
      (∀ b < a, ∃ s : Finset ι, ∀ t, s ⊆ t → b < ∑ i ∈ t, f i) ∧
      (∀ b > a, ∃ s : Finset ι, ∀ t, s ⊆ t → (∑ i ∈ t, f i) < b) := by
  change Filter.map (fun s : Finset ι => ∑ i ∈ s, f i) atTop ≤ 𝓝 a ↔ _
  rw [nhds_def]
  constructor
  · intro h
    have test {U : Set ℝ≥0∞} (ha : a ∈ U) (hU : IsOpen U) :
        ∃ s : Finset ι, ∀ t, s ⊆ t → (∑ i ∈ t, f i) ∈ U := by
      apply finset_eventually_atTop.mp
      exact Filter.mem_map.mp (Filter.le_principal_iff.mp
        (h.trans (iInf_le_of_le U (iInf_le _ ⟨ha, hU⟩))))
    exact ⟨fun b hb => test (U := Ioi b) hb (.basic _ ⟨b, Or.inl rfl⟩),
      fun b hb => test (U := Iio b) hb (.basic _ ⟨b, Or.inr rfl⟩)⟩
  · rintro ⟨lower, upper⟩
    refine le_iInf fun U => le_iInf fun hU => Filter.le_principal_iff.mpr ?_
    apply Filter.mem_map.mpr
    obtain ⟨ha, hOpen⟩ := hU
    change TopologicalSpace.GenerateOpen {U : Set ℝ≥0∞ | ∃ b, U = Ioi b ∨ U = Iio b} U at hOpen
    induction hOpen with
    | basic U hU =>
      obtain ⟨b, rfl | rfl⟩ := hU
      · exact finset_eventually_atTop.mpr (lower b ha)
      · exact finset_eventually_atTop.mpr (upper b ha)
    | univ => exact Filter.univ_mem
    | inter U V _ _ ihU ihV => exact Filter.inter_mem (ihU ha.1) (ihV ha.2)
    | sUnion S _ ih =>
      obtain ⟨U, hUS, haU⟩ := Set.mem_sUnion.mp ha
      exact Filter.mem_of_superset (ih U hUS haU) (fun _ hx => Set.mem_sUnion.mpr ⟨U, hUS, hx⟩)

private theorem ennreal_hasSum_finset_sup {ι : Type*} (f : ι → ℝ≥0∞) :
    HasSum f (⨆ s : Finset ι, ∑ i ∈ s, f i) := by
  let a := ⨆ s : Finset ι, ∑ i ∈ s, f i
  exact (ennreal_hasSum_iff_rays f a).mpr
    ⟨fun b hb => by
        have witness : ∃ s : Finset ι, b < ∑ i ∈ s, f i := by
          apply Classical.byContradiction
          intro h
          have hab : a ≤ b := iSup_le fun s => le_of_not_gt fun hs => h ⟨s, hs⟩
          exact (not_lt_of_ge hab) hb
        obtain ⟨s, hs⟩ := witness
        exact ⟨s, fun t hst => lt_of_lt_of_le hs (Finset.sum_le_sum_of_subset hst)⟩,
      fun b hb => ⟨∅, fun t _ => lt_of_le_of_lt (le_iSup (fun s : Finset ι => ∑ i ∈ s, f i) t) hb⟩⟩

private theorem ennreal_eq_finset_sup_of_hasSum {ι : Type*} {f : ι → ℝ≥0∞} {b : ℝ≥0∞}
    (hb : HasSum f b) : b = ⨆ s : Finset ι, ∑ i ∈ s, f i := by
  let a := ⨆ s : Finset ι, ∑ i ∈ s, f i
  obtain ⟨lower, upper⟩ := (ennreal_hasSum_iff_rays f b).mp hb
  apply le_antisymm
  · apply le_of_not_gt
    intro h
    obtain ⟨s, hs⟩ := lower a h
    exact (not_lt_of_ge (le_iSup (fun t : Finset ι => ∑ i ∈ t, f i) s))
      (hs s (fun _ hx => hx))
  · refine iSup_le fun s => ?_
    apply le_of_not_gt
    intro h
    obtain ⟨t, ht⟩ := upper (∑ i ∈ s, f i) h
    classical
    exact (not_lt_of_ge (Finset.sum_le_sum_of_subset
      (f := f) (Finset.subset_union_left : s ⊆ s ∪ t)))
      (ht (s ∪ t) Finset.subset_union_right)

/-- The finite subsums converge, in the sense of the two ray conditions, to the supremum
of the finite subsums, and to no other value. -/
theorem ennreal_finset_sums_converge {ι : Type*} (f : ι → ℝ≥0∞) :
    ((∀ b < ⨆ s : Finset ι, ∑ i ∈ s, f i, ∃ s : Finset ι, ∀ t, s ⊆ t → b < ∑ i ∈ t, f i) ∧
      (∀ b > ⨆ s : Finset ι, ∑ i ∈ s, f i,
        ∃ s : Finset ι, ∀ t, s ⊆ t → (∑ i ∈ t, f i) < b)) ∧
    ∀ d : ℝ≥0∞,
      ((∀ b < d, ∃ s : Finset ι, ∀ t, s ⊆ t → b < ∑ i ∈ t, f i) ∧
        (∀ b > d, ∃ s : Finset ι, ∀ t, s ⊆ t → (∑ i ∈ t, f i) < b)) →
      d = ⨆ s : Finset ι, ∑ i ∈ s, f i :=
  ⟨(ennreal_hasSum_iff_rays f _).mp (ennreal_hasSum_finset_sup f),
    fun d hd => ennreal_eq_finset_sup_of_hasSum ((ennreal_hasSum_iff_rays f d).mpr hd)⟩

private theorem ennreal_finset_sup_eq_sum_of_support {ι : Type*} (f : ι → ℝ≥0∞) (s : Finset ι)
    (h : ∀ i ∉ s, f i = 0) : (⨆ t : Finset ι, ∑ i ∈ t, f i) = ∑ i ∈ s, f i := by
  classical
  refine le_antisymm (iSup_le fun t => ?_) (le_iSup (fun t : Finset ι => ∑ i ∈ t, f i) s)
  calc
    (∑ i ∈ t, f i) ≤ ∑ i ∈ s ∪ t, f i := Finset.sum_le_sum_of_subset Finset.subset_union_right
    _ = ∑ i ∈ s, f i := (Finset.sum_subset Finset.subset_union_left (fun i _ hi => h i hi)).symm

/-- The nonnegative sum is the supremum of its finite subsums. -/
theorem ennreal_tsum_eq_finset_sup {ι : Type*} (f : ι → ℝ≥0∞) :
    (∑' i, f i) = ⨆ s : Finset ι, ∑ i ∈ s, f i := by
  classical
  have hsum : Summable f := ⟨_, ennreal_hasSum_finset_sup f⟩
  rw [tsum_def, dite_eq_left hsum]
  split
  next h =>
    have hfull : (unconditional ι).support = Set.univ := by
      ext i
      refine ⟨fun _ => trivial, fun _ => ?_⟩
      exact finset_eventually_atTop.mpr ⟨{i}, fun _ ht => ht (Finset.mem_singleton_self i)⟩
    rw [hfull, Set.inter_univ] at h
    let s := h.2.toFinset
    have hs : Function.support f ⊆ (s : Set ι) := fun _ hi => h.2.mem_toFinset.mpr hi
    rw [hfull, Set.indicator_univ, finsum_def,
      dite_eq_left (show Function.HasFiniteSupport f from h.2)]
    exact (ennreal_finset_sup_eq_sum_of_support f s
      (fun i hi => Classical.byContradiction fun hf => hi (hs hf))).symm
  next =>
    split
    next h => exact ennreal_eq_finset_sup_of_hasSum h
    next => exact ennreal_eq_finset_sup_of_hasSum hsum.choose_spec

/-- Termwise comparison bounds the sum of nonnegative extended reals. -/
theorem ennreal_tsum_mono {ι : Type*} {f g : ι → ℝ≥0∞} (h : ∀ i, f i ≤ g i) :
    (∑' i, f i) ≤ ∑' i, g i := by
  rw [ennreal_tsum_eq_finset_sup, ennreal_tsum_eq_finset_sup]
  exact iSup_le fun s => (Finset.sum_le_sum fun i _ => h i).trans
    (le_iSup (fun t => ∑ i ∈ t, g i) s)

/-- Initial segments of the natural numbers are cofinal among finite index sets. -/
theorem ennreal_tsum_eq_range_sup (f : ℕ → ℝ≥0∞) :
    (∑' i, f i) = ⨆ n : ℕ, ∑ i ∈ Finset.range n, f i := by
  rw [ennreal_tsum_eq_finset_sup]
  apply le_antisymm
  · refine iSup_le fun s => ?_
    have bound : ∃ n, s ⊆ Finset.range n := by
      induction s using Finset.induction_on with
      | empty => exact ⟨0, fun _ h => False.elim (Finset.notMem_empty _ h)⟩
      | insert i s _ ih =>
        obtain ⟨n, hn⟩ := ih
        refine ⟨max (i + 1) n, fun j hj => Finset.mem_range.mpr ?_⟩
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
        · exact lt_of_lt_of_le (Finset.mem_range.mp (hn hj)) (le_max_right _ _)
    obtain ⟨n, hn⟩ := bound
    exact le_trans (Finset.sum_le_sum_of_subset hn)
      (le_iSup (fun n => ∑ i ∈ Finset.range n, f i) n)
  · exact iSup_le fun n => le_iSup (fun s : Finset ℕ => ∑ i ∈ s, f i) (Finset.range n)

/-- A function vanishing outside a finite index set sums to its sum over that set. -/
theorem ennreal_tsum_eq_sum_of_support {ι : Type*} (f : ι → ℝ≥0∞) (s : Finset ι)
    (h : ∀ i ∉ s, f i = 0) : (∑' i, f i) = ∑ i ∈ s, f i :=
  (ennreal_tsum_eq_finset_sup f).trans (ennreal_finset_sup_eq_sum_of_support f s h)

/-- Addition by a fixed value preserves suprema of nonempty families. -/
theorem ennreal_add_sup {ι : Sort*} [Nonempty ι] (a : ℝ≥0∞) (f : ι → ℝ≥0∞) :
    a + (⨆ i, f i) = ⨆ i, a + f i := by
  let b := ⨆ i, a + f i
  have h (i : ι) : a + f i ≤ b := le_iSup (fun i => a + f i) i
  have hab : a ≤ b := Nonempty.elim (inferInstance : Nonempty ι)
    fun i => le_trans le_self_add (h i)
  apply le_antisymm
  · by_cases ht : a = ∞
    · rw [ht] at hab
      exact le_trans le_top hab
    · obtain ⟨d, hd⟩ := exists_add_of_le hab
      change a + (⨆ i, f i) ≤ b
      rw [hd] at h ⊢
      exact add_le_add_right
        (iSup_le fun i => (ENNReal.add_le_add_iff_left ht).mp (h i)) a
  · exact iSup_le fun i => add_le_add_right (le_iSup f i) a

/-- Multiplication by a positive finite scalar has multiplication by its reciprocal as inverse. -/
noncomputable def ennreal_scale_orderIso (c : ℝ≥0) (hc : 0 < c) : ℝ≥0∞ ≃o ℝ≥0∞ := by
  have h0 : (c : ℝ≥0∞) ≠ 0 := fun h => (ne_of_gt hc) (ENNReal.coe_eq_zero.mp h)
  have hinv := ENNReal.inv_mul_cancel h0 ENNReal.coe_ne_top
  have hcancel (x : ℝ≥0∞) : (c : ℝ≥0∞)⁻¹ * ((c : ℝ≥0∞) * x) = x := by
    rw [← mul_assoc, hinv, one_mul]
  refine
    { toFun := fun x => (c : ℝ≥0∞) * x
      invFun := fun x => (c : ℝ≥0∞)⁻¹ * x
      left_inv := hcancel
      right_inv := fun x => ?_
      map_rel_iff' := ?_ }
  · change (c : ℝ≥0∞) * ((c : ℝ≥0∞)⁻¹ * x) = x
    rw [← mul_assoc, mul_comm (c : ℝ≥0∞) _, hinv, one_mul]
  · intro x y
    change (c : ℝ≥0∞) * x ≤ (c : ℝ≥0∞) * y ↔ x ≤ y
    refine ⟨fun h => ?_, fun h => mul_le_mul_right h _⟩
    have h' := mul_le_mul_right h ((c : ℝ≥0∞)⁻¹)
    rwa [hcancel, hcancel] at h'

/-- A positive finite scalar commutes with both order bounds. -/
theorem ennreal_scale_bounds {ι : Sort*} (c : ℝ≥0) (hc : 0 < c) (f : ι → ℝ≥0∞) :
    (c : ℝ≥0∞) * (⨆ i, f i) = (⨆ i, (c : ℝ≥0∞) * f i) ∧
    (c : ℝ≥0∞) * (⨅ i, f i) = (⨅ i, (c : ℝ≥0∞) * f i) := by
  let e := ennreal_scale_orderIso c hc
  change e (⨆ i, f i) = (⨆ i, e (f i)) ∧ e (⨅ i, f i) = (⨅ i, e (f i))
  constructor <;> apply le_antisymm
  · let b := ⨆ i, e (f i)
    have h : (⨆ i, f i) ≤ e.symm b :=
      iSup_le fun i => e.le_iff_le.mp (by rw [e.apply_symm_apply]; exact le_iSup (fun j => e (f j)) i)
    have he := e.le_iff_le.mpr h
    rwa [e.apply_symm_apply] at he
  · exact iSup_le fun i => e.le_iff_le.mpr (le_iSup f i)
  · exact le_iInf fun i => e.le_iff_le.mpr (iInf_le f i)
  · let b := ⨅ i, e (f i)
    have h : e.symm b ≤ (⨅ i, f i) :=
      le_iInf fun i => e.le_iff_le.mp (by rw [e.apply_symm_apply]; exact iInf_le (fun j => e (f j)) i)
    have he := e.le_iff_le.mpr h
    rwa [e.apply_symm_apply] at he

variable {X : Type*}

/-- A sigma-algebra containing the open sets contains the Borel sigma-algebra. -/
theorem borel_le_of_opens [TopologicalSpace X] (S : MeasurableSpace X)
    (hS : ∀ U : Set X, IsOpen U → @MeasurableSet X S U) : borel X ≤ S := by
  intro U hU
  change MeasurableSpace.GenerateMeasurable {U : Set X | IsOpen U} U at hU
  induction hU with
  | basic U h => exact hS U h
  | empty => exact S.measurableSet_empty
  | compl U _ ih => exact S.measurableSet_compl U ih
  | iUnion U _ ih => exact S.measurableSet_iUnion U ih

variable [MeasurableSpace X]

/-- Every open set is measurable for the Borel structure. -/
theorem measurable_open [TopologicalSpace X] [BorelSpace X] {U : Set X} (hU : IsOpen U) :
    MeasurableSet U := by
  rw [MeasurableSet, BorelSpace.measurable_eq (α := X)]
  exact MeasurableSpace.GenerateMeasurable.basic U hU

/-- Every compact set in a Hausdorff space is measurable for the Borel structure. -/
theorem measurable_compact [TopologicalSpace X] [T2Space X] [BorelSpace X]
    {K : Set X} (hK : IsCompact K) : MeasurableSet K := by
  have hKc : MeasurableSet Kᶜ := measurable_open (compact_isClosed hK).isOpen_compl
  rw [← compl_compl K]
  exact MeasurableSpace.measurableSet_compl (inferInstance : MeasurableSpace X) _ hKc

/-- The inverse image of a Borel set under a continuous map is Borel. -/
theorem measurable_preimage_continuous {Y : Type*}
    [TopologicalSpace X] [BorelSpace X] [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {f : X → Y} (hf : Continuous f) {A : Set Y} (hA : MeasurableSet A) :
    MeasurableSet (f ⁻¹' A) := by
  have heq := @BorelSpace.measurable_eq Y _ ‹MeasurableSpace Y› ‹BorelSpace Y›
  let S : MeasurableSpace Y :=
    { MeasurableSet' := fun U => MeasurableSet (f ⁻¹' U)
      measurableSet_empty := MeasurableSpace.measurableSet_empty (inferInstance : MeasurableSpace X)
      measurableSet_compl := fun U hU => MeasurableSpace.measurableSet_compl (inferInstance : MeasurableSpace X) (f ⁻¹' U) hU
      measurableSet_iUnion := fun U hU => by
        change MeasurableSet (f ⁻¹' (⋃ n, U n))
        rw [Set.preimage_iUnion]
        exact MeasurableSpace.measurableSet_iUnion (inferInstance : MeasurableSpace X) _ hU }
  have hle := borel_le_of_opens S fun U hU => by
    change MeasurableSet (f ⁻¹' U)
    exact measurable_open (hf.isOpen_preimage U hU)
  have hA' : @MeasurableSet Y (borel Y) A :=
    Eq.mp (congrArg (fun T => @MeasurableSet Y T A) heq) hA
  exact hle A hA'

/-- A finite disjoint measurable partition adds its masses. -/
theorem measure_fin_partition (μ : Measure X) {n : ℕ} (A : Fin n → Set X)
    (hA : ∀ i, MeasurableSet (A i)) (hd : Pairwise (fun i j => Disjoint (A i) (A j))) :
    μ (⋃ i, A i) = ∑ i, μ (A i) := by
  let B (k : ℕ) : Set X := if hk : k < n then A ⟨k, hk⟩ else ∅
  have mem_pad {x : X} {k : ℕ} : x ∈ B k ↔ ∃ hk : k < n, x ∈ A ⟨k, hk⟩ := by
    by_cases hk : k < n
    · simp only [B, dite_eq_left hk]
      exact ⟨fun hx => ⟨hk, hx⟩, fun ⟨_, hx⟩ => hx⟩
    · simp only [B, dite_eq_right hk]
      exact ⟨False.elim, fun ⟨h, _⟩ => (hk h).elim⟩
  have hB (k : ℕ) : MeasurableSet (B k) := by
    unfold B
    split
    · exact hA _
    · exact MeasurableSpace.measurableSet_empty (inferInstance : MeasurableSpace X)
  have hBd : Pairwise (fun i j => Disjoint (B i) (B j)) := by
    intro i j hij
    apply Set.disjoint_left.mpr
    intro x hxi hxj
    obtain ⟨hi, hxi⟩ := mem_pad.mp hxi
    obtain ⟨hj, hxj⟩ := mem_pad.mp hxj
    exact Set.disjoint_left.mp (hd (Fin.ne_of_val_ne hij)) hxi hxj
  have hUnion : (⋃ i, A i) = ⋃ k, B k := by
    ext x
    simp only [Set.mem_iUnion]
    exact ⟨fun ⟨i, hi⟩ => ⟨i.val, mem_pad.mpr ⟨i.isLt, hi⟩⟩,
      fun ⟨k, hk⟩ => let ⟨hkn, hx⟩ := mem_pad.mp hk; ⟨⟨k, hkn⟩, hx⟩⟩
  calc
    μ (⋃ i, A i) = ∑' k, μ (B k) := hUnion ▸ μ.m_iUnion hB hBd
    _ = ∑ k ∈ Finset.range n, μ (B k) :=
      ennreal_tsum_eq_sum_of_support _ _ fun k hk => by
        simp only [B, dite_eq_right (fun h => hk (Finset.mem_range.mpr h))]
        exact μ.toOuterMeasure.empty
    _ = ∑ i, μ (A i) := by
      rw [← Fin.sum_univ_eq_sum_range]
      exact Finset.sum_congr rfl fun i _ => by simp only [B, dite_eq_left i.isLt]

private def pairSequence (A B : Set X) : ℕ → Set X
  | 0 => A
  | _ + 1 => B

/-- Sigma-algebras are closed under binary unions. -/
theorem measurable_union_pair {A B : Set X} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    MeasurableSet (A ∪ B) := by
  let C := pairSequence A B
  have hC : ∀ n, MeasurableSet (C n)
    | 0 => hA
    | _ + 1 => hB
  have hUnion : A ∪ B = ⋃ n, C n := by
    ext x
    rw [Set.mem_iUnion]
    refine ⟨fun h => h.elim (fun hx => ⟨0, hx⟩) (fun hx => ⟨1, hx⟩), ?_⟩
    rintro ⟨n, hx⟩
    cases n with
    | zero => exact Or.inl hx
    | succ n => exact Or.inr hx
  rw [hUnion]
  exact MeasurableSpace.measurableSet_iUnion (inferInstance : MeasurableSpace X) C hC

/-- Sigma-algebras are closed under set difference. -/
theorem measurable_sdiff_pair {A B : Set X} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    MeasurableSet (A \ B) := by
  let S : MeasurableSpace X := inferInstance
  have h : MeasurableSet (Aᶜ ∪ B) := measurable_union_pair (S.measurableSet_compl A hA) hB
  have hc := S.measurableSet_compl _ h
  rwa [Set.compl_union, compl_compl, ← Set.sdiff_eq] at hc

/-- Sigma-algebras are closed under binary intersections. -/
theorem measurable_inter_pair {A B : Set X} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    MeasurableSet (A ∩ B) := by
  have heq : A ∩ B = A \ Bᶜ := by
    rw [Set.sdiff_compl]
  rw [heq]
  exact measurable_sdiff_pair hA
    (MeasurableSpace.measurableSet_compl (inferInstance : MeasurableSpace X) B hB)

/-- A finite union of measurable sets is measurable. -/
theorem measurable_finset_union {ι : Type*} (s : Finset ι) (A : ι → Set X)
    (hA : ∀ i ∈ s, MeasurableSet (A i)) : MeasurableSet (⋃ i ∈ s, A i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    change MeasurableSet (⋃ i ∈ (↑(∅ : Finset ι) : Set ι), A i)
    rw [Finset.coe_empty, Set.biUnion_empty]
    exact MeasurableSpace.measurableSet_empty (inferInstance : MeasurableSpace X)
  | insert i s _ ih =>
    change MeasurableSet (⋃ j ∈ (↑(insert i s) : Set ι), A j)
    rw [Finset.coe_insert, Set.biUnion_insert]
    exact measurable_union_pair (hA i (Finset.mem_insert_self i s))
      (ih fun j hj => hA j (Finset.mem_insert_of_mem hj))

/-- Additivity on two disjoint measurable sets. -/
theorem measure_disjoint_union (μ : Measure X) {A B : Set X}
    (hA : MeasurableSet A) (hB : MeasurableSet B) (hd : Disjoint A B) :
    μ (A ∪ B) = μ A + μ B := by
  let C (i : Fin 2) := pairSequence A B i.val
  have hC : ∀ i, MeasurableSet (C i) := Fin.forall_fin_two.mpr ⟨hA, hB⟩
  have hCd : Pairwise (fun i j => Disjoint (C i) (C j)) := by
    refine Fin.forall_fin_two.mpr ⟨?_, ?_⟩
    · exact Fin.forall_fin_two.mpr ⟨fun h => (h rfl).elim, fun _ => hd⟩
    · exact Fin.forall_fin_two.mpr ⟨fun _ => hd.symm, fun h => (h rfl).elim⟩
  have hUnion : (⋃ i, C i) = A ∪ B := by
    ext x
    exact Set.mem_iUnion.trans Fin.exists_fin_two
  rw [← hUnion, measure_fin_partition μ C hC hCd]
  rw [Fin.sum_univ_eq_sum_range (fun n => μ (pairSequence A B n)) 2,
    Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add]
  rfl

/-- On measurable sets, monotonicity follows by adding the mass of the difference. -/
theorem measure_mono_on_measurable (μ : Measure X) {A B : Set X}
    (hA : MeasurableSet A) (hB : MeasurableSet B) (hAB : A ⊆ B) : μ A ≤ μ B := by
  rw [← Set.union_sdiff_cancel hAB, measure_disjoint_union μ hA
    (measurable_sdiff_pair hB hA) Set.disjoint_sdiff_right]
  exact le_self_add

/-- Add the second set after removing its overlap with the first set. -/
theorem measure_union_le_on_measurable (μ : Measure X) {A B : Set X}
    (hA : MeasurableSet A) (hB : MeasurableSet B) : μ (A ∪ B) ≤ μ A + μ B := by
  have hdiff := measurable_sdiff_pair hB hA
  rw [← Set.union_sdiff_self, measure_disjoint_union μ hA hdiff Set.disjoint_sdiff_right]
  exact add_le_add_right (measure_mono_on_measurable μ hdiff hB (fun _ hx => hx.1)) _

/-- The mass of a finite union is at most the sum of the masses of its pieces. -/
theorem measure_finset_union_le {ι : Type*} (μ : Measure X) (s : Finset ι)
    (A : ι → Set X) (hA : ∀ i ∈ s, MeasurableSet (A i)) :
    μ (⋃ i ∈ s, A i) ≤ ∑ i ∈ s, μ (A i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    change μ (⋃ i ∈ (↑(∅ : Finset ι) : Set ι), A i) ≤ _
    rw [Finset.coe_empty, Set.biUnion_empty, Finset.sum_empty]
    exact le_of_eq μ.toOuterMeasure.empty
  | insert i s hi ih =>
    have hTail j (hj : j ∈ s) := hA j (Finset.mem_insert_of_mem hj)
    change μ (⋃ j ∈ (↑(insert i s) : Set ι), A j) ≤ _
    rw [Finset.coe_insert, Set.biUnion_insert, Finset.sum_insert hi]
    exact le_trans
      (measure_union_le_on_measurable μ (hA i (Finset.mem_insert_self i s))
        (measurable_finset_union s A hTail))
      (add_le_add_right (ih hTail) _)

/-- A finite measurable cover bounds the mass of a measurable subset. -/
theorem measure_fin_cover_le {ι : Type*} (μ : Measure X) (s : Finset ι) (A : ι → Set X)
    {B : Set X} (hB : MeasurableSet B) (hA : ∀ i ∈ s, MeasurableSet (A i))
    (hcover : B ⊆ ⋃ i ∈ s, A i) : μ B ≤ ∑ i ∈ s, μ (A i) :=
  le_trans (measure_mono_on_measurable μ hB (measurable_finset_union s A hA) hcover)
    (measure_finset_union_le μ s A hA)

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

/-- The zero measure assigns mass zero to every set. -/
theorem measure_zero_apply (A : Set X) : (0 : Measure X) A = 0 := rfl

/-- Scaling by a finite nonnegative real scales every set value. -/
theorem measure_scale_apply (μ : Measure X) (c : ℝ≥0) (A : Set X) :
    (c • μ) A = (c : ℝ≥0∞) * μ A := by
  rfl

end Haar
