# Task: decompose the proof of the Haar theorem into layers

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository. **Do not read or write anything outside this working directory.** Mathlib's source is inside it, under `.lake/packages/mathlib`, and you may read it. Do not run `git`. Do not fetch anything from the network.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `STATUS.md`, and every file under `log/` (the human's words are quoted there; `log/2026-12-15-statement.md` and its directory explain the statement as it stands). The theorem is stated in `Haar/Basic.lean` with `sorry` proofs; `checks/` holds two checks on it.

## Where the work stands, and what this step is for

The theorem is stated. The next step (`STATUS.md`) is to build its proof in Lean **down to the lowest candidate reader** of `CONCEPT.md` §3 — a second-year undergraduate who knows ε-δ arguments and the topology of ℝ and of metric spaces, but neither general topology nor Lebesgue integration — and to measure the length of each layer, so that the human can fix the prerequisites. Once they are fixed, the layers below them stay in Lean but are not written in the text (`CONCEPT.md` §4). In the interview (`log/2026-12-15-concept-interview.md`) a third-year undergraduate was also named as a candidate; other cut points are possible.

**This run decides how the proof is decomposed.** Nothing is proved yet. Later runs will prove the results one by one, following your decomposition, and the Japanese text will follow the same decomposition: each numbered result in the text is exactly one Lean declaration (`CONCEPT.md` §5). So the decomposition is the skeleton of both the Lean proof and the document.

## What the decomposition must serve

Weigh these yourself; where they pull apart, say how you resolved it.

1. **The proof is organized for clarity, so that the text can follow it** (`CONCEPT.md` §4). The reader of the finished document should see why the theorem is true, not only that each step checks. Mathlib's proof may be consulted but is not imported, and its organization is not a model to follow: it is organized for a library.
2. **The route.** Choose the route of the existence proof and of the uniqueness proof. There are several in the literature (for example: Weil's construction through covering numbers and a compactness argument, Cartan's construction that gives existence and uniqueness together, construction through a positive linear functional and a Riesz-type representation, uniqueness through Fubini's theorem, uniqueness through covering numbers or contents without integration). Which route is best here depends on the next point. Name the sources you rely on.
3. **The reader, and the length.** Everything above the lowest candidate reader is to be built here, in layers: the general topology the proof needs, the measure theory it needs (σ-algebras, outer measures, extension of a content or premeasure to a Borel measure, …), integration if the route needs it, and the Haar-specific layers. A route that needs less of that preparation shortens the document for every reader; a route that is short at the top but needs Lebesgue integration below costs the lowest reader a great deal. **Build only what this proof uses**, not a general course: each preparatory result must be used above it.
4. **Cut points.** The prerequisites will be fixed by cutting the stack at some height. Arrange the layers so that plausible cuts fall on layer boundaries: at least "knows general topology", "knows general topology and measure theory without integration" if that is meaningful for your route, and "knows measure and integration". Say where each cut falls.
5. **What may be taken from Mathlib.** The statement uses Mathlib's types (`TopologicalSpace`, `IsCompact`, `MeasurableSpace`, `BorelSpace`, `Measure`, `ℝ≥0∞`, …). What the lowest candidate reader already knows may be taken from Mathlib; what lies above must be proved here, even when Mathlib has it, because otherwise its length cannot be measured. Propose a concrete policy: which Mathlib definitions and which Mathlib results the proofs here may use, and which they must not; and a way to check, by running Lean, that a layer keeps to it. Building the measure as Mathlib's `Measure` type needs some construction; say how this is done without using Mathlib's results that lie above the reader, or what exception you propose and why.

## Deliverables

1. **`decomposition.md`**, in English, giving:
   - the route, and why it was chosen over the alternatives, with the trade-off in length for the lowest reader;
   - the layers, from the bottom (what the lowest reader knows) to the theorem. For each layer: its purpose in one or two sentences; its numbered results in order, each with its statement in mathematical words, the Lean declaration name, and the results it uses; and an estimate of its length in Lean (lines) and in the text (pages), with how you estimated;
   - which results are definitions, which are the text's main steps, and which are small lemmas that the text treats as evident (Lean may hold more than the text, `CONCEPT.md` §5);
   - where each cut point falls, and what the document would contain for a reader at each;
   - the Mathlib policy and its check (point 5);
   - the layout of the Lean files (directories and files under `Haar/`, which declarations go where, and how `Haar/Basic.lean` and its statement fit in: the statement must stay as it is, unless you find a reason to change it, which you then give);
   - the risks: the results you expect to be hardest to prove in Lean, and anything in the route that you are unsure of;
   - anything in `CONCEPT.md` that the decomposition puts under strain, or a point the human must decide.
2. **Lean interfaces.** In the files of your layout, state **the result at the top of each layer** — the ones that later layers use — with `sorry` proofs, together with the definitions they need. Follow the file conventions of `PROCESS.md` §2 (module system). `lake build` must succeed with no warnings other than `sorry`, and `lake env lean checks/CheckImports.lean` must still pass. If the policy of point 5 has a check that can already run on these interfaces, add it under `checks/` and run it. Do not state every result of every layer: the decomposition document carries those.

## How to answer

- You are not expected to reach any particular conclusion. If the decomposition cannot be made without a choice that belongs to the human (cost and priority, or a gap in the concept), report that and stop at what can be decided.
- If something you were asked to do is unnecessary or wrong, say so; do not manufacture findings or work.
- For each decision you make, name in one line what was most likely to go wrong there and what you checked about it.
- Write everything in English.
