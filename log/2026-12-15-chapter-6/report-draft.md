# Chapter 6 report

## Numbered items

| Item | Lean declaration | Correspondence |
|---|---|---|
| Definition 6.1 | `Haar.CompactContent` | The `mass` field assigns a finite nonnegative value to each compact set, and its four accompanying fields give the four stated laws. |
| Definition 6.2 | `Haar.CompactContent.openValue` | For any subset $B$, the declaration takes the supremum of the extended nonnegative values of the content on compact subsets of $B$. |
| Definition 6.3 | `Haar.CompactContent.outerValue` | For any subset $A$, the declaration takes the infimum of $b(U)$ over open supersets $U$ of $A$. |
| Proposition 6.4 | `Haar.CompactContent.openValue_subadditive` | Under local compactness and the Hausdorff hypothesis, it bounds $b$ of a union of a sequence of open sets by the sum of their $b$ values. |
| Proposition 6.5 | `Haar.CompactContent.outerValue_subadditive` | Under the same space hypotheses, it bounds $m^*$ of a union of a sequence of arbitrary subsets by the sum of their $m^*$ values. |
| Definition 6.6 | `Haar.CompactContent.outerMeasure` | Its value function is $m^*$, and its other fields supply the three outer measure conditions. |
| Lemma 6.7 | `Haar.CompactContent.outerMeasure_apply_open` | It equates the outer measure $m(U)$ with $b(U)$ for open $U$, with the space hypotheses of Definition 6.6. |
| Proposition 6.8 | `Haar.CompactContent.opens_split` | The conclusion is `SplitsOuter` for each open $U$ and the constructed outer measure, which is measurability with respect to $m$ in the manuscript. |
| Theorem 6.9 | `Haar.CompactContent.exists_regular_extension` | It gives one Borel measure with all four stated conclusions, including the compact lower bound and finiteness and the two formulas on their specified domains. |

I put the two formulas for $b$ and $m^*$ next to each other so that the first example can compute both. This changes the order of the open-set subadditivity result and the definition of $m^*$ from the plan. Lemma 6.7 is the sole numbered supporting result because the regularity proof cites it. The four main statements retain the scope and conclusions of their Lean declarations.

## Unnumbered Lean declarations

All names in the table are in namespace `Haar`.

| Declaration | Treatment in the chapter |
|---|---|
| `CompactContent.mass_le_openValue` | Proposition 6.4 uses $h(L_i)\le b(U_i)$ directly from the supremum. The same observation bounds $h(K\cup J)$ in Proposition 6.8 and $h(K)$ in Theorem 6.9. |
| `CompactContent.openValue_mono` | The proof of Lemma 6.7 compares the two families of compact subsets under inclusion. |
| `CompactContent.mass_finset_union_le` | The first paragraph of the proof of Proposition 6.4 proves the finite union inequality by induction. |
| `CompactContent.outerValue_le_openValue` | The comparison with any one open superset is read directly from Definition 6.3. It is used for the cover by $\bigcup_i U_i$, for $U$ itself, for the two open supersets in the splitting proof, and for $\operatorname{int} L$. |
| `CompactContent.le_outerValue` | The proofs use the lower-bound property of the infimum directly. For example, in Proposition 6.8 the sum of the two cut values is a lower bound on $b(W)$ for every open $W$ containing $A$. |
| `CompactContent.outerValue_empty` | The first paragraph of the proof of Definition 6.6 takes the open superset $\varnothing$ and uses $b(\varnothing)=h(\varnothing)=0$. |
| `CompactContent.outerValue_mono` | The second paragraph of that proof compares the families of open supersets of $A$ and $B$ when $A\subseteq B$. |
| `CompactContent.exists_open_superset_lt` | Proposition 6.5 chooses each $U_i$ by showing that a strict upper bound on an infimum cannot be a lower bound on its defining family. |
| `halvingRemainder` | The recursive remainder is Lean support and has no counterpart in the text. Proposition 6.5 assigns the explicit geometric errors $\delta_i=\varepsilon 2^{-i-1}$. |
| `halvingRemainder_pos` | The strict positivity needed for the choice of each $U_i$ follows from the explicit formula for $\delta_i$. |
| `sum_halvingRemainder_add` | The finite budget calculation in Proposition 6.5 telescopes, giving $\sum_{i<n}\delta_i=\varepsilon(1-2^{-n})\le\varepsilon$. |
| `CompactContent.outerValue_iUnion_le_add` | The opening paragraphs of the proof of Proposition 6.5 handle a finite comparison sum and obtain the bound $S+\varepsilon$ before removing the error. The text uses positive real $\varepsilon$, which suffices for the final comparison. |
| `CompactContent.add_openValue_le` | The two supremum steps in Proposition 6.8 each use Lemma 2.5 and check its nonempty family hypothesis using the empty compact set. |
| `CompactContent.mass_add_openValue_sdiff_le` | In Proposition 6.8, disjoint additivity for $K$ and a compact $J\subseteq W\setminus K$, followed by the supremum over $J$, gives $h(K)+b(W\setminus K)\le b(W)$. |
| `CompactContent.exists_borel_extension` | The first paragraph of the proof of Theorem 6.9 uses the splitting result, Borel generation, and restriction to produce $\mu$ with the specified Borel values. |
| `CompactContent.compact_outerValue_bounds` | The second and third paragraphs of that proof use all open supersets for the lower bound and the interior of a larger compact set for the finite upper bound. |
| `CompactContent.measure_outer_regular` | The fourth paragraph substitutes $\mu(U)=b(U)$ into the defining infimum for $m^*(A)$. |
| `CompactContent.measure_inner_regular` | The last paragraph sandwiches the supremum of $\mu(K)$ between two copies of $\mu(U)$, using the compact lower bound and measure monotonicity. |

The structure fields `Haar.CompactContent.mass`, `Haar.CompactContent.empty`, `Haar.CompactContent.mono`, `Haar.CompactContent.union_le`, and `Haar.CompactContent.union_disjoint` appear together in Definition 6.1. The generated structure constructor and eliminators implement that definition and have no separate mathematical item.

## Earlier results cited

| Finished item | Lean declaration | Use |
|---|---|---|
| Lemma 1.4 | `Haar.compact_empty` | The empty set is in the domain of the content and in both compact indexing families in the splitting proof. |
| Lemma 1.5 | `Haar.compact_union` | A union of two compact sets is in the domain of the content, including the disjoint union used for splitting. |
| Lemma 1.6 | `Haar.compact_finset_union` | The union of the remaining compact sets in the finite induction is compact. |
| Theorem 1.9 | `Haar.compact_isClosed` | Closedness forces an example compact containing infinitely many $1/n$ to contain $0$, and ensures $W\setminus K$ is open in the splitting proof. |
| Lemma 1.11 | `Haar.compact_nhds_inside_open` | The Lean remark at Definition 6.1 points to this lemma's remark for the representation of a compact set. |
| Theorem 1.12 | `Haar.compact_inside_open` | A compact $K$ lies inside the interior of some compact $L$ by applying the theorem with open set $X$. |
| Theorem 1.13 | `Haar.finite_compact_cover` | A compact subset of an open union is a union of compact sets, one per selected cover index. |
| Theorem 2.1 | `Haar.ennreal_tsum_eq_finset_sup` | Finite subsums bound the compact test in Proposition 6.4 and the one-term values in Proposition 6.5. |
| Lemma 2.3 | `Haar.ennreal_tsum_eq_range_sup` | Uniform bounds on initial partial sums give the bound on the sum of the $b(U_i)$. |
| Lemma 2.5 | `Haar.ennreal_add_sup` | A fixed summand passes through each of the two nonempty suprema in the splitting proof. |
| Theorem 2.12 | `Haar.borel_le_of_opens` | The σ-algebra of sets measurable with respect to $m$ includes all Borel sets. |
| Lemma 2.13 | `Haar.measurable_open` | The Borel measure can be evaluated on every open set. |
| Lemma 2.14 | `Haar.measurable_compact` | The Borel measure can be evaluated on every compact set in this Hausdorff space. |
| Lemma 2.18 | `Haar.measure_mono_on_measurable` | The inner regularity comparison uses monotonicity for a compact subset of an open set, both Borel. |
| Definition 3.1 | `MeasureTheory.OuterMeasure` | The three conditions certify the definition of the outer measure $m$. |
| Lemma 3.4 | `Haar.splitsOuter_of_le` | The single inequality proves that an open set is measurable with respect to $m$. |
| Theorem 3.6 | `Haar.exists_split_sigmaAlgebra` | The sets measurable with respect to $m$ form a σ-algebra. |
| Theorem 3.7 | `Haar.measure_of_outer` | Restricting to the Borel σ-algebra gives the required measure. |
| Definition 5.15 | `Haar.IsRegularHaarMeasure` | The chapter uses the same compact finiteness and regularity conditions and their established Japanese terms. |

The example also uses the unnumbered chapter 1 proof of compactness of closed real intervals. The proof of compact finiteness uses two unnumbered chapter 1 properties of interiors, represented by `Haar.isOpen_interior` and `Haar.interior_subset`.

## Reader uncertainties

- Proposition 6.8 has two successive supremum steps and three nested set choices. Readers may need to pause over which sets stay fixed. The first step varies $J$ with $W,K$ fixed. The second varies $K$ with $W,A,U$ fixed. The chapter places the respective inclusion and nonemptiness checks at each step.
- Proposition 6.5 passes from one error per set to a bound on an entire series. A reader may initially read each approximation as having the same error. The displayed formula gives each term its own $\delta_i$ and bounds the initial sums before taking their supremum.
- The example uses two facts about compact sets in quick succession. Closedness forces $0$ into any compact set that contains infinitely many $1/n$, and compactness of a short closed interval gives a test set inside each open neighborhood of $0$. These steps let the reader compute $h(\{0\})$ and $m^*(\{0\})$ and see why the theorem promises a lower bound.

## Notes on the guidance and plan

- In `DECOMPOSITION.md`, the description of `CompactContent` could say “subadditive on unions of two compact sets” to make the arity explicit. Grouping its two envelope definitions before the first subadditivity result would also reflect how the example uses them.
- In `manuscript/GUIDE.md` §3, the instructions put both a proof and a Lean remark after an item. An explicit item–proof–remark sequence would clarify cases with both and match the finished chapters.
- I found no existing glossary row that needed correction. I appended the two terms introduced here and three descriptions of the new quantities with their Lean names for use in later chapters.

## Checks and likely failure points

| Part | What was most likely to go wrong and what I checked |
|---|---|
| Statements and Lean correspondence | The existence result could inadvertently promise equality with the original content on compact sets. I checked all four conjuncts against the Lean signature and computed the example's strict inequality. I checked the spaces, quantifiers, and index conditions of each numbered item and accounted for all 27 explicit declarations. |
| Finite cover and the series estimate | An open-set index could be counted more than once, or a strict approximation could be attempted at an infinite value. I checked that the finite compact refinement gives one compact set per chosen index, that the finite comparison sum bounds every term, and that all initial error sums are bounded by the chosen budget. |
| Splitting | The difference $W\setminus K$ might fail to be open or might miss a point of $A\setminus U$. I checked that compactness in the Hausdorff space makes $K$ closed and that $K\subseteq U$ gives the required inclusion. Both supremum steps have a nonempty indexing family and use extended addition. |
| Regularity and later use | The proof could evaluate $\mu$ on a general subset or take a compact supremum before proving its lower bound. I checked that $\mu$ is evaluated only on Borel sets, that the compact bounds precede inner regularity, and that the final statement gives the Borel agreement and compact lower bound used in the Haar existence proof. |
| Terminology and references | Planning IDs can name different items in the finished chapters. I checked each cited kind, number, and Lean name against the finished files. The glossary entries were appended using the chapter's wording. |
| Formatting and scope | The manuscript checker passed, and the chapter has one consecutive sequence of nine numbered items. The validation used the manuscript checker and a source-level comparison. Lean elaboration was outside the supplied setup. |

`python3 checks/check_manuscript.py` returned exit status 0 and printed `6 chapter file(s), 70 numbered item(s), 0 error(s)`.

`wc -l manuscript/06-compact-content.md` reported **222 lines**.
