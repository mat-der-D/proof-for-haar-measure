module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finset.Defs
public import Mathlib.Order.Zorn

/-! The compactness principle needed for the normalized covering numbers. -/

@[expose] public section

namespace Haar

/-- Every finite family of tails has a common index. -/
def HasFiniteIntersections {I : Type*} (tails : Set (Set I)) : Prop :=
  ∀ t : Finset (Set I), (∀ T ∈ t, T ∈ tails) → ∃ i, ∀ T ∈ t, i ∈ T

/-- One index in any prescribed tail approximates any finite list of limit coordinates. -/
def IsPointwiseCluster {I J : Type*} (tails : Set (Set I)) (f : I → J → ℝ)
    (h : J → ℝ) : Prop :=
  ∀ T ∈ tails, ∀ (t : Finset J) (ε : ℝ), 0 < ε →
    ∃ i ∈ T, ∀ j ∈ t, |f i j - h j| < ε

/-- A bounded family of real tuples has a pointwise cluster along the given tails. -/
theorem exists_pointwise_cluster {I J : Type*} {tails : Set (Set I)}
    (ht : HasFiniteIntersections tails) (bound : J → ℝ) (f : I → J → ℝ)
    (hf : ∀ i j, f i j ∈ Set.Icc 0 (bound j)) :
    ∃ h : J → ℝ, (∀ j, h j ∈ Set.Icc 0 (bound j)) ∧ IsPointwiseCluster tails f h := by
  sorry

end Haar
