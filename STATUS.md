# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean` (`log/2026-12-15-statement.md`). The proof is decomposed into nine layers in `DECOMPOSITION.md` (`log/2026-12-15-decomposition.md`). **The Lean proof is complete**: all nine layers are proved, the two theorems depend only on `propext`, `Classical.choice` and `Quot.sound`, and `checks/CheckLayers.lean` shows that each layer uses only earlier ones (`log/2026-12-15-layer-proofs-1.md`, `log/2026-12-15-layer-proofs-2.md`). Measured: 2,616 nonblank Lean lines (383, 407, 213, 170, 209, 325, 381, 398, 130 for layers 1–9). The four checks in `checks/` pass. **The prerequisites are fixed** (`CONCEPT.md` §3, `log/2026-12-15-prerequisites.md`): the lowest candidate reader, so every layer goes into the text. No manuscript yet.

## Next

The writing starts in the next session (the human, 2026-12-15).

1. Set the layout of the Markdown manuscript and add it to `PROCESS.md` §2.
2. Write the text layer by layer, in the order of `DECOMPOSITION.md`, every layer included (`CONCEPT.md` §3): each numbered result traces to one Lean declaration (`CONCEPT.md` §5). Zorn's lemma is stated as a fact, not proved.
3. As layers are written, replace the page estimates in `DECOMPOSITION.md` and `docs/page-estimates.html` with measured pages.

## Open

- Layout of the Markdown manuscript (`PROCESS.md` §2): released when the writing starts.
