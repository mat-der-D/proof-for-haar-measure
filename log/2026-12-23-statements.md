# 2026-12-23 — A sweep for statements weaker than the text needs

- **Target** — every numbered item and every citation of one (`manuscript/0*.md`); 補題 1.14 and the passage before 補題 3.4 changed; a new declaration `Haar.product_topology_least` (`Haar/Topology/Compact.lean`); `DECOMPOSITION.md` row 1.14.
- **Who** — two `gpt-6.2-sol` high runs (codex, serial), the same instruction (`2026-12-23-statements/prompt.md`); Claude Opus (coordinator) triaged, wrote the Lean declaration and the changes.

## Why

After the fix of 定理 2.1 (`log/2026-12-23-theorem-2-1.md`) the coordinator offered to look for the same kind of defect everywhere, and the human answered, 2026-12-23: 「はい、お願いします。」

That defect had passed every check because the checks compared the statement with its Lean declaration, and the two had the same gap. So the runs got the text only, without Lean, and were asked whether each statement says what the text around it needs: what was announced, what the statement presupposes, what later citations take from it (all 266 citations), what the proof proves and is used later, definitions that do not fix their object, hypotheses.

## What came back

Reports kept whole in `2026-12-23-statements/`. Both runs found, as sure, the same defect as 定理 2.1 in 補題 1.14: the text defined the product topology as the least topology making both projections continuous, said 「次の補題の証明で、この最小の位相を作る」, and the lemma then characterized 「直積位相の開集合」, presupposing the least topology it was to construct. Run 1 also reported three more: 補題 3.4 (sure), 定理 7.8 and 定理 9.2 (both unsure). Run 2 listed 3.4 and 9.2 among its closest calls and judged them sound.

## Decisions (the coordinator's)

- **補題 1.14 — changed.** It now states that among the topologies on $X\times Y$ making both projections continuous a least one exists, and that its open sets are exactly the sets containing an open rectangle about each of their points. The paragraph before it introduces 直積位相 as that topology, whose existence the lemma shows. The proof is unchanged but for its last sentence. In Lean the item had named `Haar.open_prod_basis`, which characterizes the open sets of Mathlib's product topology: it shares the text's gap, since Mathlib defines that topology directly. `Haar.product_topology_least` now states what the text states: the projections are continuous, every topology making them continuous contains the product topology's open sets, and the rectangle criterion. `open_prod_basis` stays as a supporting lemma. `lake build`, `CheckLayers` and `CheckPolicy` pass (272 declarations).
- **補題 3.4 — the announcement changed, not the lemma.** The text said measurability 「次の不等式だけで判定できる」, an equivalence, while the lemma gives one direction; the other is immediate from 定義 3.3 and never cited. It now says 「外測度 $m$ に関して可測であることは、次の不等式から従う。」
- **定理 7.8, 定理 9.2 — not changed.** The chapter openings describe how the content and the constant are obtained, not further conclusions; no later passage cites a property the statements lack.

`python3 checks/check_manuscript.py`: 83 items, 0 errors; every `lean` name exists.
