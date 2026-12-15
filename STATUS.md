# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean` (`log/2026-12-15-statement.md`). The proof is decomposed into nine layers in `DECOMPOSITION.md` (`log/2026-12-15-decomposition.md`). **Layers 1–4 are proved and measured** (380, 399, 212 and 170 nonblank Lean lines; `log/2026-12-15-layer-proofs-1.md`); layers 5–9 are stated with 10 `sorry` proofs. `checks/` holds four checks, all passing; `checks/CheckLayers.lean` shows that no layer imports or refers to a later one, and which lower layers each one uses. No manuscript yet.

## Next

1. Prove layers 5–9 in Lean (GPT), as in the first batch: each run proves one layer against the staged statements of the layers below, imports nothing later, and puts a missing earlier-layer fact in a marked block of its own file (`log/2026-12-15-layer-proofs-1/brief-L1.md`). Layer 5 needs only layer 1; layer 6 needs layers 1–3; layer 8 needs layers 1, 2 and 5. Before launching, check the staged statements of layers 5–9 against the needs of their consumers, so that gaps like the missing 2.1 and 2.2 of the first batch are found before the runs. After each batch, run the four checks and record the measured lines in `DECOMPOSITION.md` and `docs/page-estimates.html`.
2. When all layers are proved and measured, report the lengths and the cut points to the human, who fixes the prerequisites (`CONCEPT.md` §3).

## Open

- Prerequisites (`CONCEPT.md` §3): released by the measurement of step 1; fixing them changes the concept and goes to the human. The human leans towards including every layer (2026-12-15, `log/2026-12-15-layer-proofs-1.md`); not a decision.
- Zorn's lemma is used as a principle and not proved (decision of the agents, `log/2026-12-15-decomposition.md`); the human may want it otherwise.
- Layout of the Markdown manuscript (`PROCESS.md` §2): released when that work starts.
