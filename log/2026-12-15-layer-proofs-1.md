# 2026-12-15 — Proving layers 1–4, and a check that each layer stands on the earlier ones

- **Target** — the Lean proofs of layers 1–4 of `DECOMPOSITION.md` (`Haar/Topology/Compact.lean`, `Haar/Measure/Basic.lean`, `Haar/Measure/Caratheodory.lean`, `Haar/Topology/Pointwise.lean`), and a new check `checks/CheckLayers.lean`.
- **Who** — GPT (`gpt-6.2-sol`, effort `high`, through `codex exec`), five runs in parallel, one per layer and one for the check, each in its own copy of the repository. Claude (coordinator) wrote the instructions and merges the results.

## What the human said

After seeing the page estimates (`docs/page-estimates.html`), 2026-12-15:

> トータルでも100ページいかないぐらいなんですね。意外。

> これぐらいの量なら、全部含めてもよいかもですね。
> 各層の Lean コードについて、よりあとの層に依存しない形で書けるか分かる形で、実装を進めてください。

The first sentence of the second message is a leaning about the prerequisites (`CONCEPT.md` §3), not a decision: §3 fixes them after the layers are measured. The agents take it as evidence that the lowest candidate reader is likely, so every layer is written with the text in mind.

## How the agents took the request

The text presents the layers in order, so a layer whose proof needs a later layer cannot be written in that order. Two things make the dependence visible:

- **Each layer is proved against the staged statements of the layers below it, in parallel.** A run for layer *k* may import only layers below *k*. Lean forbids import cycles, so a proof that closes under that rule shows that layer *k* stands on what comes before it. A run that finds it needs something a later layer supplies stops that part and reports it; a fact that belongs to an earlier layer but is not stated there is added in a marked block of the run's own file, to be moved down by the coordinator.
- **A check, `checks/CheckLayers.lean`, keeps it true and reports it.** It holds the manifest of module → layer, rejects an import or a reference to a higher layer, and prints, per layer, its lines, its own staged proofs, and the lower layers whose staged statements it still rests on. The same table is the measurement that `CONCEPT.md` §3 waits for.

Layer 3 was added to the first batch, although `STATUS.md` had planned layers 1, 2 and 4: it needs only the statements of layer 2, and proving it against them is exactly what the request asks to show. Decision of the agents.

## Runs

Five runs, launched together, each given the same rules: edit only its own layer's file; import nothing from a later layer; if a fact belonging to an earlier layer is missing, put it in a marked block of its own file instead of editing the earlier file; if something from a later layer is needed, stop and report it; add each external name it uses to the policy allowlist with a reason. The instructions are in `log/2026-12-15-layer-proofs-1/`.

| Run | Outcome reported by the run | Nonblank lines (estimate) |
| --- | --- | --- |
| Layer 1 | All six staged results proved, with 19 supporting declarations; no repository dependency | 380 (200–340) |
| Layer 2 | All fourteen planned results proved; uses only `compact_isClosed` (1.8) from below | 392 (215–355) |
| Layer 3 | Proved, using the adapter 2.9 from layer 2; **2.1 and 2.2 were missing from layer 2's staged statements** and were placed in the marked block | 224 + 36 for the block (130–225) |
| Layer 4 | Proved; no repository dependency; Zorn's lemma only through the scoped allowance | 170 (125–230) |
| Check | `checks/CheckLayers.lean`: manifest, import rule, declaration-reference rule, per-layer table, self-tests; on the staged library every layer passed the order rule and was *open* | — |

**No layer needed anything from a later layer.** The one gap found runs the other way and is the expected kind: `DECOMPOSITION.md` lists 2.1 (a series of nonnegative extended reals is the supremum of its finite subsums) and 2.2 (adding a constant preserves suprema) in layer 2, but the decomposition run had not staged them in `Haar/Measure/Basic.lean`, because no other staged statement needed them. Layer 3 needs both. The layer 2 run, working in parallel, proved them, in more general forms. The rule of putting the missing fact in a marked block rather than editing the earlier file worked as intended: the gap is visible, and the parallel runs did not collide.

Layers 1 and 2 came out above the estimate by about 40 lines each. Most of the excess is Lean representation work: in layer 1, the bridge between Lean's filter definition of compactness and the open-cover definition the text uses (about 130 lines); in layer 2, the passage from Lean's definition of an infinite sum through the finite-subsum filter to the supremum (about 134 lines). The text needs only the open-cover definition and the supremum.

The check run produced the per-layer table, but not the column the coordinator had wanted after the human's question (below): which earlier layers a layer actually uses, as distinct from which layers its remaining `sorry`s come from. The brief had not asked for it. It is added at the merge.

## A question from the human

While the runs were going, 2026-12-15:

> 前の層を使っていないことを機械的にチェックできませんか？

and, after the answer that the fifth run was writing exactly that check:

> あ、5本目のGPTがその仕組みを作っているのですね。失礼しました。5本目のGPTがチェック自体を行うのかと誤解しました。

The coordinator's report to the human had said that one run "makes" the check, and the human understood that a model would judge the dependence. The check is a Lean program; Lean judges, and anyone can rerun it. Reports to the human now say which of the two is meant.

## Merge

One run (`gpt-6.2-sol`, `high`) merges the four layers and the check: it replaces layer 3's temporary block by layer 2's declarations, unifies the policy allowlist and reviews its names, adds to `CheckLayers.lean` the column of lower layers actually referenced, and brings `DECOMPOSITION.md` up to date for layers 1–4 with the measured lines.

It came back with the merge done and the checks passing; the coordinator copied the result into the repository and reran `lake build` (only the 10 `sorry` warnings of layers 5–9) and the four checks, all passing. Its report is `log/2026-12-15-layer-proofs-1/report-merge.md`. Points of note:

- **Layer 3 now uses layer 2's own statements.** The temporary block is gone. Layer 3's sequence forms were dropped for layer 2's general ones (`ennreal_tsum_eq_range_sup`, `ennreal_add_sup` over nonempty families), and the termwise comparison of series moved to layer 2 as `ennreal_tsum_mono`. Layer 3 shrank from 260 to 212 lines; layer 2 grew from 392 to 399.
- **The allowlist review removed two names as carrying mathematics a layer is meant to prove**: `Finset.exists_nat_subset_range` (the cofinality step of 2.1) and `finsum_eq_sum_of_support_subset` (a bridge used in proving 2.1). Both steps are now proved locally, and the policy check tests that the two names are denied. Fourteen names left by layer 3's temporary block were no longer used and were removed.
- **`checks/CheckLayers.lean` gained the column of lower layers actually referenced.** It follows the layer's own declarations, private and generated ones included, and stops at the first declaration of another layer. Layer 3 shows 2 (and reaches layer 1 only through layer 2); layers 1 and 4 show none.
- The merge run also rewrote `STATUS.md`, which it had not been asked to do; the coordinator wrote its own instead.

The check's table on the merged library:

| Layer | Nonblank lines | Declarations | Referenced lower layers | Status |
| ---: | ---: | ---: | --- | --- |
| 1 | 380 | 25 | — | proved |
| 2 | 399 | 30 | 1 | proved |
| 3 | 212 | 20 | 2 | proved |
| 4 | 170 | 8 | — | proved |
| 5–9 | (statements only) | | | open |

**What this shows.** Layers 1–4 are each written using only the layers before them, and Lean checks it. The order of the text can follow the order of the layers so far. The measured lengths sit at or above the top of the estimates for layers 1 and 2 and inside them for layers 3 and 4; most of the excess is the Lean representation work described above, which the text does not carry, so it says little about the page counts. `docs/page-estimates.html` now shows the measured Lean lines beside the estimates.

**For the next batch** (decision of the agents): the gap in layer 2 was in the staged interface, not in the mathematics. Before proving layers 5–9, the staged statements are checked against what their consumers need, so that such gaps are found before the runs rather than by them.
