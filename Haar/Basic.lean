module

public import Mathlib.Topology.Algebra.Group.Basic

/-! Placeholder that checks the Mathlib setup. -/

@[expose] public section

example {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] (g : G) :
    Continuous fun x : G => g * x :=
  continuous_const.mul continuous_id
