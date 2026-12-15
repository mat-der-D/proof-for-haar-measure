module

public import Haar.Measure.CompactContent
public import Haar.Topology.Group
public import Haar.Topology.Pointwise

/-! The covering-number construction of invariant compact content. -/

@[expose] public section

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Left invariance of compact content checks left translates of compact sets. -/
def CompactContent.LeftInvariant (c : CompactContent G) : Prop :=
  ∀ (g : G) (K : CompactSet G), c.mass (translateCompact g K) = c.mass K

/-- Every reference compact set with interior admits an invariant content of mass one. -/
theorem exists_normalizedContent [T2Space G] (K₀ : CompactSet G)
    (hK₀ : (interior K₀.val).Nonempty) :
    ∃ c : CompactContent G, c.LeftInvariant ∧ c.mass K₀ = 1 := by
  sorry

end Haar
