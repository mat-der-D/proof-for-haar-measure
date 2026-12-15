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

## Step 2: proving layers 5–9

Five runs were launched together, one per layer. They were given the rules of the first batch, the consumer map, and `checks/CheckLayers.lean` as a check to pass. The instructions are `brief-L5.md` … `brief-L9.md`; the reports are `report-L5.md` … `report-L9.md`.

| Layer | Outcome reported by the run | Nonblank lines (estimate) |
| --- | --- | --- |
| 5 | Proved; uses only proved layer 1 | 209 (175–300) |
| 6 | Proved; uses only proved layers 1–3; fifteen supporting declarations added to follow the plan step by step | 325 (250–400) |
| 7 | Proved over the staged statements of layer 5 | 381 (270–460) |
| 8 | Proved over the staged statements of layer 5; uses layers 1, 2, 5 | 398 (210–360) |
| 9 | Proved over the staged statements of layers 5–8; no `sorry` of its own | 130 (90–155) |

**No run needed anything from a later layer, and none had to put a missing earlier-layer fact into a marked block.** In the first batch one gap of that kind was found; here none, which is what step 1 was for. Layer 8 came out 38 lines above its estimate; the run attributes it to making the finite partitions, the section bound, the cancellation and the outer infima separate declarations.

## Step 3: merge, and the theorem proved

One run merged the five layers and the policy allowlist, reviewed the allowed names and brought `DECOMPOSITION.md` up to date (`brief-merge.md`, `report-merge.md`). The five files fitted together as delivered: written in parallel against the same staged statements, they needed no repair. The review questioned about seventy of the 192 new names. These were the topological-group continuity fields and homeomorphism constructors, group identities, finite enumeration and cardinality, natural minima, finite-sum rules and finite-value arithmetic in $[0,\infty]$. It kept them all as vocabulary, defining fields or layer-0 facts, and removed none. The run also made `checks/CheckTruth.lean` assert and print the axioms of the two production theorems, so that the check fails on any unexpected axiom.

The coordinator copied the result into the repository and reran everything:

- `lake build`: no warnings at all;
- `checks/CheckPolicy.lean`: 270 declarations, 0 staged proofs;
- `checks/CheckImports.lean`: passes;
- `checks/CheckTruth.lean`: passes, and prints

```text
'Haar.exists_regularHaarMeasure' depends on axioms: [propext, Classical.choice, Quot.sound]
'Haar.regularHaarMeasure_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
```

- `checks/CheckLayers.lean`: every layer is *proved* and no layer refers to a later one.

| Layer | Nonblank lines | Estimate | Declarations | Lower layers referenced |
| ---: | ---: | ---: | ---: | --- |
| 1 | 383 | 200–340 | 26 | — |
| 2 | 407 | 215–355 | 31 | 1 |
| 3 | 213 | 130–225 | 20 | 2 |
| 4 | 170 | 125–230 | 8 | — |
| 5 | 209 | 175–300 | 20 | 1 |
| 6 | 325 | 250–400 | 27 | 1, 2, 3 |
| 7 | 381 | 270–460 | 26 | 1, 4, 5, 6 |
| 8 | 398 | 210–360 | 16 | 1, 2, 5 |
| 9 | 130 | 90–155 | 5 | 1, 2, 5, 6, 7, 8 |
| Total | 2,616 | 1,665–2,825 | 179 | |

(Layers 1–3 grew by a few lines since the first batch, from the facts added in step 1.)

**What this shows.** The existence and uniqueness of Haar measure, for the class fixed in `Haar/Measure/Regularity.lean`, are proved in this repository. Mathlib's proof is not imported, and the proof uses only the Mathlib names the policy admits. Each layer is written using only the layers before it, so the text can follow the order of the layers. The total is inside the estimate. Three layers came out above their ranges (1, 2 and 8), and mostly from Lean representation work that the text does not carry. The page estimates are therefore left as they are until the text exists.

The prerequisites can now be fixed (`CONCEPT.md` §3); that goes to the human.
