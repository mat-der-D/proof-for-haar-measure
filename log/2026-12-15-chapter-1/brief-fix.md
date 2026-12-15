# Task: revise chapter 1 of the Japanese text on the findings of its critics

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof has been built in Lean inside the repository and decomposed into nine layers; the text is written along that decomposition, one chapter per layer.

`manuscript/01-compactness.md` is chapter 1, with its terms in `manuscript/terms.md`. It was made from two independent drafts; `review/merge-report.md` is the report of the run that made it, with its decisions. It was then criticized by separate runs, each of which saw the chapter but not each other's work:

- `review/reader-1.md`, `review/reader-2.md`, `review/reader-3.md`: three runs of a mid-sized model playing the intended reader, with only the text and the reader's background (`CONCEPT.md` §3). A weaker model is used on purpose, because a strong model fills a gap in a proof by itself and passes the text.
- `review/math.md`: a strong model checking the mathematics and the correspondence of each numbered item with its Lean declaration.

`manuscript/GUIDE.md` has been changed since the chapter was made: §3 now says how a remark on Lean is written (all three readers found the remarks opaque). Bring the chapter into line with it.

**Your task is to revise the chapter and the terms.** This chapter sets the style and the terms for the eight chapters after it.

## Read first

`CONCEPT.md` in full (the authority), `AGENTS.md`, `PROCESS.md`, `manuscript/GUIDE.md` (follow it), the plan of layer 1 in `DECOMPOSITION.md` and the "Uses" columns of the later layers, `Haar/Topology/Compact.lean`, then everything under `review/`.

**Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network.** There is no Lean build here.

## How to decide

- **Each finding is evidence, not an order.** Decide for each whether it holds. A reader run can be wrong, or can ask for something the reader of `CONCEPT.md` §3 already has; the three reader runs can disagree. Where they agree, take that seriously; where one alone reports a gap, judge it on its merits.
- Fix what holds with the smallest change that serves the reader. Do not rewrite passages nobody found a problem in, and do not add material as ornament.
- Keep the numbered items and their Lean names unless a finding shows one is wrong; if you change one, say why.

## Deliverables

1. The revised `manuscript/01-compactness.md` and `manuscript/terms.md`.
2. `report.md` in the working directory, in English:
   - every finding of every report, with: holds or not, and why; what you changed. Quote the finding's first words so it can be found;
   - any change to the numbered items;
   - the outcome of `python3 checks/check_manuscript.py` and the length in lines;
   - for each change, what was most likely to go wrong and what you checked. If there is no problem, say so; do not manufacture findings.

Edit no other file. Do not write in `log/`.
