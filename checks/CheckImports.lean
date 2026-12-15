module

public import Haar
public meta import Lean.Elab.Command

/-! Check the production library's transitive imports in Lean's environment.

`CONCEPT.md` §4: Mathlib's proof of the theorem is not imported. This fails if any module of
that proof is imported, directly or transitively, by the library `Haar`. Run it with
`lake env lean checks/CheckImports.lean` after `lake build`. -/

run_cmd do
  let modules := (← Lean.getEnv).header.moduleNames
  unless modules.contains `Haar && modules.contains `Haar.Basic do
    throwError "The Haar library was not loaded"
  Lean.logInfo m!"Inspected {modules.size} imported modules"
  for modulePrefix in [`Mathlib.MeasureTheory.Measure.Haar, `Mathlib.MeasureTheory.Measure.Content,
      `Mathlib.MeasureTheory.Group.Prod, `Mathlib.MeasureTheory.Measure.EverywherePos,
      `Mathlib.MeasureTheory.Group.ModularCharacter, `Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar,
      `Mathlib.MeasureTheory.Constructions.HaarToSphere] do
    let importedWithPrefix := modules.filter (modulePrefix.isPrefixOf ·)
    unless importedWithPrefix.isEmpty do
      throwError "Found Haar proof dependencies under {modulePrefix}: {importedWithPrefix}"
    Lean.logInfo m!"No imports under {modulePrefix}"
  for name in [`Mathlib.MeasureTheory.Constructions.BorelSpace.Basic,
      `Mathlib.MeasureTheory.Measure.MeasureSpaceDef, `Mathlib.Topology.Algebra.Group.Defs,
      `Mathlib.Topology.Algebra.Group.Basic,
      `Mathlib.Topology.Algebra.Group.Compact, `Mathlib.MeasureTheory.Group.Defs,
      `Mathlib.MeasureTheory.Group.Measure, `Mathlib.MeasureTheory.Group.Integral,
      `Mathlib.MeasureTheory.Measure.Regular, `Mathlib.MeasureTheory.Measure.Prod,
      `Mathlib.MeasureTheory.Integral.Prod, `Mathlib.MeasureTheory.Integral.DominatedConvergence,
      `Mathlib.Topology.ContinuousMap.Ordered, `Mathlib.Topology.Metrizable.Urysohn,
      `Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real,
      `Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.NNReal] do
    Lean.logInfo m!"{name} imported: {modules.contains name}"

#check @Haar.exists_regularHaarMeasure
#check @Haar.regularHaarMeasure_unique
