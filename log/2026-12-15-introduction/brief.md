# Task: write the introduction of the Japanese text

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof has been built in Lean inside the repository and decomposed into nine layers; the nine chapters of the text, one per layer, are finished and are in `manuscript/`. **You write the introduction, `manuscript/00-introduction.md` (序).**

## Read first

`CONCEPT.md` in full (the authority), `AGENTS.md`, `PROCESS.md`, `manuscript/GUIDE.md` (follow it), `manuscript/terms.md`, `DECOMPOSITION.md` ("Route and sources" in particular), and all nine chapters. `README.md` says in Japanese what the repository is.

**Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network.**

## What the introduction does

The reader of `CONCEPT.md` §3 opens the document here. The introduction should let them know, before chapter 1:

- **what is proved**: the existence and uniqueness of a regular left Haar measure on a locally compact Hausdorff group, said first in words and with the familiar example of length on ℝ (and, if it helps, counting measure on a finite group), then precisely, pointing to 定理 9.x and 定義 5.15 for the exact statements. The introduction has no numbered items (`manuscript/GUIDE.md` §3); it states the theorem informally and refers forward;
- **why the document exists**: most textbooks state the existence theorem and skip its proof as technical; this document gives the whole proof at the level of a second-year undergraduate (`CONCEPT.md` §1, §3);
- **the route**: how existence (covering numbers, a cluster value, the content, its extension) and uniqueness (rectangle comparison) go, chapter by chapter, and which chapters each part uses. A short map of the chapters and their dependencies helps the reader who wants to read selectively;
- **what the reader needs**, and that Zorn's lemma (事実 4.3) is the one fact used without proof;
- **how the text relates to Lean**: each numbered item names a Lean declaration that can be looked up in the repository; the remarks that begin 「Lean では」 are for the reader who traces a result, and may be skipped (`manuscript/GUIDE.md` §3). The repository is public, but do not give a URL: say 「このリポジトリ」 or 「本書の Lean コード」, as fits;
- the notation and conventions used throughout, if any are not introduced where first used.

Keep it short: the chapters carry the mathematics. Every forward reference must point to an item that exists with that number and kind. Do not overstate: claim nothing about the proof that the chapters do not do.

## Deliverables

1. `manuscript/00-introduction.md`, in Japanese.
2. `report.md` in the working directory, in English: each forward reference with the item it points to; anything in the chapters that you found inconsistent with each other while reading them (terms, notation, numbering, a result stated twice), with the place — do not fix the chapters; the outcome of `python3 checks/check_manuscript.py`; for each part, what was most likely to go wrong and what you checked. If there is no problem, say so; do not manufacture findings.

Edit no other file. Do not write in `log/`.
