# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean`; the proof is decomposed into nine layers in `DECOMPOSITION.md`, and **the Lean proof is complete** (2,616 nonblank lines; `log/2026-12-15-layer-proofs-2.md`). The prerequisites are fixed: every layer goes into the text (`CONCEPT.md` §3).

**The writing has started.** The layout is `manuscript/GUIDE.md`; each chapter is drafted by GPT, read by three Sonnet readers, checked by GPT for its mathematics and its Lean names, and revised (`PROCESS.md` §6). Chapters 1–5 are written (`log/2026-12-15-chapter-1.md`, `-chapters-2-and-4.md`, `-chapters-3-and-5.md`). Chapters 6 and 8 are being written.

## Next

1. Chapters 6 and 8, then 7, then 9, by the same process; then the introduction `manuscript/00-introduction.md`, which also tells the reader that the remarks on Lean may be skipped (`manuscript/GUIDE.md` §3).
2. A pass over the whole text once it exists: consistency of terms and cross-references, and a reader of the whole.
3. Replace the page estimates in `DECOMPOSITION.md` and `docs/page-estimates.html` with measured pages; this needs the LaTeX conversion.

## Open

- The LaTeX conversion of the manuscript (`CONCEPT.md` §5): not designed yet.
