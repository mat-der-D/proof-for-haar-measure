# 2026-12-15　The statement of the theorem in Lean

- **Target:** `Haar/Basic.lean` — the definition `Haar.IsRegularHaarMeasure` and the theorems `Haar.exists_regularHaarMeasure` and `Haar.regularHaarMeasure_unique`, with `sorry` proofs. This fixes the class of measures that `CONCEPT.md` §2 left open. Also `checks/`.
- **Who:** GPT (`gpt-6.2-sol`, effort `high`, through `codex`), two independent runs (A and B) on the same instruction; Claude (Claude Code, Opus 5.5) wrote the instruction, compared the runs and chose.
- **Material:** `2026-12-15-statement/` holds the instruction (`brief.md`), both reports in full (`report-a.md`, `report-b.md`), and run A's statement and truth check (`Basic-a.lean`, `CheckTruth-a.lean`). Run B's files are the ones now in `Haar/` and `checks/`.

## The instruction

Each run got a copy of the repository without its git history, with Mathlib's source and build, and was told not to read outside it. The instruction gave the purpose (fix the class by stating the theorem; true in full generality, with no countability hypothesis; the text will state it to the reader of `CONCEPT.md` §3; Mathlib's proof is not imported), left open whether to use Mathlib's notions or definitions written here, and asked for: the Lean statement, a check by running Lean that no module under `Mathlib.MeasureTheory.Measure.Haar` is imported, a proof of the statement from Mathlib's own Haar theorems in a separate directory to show it is true and not vacuous, and a report with the alternatives and why each was rejected. It allowed the run to report that the choice belongs to the human instead of choosing.

Two runs, because the choice of class matters and one run is one sample (`PROCESS.md` §3).

## What came back

**The two runs agree on the mathematics.** The class is: nonzero, left-invariant Borel measures that are finite on compact sets, outer regular on Borel sets, and inner regular by compact sets on open sets. Uniqueness is up to a finite, strictly positive real factor. Both runs found that no decision by the human was needed. Run B:

> The choice of regularity needs no further human decision.

Both justify the outer regularity condition by the same counterexample, on the group ℝ with the discrete topology times ℝ: two invariant measures that agree on every open set, are finite on compact sets, and give 0 and ∞ to the closed set ℝ × {0}. Both reject the other standard convention (inner regular on all Borel sets) as valid but costlier to construct on groups that are not σ-compact, and both reject Baire measures because the theorem would then say nothing about some closed sets.

Both import checks and both truth checks passed. The truth checks prove the repository's statements from Mathlib's `Measure.haar`, `isMulLeftInvariant_eq_smul_of_regular` and `haarScalarFactor_pos_of_isHaarMeasure`, using only the standard axioms.

**They differ in the Lean form of the definition.** Run A wrote `μ ≠ 0 ∧ μ.IsMulLeftInvariant ∧ μ.Regular`, using Mathlib's classes and importing `Mathlib.MeasureTheory.Measure.Regular`. Run B wrote a structure with five fields, the five conditions spelled out as formulas (invariance on Borel sets, finiteness on compact sets, the infimum over open supersets, the supremum over compact subsets), importing only Mathlib's Borel σ-algebra and topological groups. B's truth check also proves that its structure is equivalent to Mathlib's `IsHaarMeasure μ ∧ μ.Regular`.

## Decision (Claude, on its own)

**Run B's form was taken.** The difference is one of structure, not of mathematics: B proves in Lean that the two definitions are the same. Two reasons:

- Each condition in B's definition is one formula that the Japanese text will state when it defines the class, so a reader who traces the text's definition to Lean (`CONCEPT.md` §5) finds the same formulas, not a name of a Mathlib class.
- B imports less. `Measure.Regular` carries a body of general regularity results; what lies above the lowest candidate reader is to be built here (`CONCEPT.md` §4), and B leaves that to be built rather than at hand.

Claude reran B's build, import check and truth check before taking them.

**The checks are kept, in `checks/`,** outside the library. `checks/CheckImports.lean` fails if any module of Mathlib's Haar proof enters the library's imports; it should be run after the library's imports change. `checks/CheckTruth.lean` imports Mathlib's Haar proof, which the library must not, only to show that the statement is true; it states this in its header.

## Notes for later work

- Invariance is stated with inverse images, `μ ((g * ·) ⁻¹' A) = μ A`, which is μ(g⁻¹A) = μ(A). The text will likely write μ(gA) = μ(A); the two are equivalent, but whether the text's statement and the Lean declaration match is a check for GPT when the text is written (`PROCESS.md` §1).
- Both reports list what a reader must be told just to read the statement: σ-algebras and the Borel σ-algebra, extended nonnegative reals with infinite sums, suprema and infima, measures, compactness and local compactness. These lie above the lowest candidate reader and feed the measurement of the next step.
