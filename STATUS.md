# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean` (`log/2026-12-15-statement.md`). The proof is decomposed into nine layers in `DECOMPOSITION.md` (`log/2026-12-15-decomposition.md`). **The Lean proof is complete**: all nine layers are proved, the two theorems depend only on `propext`, `Classical.choice` and `Quot.sound`, and `checks/CheckLayers.lean` shows that each layer uses only earlier ones (`log/2026-12-15-layer-proofs-1.md`, `log/2026-12-15-layer-proofs-2.md`). Measured: 2,616 nonblank Lean lines (383, 407, 213, 170, 209, 325, 381, 398, 130 for layers 1–9). The four checks in `checks/` pass. No manuscript yet.

## Next

1. Report the measured lengths and the cut points to the human, who fixes the prerequisites (`CONCEPT.md` §3) and with them which layers the text contains (§4). The page counts are still the estimates of `DECOMPOSITION.md`; the Lean lengths moved little against them (layers 1, 2 and 8 above the range, the rest inside), so the estimates stand.
2. Then: set the layout of the Markdown manuscript (`PROCESS.md` §2) and start the text, layer by layer, in the order of `DECOMPOSITION.md`.

## Open

- Prerequisites (`CONCEPT.md` §3): the Lean measurement is done; fixing them changes the concept and goes to the human. The human leans towards including every layer (2026-12-15, `log/2026-12-15-layer-proofs-1.md`); not a decision.
- Zorn's lemma is used as a principle and not proved (decision of the agents, `log/2026-12-15-decomposition.md`); the human may want it otherwise.
- Layout of the Markdown manuscript (`PROCESS.md` §2): released when that work starts.
