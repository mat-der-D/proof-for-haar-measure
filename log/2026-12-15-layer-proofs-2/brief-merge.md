# Task: merge the proofs of layers 5–9, and confirm the theorem is proved

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `STATUS.md`, `DECOMPOSITION.md`, the files under `checks/`, and the entries `log/2026-12-15-layer-proofs-1.md` and `log/2026-12-15-layer-proofs-2.md` with their directories (read only: **do not write in `log/`**, which belongs to the coordinator; do not edit `STATUS.md` either, the coordinator does).

**Do not read or write anything outside this working directory. Do not run `git` yourself, and do not fetch anything from the network.** Lake may invoke git internally on the package copies under `.lake/packages`; that is fine.

## What came back

Five runs proved layers 5–9 in parallel, each in its own copy of the repository, each against the staged statements of the layers below it (the rule and the human's request behind it are in the two log entries). Each run changed only its own layer file and `checks/CheckPolicy.lean`. **The five layer files are already in place** in this working directory. In `incoming/L5` … `incoming/L9` you find each run's `report.md` and its version of `checks/CheckPolicy.lean`; each run removed its own proved entries from `placeholders` and added a block of allowed names marked with its layer, with reasons.

No run needed anything from a later layer, and none added facts for an earlier layer.

## Deliverables

1. **Merge `checks/CheckPolicy.lean`**: take the union of the allowed names, one annotated block per layer, without duplicates or names already in earlier blocks; remove every proved placeholder. After the merge no placeholder should remain. **Review the allowed names against the policy in `DECOMPOSITION.md`.** A name that carries a mathematical result one of the layers is meant to prove locally is not admissible. Examples: a general-topology theorem, a measure-theory or regularity theorem, a theorem about topological groups, or a theorem about sums or suprema belonging to layer 2. Remove such a name and prove that step locally, in the layer it belongs to. Report every name you questioned and your decision.
2. **Make it build and pass.** If the five files do not fit together (they were written in parallel against the same statements, so they should), fix what is needed and say what.
3. **Confirm that the theorem is proved.** `lake build` must give no warnings at all. `checks/CheckLayers.lean` must report every layer *proved*. Check with `#print axioms`, in a scratch file you delete afterwards, that `Haar.exists_regularHaarMeasure` and `Haar.regularHaarMeasure_unique` depend only on `propext`, `Classical.choice` and `Quot.sound`. `checks/CheckTruth.lean` must still pass. Consider whether `CheckTruth.lean`, or another check, should now also print the axioms of the two production theorems. If so, add it, and say where and why.
4. **Update `DECOMPOSITION.md` for layers 5–9.** Apply the proposals in the five reports where they are right: supporting declarations, order, statement corrections, measured nonblank lines in place of the estimates. Give the reason for any you reject. Keep the ID scheme; add supporting entries without renumbering the M results. Complete the measured column of the table in "Estimates and candidate cuts", and add the total. Do not change the page estimates; the text does not exist yet. Update the passages that still describe layers 5–9 as staged.
5. Delete `incoming/` when you are done.

## Checks

Run `lake build`, then `lake env lean` on `checks/CheckImports.lean`, `checks/CheckPolicy.lean`, `checks/CheckTruth.lean` and `checks/CheckLayers.lean`.

## Report

Write `report.md` in the working directory, in English. Cover:

- what you merged, and anything you had to fix;
- the names you questioned and your decision on each;
- the `DECOMPOSITION.md` proposals accepted and rejected, with reasons;
- the verbatim output of `checks/CheckLayers.lean`;
- the axioms of the two theorems;
- the outcome of every check;
- for each part, what was most likely to go wrong and what you checked about it.

If there is no problem, say so; do not manufacture findings.
