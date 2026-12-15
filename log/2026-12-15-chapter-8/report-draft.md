# Chapter 8 report

## Numbered items

| Item | Lean declaration | Statement match |
|---|---|---|
| 補題 8.1 | `Haar.finite_rectangle_bound` | For two measurable spaces, the chapter has the same finite family of disjoint left sides, measurable right sides inside measurable `O`, and bound on every section over `O`. It concludes the same inequality in the extended nonnegative reals. |
| 補題 8.2 | `Haar.regular_positive_open` | Under the same Hausdorff topological group and Borel measure assumptions, a regular left Haar measure assigns positive mass to every nonempty open set. Neither statement requires local compactness. |
| 命題 8.3 | `Haar.compact_open_mass_bound` | The hypotheses are two regular left Haar measures on a Hausdorff topological group, compact `K`, open `O`, and a symmetric open identity neighborhood `V` with `KV ⊆ O`. The products and their order agree with the declaration. |
| 定理 8.4 | `Haar.compact_cross_mass` | For the same pair of measures on a locally compact Hausdorff topological group, the chapter gives the same equality of the two products for every pair of compact sets. |

All three M results have their own items. The chapter also numbers the positivity lemma, used both in the last proof and in `Haar.regularHaarMeasure_unique`. Chapter 9 uses the compact equality in the form stated in 定理 8.4, then chooses the compact reference set and extracts the scalar. No numbered statement was merged or split.

## Unnumbered declarations in `Haar/Uniqueness/Rectangles.lean`

Private declarations are listed by their source names.

| Declaration | Where its argument appears |
|---|---|
| `rectanglePatternCell` | The definition of $D_P$ inside 補題 8.1 uses the same membership condition, written as equality of the set of indices with $P$. |
| `rectanglePatternCell_partition` | 補題 8.1 shows that each point of $O$ belongs to one cell and writes each cell as a measurable difference. The finite indexing is explained by the two choices at each index. |
| `rectangle_selected_mass` | The two identities just before the double sum in 補題 8.1 follow by enumerating the selected sets and using 補題 2.17. Lean retains the original index set and pads it with empty sets, which contribute zero. |
| `Haar.regular_leftTranslate` | 補題 8.2 derives the translate formula in place from the preimage identity and left invariance. 命題 8.3 uses those same earlier chapter results directly for the translates of $V$ and $Q$. Chapter 5 already proves the general argument following 定義 5.15. |
| `Haar.positive_compact_mass` | The first paragraph of the proof of 補題 8.2 goes from nonzero mass somewhere to positive mass on the whole group, then uses inner regularity and compact finiteness. |
| `compact_translate_partition` | The beginning of 命題 8.3 assigns each point of $K$ to the first translate containing it and proves the pieces are Borel. |
| `rectangle_section_subset` | The group calculation in 命題 8.3 shows $x^{-1}y=w^{-1}q\in V$ and then $x\in yV$. |
| `compact_mass_bound_of_subset` | The first part of the proof of 命題 8.3, through the displayed bound for $\mu(K)\nu(Q)$, treats one compact $Q\subseteq V$. |
| `compact_open_cross_bound` | The first part of 定理 8.4 constructs the common neighborhood, multiplies the two bounds, and cancels its positive finite mass product to obtain (1). |
| `compact_outerRegular_inf_interior` | The first infimum formula in 定理 8.4 is proved with monotonicity and compact shrinking inside an arbitrary open superset. |
| `compact_mass_mul_lower_bound` | Equation (2) in 定理 8.4 gives the scaled infimum, including the zero case. The next paragraph applies it to a common lower bound. |
| `compact_cross_mass_le` | The end of the proof of 定理 8.4 fixes $C$ while taking the infimum over $D$, then takes the infimum over $C$. Exchanging the measures gives the reverse inequality. |

## Earlier numbered citations

| Item | Lean declaration |
|---|---|
| 補題 1.11 | `Haar.compact_nhds_inside_open` |
| 定理 1.12 | `Haar.compact_inside_open` |
| 補題 2.6 | `Haar.ennreal_scale_bounds` |
| 定義 2.7 | `MeasurableSpace` |
| 補題 2.8 | `Haar.measurable_finset_union` |
| 補題 2.9 | `Haar.measurable_sdiff_pair` |
| 補題 2.10 | `Haar.measurable_inter_pair` |
| 補題 2.13 | `Haar.measurable_open` |
| 補題 2.14 | `Haar.measurable_compact` |
| 補題 2.17 | `Haar.measure_fin_partition` |
| 補題 2.18 | `Haar.measure_mono_on_measurable` |
| 補題 2.19 | `Haar.measure_fin_cover_le` |
| 補題 5.3 | `Haar.leftTranslate_eq_preimage` |
| 補題 5.6 | `Haar.isOpen_leftTranslate` |
| 補題 5.7 | `Haar.compact_leftTranslate` |
| 定理 5.8 | `Haar.finite_translate_cover` |
| 補題 5.9 | `Haar.finite_centered_translate_cover` |
| 補題 5.11 | `Haar.exists_sym_square_subset` |
| 定理 5.12 | `Haar.exists_right_thickening` |
| 補題 5.13 | `Haar.exists_left_thickening` |
| 定義 5.15 | `Haar.IsRegularHaarMeasure` |

## Reader uncertainties

- In 補題 8.1, the index of a cell is itself a set of indices. The reader has to distinguish the two roles of $i$ and $P$ when the order of summation changes. The example groups two different points in the same cell and counts the same eight pairs in both orders. The proof identifies exactly which $(i,P)$ occur in both sums.
- In 命題 8.3, $W$, $Q$, and $V$ each have different roles. It may take a second reading to see why the same $c_i$ on both sides gives $yV$ as a bound for the entire section, even though $i$ can vary with $x$. The proof fixes $y$ before choosing $x$ and $i$, and shows where the symmetry of each neighborhood is used.
- In 定理 8.4, the reader must keep one compact interior fixed while taking the first infimum. The displayed intermediate inequality still depends on $C$, and the two finite coefficients are identified where they are used. The chapter also proves why the compact interiors suffice for outer regularity, since the reader has only seen the formula over all open supersets.

## Guide, glossary, and decomposition

- GUIDE §3 could explicitly exempt mathematical definitions local to one proof from its usual numbering of D items when their Lean definitions are private. The checker’s Lean mode generates an importing file, and the ordinary source name `rectanglePatternCell` is private to its defining file. Here $D_P$ lives inside the numbered rectangle proof, with its source identified above.
- I found no mathematical correction needed in the layer 8 plan or its downstream Uses. The planning IDs and manuscript numbers differ by design, so I traced citations by declaration name.
- I found no correction needed in the existing glossary rows. The three appended rows name rectangles, sections at a fixed second coordinate, and partitions. The set of indices for a cell is described in ordinary words.

## Verification

| Part | Most likely failure and what I checked |
|---|---|
| Statement alignment and numbering | A statement could silently require local compactness too early, drop the measurable ambient set, or use a plan ID as a manuscript reference. I compared each hypothesis and conclusion to its declaration and traced the earlier citations and Chapter 9 uses by Lean name. The numbered declarations are public. |
| Finite rectangle proof | Grouping could count an overlap incorrectly, or an empty cell could be treated as if it had a point. I checked the unique assignment to $D_P$, the two finite sums over the same pairs $(i,P)$, and the zero contribution under $0\cdot\infty=0$. The same definitions cover $n=0$ and $O=\varnothing$. |
| Positivity on open sets | The cover could use the wrong invariance direction or assume a positive compact mass before proving it. I checked the use of inner regularity on the whole group and the use of the inverse group element in the translate formula. |
| Compact-to-open comparison | Swapping the factors of a group product or using separate translation centers could give the wrong section. I checked the first-containing-index partition, the Borel and containment conditions, the order $w^{-1}q$, and the zero- and positive-mass cases for the supremum. |
| Common neighborhood and outer regularity | Cancellation could use a zero or infinite factor, or a coefficient could vary during an infimum. I verified the common $V$ lies inside a compact set and contains the identity, the two products have the same positive finite factor, and the two scalings use fixed finite coefficients in turn. I checked the zero case of (2) using the nonempty index family. |
| Manuscript and glossary | A div, reference, bridge, or terminology entry could be missing. I checked the item and proof sequence against the guide, scanned the mathematical markup, matched the introduced terms to the appended rows, and ran the format check. |
| Report | A private helper or an earlier citation could be omitted. I compared the two declaration tables with the source and the earlier citations with the chapter. |

`python3 checks/check_manuscript.py` exited successfully with `6 chapter file(s), 65 numbered item(s), 0 error(s)`.

`wc -l manuscript/08-uniqueness-on-compacts.md` returned `197 manuscript/08-uniqueness-on-compacts.md`. This is a Markdown source line count.

The Lean correspondence was checked against source text. This checkout has no Lean build.
