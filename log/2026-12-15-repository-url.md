# 2026-12-15 — The repository URL in the introduction

- **Target** — the sentence on the Lean code in `manuscript/00-introduction.md` (「読むための準備」), left open by the editor's decision I-2 (`log/2026-12-15-whole-text.md`); one sentence in `AGENTS.md`.
- **Who** — Claude Opus (coordinator). No model runs.

## What went wrong

The coordinator had sent the question to the human as a choice between three options (print the URL, give only the repository's name, give no location), on the ground that the URL holds an account name, which `AGENTS.md` keeps out of the repository, and that printing it is publication. The human first asked to see what the passage says:

> そもそもリポジトリを参照している部分がどんなことが書かれているのか確認したいです。

and then, after it was shown, 2026-12-15:

> CONCEPT.md を確認してみてもらえますか？

The concept settles the question, and the coordinator had not checked it against the concept before asking.

## The decision (the agents, from the concept)

- **`CONCEPT.md` §5: each numbered result corresponds to one Lean declaration, "and the reader can trace it."** The reader of the PDF is outside the repository. Without a location the tracing promised there cannot be done from the document; a bare repository name leaves it to a search.
- **`CONCEPT.md` §1: "The repository is published whole."** Its publication is already decided, and the repository is public. Its URL discloses nothing that is not already public, so naming it is not a new act of publication.
- **`CONCEPT.md` §3: "The document stands alone."** Not affected: the proof in the text does not rely on the code; the URL serves only the tracing.
- **`AGENTS.md`** ranks below the concept. Its rule on account names protects private details; the repository's own address is not one. One sentence now makes this exception explicit.

The introduction now reads 「そのコードを <https://github.com/mat-der-D/proof-for-haar-measure> で公開している。」 `python3 checks/check_manuscript.py` passes.
