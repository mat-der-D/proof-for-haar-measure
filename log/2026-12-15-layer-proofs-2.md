# 2026-12-15 — Proving layers 5–9

- **Target** — the Lean proofs of layers 5–9 of `DECOMPOSITION.md` (`Haar/Topology/Group.lean`, `Haar/Measure/CompactContent.lean`, `Haar/Construction/Covering.lean`, `Haar/Uniqueness/Rectangles.lean`, `Haar/Basic.lean`), preceded by a pass over their staged statements.
- **Who** — GPT (`gpt-6.2-sol`, effort `high`, through `codex exec`). Claude (coordinator) wrote the instructions, merged and committed.
- **Follows** — `log/2026-12-15-layer-proofs-1.md`, which proved layers 1–4 under the same rule (each layer against the staged statements of the earlier ones, checked by `checks/CheckLayers.lean`). The human's request behind the rule is quoted there. After the first batch was reported, the human said, 2026-12-15: 「続けてください」.

## Step 1: completing the staged statements

In the first batch one gap was found by the proving runs: `DECOMPOSITION.md` listed 2.1 and 2.2 in layer 2, but the file did not state them. Layers 5–9 are proved in parallel, so the coordinator decided (decision of the agents) to have one run complete their staged statements first. The run checked each statement against its consumers in later layers, and checked it mathematically. Instruction: `log/2026-12-15-layer-proofs-2/brief-interfaces.md`; report: `report-interfaces.md`.

The run found that no existing statement was wrong. It did find that many results the plan uses were not stated, so it staged them: from 15 staged proofs in layers 5–9, the count went to 36. The gap of most consequence was in layer 5. The general translate cover 5.7 only gives centers somewhere in the group, but the rectangle argument in 8.4 needs centers in $K$ ($x_iQ\subseteq KV$). The run added 5.7a, a cover by translates of an open identity neighborhood with centers in $K$, and kept 5.7 for the covering numbers. To layers 1–3 it added three small facts, each with a proof, so that those layers stay proved:

- `subset_interior_of_isOpen` (1.9c);
- `measurable_inter_pair` (2.8g);
- `isOpen_of_open_subsets` (1.7a) and `splitsOuter_of_le` (3.2a), which were already proved, made visible to later layers.

The coordinator copied the result into the repository and reran the build and the four checks. All pass. Layers 1–4 are still *proved*. No layer refers to a later one. The report's consumer map shows, for each result of layers 5–9, which declarations its proof will apply. It is handed to the proving runs.
