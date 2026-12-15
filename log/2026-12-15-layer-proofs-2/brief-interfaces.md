# Task: make the staged statements of layers 5–9 complete before they are proved in parallel

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then read `AGENTS.md`, `PROCESS.md`, `STATUS.md`, `DECOMPOSITION.md`, every file under `Haar/` and `checks/`, and the log entry `log/2026-12-15-layer-proofs-1.md` with its directory. **The log is read-only: do not write in `log/`**, which belongs to the coordinator. Mathlib's source is under `.lake/packages/mathlib`, and you may read it.

**Do not read or write anything outside this working directory. Do not run `git` yourself, and do not fetch anything from the network.** Lake may invoke git internally on the package copies under `.lake/packages`. That is fine.

## Why

The proof is decomposed into nine layers (`DECOMPOSITION.md`). The Japanese text will present the layers in order. The human asked that the implementation make it visible, for each layer, whether its Lean code can be written without depending on later layers (2026-12-15: 「各層の Lean コードについて、よりあとの層に依存しない形で書けるか分かる形で、実装を進めてください。」). This is a remark about this implementation stage, not a rule.

To show this, each layer is proved by a separate run. A run may import only earlier layers, and it uses their *staged statements*. `checks/CheckLayers.lean` checks the outcome. Layers 1–4 are done this way.

In that first batch, one gap was found only by the runs. `DECOMPOSITION.md` listed 2.1 and 2.2 in layer 2, but the layer 2 file did not state them, and layer 3 needed them. Layers 5–9 are proved next, in parallel, so such gaps should be found now and not by those runs.

## Deliverable

Make the Lean files of layers 5–9 state everything that a later layer will use. A later layer means a later one among 5–9, or the final theorems of layer 9.

1. **Go through `DECOMPOSITION.md` for layers 5–9.** For every result that a later layer's plan uses, as given in the Uses columns and in the proof paragraphs, make sure a declaration in its own layer's file states it. The statement must be in a form the consumer can apply. Do this for definitions as well, such as `leftTranslate`, `setProduct`, `SymmetricOpenOne`, `coverNumber`, `normalizedCover` and `CompactContent.LeftInvariant`. Missing results are staged with `sorry`; missing definitions are given their real definition. For each consumer, sketch the proof only to the level of *which declarations it applies, with which hypotheses*. That is enough to show that the statements fit together. Do not write the full proofs: they are the next runs' work.
2. **Check every statement mathematically.** It must be true under its hypotheses, and strong enough for each use. The proof paragraphs in `DECOMPOSITION.md` are the plan. Where a hypothesis is missing, a conclusion too weak, the order of multiplication wrong, or a quantifier misplaced, correct the statement and say so. Pay particular attention to the places listed in "Risks, decisions and checks". Pay attention also to the boundary between the Borel measure and the all-set outer value in layers 6 and 9.
3. **Layers 1–4 are proved.** If layers 5–9 need from them a fact that they do not state, add it to the right file *with a proof*, so that those layers stay *proved*. Use the same policy as the existing proofs. Only add such a fact if it belongs to that layer mathematically. A fact about topological groups belongs in layer 5, not in layer 1.
4. **Keep the two theorem statements in `Haar/Basic.lean` and the definition `IsRegularHaarMeasure` unchanged.** `checks/CheckTruth.lean` compares them.
5. **Update `checks/CheckPolicy.lean` and `DECOMPOSITION.md`.** In `checks/CheckPolicy.lean`, register the new staged declarations as placeholders, and add allowed names with reasons for any new definitions. In the tables of `DECOMPOSITION.md`, record changed or added statements, keeping the ID scheme.

## Checks

Run `lake build`; the only warnings allowed are `sorry` warnings in layers 5–9. Then run `lake env lean` on `checks/CheckImports.lean`, `checks/CheckPolicy.lean`, `checks/CheckTruth.lean` and `checks/CheckLayers.lean`. Layers 1–4 must remain *proved*, and no layer may refer to a later one.

## Report

Write `report.md` in the working directory, in English. Include:

- For each of layers 5–9, the declarations now in its file, in file order, with their IDs. Mark each one as new, changed or unchanged; for a changed one, give the old and new statement.
- For each consumer (a later-layer result), the declarations it will apply, in a table. This is the map the proving runs will work from.
- Every statement you found wrong or too weak, and why.
- Anything you added to layers 1–4.
- The checks and their outcome, including the verbatim output of `checks/CheckLayers.lean`.
- Anything that cannot be decided without the human.

For each part, name what was most likely to go wrong and what you checked. If there is no problem, say so; do not manufacture findings.
