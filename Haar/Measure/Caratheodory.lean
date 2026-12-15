module

public import Haar.Measure.Basic

/-! From splitting sets for an outer measure to a bundled measure. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal BigOperators

namespace Haar

variable {X : Type*}

/-- Cutting any test set by a splitting set preserves its outer mass. -/
def SplitsOuter (m : OuterMeasure X) (A : Set X) : Prop :=
  ∀ E : Set X, m E = m (E ∩ A) + m (E \ A)

/-- The union of the first `n` sets in a sequence. -/
def initialUnion (A : ℕ → Set X) (n : ℕ) : Set X :=
  ⋃ i, ⋃ (_ : i < n), A i

private theorem initialUnion_zero (A : ℕ → Set X) : initialUnion A 0 = ∅ := by
  ext x
  refine ⟨?_, fun hx => hx.elim⟩
  intro hx
  obtain ⟨i, hi, _⟩ := Set.mem_iUnion₂.mp hx
  exact (Nat.not_lt_zero i hi).elim

private theorem initialUnion_succ (A : ℕ → Set X) (n : ℕ) :
    initialUnion A (n + 1) = initialUnion A n ∪ A n := by
  ext x
  simp only [initialUnion, Set.mem_iUnion₂, Set.mem_union, Nat.lt_succ_iff]
  constructor
  · rintro ⟨i, hi, hx⟩
    rcases lt_or_eq_of_le hi with hi | rfl
    · exact Or.inl ⟨i, hi, hx⟩
    · exact Or.inr hx
  · rintro (⟨i, hi, hx⟩ | hx)
    · exact ⟨i, Nat.le_of_lt hi, hx⟩
    · exact ⟨n, Nat.le_refl n, hx⟩

/-- Assign each point of a countable union to the first set containing it. -/
private def disjointPiece (A : ℕ → Set X) (n : ℕ) : Set X :=
  A n \ initialUnion A n

private theorem disjointPiece_pairwise (A : ℕ → Set X) :
    Pairwise (fun i j => Disjoint (disjointPiece A i) (disjointPiece A j)) := by
  intro i j hij
  refine Set.disjoint_left.mpr fun x hi hj => ?_
  rcases lt_or_gt_of_ne hij with h | h
  · exact hj.2 (Set.mem_iUnion₂.mpr ⟨i, h, hi.1⟩)
  · exact hi.2 (Set.mem_iUnion₂.mpr ⟨j, h, hj.1⟩)

private theorem iUnion_disjointPiece (A : ℕ → Set X) :
    (⋃ n, disjointPiece A n) = ⋃ n, A n := by
  classical
  ext x
  simp only [Set.mem_iUnion]
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, hn.1⟩
  · intro hx
    refine ⟨Nat.find hx, Nat.find_spec hx, ?_⟩
    intro hearlier
    obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hearlier
    exact Nat.find_min hx hi hxi

/-- Repeated splitting adds the masses of the initial pieces and leaves one tail. -/
private theorem splitsOuter_partialSum (m : OuterMeasure X) (A : ℕ → Set X)
    (hs : ∀ i, SplitsOuter m (A i)) (hd : Pairwise (fun i j => Disjoint (A i) (A j)))
    (E : Set X) (n : ℕ) :
    m E = (∑ i ∈ Finset.range n, m (E ∩ A i)) + m (E \ initialUnion A n) := by
  induction n with
  | zero =>
    rw [Finset.sum_range_zero, initialUnion_zero, Set.sdiff_empty, zero_add]
  | succ n ih =>
    have hpart : (E \ initialUnion A n) ∩ A n = E ∩ A n := by
      ext x
      refine ⟨fun hx => ⟨hx.1.1, hx.2⟩, fun hx => ⟨⟨hx.1, ?_⟩, hx.2⟩⟩
      intro hearlier
      obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hearlier
      exact Set.disjoint_left.mp (hd (Nat.ne_of_lt hi)) hxi hx.2
    have hrest : (E \ initialUnion A n) \ A n = E \ initialUnion A (n + 1) := by
      rw [initialUnion_succ]
      ext x
      simp only [Set.mem_sdiff, Set.mem_union]
      tauto
    calc
      m E = (∑ i ∈ Finset.range n, m (E ∩ A i)) + m (E \ initialUnion A n) := ih
      _ = (∑ i ∈ Finset.range n, m (E ∩ A i)) +
          (m (E ∩ A n) + m (E \ initialUnion A (n + 1))) := by
        rw [hs n (E \ initialUnion A n), hpart, hrest]
      _ = _ := by rw [Finset.sum_range_succ, add_assoc]

/-- Countable subadditivity holds for arbitrary sequences, via successive differences. -/
theorem outer_subadditive (m : OuterMeasure X) (A : ℕ → Set X) :
    m (⋃ n, A n) ≤ ∑' n, m (A n) := by
  rw [← iUnion_disjointPiece A]
  calc
    m (⋃ n, disjointPiece A n) ≤ ∑' n, m (disjointPiece A n) :=
      m.iUnion_nat _ (disjointPiece_pairwise A)
    _ ≤ ∑' n, m (A n) := ennreal_tsum_mono fun _ => m.mono (fun _ hx => hx.1)

private theorem outer_union_le (m : OuterMeasure X) (U V : Set X) :
    m (U ∪ V) ≤ m U + m V := by
  let A : ℕ → Set X
    | 0 => U
    | 1 => V
    | _ + 2 => ∅
  have hcover : U ∪ V ⊆ ⋃ n, A n := by
    intro x hx
    exact hx.elim (fun h => Set.mem_iUnion.mpr ⟨0, h⟩)
      (fun h => Set.mem_iUnion.mpr ⟨1, h⟩)
  refine (m.mono hcover).trans ((outer_subadditive m A).trans_eq ?_)
  have hs : ∀ n ∉ Finset.range 2, m (A n) = 0 := by
    intro n hn
    rcases n with _ | _ | n
    · exact (hn (Finset.mem_range.mpr (by decide))).elim
    · exact (hn (Finset.mem_range.mpr (by decide))).elim
    · exact m.empty
  rw [ennreal_tsum_eq_sum_of_support _ _ hs, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add]

/-- Subadditivity supplies the reverse inequality in the splitting criterion. -/
theorem splitsOuter_of_le (m : OuterMeasure X) {A : Set X}
    (hle : ∀ E : Set X, m (E ∩ A) + m (E \ A) ≤ m E) : SplitsOuter m A := by
  intro E
  apply le_antisymm _ (hle E)
  calc
    m E = m ((E ∩ A) ∪ (E \ A)) := congrArg m (Set.inter_union_sdiff E A).symm
    _ ≤ _ := outer_union_le m _ _

private theorem splitsOuter_empty (m : OuterMeasure X) : SplitsOuter m ∅ := by
  intro E
  rw [Set.inter_empty, Set.sdiff_empty, show m ∅ = 0 from m.empty, zero_add]

private theorem splitsOuter_compl (m : OuterMeasure X) {A : Set X}
    (hA : SplitsOuter m A) : SplitsOuter m Aᶜ := by
  intro E
  rw [Set.sdiff_compl, add_comm]
  exact hA E

private theorem splitsOuter_inter (m : OuterMeasure X) {A B : Set X}
    (hA : SplitsOuter m A) (hB : SplitsOuter m B) : SplitsOuter m (A ∩ B) := by
  apply splitsOuter_of_le m
  intro E
  have hrest : E \ (A ∩ B) = (E ∩ A) \ B ∪ E \ A := by
    ext x
    simp only [Set.mem_sdiff, Set.mem_inter_iff, Set.mem_union]
    tauto
  calc
    m (E ∩ (A ∩ B)) + m (E \ (A ∩ B)) ≤
        m (E ∩ A ∩ B) + (m ((E ∩ A) \ B) + m (E \ A)) := by
      rw [← Set.inter_assoc, hrest]
      exact add_le_add_right (outer_union_le m _ _) _
    _ = m E := by rw [← add_assoc, ← hB (E ∩ A), ← hA E]

private theorem splitsOuter_union (m : OuterMeasure X) {A B : Set X}
    (hA : SplitsOuter m A) (hB : SplitsOuter m B) : SplitsOuter m (A ∪ B) := by
  have h : (Aᶜ ∩ Bᶜ)ᶜ = A ∪ B := by
    ext x
    change (¬ (x ∉ A ∧ x ∉ B)) ↔ x ∈ A ∨ x ∈ B
    tauto
  rw [← h]
  exact splitsOuter_compl m (splitsOuter_inter m (splitsOuter_compl m hA) (splitsOuter_compl m hB))

private theorem splitsOuter_initialUnion (m : OuterMeasure X) (A : ℕ → Set X)
    (hs : ∀ i, SplitsOuter m (A i)) (n : ℕ) : SplitsOuter m (initialUnion A n) := by
  induction n with
  | zero => rw [initialUnion_zero]; exact splitsOuter_empty m
  | succ n ih => rw [initialUnion_succ]; exact splitsOuter_union m ih (hs n)

/-- A disjoint union splits, and its portion of each test set has the sum of the piece masses. -/
theorem splitsOuter_disjointUnion (m : OuterMeasure X) (A : ℕ → Set X)
    (hs : ∀ i, SplitsOuter m (A i)) (hd : Pairwise (fun i j => Disjoint (A i) (A j))) :
    SplitsOuter m (⋃ i, A i) ∧
      ∀ E : Set X, m (E ∩ ⋃ i, A i) = ∑' i, m (E ∩ A i) := by
  let S := ⋃ i, A i
  have hbound (E : Set X) : (∑' i, m (E ∩ A i)) + m (E \ S) ≤ m E := by
    rw [ennreal_tsum_eq_range_sup, add_comm, ennreal_add_sup]
    refine iSup_le fun n => ?_
    rw [splitsOuter_partialSum m A hs hd E n]
    have htail : E \ S ⊆ E \ initialUnion A n := by
      intro x hx
      refine ⟨hx.1, fun hearlier => hx.2 ?_⟩
      obtain ⟨i, _, hi⟩ := Set.mem_iUnion₂.mp hearlier
      exact Set.mem_iUnion.mpr ⟨i, hi⟩
    exact (add_le_add_left (m.mono htail) _).trans_eq (add_comm _ _)
  have hmass (E : Set X) : m (E ∩ S) ≤ ∑' i, m (E ∩ A i) := by
    rw [Set.inter_iUnion]
    exact outer_subadditive m _
  refine ⟨splitsOuter_of_le m (fun E => (add_le_add_left (hmass E) _).trans (hbound E)), ?_⟩
  intro E
  refine le_antisymm (hmass E) ?_
  have hpart (i : ℕ) : E ∩ S ∩ A i = E ∩ A i := by
    ext x
    exact ⟨fun hx => ⟨hx.1.1, hx.2⟩,
      fun hx => ⟨⟨hx.1, Set.mem_iUnion.mpr ⟨i, hx.2⟩⟩, hx.2⟩⟩
  have hrest : (E ∩ S) \ S = ∅ := by
    ext x
    exact ⟨fun hx => (hx.2 hx.1.2).elim, fun hx => hx.elim⟩
  have h := hbound (E ∩ S)
  simp only [hpart, hrest, show m ∅ = 0 from m.empty, add_zero] at h
  exact h

private theorem splitsOuter_iUnion (m : OuterMeasure X) (A : ℕ → Set X)
    (hs : ∀ n, SplitsOuter m (A n)) : SplitsOuter m (⋃ n, A n) := by
  rw [← iUnion_disjointPiece A]
  apply (splitsOuter_disjointUnion m _ ?_ (disjointPiece_pairwise A)).1
  intro n
  have hp := splitsOuter_initialUnion m A hs n
  exact splitsOuter_inter m (hs n) (splitsOuter_compl m hp)

/-- The splitting sets for an outer measure form a sigma-algebra. -/
theorem exists_split_sigmaAlgebra (m : OuterMeasure X) :
    ∃ S : MeasurableSpace X, ∀ A : Set X, @MeasurableSet X S A ↔ SplitsOuter m A := by
  let S : MeasurableSpace X :=
    { MeasurableSet' := SplitsOuter m
      measurableSet_empty := splitsOuter_empty m
      measurableSet_compl := fun _ => splitsOuter_compl m
      measurableSet_iUnion := splitsOuter_iUnion m }
  exact ⟨S, fun _ => Iff.rfl⟩

/-- Restrict an outer measure to a sigma-algebra of splitting sets. -/
theorem measure_of_outer [MeasurableSpace X] (m : OuterMeasure X)
    (hs : ∀ A : Set X, MeasurableSet A → SplitsOuter m A) :
    ∃ μ : Measure X, ∀ A : Set X, MeasurableSet A → μ A = m A := by
  apply exists_measure_of_measurable_values m m.empty
  intro A hA hd
  let S := ⋃ i, A i
  have hunion : S ∩ S = S := Set.inter_self S
  have hpart (i : ℕ) : S ∩ A i = A i :=
    Set.inter_eq_right.mpr fun _ hx => Set.mem_iUnion.mpr ⟨i, hx⟩
  have h := (splitsOuter_disjointUnion m A (fun i => hs _ (hA i)) hd).2 S
  change m (S ∩ S) = _ at h
  simpa only [hunion, hpart] using h

end Haar
