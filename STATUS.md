# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean` (`log/2026-12-15-statement.md`). The proof is decomposed into nine layers in `DECOMPOSITION.md` (`log/2026-12-15-decomposition.md`); the top result of each layer is stated in Lean under `Haar/`, with 25 `sorry` proofs. `checks/` holds three checks, all passing. No manuscript yet.

## Next

1. Prove the layers in Lean (GPT), following `DECOMPOSITION.md`, and record the length of each layer as it is finished. Layers 1, 2 and 4 depend on nothing in the repository, and layer 3 only on layer 2. Each batch adds to the allowlist of `checks/CheckPolicy.lean` with the reason, and removes its staged `sorry` entries.
2. When all layers are proved and measured, report the lengths and the cut points to the human, who fixes the prerequisites (`CONCEPT.md` §3).

## Open

- Prerequisites (`CONCEPT.md` §3): released by the measurement of step 1; fixing them changes the concept and goes to the human.
- Zorn's lemma is used as a principle and not proved (decision of the agents, `log/2026-12-15-decomposition.md`); the human may want it otherwise.
- Layout of the Markdown manuscript (`PROCESS.md` §2): released when that work starts.
