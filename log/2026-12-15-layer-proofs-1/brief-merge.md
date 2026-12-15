# Task: merge four layer proofs and a new layer check into the repository

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `STATUS.md`, `DECOMPOSITION.md`, the files under `checks/`, and the entries under `log/` (read only: **do not write in `log/`**, which belongs to the coordinator; the entry `log/2026-12-15-layer-proofs-1.md` describes the batch you are merging).

**Do not read or write anything outside this working directory. Do not run `git` yourself, and do not fetch anything from the network.** Lake may invoke git internally on the package copies under `.lake/packages`; that is fine.

## What came back

Five runs worked in parallel, each in its own copy of this repository as it is now. Their results are in `incoming/`:

- `incoming/L1/`: layer 1 proved (`Compact.lean` → `Haar/Topology/Compact.lean`), its `CheckPolicy.lean`, its `report.md`.
- `incoming/L2/`: layer 2 proved (`Basic.lean` → `Haar/Measure/Basic.lean`), likewise.
- `incoming/L3/`: layer 3 proved (`Caratheodory.lean` → `Haar/Measure/Caratheodory.lean`), likewise. **It found that the layer 2 file did not state results 2.1 and 2.2 of `DECOMPOSITION.md`, which layer 3 needs.** Under its instructions it put temporary versions at the end of its own file, in a section headed `-- Needed from layer 2 (to be moved there)`, with `ennreal_tsum_eq_finset_sup` staged by `sorry` and registered as a placeholder.
- `incoming/L4/`: layer 4 proved (`Pointwise.lean` → `Haar/Topology/Pointwise.lean`), likewise.
- `incoming/check/`: a new check `CheckLayers.lean` (→ `checks/CheckLayers.lean`) and its `report.md`.

Each run edited `checks/CheckPolicy.lean` independently: it removed its own proved entries from `placeholders` and added a block of allowed names marked with its layer.

Each run was told to import nothing from a later layer, and to prove its layer against the *staged statements* of the layers below, so that each layer is shown to stand on the earlier ones. The human asked for this (2026-12-15, about this implementation stage; a remark, not a rule): 「各層の Lean コードについて、よりあとの層に依存しない形で書けるか分かる形で、実装を進めてください。」 `checks/CheckLayers.lean` makes it mechanically checkable.

## Deliverables

1. **Merge the Lean.** Put the four layer files in place. In layer 3, remove the temporary layer 2 section and use layer 2's own declarations instead. Layer 2 proved `ennreal_tsum_eq_finset_sup` for any index type, `ennreal_tsum_eq_range_sup` for initial segments, and `ennreal_add_sup` for nonempty families. Layer 3's temporary versions have other forms: the ℕ-indexed finite-subsum identity, `ennreal_tsum_eq_nat_sup`, and the sequence form of `ennreal_add_sup`. Adapt layer 3's proofs to the layer 2 statements. Do not keep two versions of the same result. If a sequence-specialized form is genuinely convenient, it belongs in layer 2 as a corollary, and it must be justified. Watch for name clashes between files: for example, layer 1 now defines `Haar.isOpen_interior` and `Haar.interior_subset`.
2. **Merge `checks/CheckPolicy.lean`.** Take the union of the allowed names. Keep one block per layer with the reasons. Drop names that are already in the base list. Remove every placeholder entry that is now proved, including `ennreal_tsum_eq_finset_sup`. **Review the allowed names against the policy in `DECOMPOSITION.md`.** A name may carry a mathematical result that one of the layers is meant to prove locally: a general-topology theorem, a measure-theory theorem, or a theorem about sums or suprema belonging to layer 2. Such a name is not admissible. Remove it and prove that step locally. Report every name you questioned and your decision.
3. **Install `checks/CheckLayers.lean` and extend it.** Its report table should also show, for each layer, **the lower layers whose declarations it actually references**. Compute this transitively through the layer's own declarations, including private helpers, with external declarations as leaves. For example, layer 4 should show none. Keep this separate from the existing column for the layers its `sorry`s come from. Keep the self-tests passing and add one for the new column. `PROCESS.md` §2 lists the checks; add a row for `CheckLayers.lean` there.
4. **Update `DECOMPOSITION.md` for layers 1–4.** Apply the proposals in the four reports where they are right: the supporting declarations, their order, statement corrections, and the measured nonblank lines in place of the estimates. Decide every proposal on its merits and reject those that are wrong, giving the reason. Keep the document's shape. Keep the ID scheme, and add supporting entries without renumbering the M results. In "Estimates and candidate cuts", record the measured lines of layers 1–4 next to the estimates. Do not change the page estimates; the text does not exist yet. The note at the end of "Mathlib policy and Lean checks" about the interface stage now describes the past; update it to describe the checks as they now stand, and add `CheckLayers.lean` to the list of checks to run.
5. Delete `incoming/` when you are done.

## Checks

Run `lake build`, then `lake env lean checks/CheckImports.lean`, `checks/CheckPolicy.lean`, `checks/CheckTruth.lean`, and `checks/CheckLayers.lean`. The only warnings allowed are the `sorry` warnings of layers 5–9. Layers 1 and 4 must come out *proved*. Layers 2 and 3 must come out *proved* as well, unless they still rest on staged statements; layer 2 uses `compact_isClosed`, which is now proved. Explain any layer that does not come out *proved*.

## Report

Write `report.md` in the working directory, in English. Cover:

- what you merged and how you adapted layer 3;
- the names you questioned in the allowlist and your decision on each;
- the `DECOMPOSITION.md` proposals you accepted and those you rejected, with reasons;
- the verbatim output of `checks/CheckLayers.lean`;
- the outcome of every check;
- for each part, what was most likely to go wrong and what you checked about it.

If there is no problem, say so; do not manufacture findings.
