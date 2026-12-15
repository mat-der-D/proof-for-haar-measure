# Introduction report

## Forward references

| Reference in the introduction | Target in the manuscript | Lean declaration |
|---|---|---|
| 定理 9.1 | Existence of a regular left Haar measure on every locally compact Hausdorff topological group. `manuscript/09-haar-theorems.md:7` | `Haar.exists_regularHaarMeasure` |
| 定理 9.2 | One measure is a positive real multiple of the other. `manuscript/09-haar-theorems.md:37` | `Haar.regularHaarMeasure_unique` |
| 定義 5.15 | The five conditions for a regular left Haar measure. This also supplies the regularity terminology referenced in the Chapter 6 row of the map. `manuscript/05-topological-groups.md:207` | `Haar.IsRegularHaarMeasure` |
| 事実 4.3 | Zorn’s lemma in the form for nonempty chains of subsets with a specified starting member. `manuscript/04-cluster-values.md:39` | `zorn_subset_nonempty` |
| 第6章の内容の定義 | Definition 6.1, compact content. The Chapter 7 row points to it. `manuscript/06-compact-content.md:9` | `Haar.CompactContent` |

The chapter-level references in the map and the selective reading sentence resolve to these headings. The final reference to 「一意性」 points to `manuscript/09-haar-theorems.md:35`.

| Chapter | Heading location |
|---|---|
| 1 | `manuscript/01-compactness.md:1` |
| 2 | `manuscript/02-measures.md:1` |
| 3 | `manuscript/03-outer-measures.md:1` |
| 4 | `manuscript/04-cluster-values.md:1` |
| 5 | `manuscript/05-topological-groups.md:1` |
| 6 | `manuscript/06-compact-content.md:1` |
| 7 | `manuscript/07-covering-numbers.md:1` |
| 8 | `manuscript/08-uniqueness-on-compacts.md:1` |
| 9 | `manuscript/09-haar-theorems.md:1` |

## Chapter consistency

I found no conflicting terminology, notation, or numbering among the nine chapters, and no result stated twice as a numbered item. I found one repeated unnumbered argument across chapters. The last paragraph of Chapter 3 derives the Borel restriction from measurability of the open sets. The opening paragraph of the proof of Theorem 6.9 repeats that argument for the constructed outer measure. The statements agree. `manuscript/03-outer-measures.md:169`, `manuscript/06-compact-content.md:200`

The planning IDs in `DECOMPOSITION.md` differ from the printed item numbers. Its existence and uniqueness IDs are 9.2 and 9.4. The manuscript prints them as Theorems 9.1 and 9.2. The references above use the printed numbers.

## Risks and checks

| Part | Most likely error and what I checked |
|---|---|
| Opening and purpose | The example could assume Lebesgue integration or make the uniqueness claim sound absolute. I used the familiar length of one interval under translation and checked that the opening states uniqueness up to positive scaling. The textbook rationale comes from `CONCEPT.md` §1. |
| Precise statement | A summary could omit nonzeroness, overstate inner regularity, or use planning IDs. I checked the five conditions and the scope of both theorems against the numbered items and their local Lean declarations. |
| Existence route | Shrinking neighborhoods could read as convergence of the full family, and extending the content could imply preservation of every compact value. I checked the common cluster value in Theorem 7.8, the supremum and infimum construction in Chapter 6, and the compact lower bound used in Theorem 9.1. The Chapter 6 example after Definition 6.3 shows that the lower bound can be strict. |
| Uniqueness and reading order | The map could wrongly rely on the construction, or suggest a comparison by product integration. I traced the finite rectangle and section argument in Lemma 8.1 through Theorem 8.4, the use of the same neighborhood with the measures exchanged, and the transfer by regularity in Theorem 9.2. The selective route through Chapters 1, 2, 5, and 8 supplies its preparation. |
| Prerequisites and conventions | The introduction could assume a first course in topology or measure theory, or imply that Zorn’s lemma supplies ordinary choices throughout. I checked the background against `CONCEPT.md` §3 and `GUIDE.md` §4. Fact 4.3 supplies the maximality step. Chapters 1, 2, and 5 introduce the conventions where needed, including that the natural numbers start at zero, that zero times infinity is zero, and that groups use multiplicative notation. Those local introductions suffice for the chapter map. |
| Lean and format | A reader could take the Lean remarks as required reading, or a number in the introduction could point to an item of a different kind. I checked the description against `GUIDE.md` §3, checked the reference targets, and verified that all 31 Lean remarks open with 「Lean では」. The introduction uses an unnumbered title and section headings. |

## Manuscript checker

`python3 checks/check_manuscript.py` exited with status 0 and printed `10 chapter file(s), 84 numbered item(s), 0 error(s)`.
