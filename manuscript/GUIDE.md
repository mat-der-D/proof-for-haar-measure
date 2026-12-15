# How the manuscript is written

**Status: set by the agents on 2026-12-15, when the writing started.** It interprets `CONCEPT.md` §§3 and 5 for the Markdown manuscript and ranks below the concept. It is maintained like `PROCESS.md`: changed when the work shows it should, with the reason in the log.

The manuscript is the Japanese text of `CONCEPT.md` §1. It is written in Markdown and converted to LaTeX afterwards (§5). The conventions below exist so that chapters written by independent runs fit together, so that every numbered result can be traced to its Lean declaration, and so that the conversion and the checks can rely on the format.

**The PDF is for the reader who wants the mathematics, and says nothing about Lean or the repository** (the human, 2026-12-15; `log/2026-12-15-lean-out-of-the-pdf.md`). The Lean correspondence lives in the Markdown source, for the reader of the repository: the conversion prints neither the `lean` attribute nor a `.remark .lean`, and no running text mentions Lean, the repository or how the text was made.

## 1　Files

| File | Holds |
|---|---|
| `00-introduction.md` | 序: the theorem, the route of the proof, what the reader needs. No numbered items, and nothing on Lean. Written after the chapters it describes |
| `01-compactness.md` … `09-haar-theorems.md` | One chapter per layer of `DECOMPOSITION.md`, with the layer's number: 01 compactness, 02 measures, 03 outer measures, 04 cluster values, 05 topological groups, 06 compact content, 07 covering numbers, 08 uniqueness on compact sets, 09 the Haar theorems |
| `terms.md` | The Japanese terms used in the text, with the English term and the Lean name where there is one. Grown chapter by chapter |
| `GUIDE.md` | This file |

## 2　Markdown

- **Pandoc Markdown.** `#` is the chapter title only (`# 第1章　…`), `##` a section, `###` used sparingly.
- **Mathematics in TeX**: inline `$…$`, displayed `$$…$$` on lines of their own. Only LaTeX, `amsmath` and `amssymb`; no macros of our own. Multi-line displays use `\begin{aligned}…\end{aligned}` inside `$$…$$`. Avoid equation numbers; a proof that needs to point back to a display uses `\tag{1}`, `\tag{2}`, … local to that proof.

## 3　Numbered items

A numbered item is a fenced div whose class gives its kind (the numbers in the examples of this file are illustrations):

```markdown
::: {.theorem n="1.8" lean="Haar.compact_isClosed"}
Hausdorff 空間のコンパクト集合は閉集合である。
:::

::: proof
…
:::
```

| Class | Printed as |
|---|---|
| `definition` | 定義 |
| `lemma` | 補題 |
| `proposition` | 命題 |
| `theorem` | 定理 |
| `corollary` | 系 |
| `fact` | 事実 (a result used without proof: only Zorn's lemma, `CONCEPT.md` §3) |

- **`n`** is `chapter.k`. One counter per chapter, shared by all kinds, consecutive in order of appearance.
- **`lean`** is the fully qualified name of exactly one Lean declaration: of this repository (`Haar.…`) or of Mathlib (for example `IsCompact`, `zorn_subset_nonempty`). **The declaration states what the item states** (for a definition, it represents the concept defined). **A declaration names at most one item in the whole manuscript.** This is `CONCEPT.md` §5: each numbered result corresponds to exactly one Lean declaration, and the reader of the repository can trace it in the manuscript source; the PDF does not show it.
- An optional **`title`** gives a name, for example `title="Zorn の補題"`.
- **What is numbered.** Every result marked **M** in `DECOMPOSITION.md` is a numbered item. A definition marked **D** is normally a numbered definition, but **a definition the text never uses is not numbered** (the Lean declaration stays; for example the homeomorphism of left translation, which Lean needs and the text does not). A supporting result marked **S** goes inside a proof or an unnumbered passage, unless the text refers to it from another place; then it is numbered and names its own declaration. Declarations marked *D (Lean support)* do not appear. Background vocabulary (open set, σ-algebra, group, …) may be introduced in running text with the term in bold, or as a numbered definition naming the Lean representation; number it when the text refers to it by number.
- **When Lean says it differently.** Where the Lean declaration has a different form from the text (Lean's filter definition of compactness against the open-cover definition, a universe restriction, a coercion between number types), an unnumbered `::: {.remark .lean}` after the item says how, naming the bridging declaration in backticks. Lean representation work appears nowhere else in the text. **Such a remark is for the reader of the repository who traces the result to Lean; it is not printed in the PDF, and the text never depends on it**: it opens with 「Lean では」, says in one or two sentences what differs and which declaration bridges it, and names a notion the reader does not have (a filter, a universe, a bundled structure) as Lean's own without explaining it. (Reader runs of chapter 1 all reported the first version of these remarks as opaque, 2026-12-15.)
- **Proofs** are `::: proof` divs directly after the item. Unnumbered remarks and examples are `::: remark` and `::: example`.
- **References** name the kind and the number: 「定理 1.8 より」, 「補題 1.3 と補題 1.4 から」. The kind must match the item.
- **The order of the layers is the order of the text.** A proof uses only what comes before it. A forward reference may explain why something is introduced, never carry a step of a proof.

## 4　The reader

The reader is the one of `CONCEPT.md` §3: **a second-year undergraduate who knows ε-δ arguments and the topology of ℝ and of metric spaces, but neither general topology nor Lebesgue integration.** Assume sets and maps, induction, finite sums, suprema and infima of real numbers and the completeness of ℝ. **Choosing an element for each index** (「各 $x$ について … を一つ選ぶ」) is used freely, as the reader always has, and is not derived from Zorn's lemma (`DECOMPOSITION.md`, layer 0: classical choice in its usual selection form); Zorn's lemma, 事実 4.3, is cited only where a maximal object is needed. Do not assume groups beyond what chapter 5 introduces, filters, nets, product topologies, measures or integrals. The document stands alone: it cites no other text for a step of a proof.

## 5　Japanese

- **である調.** Short sentences, one claim to a sentence. Punctuation 「、」「。」, full-width parentheses （） in Japanese text.
- **Use the terms the reader uses**: the standard terms of Japanese textbooks (コンパクト, 開被覆, 近傍, 内部, 閉包, σ-加法族, …). Do not coin a term, translate an established loanword back into native words, or explain a term by a paraphrase in parentheses. Add an English gloss only where no Japanese term is established. **Once a term is in `terms.md`, use it; when a chapter introduces a new term, add it there.**
- **Personal names in Latin letters**: Haar 測度, Hausdorff 空間, Borel 集合, Zorn の補題, Carathéodory. A half-width space separates Japanese from Latin words and from inline mathematics, as in 「Hausdorff 空間 $X$ の」.
- **Avoid translationese.** Put the quantifier first (「任意の $x$ について、…」, not a trailing 「が任意の $x$ について成り立つ」). Do not end every sentence with 「である」, and vary the connectives (「実際」「したがって」「すなわち」 at most once a paragraph). Do not nominalize with 「〜性」 beyond established terms. Do not close a proof with a sentence on the importance of the result; say where it is used only when the reader needs to know. Avoid 「〜の本質は…という点にある」 and 「制御する」 for an estimate. Vary how proofs open and the 「〜とする。このとき」 frame.
- **Explanation serves the proof.** Each chapter opens by saying what it provides and where it is used. Motivation, examples and pictures in words are welcome where they shorten the reader's way to a step, not as ornament.

## 6　Checks

`python3 checks/check_manuscript.py` checks the format of §3: kinds and attributes, consecutive numbering, each Lean name used once, and that each reference 「定理 1.8」 points to an item of that kind. With `--lean` it prints a Lean file that names every `lean` attribute; `python3 checks/check_manuscript.py --lean | lake env lean --stdin` then fails on a name that does not exist.

These checks see the format only. **Whether an item states what its declaration states, whether a proof is right and whether the reader can follow it are judged by agents** (`PROCESS.md` §§3, 6).
