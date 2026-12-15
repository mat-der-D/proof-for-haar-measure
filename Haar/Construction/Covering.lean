module

public import Haar.Measure.CompactContent
public import Haar.Topology.Group
public import Haar.Topology.Pointwise

/-! The covering-number construction of invariant compact content. -/

@[expose] public section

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
  sorry

/-- Covering counts are monotone, left invariant, subadditive and additive on separated pairs. -/
theorem coverNumber_laws {K L U : Set G} (hK : IsCompact K) (hL : IsCompact L)
    (hU : (interior U).Nonempty) :
    (K ⊆ L → coverNumber K U ≤ coverNumber L U) ∧
    (∀ g : G, coverNumber (leftTranslate g K) U = coverNumber K U) ∧
    (coverNumber (K ∪ L) U ≤ coverNumber K U + coverNumber L U) ∧
    ((∀ g : G, ¬ ((leftTranslate g U ∩ K).Nonempty ∧ (leftTranslate g U ∩ L).Nonempty)) →
      coverNumber (K ∪ L) U = coverNumber K U + coverNumber L U) := by
  sorry

/-- Composing two finite translate covers bounds the minimum size of the refined cover. -/
theorem coverNumber_refinement {K L U : Set G} (hK : IsCompact K) (hL : IsCompact L)
    (hLInterior : (interior L).Nonempty) (hU : (interior U).Nonempty) :
    coverNumber K U ≤ coverNumber K L * coverNumber L U := by
  sorry

omit [IsTopologicalGroup G] in
/-- Covering counts divided in the reals by the count for a fixed reference compact. -/
noncomputable def normalizedCover (K₀ : CompactSet G)
    (U : {V : Set G // SymmetricOpenOne V}) (K : CompactSet G) : ℝ :=
  (coverNumber K.val U.val : ℝ) / (coverNumber K₀.val U.val : ℝ)

/-- The ratios have a coordinatewise bound independent of the neighborhood index. -/
theorem normalizedCover_bounds (K₀ : CompactSet G) (hK₀ : (interior K₀.val).Nonempty)
    (U : {V : Set G // SymmetricOpenOne V}) :
    (∀ K : CompactSet G, normalizedCover K₀ U K ∈ Set.Icc 0 (coverNumber K.val K₀.val : ℝ)) ∧
    normalizedCover K₀ U K₀ = 1 := by
  sorry

omit [IsTopologicalGroup G] in
/-- The tail cut out by a symmetric open identity neighborhood consists of its subneighborhoods. -/
def neighborhoodTails : Set (Set {V : Set G // SymmetricOpenOne V}) :=
  {T | ∃ V : {V : Set G // SymmetricOpenOne V}, T = {U | U.val ⊆ V.val}}

omit [IsTopologicalGroup G] in
/-- The family of neighborhood tails has the finite-intersection property. -/
theorem neighborhood_tails_fip : HasFiniteIntersections (neighborhoodTails (G := G)) := by
  sorry

/-- Left invariance of compact content checks left translates of compact sets. -/
def CompactContent.LeftInvariant (c : CompactContent G) : Prop :=
  ∀ (g : G) (K : CompactSet G), c.mass (translateCompact g K) = c.mass K

/-- A nonnegative cluster point of the normalized counts is an invariant content of mass one
on the reference compact. -/
theorem normalized_cluster_laws [T2Space G] (K₀ : CompactSet G)
    (hK₀ : (interior K₀.val).Nonempty) {h : CompactSet G → ℝ}
    (hnonneg : ∀ K, 0 ≤ h K)
    (hcluster : IsPointwiseCluster neighborhoodTails (normalizedCover K₀) h) :
    ∃ c : CompactContent G, (∀ K, (c.mass K : ℝ) = h K) ∧
      c.LeftInvariant ∧ c.mass K₀ = 1 := by
  sorry

/-- Every reference compact set with interior admits an invariant content of mass one. -/
theorem exists_normalizedContent [T2Space G] (K₀ : CompactSet G)
    (hK₀ : (interior K₀.val).Nonempty) :
    ∃ c : CompactContent G, c.LeftInvariant ∧ c.mass K₀ = 1 := by
  sorry

end Haar
