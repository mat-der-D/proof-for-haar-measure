# Status

Overwritten each time; the history is in git. Updated 2026-12-15.

## State

The concept, the agent guidance and the process are in place (`log/2026-12-15-*.md`). The theorem is stated in `Haar/Basic.lean`; the proof is decomposed into nine layers in `DECOMPOSITION.md`, and **the Lean proof is complete** (2,616 nonblank lines; `log/2026-12-15-layer-proofs-2.md`). The prerequisites are fixed: every layer goes into the text (`CONCEPT.md` §3).

**The manuscript exists**: the introduction and nine chapters, 83 numbered items, about 1,780 lines (`manuscript/`, layout in `manuscript/GUIDE.md`). Each chapter was drafted by GPT, read by three Sonnet readers, checked by GPT for its mathematics and Lean names, and revised (`log/2026-12-15-chapter-*.md`). The whole book was then read three times, checked for consistency, judged finding by finding by an Opus editor, and revised (`log/2026-12-15-whole-text.md`; `PROCESS.md` §6).

## Next

1. The human decides whether the text names the public repository by URL (below); then the introduction's sentence on the Lean code is settled.
2. Design the LaTeX conversion (`CONCEPT.md` §5): fenced divs to theorem environments printing the Lean name, Japanese typesetting. Then measure the pages and replace the estimates in `DECOMPOSITION.md` and `docs/page-estimates.html`.
3. Update `README.md` (it says the text does not exist yet).

## Open

- Whether the text names the repository by its URL: the URL contains an account name, which `AGENTS.md` keeps out of the repository, and printing it is publication (`log/2026-12-15-whole-text.md`). For the human.
- The LaTeX conversion of the manuscript (`CONCEPT.md` §5): not designed yet.
