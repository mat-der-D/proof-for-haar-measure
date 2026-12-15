module

public meta import Lean.Elab.Command

/-! Audit the production declarations' elaborated types and proof terms.
Run with lake env lean checks/CheckPolicy.lean after lake build. The private OLean
level includes theorem bodies and private helpers from the entire library. -/

open Lean Elab Command

/-- External vocabulary currently used in the production interfaces. Entries are exact names.
Review new entries against the policy in decomposition.md. -/
private meta def allowedReferences : NameSet :=
  [`Algebra.id, `BorelSpace, `ChainCompletePartialOrder.instOfCompleteLattice,
   `ChainCompletePartialOrder.toPartialOrder, `CommSemiring.toSemiring,
   `CompleteAtomicBooleanAlgebra.toCompleteBooleanAlgebra,
   `CompleteBooleanAlgebra.toCompleteDistribLattice, `CompleteBooleanAlgebra.toCompleteLattice,
   `CompleteDistribLattice.toFrame, `CompleteLattice.toConditionallyCompleteLattice,
   `CompleteLinearOrder.toConditionallyCompleteLinearOrderBot,
   `ConditionallyCompleteLattice.toConditionallyCompletePartialOrder,
   `ConditionallyCompleteLinearOrder.toConditionallyCompleteLattice,
   `ConditionallyCompleteLinearOrderBot.toConditionallyCompleteLinearOrder,
   `ConditionallyCompletePartialOrder.toConditionallyCompletePartialOrderInf,
   `ConditionallyCompletePartialOrder.toConditionallyCompletePartialOrderSup,
   `ConditionallyCompletePartialOrderInf.toInfSet,
   `ConditionallyCompletePartialOrderSup.toPartialOrder,
   `ConditionallyCompletePartialOrderSup.toSupSet, `Continuous, `DFunLike.coe, `Disjoint, `Distrib.toAdd,
   `Distrib.toMul, `DivInvMonoid.toMonoid, `DivInvOneMonoid.toInvOneClass,
   `DivisionMonoid.toDivInvOneMonoid, `ENNReal, `ENNReal.instAdd, `ENNReal.instAddCommMonoid,
   `ENNReal.instCommSemiring, `ENNReal.instCompleteLinearOrder, `ENNReal.instLE,
   `ENNReal.instPartialOrder, `ENNReal.instSMulNNRealOfMulAction, `ENNReal.instTop,
   `ENNReal.instTopologicalSpace, `ENNReal.instZero,
   `ENNReal.ofNNReal, `Fin.fintype, `Finset, `Finset.instSetLike, `Finset.sum, `Finset.univ,
   `Function.onFun, `Group, `Group.toDivInvMonoid, `Group.toDivisionMonoid, `HeytingAlgebra.toOrderBot,
   `InvOneClass.toInv, `InvOneClass.toOne, `IsClosed, `IsCompact, `IsOpen, `IsScalarTower.right,
   `IsTopologicalGroup, `LocallyCompactSpace, `MeasurableSet, `MeasurableSpace, `MeasurableSpace.instLE,
   `MeasureTheory.Measure, `MeasureTheory.Measure.instFunLike,
   `MeasureTheory.Measure.instMulActionOfIsScalarTowerENNReal, `MeasureTheory.Measure.instZero,
   `MeasureTheory.OuterMeasure, `MeasureTheory.OuterMeasure.instFunLikeSetENNReal,
   `Monoid.toMulAction, `Monoid.toMulOneClass, `MulOne.toMul, `MulOneClass.toMulOne, `NNReal,
   `NNReal.instOne, `NNReal.instPartialOrder, `NNReal.instSemiring, `NNReal.instZero,
   `Order.Frame.toHeytingAlgebra, `Pairwise, `PartialOrder.toPreorder, `Preorder.toLE,
   `Preorder.toLT, `Real, `Real.instAddGroup, `Real.instLT, `Real.instPreorder, `Real.instSub,
   `Real.instZero, `Real.lattice, `Semiring.toMonoid, `Set, `Set.Icc, `Set.Nonempty, `Set.iUnion,
   `Set.image, `Set.instCompleteAtomicBooleanAlgebra, `Set.instEmptyCollection, `Set.instLE,
   `Set.instMax, `Set.instMembership, `Set.instMin, `Set.instSDiff, `Set.ofPred, `Set.preimage,
   `SetLike.instMembership, `SummationFilter.unconditional, `T2Space, `Top.top, `TopologicalSpace,
   `abs, `borel, `iInf, `iSup, `instDistribOfSemiring, `interior, `tsum].foldl
    (fun names name => names.insert name) {}

/-- Classical maximality and measure representation have exact, file-scoped allowances. -/
private meta def scopedReferences : List (Name × Name) :=
  [(`zorn_subset_nonempty, `Haar.Topology.Pointwise),
   (`MeasureTheory.Measure.ofMeasurable, `Haar.Measure.Basic),
   (`MeasureTheory.Measure.ofMeasurable_apply, `Haar.Measure.Basic),
   (`MeasureTheory.Measure.ext, `Haar.Measure.Basic)]

/-- Only the staged interface proofs can contain a direct sorry. Remove entries as they are proved. -/
private meta def placeholders : NameSet :=
  [`Haar.exists_regularHaarMeasure, `Haar.regularHaarMeasure_unique, `Haar.exists_normalizedContent,
   `Haar.borel_le_of_opens, `Haar.measure_fin_partition, `Haar.measurable_open, `Haar.measurable_compact,
   `Haar.measurable_preimage_continuous, `Haar.measure_scale_apply, `Haar.exists_split_sigmaAlgebra,
   `Haar.measure_of_outer, `Haar.CompactContent.exists_regular_extension, `Haar.compact_empty,
   `Haar.compact_union, `Haar.compact_isClosed, `Haar.compact_subcover,
   `Haar.compact_inside_open, `Haar.finite_compact_cover, `Haar.compact_leftTranslate,
   `Haar.finite_translate_cover, `Haar.exists_right_thickening, `Haar.exists_left_thickening,
   `Haar.exists_separating_neighborhood, `Haar.exists_pointwise_cluster, `Haar.compact_cross_mass].foldl (fun names name => names.insert name) {}

private meta def declarationModule (env : Environment) (decl : Name) : Option Name := do
  let index ← env.getModuleIdxFor? decl
  env.header.moduleNames[index.toNat]?

private meta def referenceAllowed (env : Environment) (owner decl ref : Name) : Bool :=
  if ref == `sorryAx then
    placeholders.contains decl
  else if let some (_, scope) := scopedReferences.find? (fun entry => entry.1 == ref) then
    owner == scope
  else
    (declarationModule env ref).any (fun origin =>
      (`Haar).isPrefixOf origin || (`Init).isPrefixOf origin) ||
      allowedReferences.contains ref

run_cmd do
  let env ← liftIO <| importModules #[{ module := `Haar }] {} (level := .private)
  for (ref, scope) in scopedReferences do
    unless (env.find? ref).isSome do
      throwError "Scoped reference is missing: {ref}"
    unless referenceAllowed env scope `Haar.policyTest ref &&
        !referenceAllowed env `Haar.Basic `Haar.policyTest ref do
      throwError "Incorrect file scope for {ref}"
  unless (env.find? `isOpen_univ).isSome &&
      !referenceAllowed env `Haar.Topology.Compact `Haar.policyTest `isOpen_univ do
    throwError "Expected the policy to reject Mathlib's isOpen_univ"
  let mut audited : Nat := 0
  let mut pending : NameSet := {}
  let mut violations : Array MessageData := #[]
  for (decl, info) in env.constants.map₁ do
    let some owner := declarationModule env decl | continue
    unless (`Haar).isPrefixOf owner do
      continue
    audited := audited + 1
    if let .axiomInfo _ := info then
      violations := violations.push m!"{decl}: local axiom"
    let mut refs : NameSet := {}
    for ref in info.type.getUsedConstants do
      refs := refs.insert ref
    if let some body := info.value? (allowOpaque := true) then
      for ref in body.getUsedConstants do
        refs := refs.insert ref
    else if info matches .thmInfo _ | .defnInfo _ | .opaqueInfo _ then
      violations := violations.push m!"{decl}: no body available to audit"
    if refs.contains `sorryAx then
      pending := pending.insert decl
    for ref in refs do
      unless referenceAllowed env owner decl ref do
        violations := violations.push m!"{decl}: unapproved reference {ref}"
  if audited == 0 then
    throwError "No production declarations were audited"
  for decl in placeholders do
    unless pending.contains decl do
      violations := violations.push m!"{decl}: placeholder entry has no visible sorry"
  for violation in violations do
    logError violation
  logInfo m!"Audited {audited} production declarations with {pending.toList.length} staged proofs"
