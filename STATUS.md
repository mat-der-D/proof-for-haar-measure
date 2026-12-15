# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The Lean project is set up on a pinned Mathlib (`PROCESS.md` §2). The theorem is stated in `Haar/Basic.lean`, with `sorry` proofs (`log/2026-12-15-statement.md`): the class is the nonzero left-invariant Borel measures that are finite on compact sets, outer regular on Borel sets and inner regular on open sets. `checks/` confirms that Mathlib's Haar proof is not imported and that the statement is true. No manuscript yet.

## Next

1. Build the proof down to the lowest candidate reader of `CONCEPT.md` §3, and measure each layer, so that the prerequisites can be fixed. It starts with the decomposition: the route of the proof (construction and uniqueness) and its layers, decided as structure by Claude with GPT settling the mathematics (`PROCESS.md` §1).

## Open

- Prerequisites (`CONCEPT.md` §3): released by the measurement of step 1; fixing them changes the concept and goes to the human.
- Layout of the Markdown manuscript (`PROCESS.md` §2): released when that work starts.
