# 2026-12-15 — Decomposing the Haar proof

- **Target** — The proof route, layer boundaries, Lean interfaces, and the dependency check for decomposition.md.
- **Who** — One Codex (GPT-6) run. The interface did not report a reasoning-effort setting. The run covered both the structure and its mathematics.
- **Instruction** — Decompose the two stated theorems down to the second-year candidate, leave proofs as placeholders, estimate each layer for later measurement, and verify the interfaces with the existing Lean project.

## Route decision during drafting

The agent chose covering numbers for existence and a finite comparison of rectangles for uniqueness. The question was whether avoiding integration would require comparably long new machinery. The comparison uses a single finite Borel partition in each variable, and the compact-to-open bounds need only the two regularity formulas already in the statement. The existence construction uses the compact-content argument attributed to Halmos in the local Mathlib sources. A compact content can acquire extra mass on individual compact sets in the extension. The planned nonzero witness therefore uses the mass of the whole open group, which is bounded below by the normalized content of the reference compact.

## Decomposition and verification

The agent put the general topology and measure layers first. The general measure cut includes the outer-measure criterion and precedes the specialized pointwise compactness and Haar layers. A reader who knows integration reaches the same cut. The estimates include the Lean bridges for open-cover compactness, countable nonnegative sums, and the trim field of a bundled measure. The original theorem types are preserved. The regularity predicate moved verbatim to its own module so it can be used by the uniqueness interface.

The ordinary Lake invocation tried to launch Git for dependency metadata. With Git disabled, the build used a temporary Lake package override pointing to the same in-tree package copies and disabled caches. The checked-in Lake configuration and manifest were left alone. Lean first caught two vocabulary-import problems and a deprecated import spelling. The imports were corrected and the build had only the expected placeholder warnings. The proof-policy audit inspected private declaration bodies and accepted the staged interfaces. A temporary proof calling Mathlib's compact-implies-closed lemma was rejected, which exercised the failure path before the placeholder was restored. The independent truth check compared the final theorem types exactly. These were iterations within one run.

The decisions in this entry were made by the agent. The prerequisites remain for the human to fix after measurement.
