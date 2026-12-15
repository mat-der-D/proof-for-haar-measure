# Process

**Status: written by the agents on 2026-12-15.** This file is ours to maintain; the human does not need to review it. It changes whenever the work shows it should, with the reason in the commit and, if the change matters to a reader of the log, in the log.

**This file is an interpretation of `CONCEPT.md`, not part of it.** Where the two conflict, the concept wins: follow the concept and fix this file. What this file leaves open is the agents' judgment within the concept. It states purposes and a few principles, not procedures: a pile of clauses buries the purpose. A remark by the human is evidence of intent with a scope (`AGENTS.md`), not a clause to be added here.

## 1　Who does what

The split follows the different strengths of the two models, not a ranking. **Claude** grasps what is being asked, fills in intent and decides structure, but turns careless where a judgment must be exact and many-stepped. **GPT** checks exactly and through many steps whatever conditions it is given, and checks nothing it was not given.

| Work | Who |
|---|---|
| Whether a mathematical claim is right, and how to fix it; whether to accept a review finding | GPT |
| Lean statements and proofs; whether a statement in the text matches its Lean declaration | GPT |
| Japanese mathematical statements and proofs in the text | GPT |
| How the proof is decomposed into layers and results, as structure; the order of the text | Claude, with GPT settling the mathematics of each choice |
| Japanese explanatory prose: motivation, transitions, overviews | Claude or GPT |
| Coordination: what runs, in what order, with what material; writing the instructions; the log; commits | Claude |
| What `AGENTS.md` sends to the human | The human |

**Mathematics goes to GPT from the start.** Claude does not draft mathematics for GPT to grade: that loop of drafting, grading and rewriting is slower and worse than handing it over at once. Claude's share is the instruction, which caps the quality of what comes back.

GPT is run through the `codex` CLI. As of 2026-12-15: `gpt-6.2-sol` at effort `high` for mathematics and Lean, at `medium` for reviewing prose. Before a batch, check whether a newer model has come out.

## 2　Files

| Path | Holds |
|---|---|
| `CONCEPT.md` | The authority (`AGENTS.md`) |
| `AGENTS.md`, `CLAUDE.md` | Guidance for every agent |
| `PROCESS.md` | How the work runs (this file) |
| `STATUS.md` | State, next steps and open points only; overwritten each time, never stacked. Updated when something is decided, finished or reopened, and before a session ends |
| `log/` | The log of `CONCEPT.md` §6 (§4 below) |
| `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` | The Lean project (below) |
| `DECOMPOSITION.md` | How the proof is decomposed: the route, the layers with their numbered results and Lean names, the cut points for the prerequisites, the policy on Mathlib, the file layout. The skeleton that the Lean proof and the text both follow; changed when the work shows it should, with the reason in the log |
| `Haar.lean`, `Haar/` | The Lean library `Haar`. `Haar.lean` imports every file of it |
| `docs/` | Pages for the human, in Japanese: `page-estimates.html`, the estimated length of each layer and of the text at each cut, from `DECOMPOSITION.md`; replaced by measured values as the layers are proved |
| `checks/` | Lean files outside the library that check it: `CheckImports.lean` (Mathlib's proof of the theorem is not imported), `CheckPolicy.lean` (the library uses only the Mathlib names that `DECOMPOSITION.md` allows, and `sorry` only where staged) and `CheckTruth.lean` (the statement is true, shown from Mathlib's proof). Run these and the layer check after `lake build` whenever the library changes |
| `manuscript/` | The Markdown manuscript of the Japanese text (`CONCEPT.md` §5): one file per layer, the terms, and `manuscript/GUIDE.md`, which sets the layout, the numbered items and their Lean names, the reader and the Japanese style |
| `checks/check_manuscript.py` | Checks the format of the manuscript's numbered items, and with `--lean` that every Lean name they give exists (`manuscript/GUIDE.md` §6) |
| `checks/CheckLayers.lean` | Checks imports and declaration references against the layer order and reports Lean lengths, referenced lower layers, and staged-proof dependencies |

**The Lean project** sits at the root of the repository, so that an editor opened on the repository finds it. Its files under `Haar/` follow the layers of `DECOMPOSITION.md`; `Haar/Basic.lean` holds the two theorems. It requires Mathlib at a pinned commit (`lakefile.toml`) and nothing else. A fresh clone is built with `lake exe cache get` and then `lake build`. Every file uses the module system that this Mathlib is built for: it starts with `module`, imports with `public import`, and puts its declarations in `@[expose] public section`, so that the definitions can be unfolded in later files. Mathlib is moved to a newer commit only when the work needs something it lacks.

The layout of the Markdown manuscript is in `manuscript/GUIDE.md` (set 2026-12-15, `log/2026-12-15-manuscript-layout.md`).

## 3　Handing work to an agent

- **The instruction states the purpose**, taken from the concept, the deliverable, and what may be declined. Quote the human only as a remark, with the scope it was said in, never as a rule to obey.
- **Put the whole intent into words for GPT.** A loose instruction comes back as a compliant, worthless answer, not as a warning.
- **Agents that design, write, review or decide get `CONCEPT.md` and `AGENTS.md`. An agent playing a reader of the document gets neither**, nor the log, nor the Lean code: only the text and the reader's background.
- **The working directory is the whole world.** Build it from copies, remove what must not be seen, and count what is handed over before launch.
- **The agent that writes and the agent that criticizes are different runs.** Independent drafts do not see each other or the text they replace.
- **One run is one sample.** The same instruction gives different answers; where a choice matters, run it more than once.
- Every instruction says: if there is no problem, say so and do not manufacture findings; give, for each item passed, what was most likely to go wrong there and what was checked; do not run `git`; do not write in `log/`, which is Claude's (the decomposition runs wrote entries there unasked, `log/2026-12-15-decomposition.md`); and the language of the answer.

## 4　The log

The purpose is that a reader who wants to make a book the same way can see what was done, what was decided and why, and what went wrong (`CONCEPT.md` §§1, 6).

- **One file per unit of work**, `log/<date>-<topic>.md`, in English, written while the work is done.
- **An entry gives:** the target (the result, section or decision, with the Lean declaration or file); who did it (model and effort); the instruction, or its essence; what came back; the decision and its reason; what went wrong and who or what caught it (the human, a Lean error, another run); how many runs it took.
- **The human's words are quoted verbatim in Japanese**, with when and about what. A decisive part of another model's verdict is quoted, not paraphrased. What the agents concluded is kept apart from both.
- **What the agents decided on their own is marked as such**, so that a reader can tell it from what the human decided.
- **Failures stay in.** An entry is not tidied afterwards to hide a wrong turn; a later correction is a new entry that points back.
- **Nothing private** (`AGENTS.md`): a passage that would disclose something non-public is removed from a quotation, and the removal is marked `［省略］`.

## 5　Git

- Commit to `main` after each step, with the reason for the change in the message. Never force push.
- **Push freely, at the agents' judgment** (the human, 2026-12-15: 「push もあなたの判断でどんどんしてください。」). The repository is public, so every push publishes: check first that nothing private (`AGENTS.md`) is in what is pushed.

## 6　Writing the text

A chapter is written by GPT from the layer's Lean file and plan, the earlier chapters, `manuscript/GUIDE.md` and `manuscript/terms.md`. It is then criticized by runs other than the writer's, each with one job: **a reader**, who gets only the text so far and the reader's background (§3) and reports where they cannot follow; and **a checker**, who gets the text and the Lean code and judges whether each numbered item states what its declaration states and whether each proof is right. **The reader runs on a weaker model** (`gpt-6.1-terra` or Sonnet), several times, and a strong model does the checking: a strong model fills a gap in a proof by itself and passes the text, which is what the reader run exists to catch (the human, 2026-12-15, about the reader runs of chapter 1: 「賢いモデルだと逆に穴を自分で埋めてOKと言ってしまう可能性があります。terra または sonnet に読ませてください。数学チェックはそれとは別に sol 6.2 high にさせてください。」). A Sonnet reader is run with `claude -p --model sonnet --tools ""` from an empty directory outside the repository, with the chapter in the prompt, so that it sees nothing else. **Findings of readers are not taken in as they come.** An editor, Claude Opus with `CONCEPT.md`, `DECOMPOSITION.md` and `manuscript/GUIDE.md` in hand, decides for each finding whether acting on it serves the design (the reader of `CONCEPT.md` §3, a text that stands alone and follows the decomposition, the guide) and, if so, what change serves it best; a finding can be right about the reader's difficulty and still call for a different change, or none (the human, 2026-12-15: 「読み手の感想はそのまま無批判に取り込むのではなく、設計上の狙いを効果的に実現できるかどうかの判断を Opus 編集者に行わせてください。」). Whether mathematics is right stays with GPT. A GPT run then revises along the editor's decisions, and says where it disagrees on mathematical grounds. The first chapter sets the style for the rest, so it is drafted more than once and the drafts are compared before the rest begin.
