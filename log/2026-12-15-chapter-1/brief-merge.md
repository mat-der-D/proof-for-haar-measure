# Task: make chapter 1 of the Japanese text from two independent drafts

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof has been built in Lean inside the repository and decomposed into nine layers; the text is written along that decomposition, one chapter per layer.

Chapter 1, "Compactness and local compactness", was drafted twice, independently, from the same instruction (`drafts/brief.md`). The two drafts are `drafts/x/01-compactness.md` and `drafts/y/01-compactness.md`, each with the terms its writer added (`terms.md`) and its writer's report (`report.md`). Each draft was then criticized by separate runs, each of which saw only that draft:

- `reader-1.md`, `reader-2.md`: two runs of a mid-sized model playing the intended reader, with only the text and the reader's background. A weaker model was chosen on purpose: a strong model tends to fill a gap in a proof by itself and pass the text, which is exactly what this check must not do.
- `reader-strong.md`: the same reader task run on a strong model, before that choice was made. Use its findings, but do not take its silence on a passage as evidence that the reader can follow it.
- `math.md`: a strong model checking the mathematics and the correspondence of each numbered item with its Lean declaration.

**Your task is to produce the chapter**: `manuscript/01-compactness.md` and the terms in `manuscript/terms.md`. This chapter sets the style and the terms for the eight chapters after it.

## Read first

`CONCEPT.md` in full (the authority), `AGENTS.md`, `PROCESS.md`, `manuscript/GUIDE.md` (follow it), the plan of layer 1 in `DECOMPOSITION.md` and the "Uses" columns of the later layers, and `Haar/Topology/Compact.lean`. Then the material under `drafts/`.

**Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network.** There is no Lean build here.

## How to decide

- Choose one draft as the base, or build from both, on the merits for the reader of `CONCEPT.md` §3. Take from the other draft whatever is better: an argument, an example, a term, a sentence. You are not expected to reach any particular conclusion, and the two drafts carry no ranking.
- **Each finding is evidence, not an order.** For every finding, decide whether it holds and whether it also applies to the text you produce, and fix it if so. A reader can be wrong, and a finding about one draft may not apply to the other's way of saying it.
- The two writers disagree on some choices (terms such as 直積位相 / 積位相, the kind and number of some items, the order of the sections). Decide each one with its reason. Later chapters will follow what you decide.
- The format rules of `manuscript/GUIDE.md` §3 hold: each numbered item names one Lean declaration that states what the item states. Both writers noted that the guide's example number「定理 1.8」 is only an illustration; the numbers are this chapter's own.

## Deliverables

1. `manuscript/01-compactness.md` and `manuscript/terms.md`.
2. `report.md` in the working directory, in English:
   - the base you chose, or how you combined the drafts, and why;
   - each disagreement between the drafts that you settled, with the decision and the reason;
   - each finding (all the reports of both drafts), with: holds or not, applies to your text or not, what you did; quote the finding's first words so it can be found;
   - the numbered items in order with their Lean names, and for each one line on why the declaration states what the item states;
   - anything in `manuscript/GUIDE.md` or `DECOMPOSITION.md` you think should change, with the reason (do not edit those files);
   - the outcome of `python3 checks/check_manuscript.py` and the length in lines;
   - for each part, what was most likely to go wrong and what you checked. If there is no problem, say so; do not manufacture findings.

Edit no other file. Do not write in `log/`.
