# Chapter 7 report

## Numbered items

| Item | Lean declaration | Correspondence |
| --- | --- | --- |
| Definition 7.1 | `Haar.coverNumber` | Both count the least cardinality of a finite set of left-translate indices covering the given set. The text defines the count when such a cover exists, where `Nat.sInf_def` identifies Lean's infimum with the minimum. |
| Lemma 7.2 | `Haar.coverNumber_attained` | The three assertions give an attaining cover, a bound by every finite cover, and the equivalence between zero count and the empty covered set, under the same compactness and interior hypotheses. |
| Proposition 7.3 | `Haar.coverNumber_laws` | The four clauses are inclusion monotonicity, invariance under every left translate, subadditivity on a union, and equality if no translate meets both compact sets. |
| Proposition 7.4 | `Haar.coverNumber_refinement` | The inequality is the same product bound, with compactness of both covered sets and nonempty interiors for the intermediate set and the last covering set. |
| Definition 7.5 | `Haar.normalizedCover` | Both divide the count of $K$ by the count of the fixed $K_0$ at the same $U$ in the reals. The text uses $K_0$ with nonempty interior, and the Lean remark gives the convention when the denominator vanishes. |
| Lemma 7.6 | `Haar.normalizedCover_bounds` | The text unpacks membership in the real interval into its two inequalities and gives the same value $1$ at the reference compact. |
| Definition 7.7 | `Haar.CompactContent.LeftInvariant` | Both require equal content for $K$ and $gK$ for every group element and every compact $K$. The remark identifies how the translated compact and its value are represented. |
| Theorem 7.8 | `Haar.exists_normalizedContent` | Both give a left-invariant compact content of value $1$ at any prescribed compact with nonempty interior in a Hausdorff topological group. |

I numbered `coverNumber_attained` because the law, refinement, and normalization arguments all use it. I numbered `normalizedCover_bounds` because the existence proof uses its bound to obtain the cluster value and its normalization equality to identify the reference value. The three main results retain their statement boundaries. The finite-intersection and cluster-transfer arguments sit inside the existence proof, with the comparison there specialized to constants, individual values, and sums of two values. This gives the reader one proof from the bounds to the content while keeping the stronger Lean interface available in the source.

## Other declarations in the covering file

Names in this table are relative to the `Haar` namespace.

| Declaration | Where the argument appears |
| --- | --- |
| `translate_finset_cover` | Proposition 7.3, proof of 2, constructs the set of indices $ga$ and checks coverage point by point. |
| `coverNumber_translate` | Proposition 7.3, proof of 2, starts with a minimizing cover and applies the inequality again with $g^{-1}$. |
| `coverNumber_union_le` | Proposition 7.3, proof of 3, joins the two minimizing index sets. |
| `covers_filter_meets` | Proposition 7.3, proof of 4, shows that the indices selected by intersection with each compact still cover that compact. |
| `coverNumber_separated_le` | Proposition 7.3, proof of 4, counts the two disjoint subsets of the minimizing union cover. |
| `refine_finset_cover` | Proposition 7.4 constructs the ordered products $ab$ and counts their distinct values by counting pairs. |
| `neighborhood_interior` | The paragraph before Definition 7.5 uses openness and membership of the identity. |
| `reference_count_pos` | The same paragraph uses nonemptiness of $K_0$ and the zero-count equivalence of Lemma 7.2. |
| `normalizedCover_laws` | The last part of Theorem 7.8 divides the three unconditional counting comparisons by the common positive denominator and does the same for separated additivity on the specified $T_V$. |
| `neighborhoodTails` | Theorem 7.8 uses the ranges $T_V=\{U\in I\mid U\subseteq V\}$ as local notation. The Lean declaration and its representation are omitted from the manuscript. |
| `wholeNeighborhood` | The finite-intersection argument handles the empty subfamily by taking $G$ and observes that $T_G=I$. The Lean definition is omitted. |
| `neighborhood_tails_fip` | Theorem 7.8 intersects finitely many specified neighborhoods and checks openness, identity membership, and symmetry. |
| `CoordinateErrorBound` | Theorem 7.8 estimates the actual expressions directly. The general predicate is omitted. |
| `coordinateError_const` | The comparison argument records zero error for a constant. |
| `coordinateError_eval` | The same argument bounds a single coordinate's error by the tolerance in the cluster test. |
| `coordinateError_add` | The displayed triangle inequality in that argument bounds the error for the sum of two coordinates. |
| `cluster_comparisons` | Theorem 7.8 rules out a strict gap using one index for both expressions and obtains equality by applying the comparison in both directions. |
| `normalized_cluster_laws` | Theorem 7.8 checks the content axioms, left invariance, and the reference value for the one cluster value it constructs. Its Lean remark identifies the declaration as the bridge from the real-valued cluster to the content's nonnegative-real values. |

## Earlier citations

| Citation in the finished manuscript | Lean declaration |
| --- | --- |
| Lemma 1.1 | `Haar.open_finset_inter` |
| Lemma 1.4 | `Haar.compact_empty` |
| Lemma 1.5 | `Haar.compact_union` |
| Definition 4.1 | `Haar.HasFiniteIntersections` |
| Definition 4.2 | `Haar.IsPointwiseCluster` |
| Theorem 4.6 | `Haar.exists_pointwise_cluster` |
| Definition 5.1 | `Haar.leftTranslate` |
| Lemma 5.7 | `Haar.compact_leftTranslate` |
| Theorem 5.8 | `Haar.finite_translate_cover` |
| Definition 5.10 | `Haar.SymmetricOpenOne` |
| Theorem 5.14 | `Haar.exists_separating_neighborhood` |
| Definition 6.1 | `Haar.CompactContent` |
| Theorem 6.9 | `Haar.CompactContent.exists_regular_extension` |

The chapter 9 handoff is the existence of the content with reference value $1$ and the left-translation equality for compact sets. These are the two layer 7 interfaces used in `Haar/Basic.lean`. The layer 8 table has no layer 7 dependency.

## Reader uncertainties

- The passage from $V$ to $T_V$ in Theorem 7.8 is where the reader is most likely to confuse a subset of the group with a set of allowed indices. The real-line example gives an allowed and an excluded $U$ for one $V$. In the proof the same intersection $W$ is both a subset of the group and the witness index in all the specified $T_{V_j}$.
- The comparison argument uses two tolerances and introduces $A_U,B_U$ before using them in the content laws. A reader may need to track why each expression gets error less than half the gap even though one of them can contain two coordinates. The displayed sum estimate explains the smaller coordinate tolerance, and the disjoint-additivity paragraph identifies its three coordinates.
- In Proposition 7.3(4), the disjoint sets being counted are sets of indices, while the sets being covered are subsets of the group. The proof explicitly checks coverage after selecting the two sets of indices. The counting inequality then uses only their disjointness and their inclusion in the original index set.

## Guide, terms, and decomposition

- `manuscript/GUIDE.md` §3 says to put both a proof and a Lean remark after an item. It could say explicitly that for a proved item the proof comes first, as the finished chapters already do.
- `manuscript/terms.md` needed entries for 被覆数, 正規化 and 正規化した被覆数, and the content sense of 左不変 and 左不変性. The existing left-invariance entry concerns measures and names a measure field, so the new row names the content predicate. I found no issue requiring a change to an existing row.
- `DECOMPOSITION.md` could clarify that the Lean-support marking on `neighborhoodTails` applies to the Lean definition. The mathematical ranges it represents need to be given locally to apply the cluster theorem and use separation. The mathematics and the downstream interfaces agree with the source.

## Checks

`python3 checks/check_manuscript.py` exited successfully.

```text
7 chapter file(s), 78 numbered item(s), 0 error(s)
```

`wc -l manuscript/07-covering-numbers.md` reported 185 lines, including blanks and fenced-div markers. Lean declarations were checked against the local source text. The working copy has no Lean build.

| Part | Most likely error and what I checked |
| --- | --- |
| Cover counts and refinement | A union proof could count a translate twice, or composition could reverse the order of the group factors. I checked the disjointness condition on the selected indices, the direction of each cardinality bound, the inverse translate in the invariance proof, and the factor order in $a(bu)=(ab)u$. |
| Normalization | An empty reference compact would give division by zero, and an upper bound that depended on $U$ would fail to supply the input of Theorem 4.6. I checked positivity from Lemma 7.2 and the cancellation of the exact factor $N(K_0,U)$ in the refinement bound. I checked the two sample ratios by verifying the covers and their lower bounds. |
| Choice of indices and transfer | Independent approximations of the coordinates would leave the union laws unjustified. I checked the finite-intersection witness including the empty subfamily, the use of one $U$ for both expressions in each comparison, and the three-coordinate test in the separating range for disjoint additivity. |
| Lean correspondence and later use | A stronger or weaker statement could be attached to the wrong declaration. I compared all eight hypotheses and conclusions or defining formulas to the source and checked that the two final interfaces match their uses in `Haar/Basic.lean`. |
| References and format | Planning IDs could accidentally pass for unrelated manuscript numbers. I matched the citations to the attributes in the finished chapters by Lean name and ran the format checker. It reported no errors. |
| Glossary and file scope | Reusing a measure field for the content predicate or replacing a row would break the glossary mapping. I checked the three appended rows against the chapter and their Lean declarations. The edits were confined to the chapter, the appended rows, and this report. |
