# Mathematics review of Chapter 2

All 19 numbered statements agree mathematically with their Lean declarations. The 16 numbered proofs are correct and complete for the stated reader. Two Lean remarks describe only part of the correspondence. Every layer 2 dependency listed for a later layer has a usable form in the draft.

I compared [Chapter 2](manuscript/02-measures.md) with [the measure declarations](Haar/Measure/Basic.lean), using [Chapter 1](manuscript/01-compactness.md) for prerequisites and [the decomposition](DECOMPOSITION.md) for later uses. The Mathlib judgments rely on my knowledge of `MeasurableSpace`, `borel`, `BorelSpace`, `Measure`, `HasSum`, `tsum`, and the `NNReal` and `ENNReal` coercions, checked against their uses in the supplied Lean source. This was a source review. The manuscript reference checker passed with zero errors.

## Findings

### 2.1 — Imprecise Lean remark about the general `tsum` case

> Lean では、有限部分和が指定した値に収束することを `HasSum` で表し、`ennreal_hasSum_iff_rays` が本文の二つの条件との同値を示す。非零の項が有限個の場合に `tsum_def` が使う有限和も、`ennreal_finset_sup_eq_sum_of_support` により本文の上限と一致する。

Both named local bridges do what the remark says. The numbered declaration uses `tsum`, and the remark explains its finite-support case while leaving the infinite-support case implicit. `ennreal_hasSum_iff_rays` characterizes a proposed limit. To identify `tsum` with the text's sum, one also needs to know that the value used by `tsum_def` in the infinite-support case satisfies `HasSum` for this family.

**Fix.** Say that `ennreal_hasSum_finset_sup` supplies a limit for every family and `ennreal_eq_finset_sup_of_hasSum` identifies the limit used by `tsum` with the supremum. Keep the finite-support explanation. The two branches are visible in the local proof. [Draft, line 44](manuscript/02-measures.md#L44) · [Lean, line 110](Haar/Measure/Basic.lean#L110)

### 2.6 — Imprecise Lean remark about the scalar range

> Lean では、有限な正の数 $c$ を非負実数型の元として取り、積では非負拡張実数型に移して使う。この写し込みで得られる元が有限であることは `ENNReal.coe_ne_top` による。

`ENNReal.coe_ne_top` proves the finiteness assertion in the quote. The rest of the identification is implicit. In particular, a positive finite value already given in `ℝ≥0∞`, such as a compact mass in Chapter 8, must give an admissible positive coefficient in `ℝ≥0` and coerce back to the original value.

**Fix.** State that a finite extended value `a` can be taken as `a.toNNReal` and converted back by `ENNReal.coe_toNNReal`. For positive `a`, name `ENNReal.toNNReal_pos` for the positivity hypothesis. The Chapter 8 Lean proof uses both declarations in exactly this way. [Draft, line 125](manuscript/02-measures.md#L125) · [Lean, line 317](Haar/Uniqueness/Rectangles.lean#L317)

## Numbered statements and proofs

The middle column checks the declaration and its quantifiers. The last column records the proof check for each result and the definition check for each definition.

| Item | Lean correspondence | Mathematics checked |
| --- | --- | --- |
| 2.1 | `Haar.ennreal_tsum_eq_finset_sup` has arbitrary index type and no summability hypothesis. The equality has the same two sides. See the remark finding above. | Pass. Inclusion increases the finite sums. The supremum gives both strict tests, and a union of two finite index sets rules out a smaller proposed limit. At $0$ and $\infty$ the appropriate test is vacuous. For $I=\varnothing$ the only finite subsum is $0$. |
| 2.2 | `Haar.ennreal_tsum_mono` compares two families on one index type under the pointwise inequality at every index. | Pass. Addition is monotone even with infinite terms. Induction gives comparison on the same finite index set, then 2.1 gives the full comparison, including the empty family. |
| 2.3 | `Haar.ennreal_tsum_eq_range_sup` uses `Finset.range n`, exactly $0\le i<n$, with $n$ allowed to be zero. | Pass. The two inequalities follow from 2.1 and the fact that every finite set of natural numbers fits inside an initial segment. The proof supplies a segment for the empty set as well. |
| 2.4 | `Haar.ennreal_tsum_eq_sum_of_support` requires vanishing outside the chosen finite set. Zero entries inside it are allowed. | Pass. Taking $J\cup L$ keeps shared indices once. The added indices outside $J$ have value zero, so the argument also holds for $J=\varnothing$ or an infinite term inside $J$. |
| 2.5 | `Haar.ennreal_add_sup` requires `Nonempty` and allows an arbitrary extended summand $a$. | Pass. The proof subtracts only when the right supremum is finite, which bounds $a$ and every $b_i$ by a finite number. Nonemptiness is essential to bound $a$ and to exclude the empty-supremum counterexample for $a>0$. |
| 2.6 | `Haar.ennreal_scale_bounds` gives both equalities with a positive finite scalar and no nonemptiness hypothesis. See the remark finding above. | Pass. Multiplication by the reciprocal reverses the scaling and preserves order, including at $\infty$. The bounding argument covers the empty supremum $0$ and the empty infimum $\infty$. |
| 2.7 | `MeasurableSpace` stores a predicate on subsets with the same empty-set, complement, and natural-number union axioms. The predicate represents membership in $\mathcal S$. | Pass. Complement gives measurability of $X$ even when $X=\varnothing$. Repeated sets in a sequence are allowed. |
| 2.8 | `Haar.measurable_finset_union` assumes measurability only for indices in the selected finite set and concludes measurability of their union. | Pass. Enumerating the selected sets and padding by measurable empty sets proves the claim from 2.7. An empty selection gives the all-empty sequence. |
| 2.9 | `Haar.measurable_sdiff_pair` has both measurability hypotheses and concludes measurability of $A\setminus B$, with no inclusion assumption. | Pass. The complement identity has the correct order of $A$ and $B$. Complement closure and 2.8 suffice, including when the sets coincide. |
| 2.10 | `Haar.measurable_inter_pair` asserts binary intersection closure under the stated two hypotheses. | Pass. $A\cap B=A\setminus B^c$ uses only complement closure and 2.9, including if either set is empty. |
| 2.11 | Mathlib's `borel` is `MeasurableSpace.generateFrom` applied to the open sets. `MeasurableSpace.GenerateMeasurable.basic` gives inclusion of the opens, and `Haar.borel_le_of_opens` gives minimality. | Pass. The collection of candidate σ-algebras contains the full power set. Its intersection contains every open set and inherits all three axioms. |
| 2.12 | `Haar.borel_le_of_opens` takes an arbitrary σ-algebra on the topological space. Its order conclusion is inclusion of measurable-set families in the direction given in the text. | Pass. The given σ-algebra is one of the candidates intersected in the construction following 2.11. |
| 2.13 | `Haar.measurable_open` concludes measurability in an installed σ-algebra with `[BorelSpace X]`. `BorelSpace.measurable_eq` identifies it with `borel X`. | Pass. The conclusion follows from containment of the generating open sets, including the empty open set. |
| 2.14 | `Haar.measurable_compact` has exactly the Hausdorff and compactness hypotheses once the Borel structure is identified by the shared remark after 2.13 and compactness by the bridge after 1.3. | Pass. Theorem 1.9 makes $K$ closed. Its open complement is Borel by 2.13, and complement closure gives $K$ Borel. The cited proof of 1.9 handles the empty finite intersection via 1.1. |
| 2.15 | `Haar.measurable_preimage_continuous` has a continuous map and a measurable target set. Applying `BorelSpace.measurable_eq` to each space gives the stated Borel hypothesis and conclusion. | Pass. Inverse images preserve the empty set, relative complement with the correct ambient spaces, and sequence unions. Thus the target-side family is a σ-algebra, and continuity, 2.13, and 2.12 finish the proof. |
| 2.16 | `MeasureTheory.Measure` evaluates on all sets. Its restriction to measurable sets satisfies the displayed axioms by the empty-set law and `Measure.m_iUnion`. The two named local adapters give a unique bundled measure for any assignment satisfying the text's axioms. Their proof uses Mathlib's `Measure.ofMeasurable`, `Measure.ofMeasurable_apply`, and `Measure.ext`. | Pass. The additivity condition concerns every pairwise disjoint sequence of measurable sets and its measurable union. Repeated empty sets are allowed. A repeated nonempty set at two distinct indices violates the hypothesis. The Borel case fixes the domain to 2.11. |
| 2.17 | `Haar.measure_fin_partition` uses `Fin n` and pairwise disjoint measurable sets, with no requirement that the union be all of $X$. | Pass. Padding with empty sets preserves disjointness and the union. Definition 2.16 gives the series and 2.4 cuts it back to the first $n$ terms. This includes $n=0$. |
| 2.18 | `Haar.measure_mono_on_measurable` requires both sets to be measurable and the stated inclusion. | Pass. $A$ and $B\setminus A$ form a disjoint measurable decomposition of $B$ by 2.9. Adding a nonnegative mass is monotone, including when a mass is infinite. |
| 2.19 | `Haar.measure_fin_cover_le` requires measurability of $B$ and of the chosen sets, and only inclusion in the union. It has no disjointness condition. | Pass. The binary estimate removes overlap before applying additivity. The induction sums over distinct indices even when their sets repeat. In the empty case the union is empty and the cover forces $B=\varnothing$. The final monotonicity step uses the measurability of the union from 2.8. |

## Unnumbered mathematics

- **Extended arithmetic and bounds, lines 7–15.** The addition and multiplication cases are exhaustive. The distributive-law check handles the zero cases before the infinite cases. Monotonicity and the rules for empty and infinite bounds follow from the defined order and real completeness. The finite-sum versions used later follow by induction from these laws and the assumed finite-sum rules.
- **Convergence and sequence notation, lines 19–26 and 59.** Both ray tests quantify over the same extended number system. Taking the union of their two starting finite sets makes the tests simultaneous. The endpoint conventions are correct, and 2.1 establishes existence and uniqueness before the sum is used. Indices carry the terms, so equal values at distinct indices still contribute separately.
- **Sum examples, line 74.** The telescoping identity is real arithmetic on finite terms, including the empty prefix. Real convergence of $2^{-n}$ to zero gives the first supremum, and unboundedness of the natural numbers gives the second.
- **σ-algebra examples and Borel construction, lines 142–145 and 182–184.** The full and trivial σ-algebras work also on the empty space. Intersecting all candidate σ-algebras preserves the three defining conditions pointwise. An empty union gives $\varnothing$. A finite intersection of measurable sets, if used later, follows from complement closure and 2.8, with $X$ for the empty selection.
- **Borel interval example, line 215.** The complement is taken in $\mathbb R$, and its intersection with the second open ray is exactly $[0,1)$. The example uses only 2.13, complement closure, and 2.10.
- **Dirac measure, line 259.** The fixed point is in at most one member of a disjoint sequence. Applying 2.4 with an empty or singleton set of indices gives the two asserted values of the sum. The example assumes a point is available and requires no singleton to be measurable.
- **Zero measure, equality, and scaling, lines 262–273.** The zero assignment satisfies both axioms. Equality on the σ-algebra is equality of the functions in 2.16. Scaling by zero gives the zero assignment even at infinite masses. Positive finite scaling distributes through the finite subsums and commutes with their supremum by 2.6, then 2.1 identifies the scaled series. `Haar.measure_zero_apply` and `Haar.measure_scale_apply` give the claimed formulas also on all subsets in Lean.
- **Binary and finite subadditivity, lines 308–313.** Both unnumbered intermediate claims are proved there. The set difference in the binary estimate is measurable and lies in the second set. The finite induction uses monotone addition and the empty-set axiom. These intermediate claims require no finiteness of the masses.

## Later layers and references

The identifiers in `DECOMPOSITION.md` are planning IDs. The entries below use manuscript numbers for Chapter 2 and planning IDs for later layers.

| Later layer | Required Chapter 2 inputs and where they are supplied |
| --- | --- |
| 3 | Termwise sum comparison **2.2**, finite-support sums **2.4**, initial-segment sums **2.3**, and addition through a nonempty supremum **2.5**. For 3.5, **2.16** lets the reader define the measure directly on the prescribed σ-algebra once the zero and disjoint additivity laws are proved. Its remark accounts for the Lean packing call. |
| 4 | No layer 2 dependency in the Uses column. |
| 5 | Borel minimality **2.12**, Borel opens **2.13**, Borel compacts in the Hausdorff setting **2.14**, and continuous inverse images **2.15**. These allow the Borel evaluations and translation preimages in the regularity formulas. |
| 6 | General sums and prefix sums **2.1** and **2.3** for the finite-cover and budget arguments. Addition through a nonempty supremum **2.5** for 6.8a, where the empty compact gives an index. Borel minimality **2.12**, opens and compacts **2.13–2.14**, and measurable monotonicity **2.18** give the measure-domain and comparison steps of the extension. |
| 7 | No layer 2 dependency in the Uses column. |
| 8 | Finite unions, differences, and intersections **2.8–2.10** give measurable cells. For example, a membership-pattern cell is the ambient set minus the finite union of the forbidden sets, which works with zero sides. Finite additivity **2.17** applies to selections by empty-set padding. The finite-cover bound **2.19**, opens and compacts **2.13–2.14**, monotonicity **2.18**, and zero/equality at line 262 supply the mass comparisons. Scaling of bounds **2.6** supplies the positive finite cases, with zero handled by the arithmetic of lines 9–13. Those same lines supply the distributivity and $0\cdot\infty=0$ needed for empty rectangle cells. |
| 9 | The zero measure and equality on Borel values at line 262, continuous preimages **2.15**, scaling of bounds **2.6**, scalar multiplication at lines 264–270, Borel opens and compacts **2.13–2.14**, and monotonicity **2.18** cover the assembly steps. The direct Lean uses of `measure_ext_on_measurable`, `measure_zero_apply`, and `measure_scale_apply` have the stated paper counterparts. |

All backward references in Chapter 2 point to the correct kind and result. In particular, the closedness fact used in 2.14 is **Theorem 1.9** in the manuscript. The same declaration has planning ID **1.8**. Chapter 2's internal citations, including the use of 2.8 for binary unions and of 2.17 for binary disjoint additivity, have the required hypotheses at each call. There are no later chapter manuscripts in the copy whose citations can be checked.
