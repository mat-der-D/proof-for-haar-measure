module

public import Haar
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Measure.Haar.Unique

/-! Independently prove the two library statements using Mathlib's Haar theorems. -/

@[expose] public section

open MeasureTheory
open MeasureTheory.Measure
open scoped NNReal

namespace Haar.TruthCheck

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Mathlib's regular Haar measure satisfies the library's existence statement. -/
theorem exists_regularHaarMeasure [T2Space G] [LocallyCompactSpace G]
    [MeasurableSpace G] [BorelSpace G] : ∃ μ : Measure G, IsRegularHaarMeasure μ := by
  let μ : Measure G := Measure.haar
  exact ⟨μ, NeZero.ne μ, inferInstance, inferInstance⟩

private theorem toIsHaarMeasure [MeasurableSpace G] [BorelSpace G]
    {μ : Measure G} (hμ : IsRegularHaarMeasure μ) :
    IsHaarMeasure μ := by
  let : NeZero μ := ⟨hμ.1⟩
  let : IsMulLeftInvariant μ := hμ.2.1
  let : Regular μ := hμ.2.2
  exact {
    toIsFiniteMeasureOnCompacts := inferInstance
    toIsMulLeftInvariant := inferInstance
    toIsOpenPosMeasure := inferInstance }

/-- Mathlib's uniqueness theorem supplies a strictly positive, finite factor. -/
theorem regularHaarMeasure_eq_smul [T2Space G] [LocallyCompactSpace G]
    [MeasurableSpace G] [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) :
    ∃ c : ℝ≥0, 0 < c ∧ ν = c • μ := by
  let : IsHaarMeasure μ := toIsHaarMeasure hμ
  let : IsHaarMeasure ν := toIsHaarMeasure hν
  let : Regular μ := hμ.2.2
  let : Regular ν := hν.2.2
  exact ⟨haarScalarFactor ν μ, haarScalarFactor_pos_of_isHaarMeasure ν μ,
    isMulLeftInvariant_eq_smul_of_regular ν μ⟩

end Haar.TruthCheck

open Lean Elab Command in
run_cmd liftTermElabM do
  for (statement, witness) in #[
      (``Haar.exists_regularHaarMeasure, ``Haar.TruthCheck.exists_regularHaarMeasure),
      (``Haar.regularHaarMeasure_eq_smul, ``Haar.TruthCheck.regularHaarMeasure_eq_smul)] do
    unless ← Meta.isDefEq (← getConstInfo statement).type (← getConstInfo witness).type do
      throwError m!"{witness} has a different type from {statement}"
    logInfo m!"{witness} has the same type as {statement}."

#print axioms Haar.TruthCheck.exists_regularHaarMeasure
#print axioms Haar.TruthCheck.regularHaarMeasure_eq_smul
