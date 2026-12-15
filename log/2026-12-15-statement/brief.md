# Task: state the existence and uniqueness of Haar measure in Lean

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository. **Do not read or write anything outside this working directory.** Mathlib's source is inside it, under `.lake/packages/mathlib`, and you may read it. Do not run `git`. Do not fetch anything from the network.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, and `log/2026-12-15-concept-interview.md` (how the concept was decided; the human's words are quoted there). `log/2026-12-15-lean-setup.md` describes the Lean project as it stands.

## Purpose

`CONCEPT.md` §2 states the theorem informally — on every locally compact Hausdorff group there is a nonzero left-invariant Radon measure, and any two such measures differ by a positive constant factor — and leaves open "the precise class of measures, in particular the regularity conditions under which uniqueness holds without further hypotheses on the group". **Your job is to fix that class by stating the theorem in Lean.** The proofs come later, by other runs; here every proof is `sorry`.

What the statement must serve:

1. **It must be true, and it must be the theorem the document claims**: for every locally compact Hausdorff topological group, with no countability or σ-compactness hypothesis, existence of a nonzero left-invariant measure in the class, and uniqueness up to a positive constant within that class. If no class makes both halves true in that generality, or the right choice depends on something only the human can decide, say so instead of choosing.
2. **The text follows it.** By `CONCEPT.md` §5 each numbered result in the Japanese text corresponds to exactly one Lean declaration. The declarations you write will be the main theorem(s) of the text, stated in Japanese to a reader who may be as low as the candidate in `CONCEPT.md` §3 (a second-year undergraduate, no general topology, no Lebesgue integration). The class you choose is what that text must define and explain to such a reader. Prefer the class that is simplest to define and to work with, among those that make the theorem true as stated; weigh this yourself.
3. **Mathlib's proof is not imported** (`CONCEPT.md` §4). Mathlib's definitions may be used where appropriate, but nothing that carries Mathlib's construction or uniqueness proof of Haar measure may be imported, directly or transitively — in particular no module under `Mathlib.MeasureTheory.Measure.Haar`. Decide for yourself which other Mathlib modules belong to that proof. Whether the statement uses Mathlib's notions (`Measure`, `BorelSpace`, its regularity classes, `IsHaarMeasure`, …) or definitions written here is your decision; give the reason, including what it implies for the layers that will be built here below the theorem (`CONCEPT.md` §4: what lies above the lowest candidate reader is built in this repository).

## Deliverables

1. **Lean.** Replace the placeholder `Haar/Basic.lean` with the statement: any definitions the statement needs, and the theorem declaration(s), with `sorry` proofs. Split into several files under `Haar/` if that is clearer, and keep `Haar.lean` importing all of them. Follow the file conventions in `PROCESS.md` §2 (module system). Docstrings in English. `lake build` must succeed; warnings for `sorry` are expected, any other warning must be explained.
2. **The import check.** Show, by running Lean (for example a small script that prints the module names in the environment after importing `Haar`), that no module under `Mathlib.MeasureTheory.Measure.Haar` is imported transitively, and list any other Mathlib modules you judged relevant to this question and what you found.
3. **A check that the statement is true**, done in a directory `scratch/` that the library does not import: derive your statement(s) from Mathlib's own Haar theorems (there you may import `Mathlib.MeasureTheory.Measure.Haar.*`), to confirm that what you wrote is not false or vacuous. If you cannot complete it, say exactly where it stops and why. Leave the files there.
4. **A report**, `report.md` in the working directory, in English, giving:
   - the statement(s), and the class of measures, in mathematical words;
   - why this class: the alternatives you considered (for example outer regular and inner regular on open sets, inner regular on all Borel sets, Baire measures, others) and why each was taken or rejected, with the mathematical reason — for uniqueness above all, what fails without the condition, with a reference or counterexample;
   - what the reader of the text will have to be told to understand the statement, as a list of notions;
   - the choice between Mathlib's notions and definitions written here, and its consequences;
   - the import check and the truth check, with their outcome;
   - anything in `CONCEPT.md` that this choice puts under strain, or a point you think the human must decide.

## How to answer

- You are not expected to reach any particular conclusion. If the concept's statement cannot be made precise without a choice that belongs to the human, report that rather than choosing.
- If something you were asked to do is unnecessary or wrong, say so; do not manufacture findings or work.
- For each decision you make and each check you pass, name in one line what was most likely to go wrong there and what you checked about it.
- Write everything in English.
