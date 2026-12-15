# Status

Overwritten each time; the history is in git. Updated 2026-12-16.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean`; the proof is decomposed into nine layers in `DECOMPOSITION.md`, and **the Lean proof is complete** (2,616 nonblank lines; `log/2026-12-15-layer-proofs-2.md`). The prerequisites are fixed: every layer goes into the text (`CONCEPT.md` §3).

**The manuscript exists**: the introduction and nine chapters, 83 numbered items, about 1,780 lines (`manuscript/`, layout in `manuscript/GUIDE.md`). Each chapter was drafted by GPT, read by three Sonnet readers, checked by GPT for its mathematics and Lean names, and revised (`log/2026-12-15-chapter-*.md`). The whole book was then read three times, checked for consistency, judged finding by finding by an Opus editor, and revised (`log/2026-12-15-whole-text.md`; `PROCESS.md` §6). The PDF says nothing about Lean or the repository: the Lean names and the remarks on Lean stay in the Markdown source for the repository's reader (the human; `log/2026-12-15-lean-out-of-the-pdf.md`).

The human is reading a rough review PDF of the manuscript (not the §5 conversion; `log/2026-12-15-review-pdf.md`), and the text is revised along the human's findings; a sweep for terms used before their definition has been run (`log/2026-12-16-undefined-terms.md`).

## Next

1. Design the LaTeX conversion (`CONCEPT.md` §5): fenced divs to theorem environments, dropping the `lean` attribute and the remarks on Lean; Japanese typesetting. The empty set must print as `\varnothing` (the human, 2026-12-15): pandoc's default template loads `unicode-math`, which gives `\varnothing` the `\emptyset` glyph, so the conversion must not load it. Then measure the pages and replace the estimates in `DECOMPOSITION.md` and `docs/page-estimates.html`.

## Open

- The LaTeX conversion of the manuscript (`CONCEPT.md` §5): not designed yet.
