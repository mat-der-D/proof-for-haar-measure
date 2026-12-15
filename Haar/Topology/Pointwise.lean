module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Image
public import Mathlib.Data.Finset.Lattice.Basic
public import Mathlib.Order.Zorn

/-! The compactness principle needed for the normalized covering numbers. -/

@[expose] public section

namespace Haar

/-- Every finite subfamily, including the empty one, has a common index. -/
def HasFiniteIntersections {I : Type*} (tails : Set (Set I)) : Prop :=
  ∀ t : Finset (Set I), (∀ T ∈ t, T ∈ tails) → ∃ i, ∀ T ∈ t, i ∈ T

/-- A nonempty inclusion chain of families with the finite-intersection property
has a union with that property. -/
theorem chain_union_fip {I : Type*} {chain : Set (Set (Set I))}
    (hchain : IsChain (· ⊆ ·) chain) (hne : chain.Nonempty)
    (hfip : ∀ F ∈ chain, HasFiniteIntersections F) :
    HasFiniteIntersections (⋃₀ chain) := by
  classical
  have contained (t : Finset (Set I)) :
      (∀ A ∈ t, A ∈ ⋃₀ chain) → ∃ F ∈ chain, ∀ A ∈ t, A ∈ F := by
    induction t using Finset.induction_on with
    | empty =>
      obtain ⟨F, hF⟩ := hne
      exact fun _ => ⟨F, hF, fun A hA => (Finset.notMem_empty A hA).elim⟩
    | insert A t _ ih =>
      intro ht
      obtain ⟨F, hF, hAF⟩ := Set.mem_sUnion.mp (ht A (Finset.mem_insert_self A t))
      obtain ⟨E, hE, htE⟩ := ih (fun B hB => ht B (Finset.mem_insert_of_mem hB))
      have comparable : F ⊆ E ∨ E ⊆ F := by
        by_cases heq : F = E
        · subst E
          exact Or.inl (fun _ h => h)
        · exact hchain hF hE heq
      rcases comparable with hFE | hEF
      · exact ⟨E, hE, fun B hB => (Finset.mem_insert.mp hB).elim
          (fun h => h.symm ▸ hFE hAF) (htE B)⟩
      · exact ⟨F, hF, fun B hB => (Finset.mem_insert.mp hB).elim
          (fun h => h.symm ▸ hAF) (fun h => hEF (htE B h))⟩
  intro t ht
  obtain ⟨F, hF, htF⟩ := contained t ht
  exact hfip F hF t htF

/-- Every family with the finite-intersection property extends to a maximal one. -/
theorem exists_maximal_fip {I : Type*} {tails : Set (Set I)}
    (ht : HasFiniteIntersections tails) :
    ∃ F, tails ⊆ F ∧ Maximal HasFiniteIntersections F := by
  apply zorn_subset_nonempty {F | HasFiniteIntersections F} ?_ tails ht
  intro chain hsub hchain hne
  exact ⟨⋃₀ chain, chain_union_fip hchain hne (fun F hF => hsub hF),
    fun F hF A hA => Set.mem_sUnion.mpr ⟨F, hF, hA⟩⟩

/-- A set meeting every finite intersection of a maximal family belongs to it. -/
private theorem mem_of_meets_finite_intersections {I : Type*} {F : Set (Set I)}
    (hmax : Maximal HasFiniteIntersections F) {A : Set I}
    (hmeets : ∀ t : Finset (Set I), (∀ B ∈ t, B ∈ F) →
      ∃ i ∈ A, ∀ B ∈ t, i ∈ B) : A ∈ F := by
  classical
  have hadjoin : HasFiniteIntersections (insert A F) := by
    intro t ht
    obtain ⟨i, hiA, hi⟩ := hmeets (t.filter (· ∈ F))
      (fun B hB => (Finset.mem_filter.mp hB).2)
    refine ⟨i, fun B hB => ?_⟩
    rcases Set.mem_insert_iff.mp (ht B hB) with rfl | hBF
    · exact hiA
    · exact hi B (Finset.mem_filter.mpr ⟨hB, hBF⟩)
  exact hmax.2 hadjoin (fun B hB => Set.mem_insert_iff.mpr (Or.inr hB))
    (Set.mem_insert_iff.mpr (Or.inl rfl))

/-- A maximal family is closed under supersets and finite intersections, and contains
either a set or its complement. -/
theorem maximal_fip_rules {I : Type*} {F : Set (Set I)}
    (hmax : Maximal HasFiniteIntersections F) :
    (∀ {A B : Set I}, A ∈ F → A ⊆ B → B ∈ F) ∧
    (∀ t : Finset (Set I), (∀ A ∈ t, A ∈ F) → {i | ∀ A ∈ t, i ∈ A} ∈ F) ∧
    (∀ A : Set I, A ∈ F ∨ Aᶜ ∈ F) := by
  classical
  have upward : ∀ {A B : Set I}, A ∈ F → A ⊆ B → B ∈ F := by
    intro A B hA hAB
    apply mem_of_meets_finite_intersections hmax
    intro t ht
    obtain ⟨i, hi⟩ := hmax.1 (insert A t)
      (fun C hC => (Finset.mem_insert.mp hC).elim (fun h => h.symm ▸ hA) (ht C))
    exact ⟨i, hAB (hi A (Finset.mem_insert_self A t)),
      fun C hC => hi C (Finset.mem_insert_of_mem hC)⟩
  have finiteInter (t : Finset (Set I)) (ht : ∀ A ∈ t, A ∈ F) :
      {i | ∀ A ∈ t, i ∈ A} ∈ F := by
    apply mem_of_meets_finite_intersections hmax
    intro s hs
    obtain ⟨i, hi⟩ := hmax.1 (t ∪ s)
      (fun A hA => (Finset.mem_union.mp hA).elim (ht A) (hs A))
    exact ⟨i, fun A hA => hi A (Finset.mem_union.mpr (Or.inl hA)),
      fun A hA => hi A (Finset.mem_union.mpr (Or.inr hA))⟩
  refine ⟨upward, finiteInter, fun A => ?_⟩
  by_cases hA : A ∈ F
  · exact Or.inl hA
  have hblock : ∃ t : Finset (Set I), (∀ B ∈ t, B ∈ F) ∧
      {i | ∀ B ∈ t, i ∈ B} ⊆ Aᶜ := by
    by_contra hnone
    apply hA
    apply mem_of_meets_finite_intersections hmax
    intro t ht
    by_contra hnoPoint
    apply hnone
    refine ⟨t, ht, ?_⟩
    intro i hi hiA
    exact hnoPoint ⟨i, hiA, hi⟩
  obtain ⟨t, ht, hdisjoint⟩ := hblock
  exact Or.inr (upward (finiteInter t ht) hdisjoint)

/-- One index in any prescribed tail approximates any finite list of limit coordinates. -/
def IsPointwiseCluster {I J : Type*} (tails : Set (Set I)) (f : I → J → ℝ)
    (h : J → ℝ) : Prop :=
  ∀ T ∈ tails, ∀ (t : Finset J) (ε : ℝ), 0 < ε →
    ∃ i ∈ T, ∀ j ∈ t, |f i j - h j| < ε

/-- For one bounded real coordinate, every strict error test at the supremum of
the qualifying thresholds belongs to the maximal family. -/
private theorem exists_real_cluster {I : Type*} {F : Set (Set I)}
    (hmax : Maximal HasFiniteIntersections F) {b : ℝ} {f : I → ℝ}
    (hf : ∀ i, f i ∈ Set.Icc 0 b) :
    ∃ h ∈ Set.Icc 0 b, ∀ ε > 0, {i | |f i - h| < ε} ∈ F := by
  classical
  obtain ⟨upward, finiteInter, decideSet⟩ := maximal_fip_rules hmax
  let test (a : ℝ) : Set I := {i | a ≤ f i}
  let thresholds : Set ℝ := {a | test a ∈ F}
  have hzero : 0 ∈ thresholds :=
    upward (finiteInter ∅ (fun A hA => (Finset.notMem_empty A hA).elim))
      (fun i _ => (hf i).1)
  have hupper : ∀ a ∈ thresholds, a ≤ b := by
    intro a ha
    obtain ⟨i, hi⟩ := hmax.1 {test a}
      (fun A hA => (Finset.mem_singleton.mp hA).symm ▸ ha)
    exact le_trans (hi (test a) (Finset.mem_singleton.mpr rfl)) (hf i).2
  have hbdd : BddAbove thresholds := ⟨b, hupper⟩
  let h := sSup thresholds
  refine ⟨h, ⟨le_csSup hbdd hzero, csSup_le ⟨0, hzero⟩ hupper⟩, ?_⟩
  intro ε hε
  have hlower : h - ε < h := sub_lt_self h hε
  obtain ⟨a, ha, hha⟩ := (lt_csSup_iff hbdd ⟨0, hzero⟩).mp hlower
  have hhigh : (test (h + ε))ᶜ ∈ F := by
    rcases decideSet (test (h + ε)) with htest | hcompl
    · exact (not_lt_of_ge (le_csSup hbdd htest) (lt_add_of_pos_right h hε)).elim
    · exact hcompl
  apply upward (finiteInter {test a, (test (h + ε))ᶜ} ?_)
  · intro i hi
    have hlo : a ≤ f i := hi (test a) (Finset.mem_insert_self _ _)
    have hhi : f i < h + ε := lt_of_not_ge
      (hi (test (h + ε))ᶜ (Finset.mem_insert_of_mem (Finset.mem_singleton.mpr rfl)))
    exact abs_sub_lt_iff.mpr
      ⟨(sub_lt_iff_lt_add').mpr hhi, sub_lt_comm.mpr (lt_of_lt_of_le hha hlo)⟩
  · intro A hA
    rcases Finset.mem_insert.mp hA with rfl | hA
    · exact ha
    · exact (Finset.mem_singleton.mp hA).symm ▸ hhigh

/-- A bounded family of real tuples has a pointwise cluster along the given tails. -/
theorem exists_pointwise_cluster {I J : Type*} {tails : Set (Set I)}
    (ht : HasFiniteIntersections tails) (bound : J → ℝ) (f : I → J → ℝ)
    (hf : ∀ i j, f i j ∈ Set.Icc 0 (bound j)) :
    ∃ h : J → ℝ, (∀ j, h j ∈ Set.Icc 0 (bound j)) ∧ IsPointwiseCluster tails f h := by
  classical
  obtain ⟨F, hsub, hmax⟩ := exists_maximal_fip ht
  have coordinate (j : J) := exists_real_cluster hmax (fun i => hf i j)
  choose h hb htests using coordinate
  refine ⟨h, hb, fun T hT t ε hε => ?_⟩
  let test (j : J) : Set I := {i | |f i j - h j| < ε}
  have hfinite : ∀ A ∈ insert T (t.image test), A ∈ F := by
    intro A hA
    rcases Finset.mem_insert.mp hA with rfl | hA
    · exact hsub hT
    · obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hA
      exact htests j ε hε
  obtain ⟨i, hi⟩ := hmax.1 (insert T (t.image test)) hfinite
  exact ⟨i, hi T (Finset.mem_insert_self _ _), fun j hj =>
    hi (test j) (Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨j, hj, rfl⟩))⟩

end Haar
