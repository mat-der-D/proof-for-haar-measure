module

public meta import Lean.Elab.Command
public meta import Lean.Meta.Match.MatcherInfo

/-! Check that Haar's imports and declaration references follow the manuscript's layer order.
Measure each layer and trace its remaining staged proofs so the finished Lean lengths can inform
the prerequisite decision in CONCEPT.md §3. Run with lake env lean checks/CheckLayers.lean
after lake build. Private OLean data includes proof bodies and private helpers. -/

open Lean Elab Command

/-- The production modules and their layers from the Lean layout in DECOMPOSITION.md. -/
private meta def manifest : List (Name × Nat) :=
  [(`Haar.Topology.Compact, 1),
   (`Haar.Measure.Basic, 2),
   (`Haar.Measure.Caratheodory, 3),
   (`Haar.Topology.Pointwise, 4),
   (`Haar.Topology.Group, 5),
   (`Haar.Measure.Regularity, 5),
   (`Haar.Measure.CompactContent, 6),
   (`Haar.Construction.Covering, 7),
   (`Haar.Uniqueness.Rectangles, 8),
   (`Haar.Basic, 9)]

private meta def layerOf (mod : Name) : Option Nat :=
  manifest.lookup mod

private meta def isProductionModule (mod : Name) : Bool :=
  mod != `Haar && (`Haar).isPrefixOf mod

private meta def manifestErrors (entries : List (Name × Nat)) (modules : Array Name)
    (location : String) : Array String := Id.run do
  let mut errors := #[]
  for mod in modules do
    unless (entries.lookup mod).isSome do
      errors := errors.push s!"Production module {mod} is missing from the layer manifest"
  for (mod, _) in entries do
    unless modules.contains mod do
      errors := errors.push s!"Manifest module {mod} is missing {location}"
  return errors

private meta def importError (owner imported : Name) (layer importedLayer : Nat) : Option String :=
  if layer < importedLayer then
    some s!"{owner} (layer {layer}) directly imports {imported} (layer {importedLayer})"
  else none

private meta def referenceError (decl ref : Name) (layer refLayer : Nat) : Option String :=
  if layer < refLayer then
    some s!"{decl} (layer {layer}) refers to {ref} (layer {refLayer})"
  else none

private meta def declarationModule (env : Environment) (decl : Name) : Option Name := do
  let index ← env.getModuleIdxFor? decl
  env.header.moduleNames[index.toNat]?

/-- Charge compiler scaffolding to its source declaration. Keep every constant in the audit. -/
private meta def countDeclaration (env : Environment) (info : ConstantInfo) : Bool :=
  match info with
  | .ctorInfo ctor => (getStructureInfo? env ctor.induct).isNone
  | .recInfo _ => false
  | _ =>
    let name := info.name
    let userName := privateToUserName name
    let generatedInductiveHelper := match userName, env.find? name.getPrefix with
      | .str _ suffix, some (.inductInfo _) => ["ctorIdx", "noConfusionType"].contains suffix
      | .str _ suffix, some (.ctorInfo _) => ["inj", "injEq", "sizeOf_spec"].contains suffix
      | _, _ => false
    !(userName.isInternalDetail || env.isProjectionFn name || isAuxRecursor env name ||
      isNoConfusion env name || Meta.isMatcherCore env name || generatedInductiveHelper)

private meta def declarationReferences (info : ConstantInfo) : NameSet := Id.run do
  -- This includes types, opaque values and the constructors of an inductive.
  let mut refs := info.getUsedConstantsAsSet
  if let .recInfo recursor := info then
    for rule in recursor.rules do
      for ref in rule.rhs.getUsedConstants do
        refs := refs.insert ref
  return refs

private meta structure ProductionDecl where
  name : Name
  layer : Nat
  hasSorry : Bool
  counted : Bool

/-- Follow references through the owning layer, recording the first lower layer on each
path. A reference outside the owning layer ends that path. -/
private meta def lowerLayers (graph : NameMap (Nat × NameSet)) (layer : Nat)
    (roots : Array Name) : List Nat := Id.run do
  let mut pending := roots
  let mut visited : NameSet := {}
  let mut dependencies : Std.HashSet Nat := {}
  while let some decl := pending.back? do
    pending := pending.pop
    unless visited.contains decl do
      visited := visited.insert decl
      if let some (owner, refs) := graph.find? decl then
        if owner == layer then
          pending := pending ++ refs.toList.toArray
        else if owner < layer then
          dependencies := dependencies.insert owner
  return dependencies.toList.mergeSort (· ≤ ·)

/-- Follow reverse references from the declarations containing a sorry in one layer. -/
private meta def affectedDeclarations (users : NameMap (Array Name)) (seeds : Array Name) :
    NameSet := Id.run do
  let mut pending := seeds
  let mut affected : NameSet := {}
  while let some decl := pending.back? do
    pending := pending.pop
    unless affected.contains decl do
      affected := affected.insert decl
      pending := pending ++ (users.find? decl).getD #[]
  return affected

private meta def layerStatus (direct : Bool) (origins : List Nat) : String :=
  if direct then "open"
  else if origins.isEmpty then "proved"
  else "proved over the staged statements of layers " ++ String.intercalate ", " (origins.map toString)

private meta def selfTest : CommandElabM Unit := do
  unless (manifestErrors [(`Haar.Early, 1)] #[`Haar.Early, `Haar.Later] "from the sources") ==
      #["Production module Haar.Later is missing from the layer manifest"] &&
      (manifestErrors [(`Haar.Early, 1), (`Haar.Later, 2)] #[`Haar.Early] "from the sources") ==
      #["Manifest module Haar.Later is missing from the sources"] do
    throwError "Manifest self-test failed"
  unless (importError `Haar.Early `Haar.Later 1 2).isSome &&
      (importError `Haar.Later `Haar.Early 2 1).isNone &&
      (importError `Haar.Same `Haar.Early 1 1).isNone do
    throwError "Import rule self-test failed"
  unless (referenceError `Haar.first `Haar.last 1 2).isSome &&
      (referenceError `Haar.last `Haar.first 2 1).isNone &&
      (referenceError `Haar.peer `Haar.first 1 1).isNone do
    throwError "Reference rule self-test failed"
  let refs := fun (names : List Name) => names.foldl (fun (set : NameSet) name => set.insert name) {}
  let graph : NameMap (Nat × NameSet) := {}
  let graph := graph
    |>.insert `Haar.result (5, refs [`Haar.helper, `Mathlib.external, `Haar.later])
    |>.insert `Haar.helper (5, refs [`Haar.result, `Haar.lower, `Haar.another])
    |>.insert `Haar.lower (3, refs [`Haar.leaf])
    |>.insert `Haar.another (2, {})
    |>.insert `Haar.leaf (1, {})
    |>.insert `Haar.later (6, {})
  unless lowerLayers graph 5 #[`Haar.result] == [2, 3] &&
      lowerLayers graph 1 #[`Haar.leaf] == [] do
    throwError "Lower-layer references self-test failed"
  let users : NameMap (Array Name) := {}
  let users := ((users.insert `seed #[`helper]).insert `helper #[`result]).insert `result #[`helper]
  let affected := affectedDeclarations users #[`seed]
  unless affected.toList.length == 3 && affected.contains `seed &&
      affected.contains `helper && affected.contains `result &&
      (affectedDeclarations users #[]).isEmpty &&
      layerStatus true [1, 2] == "open" &&
      layerStatus false [1, 2] == "proved over the staged statements of layers 1, 2" &&
      layerStatus false [] == "proved" do
    throwError "Staged-proof self-test failed"
  logInfo "Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)"

/-- Count physical lines with content after ASCII whitespace is trimmed. -/
private meta def nonblankLines (source : String) : Nat :=
  (source.splitOn "\n").countP fun line => !line.trimAscii.isEmpty

private meta def commaList [ToString α] (items : List α) : String :=
  if items.isEmpty then "—" else String.intercalate ", " (items.map toString)

run_cmd do
  selfTest
  let manifestModules := manifest.map Prod.fst
  unless manifestModules.eraseDups.length == manifestModules.length do
    throwError "The layer manifest lists a module twice"
  let env ← liftIO <| importModules #[{ module := `Haar }] {} (level := .private)
  let mut sources : Array (Name × System.FilePath) := #[]
  for path in ← liftIO <| (System.FilePath.mk "Haar").walkDir do
    if path.extension == some "lean" && !(← liftIO path.isDir) then
      let mod := (path.withExtension "").components.foldl Name.str .anonymous
      sources := sources.push (mod, path)
  let modules := env.header.moduleNames.filter isProductionModule
  let errors := manifestErrors manifest (sources.map Prod.fst) "from the production sources" ++
    manifestErrors manifest modules "from the loaded Haar library"
  unless errors.isEmpty do
    throwError "{String.intercalate "\n" errors.toList.eraseDups}"

  let mut outOfOrder : Std.HashSet Nat := {}
  for (owner, layer) in manifest do
    let some index := env.getModuleIdx? owner | throwError "Missing module data for {owner}"
    for imported in env.header.moduleData[index.toNat]!.imports do
      if let some importedLayer := layerOf imported.module then
        if let some error := importError owner imported.module layer importedLayer then
          logError error
          outOfOrder := outOfOrder.insert layer

  let mut decls : Array ProductionDecl := #[]
  let mut users : NameMap (Array Name) := {}
  let mut graph : NameMap (Nat × NameSet) := {}
  for (decl, info) in env.constants.map₁ do
    let some owner := declarationModule env decl | continue
    let some layer := layerOf owner | continue
    if info matches .thmInfo _ | .defnInfo _ | .opaqueInfo _ then
      unless (info.value? (allowOpaque := true)).isSome do
        throwError "{decl} has no body available to audit"
    let refs := declarationReferences info
    graph := graph.insert decl (layer, refs)
    for ref in refs do
      if let some refLayer := (declarationModule env ref).bind layerOf then
        if let some error := referenceError decl ref layer refLayer then
          logError error
          outOfOrder := outOfOrder.insert layer
        -- Reverse edges stay inside the production library.
        users := users.insert ref ((users.find? ref).getD #[] |>.push decl)
    decls := decls.push ⟨decl, layer, refs.contains `sorryAx, countDeclaration env info⟩

  decls := decls.qsort (fun a b => a.name.toString < b.name.toString)
  let layers := (manifest.map Prod.snd).eraseDups.mergeSort (· ≤ ·)
  let direct := decls.filter (·.hasSorry)
  let affected := layers.map fun layer =>
    let seeds := (direct.filter (fun decl => decl.layer == layer)).map (·.name)
    (layer, affectedDeclarations users seeds)
  let mut rows := [
    "| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |",
    "| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |"]
  for layer in layers do
    let files ← (manifest.filter (fun entry => entry.2 == layer)).mapM fun (mod, _) => do
      let some (_, path) := sources.find? (fun entry => entry.1 == mod)
        | throwError "Missing source path for {mod}"
      let lines := nonblankLines (← liftIO <| IO.FS.readFile path)
      pure s!"{path} ({lines})"
    let members := decls.filter (fun decl => decl.layer == layer)
    let dependsOn := lowerLayers graph layer (members.map (·.name))
    let ownSorry := (direct.filter (fun decl => decl.layer == layer)).toList.map (·.name)
    let hasAffectedMember := fun (names : NameSet) => members.any (fun decl => names.contains decl.name)
    let origins := (affected.filter (fun (_, names) => hasAffectedMember names)).map Prod.fst
    let pending := members.filter fun decl => affected.any (fun (_, names) => names.contains decl.name)
    let count := (members.filter (·.counted)).size
    let order := if outOfOrder.contains layer then "fail" else "pass"
    let status := layerStatus (!ownSorry.isEmpty) origins
    let dependentNames := pending.toList.map (·.name)
    rows := rows ++ [s!"| {layer} | {commaList files} | {count} | {commaList dependsOn} | " ++
      s!"{commaList ownSorry} | {commaList dependentNames} | {commaList origins} | {order} | {status} |"]
  logInfo m!"Checked {modules.size} production modules and {decls.size} declaration types and bodies for later-layer dependencies"
  logInfo (String.intercalate "\n" rows)
