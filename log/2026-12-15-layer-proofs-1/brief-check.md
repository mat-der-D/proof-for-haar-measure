# Task: a Lean check that reports, per layer, whether it depends only on earlier layers

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `STATUS.md`, `DECOMPOSITION.md`, the files under `checks/`, and the entries under `log/` (read only: **do not write in `log/`**, which belongs to the coordinator).

**Do not read or write anything outside this working directory. Do not run `git` yourself, and do not fetch anything from the network.** Lake may invoke git internally on the package copies under `.lake/packages`; that is fine. If lake nevertheless fails on dependency validation, use a temporary package override as described in `log/2026-12-15-decomposition/run-notes-merge.md`, and delete it afterwards.

## Purpose

`DECOMPOSITION.md` splits the proof into nine layers, and the Japanese text will present them in that order. The layers are now being proved in Lean, in parallel, each against the staged (`sorry`) statements of the layers below it. The human asked, about this implementation stage (2026-12-15; a remark with that scope, not a rule):

> 各層の Lean コードについて、よりあとの層に依存しない形で書けるか分かる形で、実装を進めてください。

(“Proceed with the implementation so that it is clear, for each layer's Lean code, whether it can be written without depending on later layers.”) The purpose: the text is read in layer order, so a layer whose proof needs something from a later layer cannot be written in that order. Your task is the check that makes this visible and keeps it true as the proofs are written. It also produces the per-layer measurement that fixes the prerequisites (`CONCEPT.md` §3), so it doubles as the measuring tool.

## Deliverable

A new file `checks/CheckLayers.lean`, run as `lake env lean checks/CheckLayers.lean` after `lake build`, in the style of `checks/CheckPolicy.lean` (load the library at the private OLean level so that proof bodies and private helpers are visible). It must:

1. **Hold the layer manifest**: each production module (`Haar.*`, except the aggregator `Haar`) mapped to its layer number, from "Lean layout" in `DECOMPOSITION.md`. Fail if a production module is missing from the manifest or the manifest names a module that does not exist.
2. **Check imports**: every `Haar.*` module that a production module imports directly has a layer number less than or equal to its own. Fail otherwise, naming the module and the import. (Two files share layer 5; say in your report whether same-layer imports should be allowed and how you handled it.)
3. **Check references at declaration level**: no production declaration's type or body refers to a declaration whose module has a higher layer than its own. Fail otherwise, naming both. (This is implied by 2 when the manifest is right, but it states the property itself and catches a wrong manifest.)
4. **Report, per layer**, in a table printed with `logInfo`:
   - the files and their nonblank source lines (read the source files; give the rule you count by),
   - the number of production declarations (say which auto-generated declarations you exclude and why),
   - the declarations with a direct `sorry` (own staged proofs),
   - the declarations that depend transitively on `sorryAx`, and for each layer, **the set of layers where those `sorry`s come from**,
   - a status for the layer: *proved* (nothing in it depends on `sorry`); *proved over the staged statements of layers …* (no `sorry` of its own, but it uses staged results of the named lower layers); *open* (it has `sorry` of its own).
   Transitive dependence is over production declarations and their proof bodies; external (Mathlib) declarations are leaves.
5. **Test itself**, the way `checks/CheckPolicy.lean` does: show at least that the import rule and the reference rule reject a violation (for example by running the rule on a fabricated pair of modules or names, without changing the library), and that a missing manifest entry is caught.

Keep the file readable; it will be published and read by people who want to see how the method works. Put at its top a short header saying what it checks and why.

Also run `lake build` and the existing three checks (`lake env lean checks/CheckImports.lean`, `checks/CheckPolicy.lean`, `checks/CheckTruth.lean`) and the new one, and report their outcome. At the current stage every layer is staged, so expect each layer to be *open*. Do not change anything under `Haar/`, nor the existing checks, nor `DECOMPOSITION.md`.

## Report

Write `report.md` in the working directory, in English: what the check does and how; the output of the new check on the current library, verbatim; the choices you made (same-layer imports, counting rules, exclusions) with reasons; the self-tests; for each part, what was most likely to go wrong and what you checked about it. If there is no problem, say so; do not manufacture findings.
