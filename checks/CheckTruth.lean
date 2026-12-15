module

public import Haar
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public meta import Mathlib.Util.AssertNoSorry

/-! Independent proofs of the statements against Mathlib's Haar development.

This file is not part of the library `Haar` and nothing there imports it. It imports Mathlib's
proof of the theorem, which the library must not (`CONCEPT.md` §4), only to confirm that the
statements in `Haar/Basic.lean` are true and not vacuous. Run it with
`lake env lean checks/CheckTruth.lean`. The check also verifies the transitive axiom
dependencies of each production theorem. -/

@[expose] public section

open MeasureTheory MeasureTheory.Measure
open scoped NNReal

namespace Haar.Scratch

variable {G : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G]

/-- The repository predicate is equivalent to Mathlib's Haar and regularity classes together. -/
theorem isRegularHaarMeasure_iff [IsTopologicalGroup G] [BorelSpace G] (μ : Measure G) :
    IsRegularHaarMeasure μ ↔ IsHaarMeasure μ ∧ μ.Regular := by
  constructor
  · intro h
    have : NeZero μ := ⟨h.nonzero⟩
    have : IsMulLeftInvariant μ := (forall_measure_preimage_mul_iff μ).mp h.leftInvariant
    have : μ.Regular :=
      { lt_top_of_isCompact := fun K hK => h.finiteOnCompacts K hK
        toOuterRegular := ⟨by
          intro A hA r hr
          rw [h.outerRegular A hA] at hr
          simpa only [iInf_lt_iff, exists_prop] using hr⟩
        innerRegular := by
          intro U hU r hr
          rw [h.innerRegularOnOpens U hU] at hr
          simpa only [lt_iSup_iff, exists_prop] using hr }
    exact ⟨{ toIsFiniteMeasureOnCompacts := inferInstance
             toIsMulLeftInvariant := inferInstance
             toIsOpenPosMeasure := inferInstance }, inferInstance⟩
  · rintro ⟨hHaar, hRegular⟩
    exact
      { nonzero := NeZero.ne μ
        leftInvariant := (forall_measure_preimage_mul_iff μ).mpr inferInstance
        finiteOnCompacts := fun _ hK => hK.measure_lt_top
        outerRegular := fun A _ => A.measure_eq_iInf_isOpen μ
        innerRegularOnOpens := fun _ hU => hU.measure_eq_iSup_isCompact μ }

/-- Mathlib's construction supplies a witness for the repository's existence statement. -/
theorem exists_regularHaarMeasure [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] : ∃ μ : Measure G, IsRegularHaarMeasure μ := by
  refine ⟨Measure.haar, (isRegularHaarMeasure_iff _).mpr ?_⟩
  exact ⟨inferInstance, inferInstance⟩

/-- Mathlib's regular uniqueness theorem yields a strictly positive finite factor. -/
theorem regularHaarMeasure_unique [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) :
    ∃ c : ℝ≥0, 0 < c ∧ ν = c • μ := by
  obtain ⟨hμHaar, hμRegular⟩ := (isRegularHaarMeasure_iff μ).mp hμ
  obtain ⟨hνHaar, hνRegular⟩ := (isRegularHaarMeasure_iff ν).mp hν
  exact ⟨haarScalarFactor ν μ, haarScalarFactor_pos_of_isHaarMeasure ν μ,
    isMulLeftInvariant_eq_smul_of_regular ν μ⟩

end Haar.Scratch

assert_no_sorry Haar.Scratch.isRegularHaarMeasure_iff
assert_no_sorry Haar.Scratch.exists_regularHaarMeasure
assert_no_sorry Haar.Scratch.regularHaarMeasure_unique

run_cmd Lean.Elab.Command.liftTermElabM do
  for (statement, proof) in
      [(`Haar.exists_regularHaarMeasure, `Haar.Scratch.exists_regularHaarMeasure),
       (`Haar.regularHaarMeasure_unique, `Haar.Scratch.regularHaarMeasure_unique)] do
    let statementType := (← Lean.getConstInfo statement).type
    let proofType := (← Lean.getConstInfo proof).type
    unless statementType == proofType do
      throwError "{proof} has a different type from {statement}"
    Lean.logInfo m!"{proof} independently proves the type of {statement}"
    let axioms ← Lean.collectAxioms statement
    let allowed := [`propext, `Classical.choice, `Quot.sound]
    for axiomName in axioms do
      unless allowed.contains axiomName do
        throwError "{statement} depends on unexpected axiom {axiomName}"

#print axioms Haar.Scratch.exists_regularHaarMeasure
#print axioms Haar.Scratch.regularHaarMeasure_unique
#print axioms Haar.exists_regularHaarMeasure
#print axioms Haar.regularHaarMeasure_unique
