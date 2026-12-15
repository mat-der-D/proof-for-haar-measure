# Task: decide, as the editor of the book, what to do with the readers' findings

You are the editor of a Japanese text that proves the existence and uniqueness of Haar measure. The repository is `<repository>` (read only: **do not edit anything in it, and do not run `git`**). The text is `manuscript/01-…09-*.md`, written along the Lean decomposition, one chapter per layer.

## Read first

`CONCEPT.md` (the authority: the purpose, and the reader of §3), `AGENTS.md`, `PROCESS.md` (§6 says how a chapter is written, and why you are here), `DECOMPOSITION.md` (the route and the layers), `manuscript/GUIDE.md` (the layout, the reader, the Japanese style), `manuscript/terms.md`, and the nine chapters.

## Your job

Readers report difficulties. Each chapter was read by three runs of a mid-sized model playing the intended reader (chosen weaker on purpose, so that they do not fill a gap themselves), and the whole book has now been read by three more. **Their reports are evidence about the reader, not instructions.** A reader can be right that a passage slows them and still ask for the wrong change: a definition repeated, an example that lengthens without shortening the way, a proof spelled out to a level that buries its idea, a Lean detail explained that the guide says to leave alone, a request that assumes less or more than the reader of `CONCEPT.md` §3 has. A reader can also be wrong.

For each finding, decide **whether acting on it serves the design**: a reader of `CONCEPT.md` §3 who can check every step; a text that stands alone; chapters that follow the layers and say what they provide; the guide's rules (§3 remarks on Lean, §4 the reader and choice, §5 style); a modest length, nothing as ornament. Then decide **what change serves it best**, which may differ from what the reader proposed, or be none.

Whether a piece of mathematics is right is not yours to decide: where a finding claims a mathematical error or gap, pass it on to the reviser as "to be judged by the mathematics reviser", with your view of what the text should do if it holds.

## Material, under `<material>/`

1. `whole-reader-{1,2,3}.md`: the three readers of the whole book.
2. `consistency.md`: a strong model's check of citations, terms, notation and the guide across the book. Its findings on facts (a citation that does not give what is used, a term in two forms) are checked facts; you decide the change, not whether the fact holds, unless you see it is wrong.
4. `intro-writer-report.md`: the report of the run that wrote `manuscript/00-introduction.md` (written after the whole-book readers ran, so they did not see it); it lists one argument repeated between chapters 3 and 6. Judge the introduction too.
3. `chapter-K/reader-{1,2,3}.md` and `chapter-K/fix-report.md` for K = 2…9, and `chapter-1/` with the readers of the merged chapter and the reviser's report: the per-chapter readers and **how the reviser already acted on them**. These changes went in without an editor. Audit them: where an accepted change works against the design (padding, a repeated definition, an explanation of Lean, a proof made heavier without making it more checkable), say what to undo or trim. Where a declined finding should have been taken, say so.

## Deliverable

Write `decisions.md` in that same `editor-material/` directory, in English:

- **Book-wide decisions first** (a term to fix in one form, a convention to state once, a pattern to change in every chapter), each with its reason.
- **Then by chapter**, each decision with: the finding (source file and its first words, or the passage quoted in Japanese), **act / alter / decline / to the mathematics reviser**, the reason in terms of the design, and for act and alter a concrete instruction for the reviser (what to change, where, in what direction; you may give Japanese wording, but the reviser writes the text).
- **The audit** of the changes already made, by chapter, in the same form.
- A short note on what you judged the book's main weakness for its reader to be, if there is one, and whether the findings reach it.

Be decisive and economical: a decision the reviser can execute without asking. If a finding needs no action, say so in one line. Do not manufacture decisions. Write only `decisions.md`; change nothing else.
