module

public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.Topology.Algebra.Group.Defs

/-! The regularity convention for left Haar measures. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal NNReal

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G]

/-- A regular left Haar measure is a nonzero, left-invariant Borel measure, finite on compact
sets, outer regular on Borel sets, and inner regular on open sets. -/
structure IsRegularHaarMeasure [BorelSpace G] (μ : Measure G) : Prop where
  /-- The measure assigns positive mass to some Borel set. -/
  nonzero : μ ≠ 0
  /-- Taking inverse images under left translations preserves the measure of Borel sets. -/
  leftInvariant : ∀ (g : G) (A : Set G), MeasurableSet A → μ ((fun x => g * x) ⁻¹' A) = μ A
  /-- Every compact set has finite measure. -/
  finiteOnCompacts : ∀ K : Set G, IsCompact K → μ K < ∞
  /-- Borel sets are approximated from outside by open sets in measure. -/
  outerRegular : ∀ A : Set G, MeasurableSet A →
    μ A = ⨅ (U : Set G) (_ : A ⊆ U) (_ : IsOpen U), μ U
  /-- Open sets are approximated from inside by compact sets in measure. -/
  innerRegularOnOpens : ∀ U : Set G, IsOpen U →
    μ U = ⨆ (K : Set G) (_ : K ⊆ U) (_ : IsCompact K), μ K

end Haar
