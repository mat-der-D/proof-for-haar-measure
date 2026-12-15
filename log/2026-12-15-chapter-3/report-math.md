# Chapter 3 mathematics audit

No wrong statements, proof gaps, or mathematical imprecision found. All seven numbered items match their Lean declarations, all five proofs are complete at the stated prerequisite level, and the chapter supplies the results that layer 6 uses.

## Numbered items and Lean correspondence

I checked the declarations in `Haar/Measure/Caratheodory.lean` and the measure adapter in `Haar/Measure/Basic.lean` by reading the source. For Mathlib's `OuterMeasure`, `MeasurableSpace`, and `Measure` representations I relied on my knowledge of Mathlib and the field applications, constructors, and adapter visible in the local Lean files. Chapter 2, Theorem 2.1 uses `Haar.ennreal_tsum_eq_finset_sup` to connect Lean's `tsum` to the sum in the text. This was a source review.

| Item | Main risk and check |
| --- | --- |
| 3.1, `MeasureTheory.OuterMeasure` | The disjointness qualification could differ. The function on all subsets, extended nonnegative codomain, zero and monotonicity fields, and subadditivity for pairwise disjoint natural-number sequences match `measureOf`, `empty`, `mono`, and `iUnion_nat`. The last field's disjointness premise is visible in both its use in `outer_subadditive` and its implementation in `CompactContent.outerMeasure`. |
| 3.2, `Haar.outer_subadditive` | A pairwise-disjointness premise could have survived in the declaration. Both statements quantify over every sequence of subsets and give the same union and sum inequality. |
| 3.3, `Haar.SplitsOuter` | Restricting the test sets would weaken the criterion. Both quantify over every subset $E$ of $X$ and use the same equality with $E\cap A$ and $E\setminus A$. |
| 3.4, `Haar.splitsOuter_of_le` | The direction and scope of the hypothesis matter. Both assume the sum of the two pieces is at most $m(E)$ for every test set $E$ and conclude that $A$ splits. |
| 3.5, `Haar.splitsOuter_disjointUnion` | The second conclusion could be weaker than the text. Both assume pairwise disjointness at distinct indices and splitting of every term, and conclude both that the union splits and that the restricted mass identity holds for every $E\subseteq X$. |
| 3.6, `Haar.exists_split_sigmaAlgebra` | Containment would be weaker than exact membership. Lean existentially quantifies over a `MeasurableSpace X` and gives the biconditional for each subset, exactly as the text does for the σ-algebra. |
| 3.7, `Haar.measure_of_outer` | The given σ-algebra and the domain of agreement must be preserved. The instance fixes the prescribed σ-algebra, the hypothesis requires every member to split, and the conclusion asserts agreement with $m$ for every member. The remark correctly explains Lean's all-subset measure representation. `Haar.exists_measure_of_measurable_values` accepts $m$ with the two laws proved in the text and gives the claimed agreement on measurable sets, via `Measure.ofMeasurable` and `Measure.ofMeasurable_apply`. |

## Proofs

| Proof | Main risk and check |
| --- | --- |
| 3.2 | The first-occurrence construction could lose points or double-count them. Every point of the original union has a least containing index and is assigned there, even when sets repeat. Each piece is contained in its original term, so monotonicity and Lemma 2.2 give the required sum bound. |
| 3.4 | Padding must preserve both the union and the sum. The two pieces have union $E$, all later terms have mass zero, and Lemma 2.4 reduces the sum to the first two terms. Antisymmetry gives the equality, including at infinity. |
| 3.5 | The passage to the full sum and recovery of equality could fail at infinity. The induction starts with $R_0=E$ and $s_0=0$. Pairwise disjointness gives $R_n\cap A_n=E\cap A_n$. The fixed remainder $E\setminus S$ lies in every $R_n$, and Lemma 2.5 applies because the partial sums are indexed by the nonempty set $\mathbb N$. Substituting $E\cap S$ into (1) gives a zero remainder and recovers the reverse bound without cancellation. |
| 3.6 | Closure under general unions could be assumed circularly. The proof first verifies empty-set and complement closure, obtains binary intersection by splitting twice and bounding the two remainder terms, and derives binary union by De Morgan's law. This suffices for the induction on finite prefixes and for each successive difference. Lemma 3.5 then applies to the disjoint pieces, whose union is the original union. |
| 3.7 | The measure law must apply on the prescribed σ-algebra. It contains the empty set and the tested union $S$. The hypothesis makes each term split, and Lemma 3.5 with $E=S$ gives exactly the countable additivity of Definition 2.16. |

## Unnumbered steps and edge cases

- The assertion 「三つ目の不等式は、集合が重なっていても成り立つ。」 is the claim proved immediately in 3.2. The finite-prefix union, remainder, partial sum, and first-occurrence pieces agree with their uses in the induction and union arguments. The two-set bounds used in 3.4 and 3.6 follow by padding with empty sets.
- In the two-point example, a nonempty union has a term of mass one, so its series is at least one by the singleton partial sum in Theorem 2.1. The empty-union case has mass zero. The test $E=X$ gives $1\ne 2$ for the singleton, and the split by $X$ itself always gives $m(E)=m(E)+0$.
- The union of zero terms is empty and the corresponding sum is zero. Finite families, including the empty family, can be padded with empty sets in the sequence arguments. Pairwise disjointness concerns distinct indices, so repeated empty terms satisfy it. Repeated nonempty terms are permitted as inputs to 3.2 and to the union proof in 3.6, where the later occurrence contributes an empty piece.
- Empty tests and empty pieces have mass zero, and the statements allow $X=\varnothing$. The empty intersection of subsets is $X$ by the convention in Chapter 1, and it splits by the same calculation as in the example. An intersection of two splitting sets that happens to be empty is also covered by the calculation in 3.6.

## Later uses and earlier references

I checked the Uses columns for layers 4–9. The direct layer 3 dependencies are all in layer 6.

| Later result | Layer 3 input available in the manuscript |
| --- | --- |
| 6.8, `CompactContent.opens_split` | Plan 3.2a is Lemma 3.4 in the manuscript. It lets layer 6 verify just the lower bound on each test set's outer mass. The criterion itself is Definition 3.3. |
| 6.9a, `CompactContent.exists_borel_extension` | Plan 3.4 and 3.5 are Theorems 3.6 and 3.7. The closing paragraph already gives the full argument. Open sets lie in the splitting σ-algebra, Theorem 2.12 puts every Borel set there, and Theorem 3.7 gives agreement on the prescribed Borel σ-algebra. |

Definition 3.1 also gives the outer-measure interface needed for the construction in plan 6.6. The arbitrary-sequence inequality of plan 6.5 implies its disjoint-sequence field.

All references to earlier numbered items have the right number and kind. Theorem 2.1 is the finite-subsum formula, Lemma 2.2 is termwise monotonicity, Lemma 2.3 is the initial-partial-sum formula, Lemma 2.4 is the finite-support formula, and Lemma 2.5 is addition through a nonempty supremum. Definition 2.7 gives the σ-algebra axioms, Theorem 2.12 is Borel minimality, and Definition 2.16 gives the measure laws and their Lean representation note. Chapter 1 supplies indexed unions and the empty-intersection convention, and Chapter 2 supplies pairwise disjointness and extended nonnegative arithmetic before any of these proofs use them.
