# 2026-12-15　Decomposition of the proof

- **Target:** `DECOMPOSITION.md` (the route, nine layers with their numbered results and Lean names, the cut points, the Mathlib policy, the file layout); the Lean interfaces under `Haar/` (the top result of each layer, `sorry` proofs); `checks/CheckPolicy.lean`.
- **Who:** GPT (`gpt-6.2-sol`, effort `high`, through `codex`): two independent drafts (A and B) on the same instruction, then one run that produced the result from both. Claude (Claude Code, Opus 5.5) wrote the instructions, compared the drafts and took the structural decisions.
- **Material:** `2026-12-15-decomposition/` holds both instructions (`brief.md`, `brief-merge.md`), both drafts in full (`decomposition-a.md`, `decomposition-b.md`), the notes each run wrote about its own work (`run-notes-*.md`; the runs wrote them as log entries on their own, and they are kept as what each run reported, not as entries of this log), and the final message of the merging run.

The human, after the statement was committed and Claude proposed the decomposition as the next step: 「はい、始めましょう。」

## The instruction

Each draft run got a copy of the repository and the purpose: the decomposition is the skeleton of both the Lean proof and the text; choose the route; build everything above the lowest candidate reader, and only what the proof uses; put plausible cuts for the prerequisites on layer boundaries; propose a policy on what may be taken from Mathlib, checkable by running Lean. It asked for a decomposition document and the Lean statements of the top result of each layer. Two runs, because the decomposition fixes the shape of everything after it.

## What came back

**The two drafts chose the same route independently.** Existence: Weil's construction, as in Halmos §§53–54 — cover numbers of compact sets by translates of small identity neighbourhoods, normalized, a simultaneous cluster value giving a left-invariant content, then the two envelopes (sup over compact subsets of open sets, inf over open supersets) and the Carathéodory splitting criterion giving a Borel measure. Uniqueness: a finite double count over rectangles, with no integration: both drafts rejected Fubini, which would put Lebesgue integration under the lowest reader and needs care on groups that are not σ-compact. Draft A:

> It takes no construction of integrals, product measures, or change-of-variables theory.

Their estimates for the lowest reader: A 31–52 pages, B 41–64 pages.

**They differed in structure.** A had eight layers, with group topology inside general topology and the Carathéodory criterion inside basic measure theory. B had nine, with both separated, which gives more places to cut. A's uniqueness step covered a compact set of pairs by finitely many open rectangles, which needs the tube lemma and compactness of products. B's took disjoint pieces $E_i$ of $K$ from a cover by translates $x_iW$ and paired them with $F_i=x_iQ$, which needs neither. B proposed to prove Zorn's lemma from the axiom of choice by a chain construction, about half of a layer; A used Zorn's lemma as a stated principle. B built Mathlib's `Measure` by computing its `trim` field locally; A packed it with `Measure.ofMeasurable` and confined that and `Measure.ext` to one file as representation adapters.

## Decisions (Claude, on its own)

1. **B's structure and B's uniqueness argument**, for the cut points and because the argument needs less topology.
2. **Zorn's lemma is used as a principle, not proved.** It is equivalent to the axiom of choice, so the text can state it as a principle of set theory that the reader accepts as they accept choice; its proof is foundations, not a step towards the theorem. Its application to families with the finite-intersection property stays in Lean and in the text.
3. **The measure is packed with A's adapters.** The text describes a measure by its values on Borel sets. Values on other sets and Mathlib's `trim` belong to Lean's representation; computing them would add to a layer's measured length work that the text never contains.

These went to a third run with both drafts, as decisions with their reasons, and with the instruction to override any of them that it found mathematically wrong. It kept all three. It checked that nothing above the extension uses the measure on non-Borel sets, which decision 3 depends on:

> Higher layers only use the bundled extension on Borel sets.

It also took Mathlib's definition of local compactness (a basis of compact neighbourhoods), so that no equivalence between definitions is needed, and dropped the tube lemma and product compactness from layer 1, since nothing uses them now.

## The result

Nine layers: 1 compactness and local compactness; 2 measurable sets and measure arithmetic; 3 the outer-measure (Carathéodory) criterion; 4 simultaneous cluster values of bounded real families (Zorn's lemma applied to finite-intersection families); 5 compact sets in a topological group; 6 extension of a compact content to a regular Borel measure; 7 cover numbers give an invariant content; 8 the finite rectangle comparison, proportionality on compact sets; 9 the two theorems. Estimated 1,665–2,825 lines of Lean and 37–58 pages for the lowest reader; a cut after each layer, down to 12–18 pages for a reader who knows layers 1–6. The estimates are planning figures, to be replaced by measurement.

The policy on Mathlib is checked by `checks/CheckPolicy.lean`, which reads every declaration of the library, including private ones and what tactics insert, and rejects any Mathlib name not on its allowlist. Each run tested that it fails, by temporarily using Mathlib's `IsCompact.isClosed` in a proof. The allowlist grows as the proofs are written, each addition with its reason in the log of that batch.

Claude reran the build and the three checks in the repository: 25 `sorry` warnings and no other, no module of Mathlib's Haar proof imported, 70 declarations audited, the statement unchanged and still proved from Mathlib's theorems in `checks/CheckTruth.lean`. The definition of the class moved verbatim from `Haar/Basic.lean` to `Haar/Measure/Regularity.lean`, so that the uniqueness layer can use it without an import cycle.

## What went wrong

- The runs could not run Git, so Lake's normal check of the dependencies failed for them; each worked around it with a temporary package override pointing at the same copies. In the repository the normal commands work.
- Nobody asked the runs to write log entries; they did, because `PROCESS.md` §4 describes the log. Their notes are kept in the material, and the instructions for later runs should say that the log is Claude's.
