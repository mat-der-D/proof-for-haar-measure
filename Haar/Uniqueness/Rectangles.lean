module

public import Haar.Measure.Basic
public import Haar.Measure.Regularity
public import Haar.Topology.Group

/-! Compare the mass of pairs of compact sets using finite partitions. -/

@[expose] public section

open MeasureTheory

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [LocallyCompactSpace G] [MeasurableSpace G] [BorelSpace G]

/-- The two cross products of compact masses for two regular left Haar measures are equal. -/
theorem compact_cross_mass {μ ν : Measure G} (hμ : IsRegularHaarMeasure μ)
    (hν : IsRegularHaarMeasure ν) (K L : CompactSet G) :
    μ K.val * ν L.val = ν K.val * μ L.val := by
  sorry

end Haar
