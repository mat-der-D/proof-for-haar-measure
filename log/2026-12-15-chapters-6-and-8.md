# 2026-12-15 — Chapters 6 and 8

- **Target** — `manuscript/06-compact-content.md` (layer 6, `Haar/Measure/CompactContent.lean`) and `manuscript/08-uniqueness-on-compacts.md` (layer 8, `Haar/Uniqueness/Rectangles.lean`), with their terms.
- **Who** — as in `log/2026-12-15-chapters-2-and-4.md`, run end to end by a script. Material: `log/2026-12-15-chapter-6/`, `log/2026-12-15-chapter-8/` (with `revised.md`, the revision as it came back).

## What came back

- **Chapter 6** (9 numbered items in 226 lines): compact contents, the two envelopes, countable subadditivity, the splitting of open sets and the regular Borel extension. The mathematics check reported one gap and three imprecisions. The gap was in the proof of 命題 6.5: an open superset $U_i$ of small cost exists for each $i$, and the next step needs the whole sequence, "which requires a choice step … The manuscript needs to derive that step from Chapter 4's statement of Zorn's lemma for the reader's stated prerequisites." The revision did so, in two paragraphs applying 事実 4.3 to partial selections.
- **Chapter 8** (6 numbered items in 199 lines): the finite rectangle bound, positivity on open sets, and the cross-mass equality on compact sets. No error; two imprecisions, one with a counterexample in ℝ showing that a preview sentence left out the smallness of $W$. The revision fixed both.

## A decision against the revision (the coordinator)

The coordinator did not keep the derivation of choice from Zorn's lemma, and replaced the two paragraphs by one sentence choosing $U_i$ for each $i$. Reasons:

- `DECOMPOSITION.md`, layer 0, puts "classical choice in its usual selection form" in the starting background. Choice is not something the text owes the reader.
- The earlier chapters already choose freely, for example an open rectangle for each point of a compact set in the proof of 定理 5.12, over an uncountable index set. Deriving countable choice in chapter 6 alone would be inconsistent and would suggest to the reader that those earlier steps were incomplete.
- The checker was not told what layer 0 assumes; `manuscript/GUIDE.md` §4 did not say it. The finding was right about the text as the checker could see the prerequisites, and the gap was in the guide.

`manuscript/GUIDE.md` §4 now says that choosing an element for each index is used freely and is not derived from Zorn's lemma, which is cited only where a maximal object is needed. Chapter 7 and later are written with that guide. The mathematics of the removed paragraphs was correct; this is a decision about what the reader is assumed to have, not about correctness.

Checks: `python3 checks/check_manuscript.py` passes on chapters 1–6 and 8 (74 numbered items), and every Lean name exists.
