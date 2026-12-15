# Task: revise the Japanese text along the editor's decisions

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof is built in Lean inside the repository and decomposed into nine layers; the text is `manuscript/00-introduction.md` and nine chapters `manuscript/01-…09-*.md`, one per layer.

The whole text has been read by three runs playing the intended reader and checked for consistency by a strong model (`review/whole-reader-{1,2,3}.md`, `review/consistency.md`). An editor, who holds the design of the book, has judged every finding against that design, and has also audited the changes made earlier on the per-chapter readers' findings. **`review/decisions.md` is the editor's decision on each.** The material the editor judged is under `review/` as well.

## Read first

`CONCEPT.md` in full (the authority), `AGENTS.md`, `PROCESS.md` (§6), `manuscript/GUIDE.md` (follow it), `manuscript/terms.md`, `DECOMPOSITION.md`, the whole text, then `review/decisions.md`. The Lean code is under `Haar/`.

**Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network.** There is no Lean build here.

## How to work

- **Carry out the editor's decisions.** "act" and "alter" are changes to make, in the direction the editor gives; you write the Japanese, in the style of the book. "decline" means leave it.
- **Mathematics is yours.** Where the editor passes a finding "to the mathematics reviser", decide whether it holds, and fix it if it does. **Where carrying out an editorial decision would make the mathematics wrong or a step unverifiable, do not carry it out; say why.** Otherwise do not reopen the editor's decisions.
- Keep every numbered item and its Lean name unless a decision says otherwise; renumbering breaks the citations of later chapters, so if an item must go or move, update every citation and say so.
- Change nothing that no decision touches.

## Deliverables

1. The revised files under `manuscript/` (the introduction, the chapters and `terms.md`).
2. `report.md` in the working directory, in English: for each decision, done / not done and why, with the file and what changed; for each finding passed to you as mathematics, holds or not and why; any change to numbered items and the citations updated; the outcome of `python3 checks/check_manuscript.py`; for each change, what was most likely to go wrong and what you checked. If there is no problem, say so; do not manufacture findings.

Edit no other file. Do not write in `log/`.

## Two points settled by the coordinator

- **The repository URL (decision I-2).** No URL is given: putting it into the text is a decision for the human, not yet made. Leave the introduction's wording about where the Lean code is as it stands, and note the point in the report.
- **`manuscript/GUIDE.md` §3** now says that a definition the text never uses is not numbered. This supports decision B3.
