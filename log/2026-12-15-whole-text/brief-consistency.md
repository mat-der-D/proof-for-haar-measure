# Task: check the nine chapters of the Japanese text for consistency as one book

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof is built in Lean inside the repository and decomposed into nine layers; the nine chapters of the text, one per layer, are in `manuscript/`. Each chapter was written by a separate run with the earlier chapters in front of it, then checked on its own for its mathematics and read by readers. **Your job is what a check of one chapter at a time cannot see.**

Read `CONCEPT.md` in full (the authority), `AGENTS.md`, `manuscript/GUIDE.md`, `manuscript/terms.md`, `DECOMPOSITION.md`, then all nine chapters. The Lean code is under `Haar/`.

Check:

1. **Every citation.** For each reference of the form 「定理 6.9」「補題 2.18 の単調性」, does the cited item, as stated, give exactly what the citing step uses (hypotheses met at that point, conclusion sufficient)? List each citation you checked with the verdict; give the failures in full.
2. **Terms and notation across chapters.** Is each term of `manuscript/terms.md` used with one meaning and one form throughout? Does any notation change between chapters (for example the name of a content, the envelopes $b$ and $m^*$, interiors, translates, the order of factors in a product of sets, the conventions in $[0,\infty]$)? Is anything defined twice, or used before its definition in the book's order?
3. **The book's line.** Does each chapter's opening say truly what it provides and where it is used? Are the forward references ("第8章で使う") right?
4. **The guide.** Does every chapter follow `manuscript/GUIDE.md`, in particular §3 on remarks about Lean and §4 on what the reader is assumed to have (note §4 on choosing an element for each index, which was added while the chapters were being written)?
5. **Mathematical errors** that the per-chapter checks missed, if you find any.

For each finding: chapter, line, the passage quoted verbatim, what is wrong, how serious (wrong / gap / inconsistent / minor), and the fix. For each part you pass, say in one line what was most likely to go wrong and what you checked. If there is no problem, say so; do not manufacture findings. You are not expected to reach any particular conclusion.

Do not edit any file except `report.md`. Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network. Write `report.md` in English, quoting the Japanese verbatim.
