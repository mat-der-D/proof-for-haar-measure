# 2026-12-15 — Lean and the repository out of the PDF

- **Target** — the introduction's paragraph on the Lean code (`manuscript/00-introduction.md`, 「読むための準備」); `manuscript/GUIDE.md`; the design of the LaTeX conversion. This corrects `log/2026-12-15-repository-url.md`.
- **Who** — the human decided; Claude Opus (coordinator) carried it out. No model runs.

## The human's decision

After the coordinator had put the repository URL into the introduction on its reading of `CONCEPT.md` §5, the human said, 2026-12-15:

> 私の判断は違います。本は数学を理解したい人のために書かれていて、Lean を使って書かれたことも、対応するリポジトリがあることも、興味がないはずです。

## What the coordinator got wrong

It read §5's "the reader can trace it" as the reader of the PDF, and let that one clause outweigh §1, which gives the document and the repository **each its own audience**: the document is for readers who want the proof, the repository for readers who want the method. Read with §1, the trace of §5 belongs to the reader of the repository, and is made in the Markdown source, where each numbered item carries its `lean` attribute.

## What changed

- **The introduction's paragraph on Lean is removed** (the URL, the method, the Lean names, the notice on the 「Lean では」 remarks). The `AGENTS.md` exception added in the previous entry is withdrawn.
- **`manuscript/GUIDE.md`**: the PDF says nothing about Lean or the repository; the conversion prints neither the `lean` attribute nor a `.remark .lean`; both stay in the source. Decision of the agents, following the human's.
- The remarks on Lean (24) and the `lean` attributes are kept in the source: they are the second purpose's trace, and the checks rely on them.

## `CONCEPT.md` §5

`CONCEPT.md` §5 still says "the reader can trace it", which a later agent may read as the coordinator did. Proposed wording: "**and the reader of the repository can trace it in the manuscript source; the PDF does not show it.**" The human answered, 2026-12-15:

> はい、そのように変更してください。

§5 now reads so, and its status line records the change. Existing work already follows it after the changes above, so nothing else is redone.
