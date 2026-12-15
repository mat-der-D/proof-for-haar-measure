# Decomposition of the Haar theorem

## Route and sources

Use **normalized covering numbers for existence** and **finite rectangle comparison for uniqueness**. To construct the measure, count the least number of translates of a small identity neighborhood needed to cover a compact set. Normalize these counts at one compact set with interior. A simultaneous cluster value is a left-invariant content, with additivity on disjoint compacts coming from the fact that a sufficiently small translate cannot meet both. Extend by taking suprema over compact subsets of opens, then infima over open supersets. For uniqueness, compare two measures on finite families of rectangles whose pairs satisfy $x^{-1}y\in V$ for a small symmetric identity neighborhood $V$. Finite additivity bounds the comparison in the two directions. The same two regularity formulas then propagate proportionality from compact sets to all Borel sets.

The covering and extension arguments use the Weil-style compact-content construction attributed to P. R. Halmos, *Measure Theory* (1950), Chapter X, §53, in the pinned Mathlib sources. Those sources are the material consulted here. Their note about the compact-set determination error in Jonathan Gleason's *Existence and Uniqueness of Haar Measure* matters to the choice of interface. The rectangle argument below is a finite double-counting argument developed for these regularity assumptions. For comparison, the consulted Mathlib uniqueness proof uses an interchange of integrals and proves several results for weaker regularity assumptions. The maximality proof plan in layer 4 uses the choice-and-chain construction described by Johannes Hölzl in the local Mathlib chain file. [Covering construction](.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Haar/Basic.lean) · [Compact contents](.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Content.lean) · [Integral comparison](.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Haar/Unique.lean) · [Chain construction](.lake/packages/mathlib/Mathlib/Order/CompleteLattice/Chain.lean)

| Alternative | Trade-off for this document |
| --- | --- |
| Cartan-style construction with continuous test functions | It can exhibit proportionality during the construction. Function majorants, compactly supported cutoffs, and the passage from a positive functional to the stated Borel measure add preparation. Covering compact sets gives a direct explanation of additivity and of the regularization formulas. |
| Positive functional followed by a Riesz-type representation | It makes the final construction short for a reader who brings the representation theorem. Here its topological cutoffs and the construction of the measure would be part of the measured proof. The compact-content route uses only finite shrinking and a specialized outer-measure argument. |
| Uniqueness by Fubini or Tonelli | For a prepared reader, the integral argument is economical. For the lowest reader it requires integration and a justified interchange. On arbitrary groups one must also justify the measurable product or localize the calculation. The finite rectangle calculation needs finite additivity and ordinary finite sums. |
| Compare the original covering ratios directly for uniqueness | This would share more of the existence chapter. The cover bound $m(K)\le N(K,V)m(V)$ goes in one direction. The extension can also increase the initially assigned value of a compact set. Finite rectangles supply the reverse comparison via regularity and work directly with arbitrary measures in the stated class. |

The main expenditure for the lowest reader remains compactness and the construction of a Borel measure. The route trades a short appeal to product compactness for a self-contained finite-coordinate lemma, and a short appeal to an integral identity for one finite partition argument. The compact-content extension is the only extension theorem developed.

## Layers and numbering

Names are in namespace `Haar` unless qualified. An identifier such as **3.2** is a planning reference. **D** marks a definition, **M** a numbered result in the text, and **S** an auxiliary declaration whose justification fits into a proof or a short unnumbered passage. An **S** still contributes to the estimates. The last column lists local mathematical dependencies. Foundation operations in layer 0 and structure fields are implicit. Declarations in the interface files are the outputs of the layers and the definitions needed for them. Other names below are planned names.

### 0. Starting background

Use ordinary sets and functions, elementary logic and induction, finite sums, natural-number minima, elementary algebra, real completeness, and the topology and $\varepsilon$–$\delta$ analysis of metric spaces. Introduce group notation and axioms in layer 5. The choice axiom is used through its ordinary selection form. The maximality argument it supports is in layer 4.

**Estimate** — No new proof lines and about one page of background and notation included in the layer 1 and 5 estimates. No numbered declarations.

### 1. Compactness and local compactness

Pass from the metric-space notions to open sets, neighborhoods and continuity in an arbitrary space. Develop compactness only far enough to extract the finite compact pieces and neighborhoods used in the proof.

**File** — `Haar/Topology/Compact.lean`. **Estimate** — 330–540 Lean lines and 6–9 pages. The main blocks are the compactness bridge, the separation argument, and two finite-cover constructions. The text introduces open and closed sets, interior, continuity, Hausdorff separation, and local compactness here using the ordinary mathematical definitions.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 1.1 | S | `mem_nhds_iff_open_subset` | A neighborhood of a point contains an open neighborhood of that point. | Filter and topology definitions |
| 1.2 | M | `compact_iff_openCover` | Mathlib's filter-based compactness is equivalent to the finite-open-subcover property. State the latter in the main text and use the equivalence to align with Lean. | 1.1 |
| 1.3 | S | `compact_subcover` | An indexed open cover of a compact set admits a finite subcover. | 1.2 |
| 1.4 | S | `compact_empty` | The empty set is compact. | 1.2 |
| 1.5 | S | `compact_union` | Two compact sets have compact union, with the finite version by induction. | 1.2 |
| 1.6 | S | `compact_closedSubset` | A closed subset of a compact set is compact. | 1.2 |
| 1.7 | S | `compact_image` | A continuous image of a compact set is compact. | 1.2, continuity by open preimages |
| 1.8 | M | `compact_isClosed` | A compact set in a Hausdorff space is closed. Separate a point outside it from its points, then take a finite subcover. | 1.3 |
| 1.9 | D | `CompactSet` | A set with a compactness proof. | Compactness vocabulary |
| 1.10 | S | `compact_nhds_basis_iff` | In a Hausdorff space, having a compact neighborhood at each point implies having one inside each prescribed open neighborhood. For the reverse implication use the whole space. | 1.1, 1.3, 1.6, 1.8 |
| 1.11 | M | `compact_inside_open` | If $K$ is compact and $O$ is open with $K\subset O$, there is a compact $L$ with $K\subset\operatorname{int} L\subset L\subset O$. | 1.1, 1.3, 1.5, 1.9, local compactness as in 1.10 |
| 1.12 | M | `finite_compact_cover` | An open cover $(U_i)$ of a compact set $K$ has a finite subfamily and compact pieces $L_i\subset K\cap U_i$ whose union is $K$. | 1.1, 1.3–1.6, 1.8, local compactness as in 1.10 |
| 1.13 | S | `compact_singleton` | A singleton is compact. | 1.2 |
| 1.14 | S | `open_prod_basis` | A set in the product of two spaces is open exactly when it contains an open rectangle about each of its points. | Product topology definition |

For 1.1, compare the defining infimum of principal filters with the filter of sets containing an open neighborhood. For 1.2, an open cover with no finite subcover gives a nontrivial filter generated by the complements of its finite subfamilies within the compact set. No point in the set can cluster along this filter. In the other direction, if a filter containing the compact set has no cluster point there, choose at each point an open neighborhood disjoint from some filter member. A finite such cover would force the filter to contain the empty set.

For 1.10, intersect the given compact neighborhood with a relatively closed neighborhood of the point inside it. Obtain the latter by separating the point from the compact complement of the prescribed open neighborhood inside the given compact set. For 1.12, take a compact neighborhood of each $x\in K$ inside some $U_{i(x)}$, use the interiors as a cover, intersect the finitely many chosen compact sets with $K$, and group the pieces by their original index. This needs neither a general shrinking theorem for normal spaces nor partitions of unity.

### 2. Measurable sets and measure arithmetic

Introduce $[0,\infty]$, countable sums of nonnegative numbers, σ-algebras, Borel sets, and the definition of measure. Develop the elementary identities needed to compare measures and read the statement.

**File** — `Haar/Measure/Basic.lean`. **Estimate** — 280–450 Lean lines and 6–10 pages. The largest Lean blocks reconcile the finite-sum presentation with Mathlib's `tsum` and measurable-set extensionality with its all-set representation. The text presents the measure on its σ-algebra and introduces outer measures in layer 3.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 2.1 | M | `ennreal_tsum_eq_finset_sup` | A sum in $[0,\infty]$ is the supremum of all finite subsums. | Real completeness, finite sums, elementary filter vocabulary from 1.1 |
| 2.2 | S | `ennreal_add_sup` | Addition by a fixed extended nonnegative number preserves suprema of nonempty families. | Extended arithmetic, real completeness |
| 2.3 | S | `ennreal_scale_bounds` | Multiplication by a positive finite constant is an order automorphism of $[0,\infty]$, preserving infima and suprema. | Extended arithmetic |
| 2.4 | M | `borel_le_of_opens` | A σ-algebra containing every open set contains all Borel sets. | Generated σ-algebra and Borel definitions |
| 2.5 | S | `measurable_open` | Open sets are Borel. | Generated σ-algebra and Borel definitions |
| 2.6 | S | `measurable_compact` | Compact sets in a Hausdorff space are Borel. | 1.8, 2.5, closure under complements |
| 2.7 | S | `measure_fin_partition` | The mass of a finite disjoint measurable union is the sum of the masses of its pieces. | 2.1, countable additivity, padding by empty sets |
| 2.8 | S | `measure_fin_cover_le` | The mass of a measurable set covered by finitely many measurable sets is at most the sum of their masses. | 2.7, monotonicity, finite disjointification |
| 2.9 | S | `trim_cover_formula` | The value of Mathlib's trim on a set is the infimum of the costs of countable measurable covers of that set. | 2.1, representation equations for trim |
| 2.10 | S | `measure_ext_on_measurable` | Measures agreeing on all measurable sets are equal. | 2.9, the trim field, countable subadditivity from the measure's outer-measure fields |
| 2.11 | S | `measure_zero_apply` | The zero measure assigns mass zero to every set. | Zero instance and evaluation |
| 2.12 | S | `measure_scale_apply` | The value of a measure scaled by $c\in[0,\infty)$ is its value multiplied by $c$. | Scalar action and evaluation equations |

For 2.1, view finite sets ordered by inclusion and use the defining neighborhood test for convergence of their sums. Any lower order bound strictly below the supremum is exceeded by some finite sum and hence by all larger finite sums. This handles an infinite supremum as well. The needed upper and lower interval tests can be derived from the order topology of $[0,\infty]$. No rearrangement theorem for conditionally convergent series is needed.

### 3. The outer-measure criterion

An outer measure has a value on every set. Develop the splitting criterion and just the restriction to a σ-algebra for an outer measure given by measurable supersets.

**File** — `Haar/Measure/Caratheodory.lean`. **Estimate** — 230–365 Lean lines and 4–6 pages. The main blocks are the disjoint-union splitting argument and the representation-specific trim calculation.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 3.1 | S | `outer_subadditive` | An outer measure is countably subadditive for arbitrary families indexed by $\mathbb N$. | 2.1, the outer-measure fields, successive differences |
| 3.2 | D | `SplitsOuter` | A set $A$ splits an outer measure $m$ if $m(E)=m(E\cap A)+m(E\setminus A)$ for each test set $E$. | Outer-measure vocabulary |
| 3.3 | S | `splitsOuter_disjointUnion` | A countable disjoint union of splitting sets $A_i$ splits, and the outer mass of its intersection with $E$ is $\sum_i m(E\cap A_i)$. | 2.1, 2.2, 3.1, 3.2, finite repeated splitting |
| 3.4 | M | `exists_split_sigmaAlgebra` | The sets that split an outer measure form a σ-algebra. | 3.2, 3.3, complement symmetry, splitting twice, disjointification |
| 3.5 | S | `trim_le_of_superset_formula` | If $m(E)$ is the infimum of $m(A)$ over measurable supersets $A\supset E$, then $\operatorname{trim}(m)\le m$. | 2.9, the single-set measurable cover padded by empty sets |
| 3.6 | M | `measure_of_outer` | If the prescribed measurable sets split $m$ and the measurable-superset infimum equals $m$ on every set, there is a bundled measure with all-set values $m$. | 3.2, 3.3, 3.5, `Measure.mk` |

For 3.3, finite peeling shows $m(E)\ge\sum_{i<n}m(E\cap A_i)+m(E\setminus\bigcup_i A_i)$. Take the supremum over $n$ and use subadditivity on the union of the intersections. Apply splitting to $E\cap\bigcup_i A_i$ for additivity. No subtraction of possibly infinite masses occurs.

### 4. Simultaneous real cluster values

Prove just the compactness needed to use the same shrinking neighborhoods in all covering ratios at once. The statement uses finite coordinate lists and epsilon tests, so it requires no theory of nets or arbitrary compact products in the text.

**File** — `Haar/Topology/Pointwise.lean`. **Estimate** — 260–450 Lean lines and 5–8 pages. Count a separate half of this layer for choice and maximality. The rest deals with finite intersections, real bounds, and simultaneous approximation.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 4.1 | D | `HasFiniteIntersections` | Every finite list of members of the family, including the empty list, has a common point. | Finite sets |
| 4.2 | S | `chain_union_fip` | A union of an inclusion chain of finite-intersection families preserves the finite-intersection property if the chain is nonempty. | 4.1, a finite family of witnesses occupies a largest chain member |
| 4.3 | M | `exists_maximal_fip` | A given finite-intersection family of subsets of a type extends to a maximal one. | 4.1, 4.2, classical choice, the chain argument below |
| 4.4 | S | `maximal_fip_rules` | A maximal family of this kind is closed under supersets and finite intersections, and contains either each set or its complement. | 4.1, 4.3, adjoining a set or a complement |
| 4.5 | D | `IsPointwiseCluster` | For any prescribed tail, finite coordinate list and positive error, some index in the tail approximates the proposed point on that list to that error. | Finite sets and real absolute value |
| 4.6 | M | `exists_pointwise_cluster` | A family of real tuples with one closed bounded interval for each coordinate has a pointwise cluster value along a family of tails with finite intersections. | 4.1, 4.3–4.5, real least upper bounds |

For 4.3, work in the poset of extensions of the initial family. Suppose it has no maximal element. Every chain has a strict upper bound, chosen once for each chain, using 4.2 and the initial family for the empty chain. Generate chains from the empty chain by appending their chosen bound and by taking unions of families ordered by initial segment. Prove by induction that every generated chain is well ordered and that the next element after any proper initial segment $D$ is its chosen bound. Two generated chains agree up to their largest common initial segment, the union of their common initial segments. If both extend it, both have the same next element. Thus the generated chains are ordered by initial segment, and their union is generated. Appending its chosen bound gives a generated chain outside that union. Formalize this reachability argument locally, with private helpers for initial segments if needed.

For 4.6, extend the tail family to a maximal family $\mathcal F$. In coordinate $j$, take the supremum of the real thresholds $a$ for which $\{i:a\le f(i)_j\}$ belongs to $\mathcal F$. The coordinate interval bounds this supremum from both sides. A threshold just below the supremum and the complement of the threshold at $h_j+\varepsilon$ put the $\varepsilon$-test in $\mathcal F$. Intersect the finitely many tests with the prescribed tail to get a witness. This gives the compactness effect of a product of intervals without identifying a cofinal sequence at the identity.

### 5. Compact sets in a topological group

Introduce groups, continuity of their operations, and the convention for regular Haar measures. Obtain precisely the finite translate covers and uniform thickenings used by the two proofs.

**Files** — `Haar/Topology/Group.lean` and `Haar/Measure/Regularity.lean`. **Estimate** — 175–300 Lean lines and 4–6 pages. Most of the work is in the uniform thickening argument and the separation corollary. Give the product topology only to the extent that open rectangles form a basis for two factors.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 5.1 | D | `leftTranslate` | $gA$ is the image of $A$ under $x\mapsto gx$. | Group multiplication |
| 5.2 | D | `setProduct` | $AB=\{ab:a\in A,\ b\in B\}$. | Group multiplication |
| 5.3 | D | `SymmetricOpenOne` | An open identity neighborhood is symmetric when closed under inversion. | Topological group and inverse vocabulary |
| 5.4 | S | `leftTranslateHomeomorph` | A left translation and the translation by the inverse are continuous inverses. | 1.14, group axioms and multiplication continuity |
| 5.5 | S | `compact_leftTranslate` | A left translate of a compact set is compact. | 1.7, 5.1, 5.4 |
| 5.6 | D | `translateCompact` | Left translation as a function on bundled compact sets. | 1.9, 5.5 |
| 5.7 | M | `finite_translate_cover` | Finitely many left translates of a set with nonempty interior cover any compact set. | 1.3, 5.1, 5.4 |
| 5.8 | S | `exists_sym_square_subset` | Each open identity neighborhood contains the square of a symmetric open identity neighborhood. | 1.14, 5.2, 5.3, continuity of multiplication and inverse at the identity |
| 5.9 | M | `exists_right_thickening` | For compact $K\subset O$ open, some symmetric open identity neighborhood $V$ has $KV\subset O$. | 1.3, 1.14, 5.2, 5.3, multiplication continuity |
| 5.10 | S | `exists_left_thickening` | For compact $K\subset O$ open, some symmetric open identity neighborhood $W$ has $WK\subset O$. | 1.7, 5.9, inversion continuity and $(ab)^{-1}=b^{-1}a^{-1}$ |
| 5.11 | M | `exists_separating_neighborhood` | For disjoint compacts $K,L$, there is a symmetric open identity neighborhood $V$ such that no left translate of any $U\subset V$ meets both $K,L$. | 1.8, 5.8, 5.9 applied to $L^\complement$ |
| 5.12 | D | `IsRegularHaarMeasure` | A nonzero left-invariant Borel measure finite on compact sets, outer regular on Borel sets and compact-inner-regular on open sets. State left invariance using inverse images. | 1.9, 2.4–2.6, 5.1, 5.4 |

In 5.9, continuity gives a rectangle about each $(x,1)$ in the preimage of $O$. Cover $K$ by the finitely many first factors and intersect the second factors and their inverses. In 5.11, shrink so $V^{-1}V$ fits inside the neighborhood for the right thickening. Indeed two points $x,y$ in one $gU$ give $x^{-1}y\in U^{-1}U\subset V^{-1}V$.

### 6. Compact content becomes a regular Borel measure

Develop the extension used by existence. The construction first gives the intended masses of open sets, from which the regularity formulas also follow.

**File** — `Haar/Measure/CompactContent.lean`. **Estimate** — 240–390 Lean lines and 4–7 pages. Budget one proof block each for subadditivity on open sets, the outer-measure bound, the splitting test, and the regularity formulas.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 6.1 | D | `CompactContent` | A finite nonnegative mass on compact sets vanishes on the empty set, is monotone and subadditive under union, and additive on disjoint pairs. | 1.4, 1.5, 1.9 |
| 6.2 | D | `CompactContent.openValue` | $b(U)=\sup_{K\subset U,\ K\ \mathrm{compact}}h(K)$. | 6.1 |
| 6.3 | M | `CompactContent.openValue_subadditive` | The value on a countable union of opens is bounded by the sum of their values. | 1.12, 2.1, 6.1, 6.2 |
| 6.4 | D | `CompactContent.outerValue` | $m^*(A)=\inf_{A\subset U,\ U\ \mathrm{open}}b(U)$. | 6.2 |
| 6.5 | M | `CompactContent.outerValue_subadditive` | The outer value of a countable union is at most the sum of the outer values. | 2.1, 2.2, 6.3, 6.4 |
| 6.6 | D | `CompactContent.outerMeasure` | Bundle the outer value as an outer measure using monotonicity, its value at the empty set, and subadditivity. | 6.1, 6.2, 6.4, 6.5 |
| 6.7 | S | `CompactContent.outerMeasure_apply_open` | On opens the constructed outer measure agrees with the initial open value. | 6.2, 6.4, 6.6 |
| 6.8 | M | `CompactContent.opens_split` | Every open set splits the constructed outer measure. | 1.5, 1.8, 2.2, 3.1, 3.2, 6.1, 6.2, 6.4, 6.6, 6.7 |
| 6.9 | S | `CompactContent.outerMeasure_hull` | The outer measure is the infimum of its values on measurable supersets, since opens are Borel and are among those supersets. | 2.5, 6.4, 6.6, 6.7, monotonicity |
| 6.10 | M | `CompactContent.exists_regular_extension` | On a locally compact Hausdorff space the content gives a Borel measure agreeing with $m^*$ on every set, dominating the content and finite on compact sets, outer regular and compact-inner-regular on opens. | 1.11, 2.4, 2.5, 3.4, 3.6, 6.2, 6.4, 6.6–6.9 |

For 6.5, if $\sum_n m^*(A_n)$ is finite, cover $A_n$ by opens whose costs exceed $m^*(A_n)$ by at most $\varepsilon 2^{-n-1}$. Apply 6.3 to their union, then let $\varepsilon$ decrease to zero. If the sum is infinite the bound holds directly.

For 6.8, let $A$ be a test set, $U$ open, and $W$ an open superset of $A$. If $K\subset W\cap U$ is compact, any compact $J\subset W\setminus K$ is disjoint from $K$, and $K\cup J\subset W$. Hence $b(W)\ge h(K)+b(W\setminus K)\ge h(K)+m^*(A\setminus U)$. Take the supremum over $K$, then the infimum over $W$. This yields the hard splitting inequality. For 6.10, $m^*(K)\ge h(K)$ since every open superset of $K$ has $b(U)\ge h(K)$. Also $m^*(K)\le h(L)<\infty$ when $K\subset\operatorname{int}L$ and $L$ is compact. On an open $U$, $m^*(U)=b(U)\le\sup_{K\subset U} m^*(K)\le m^*(U)$.

### 7. Covering counts produce invariant content

Normalize a count of translates at a fixed compact neighborhood and take one pointwise cluster value. Invariance and the union inequalities already hold at the level of the counts, and disjoint-pair additivity eventually holds as well.

**File** — `Haar/Construction/Covering.lean`. **Estimate** — 270–460 Lean lines and 6–9 pages. The estimate includes finite cover bookkeeping, normalization and conversions, transfer of finite equalities and inequalities to a cluster point, and the compact-content package.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 7.1 | D | `coverNumber` | $N(K,U)$ is the minimum cardinality of a finite family of left translates of $U$ covering $K$. Use it for compact $K$ and $U$ of nonempty interior. | 5.1, natural-number minima |
| 7.2 | S | `coverNumber_attained` | The minimum is attained, and is positive for nonempty $K$ and zero for the empty set. | 5.7, 7.1 |
| 7.3 | M | `coverNumber_laws` | The minimum is monotone in $K$, invariant under left translation of $K$, subadditive under union, and additive on a pair if no translate meets both. | 5.1, 7.1, 7.2 |
| 7.4 | M | `coverNumber_refinement` | For compact $K,L$ with $L$ of nonempty interior, $N(K,U)\le N(K,L)N(L,U)$ for $U$ with nonempty interior. | 5.7, 7.2, composing finite covers |
| 7.5 | D | `normalizedCover` | For a compact reference $K_0$ with nonempty interior, $f_U(K)=N(K,U)/N(K_0,U)$ in the reals. | 7.1, 7.2 |
| 7.6 | S | `normalizedCover_bounds` | $0\le f_U(K)\le N(K,K_0)$ and $f_U(K_0)=1$. | 7.2, 7.4, 7.5 |
| 7.7 | S | `neighborhood_tails_fip` | On open identity neighborhoods the tails $\{U:U\subset V\}$ have the finite intersection property. | 4.1, intersection of finitely many opens containing the identity |
| 7.8 | S | `normalized_cluster_laws` | A cluster value of the normalized counts has all the content laws, left invariance, and reference value one. | 4.5, 5.6, 5.11, 6.1, 7.2, 7.3, 7.5, 7.6, elementary epsilon inequalities |
| 7.9 | D | `CompactContent.LeftInvariant` | The mass of a translated compact equals its original mass. | 5.6, 6.1 |
| 7.10 | M | `exists_normalizedContent` | Every compact reference set with nonempty interior admits a left-invariant compact content of reference mass one. | 4.6, 7.6–7.9 |

For 7.3, combine minimizing covers for subadditivity. For the reverse inequality in the separated case, split a minimizing cover of the union by which set each translate hits. For 7.4, cover $K$ by translates of $L$, then refine each using the same cover of $L$ by translates of $U$. For 7.8, each law involves finitely many compact coordinates. Use the tail given by 5.11 for disjoint additivity and the whole identity-neighborhood index set for the laws that hold at every index. Work in real coordinates until the laws are established, then bundle the nonnegative values in $\mathbb R_{\ge 0}$.

### 8. Finite rectangle comparison proves proportionality on compacts

Prove a single comparison of compact masses and open masses at an identity neighborhood. Use it twice to remove the neighborhood and obtain equality of cross products on compact pairs.

**File** — `Haar/Uniqueness/Rectangles.lean`. **Estimate** — 210–360 Lean lines and 4–6 pages. Most of the Lean work is in reindexing the two finite sums and eliminating the common neighborhood factor. There is no product measure in this layer.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 8.1 | S | `positive_compact_mass` | A nonzero measure inner regular on the whole space gives positive mass to some compact set. For regular Haar measures the mass there is finite. | 2.10–2.11, 5.12, monotonicity |
| 8.2 | S | `regular_positive_open` | A regular Haar measure gives positive mass to every nonempty open set. | 2.5, 2.8, 5.4, 5.7, 5.12, 8.1 |
| 8.3 | M | `finite_rectangle_bound` | Suppose disjoint measurable $E_i$ and measurable $F_i\subset O$ have the property that for each $y\in O$, the union of $E_i$ with $y\in F_i$ has $\mu$-mass at most $b$. Then $\sum_i\mu(E_i)\nu(F_i)\le b\nu(O)$ for measurable $O$. | 2.7, nonnegative finite double sums |
| 8.4 | M | `compact_open_mass_bound` | For regular left Haar measures $\mu,\nu$, compact $K\subset O$ open, and symmetric open $V\ni1$ with $KV\subset O$, $\mu(K)\nu(V)\le\nu(O)\mu(V)$. | 1.3, 2.3, 2.5–2.7, 5.4, 5.5, 5.10, 5.12, 8.3 |
| 8.5 | M | `compact_cross_mass` | For regular left Haar measures $\mu,\nu$ and compact $K,L$, $\mu(K)\nu(L)=\nu(K)\mu(L)$. | 1.11, 1.13, 2.3, 5.9, 5.12, 8.2, 8.4 |

For 8.3, partition $O$ by the finite membership patterns in the $F_i$. The double sum over the rectangles is
$$
 \sum_i \mu(E_i)\nu(F_i)
 = \sum_{P}\nu(D_P)\sum_{i\in P}\mu(E_i),
$$
where $D_P$ is the Borel cell for pattern $P$. Each nonempty cell has inner sum at most $b$, and an empty cell contributes zero. This is the entire interchange.

For 8.4, fix a compact $Q\subset V$. By 5.10 choose symmetric open $W\ni 1$ with $WQ\subset V$. Cover $K$ by finitely many $x_iW$ for $x_i\in K$ and make their intersections with $K$ disjoint by successive differences. Call those pieces $E_i$ and put $F_i=x_iQ\subset O$. If $x\in E_i$ and $y\in F_i$, then $x^{-1}y\in W^{-1}Q\subset V$ and $x\in yV$ by symmetry. Thus $\bigcup_{i:\,y\in F_i}E_i\subset yV$ and its mass is at most $\mu(V)$. The rectangle sum is $\mu(K)\nu(Q)$. Take the supremum over $Q\subset V$ using inner regularity of $\nu$ and preservation of suprema by multiplication by $\mu(K)$. For $\mu(K)=0$ the desired inequality holds directly.

For 8.5, take open $O\supset K$ and $P\supset L$ and one symmetric $V$ which works for both thickenings and lies in a compact neighborhood of the identity. Its two masses are finite and positive. Apply 8.4 in the order $(\mu,\nu,K,O)$ and $(\nu,\mu,L,P)$. Multiply the inequalities and cancel the two positive finite neighborhood masses to obtain $\mu(K)\nu(L)\le\nu(O)\mu(P)$. It suffices to use relatively compact $O,P$. They are cofinal among the open supersets by 1.11. Take the infima using outer regularity and the finite scalar rule, with zero factors handled directly. Swap the roles of the measures to get equality. The order of multiplication in 8.4 uses left invariance throughout, even though the thickenings are on the right.

### 9. Assemble the two Haar theorems

Show that invariance survives both extension operations. For uniqueness, determine the scale on one compact with positive finite mass and propagate it using regularity.

**File** — `Haar/Basic.lean`. **Estimate** — 95–170 Lean lines and 2–3 pages. Count the translation reindexings, positivity and scale extraction, two transfers by regularity, and the two theorem statements.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 9.1 | S | `CompactContent.outerValue_leftInvariant` | The outer value of a left-invariant compact content is invariant under inverse images by left translations. | 5.4–5.6, 6.2, 6.4, 7.9, translate both indexing families |
| 9.2 | M | `exists_regularHaarMeasure` | Every locally compact Hausdorff topological group has a regular left Haar measure. | 1.11, 1.13, 2.11, 5.12, 6.10, 7.10, 9.1 |
| 9.3 | S | `regular_eq_smul_of_compact` | If regular measures agree up to one finite positive scalar on all compact sets, they agree up to that scalar as measures. | 2.3, 2.10, 2.12, 5.12 |
| 9.4 | M | `regularHaarMeasure_unique` | Any two regular left Haar measures differ by a strictly positive finite scalar. | 2.3, 8.1, 8.5, 9.3 |

Choose a compact neighborhood of $1$ for 9.2. Its extended mass is at least one, which proves nonzeroness. For 9.4, choose $L$ with $\mu(L)>0$. Cross multiplication shows $\nu(L)>0$ by also choosing a compact of positive $\nu$-mass. Both masses of $L$ are finite. Take $c=\nu(L)/\mu(L)$ in the finite nonnegative reals and cancel $\mu(L)$ in 8.5 for each compact $K$. Supremum on opens and then infimum on Borel sets give the same scalar on every Borel set.

## Estimates and reader cuts

Lean estimates count nonblank source lines in production files, including statements and the machine-facing bridges, and excluding audit code and estimates themselves. They come from budgeting roughly 3–10 lines for a definition, 5–20 for an elementary interface or calculation, 20–45 for a substantial argument, and additional proof blocks for finite-index, coercion, and representation work. The wider ranges cover the imported interfaces whose published definitions differ from those used in the manuscript. The local covering and content sources were used as size checks, with general APIs and additive variants outside the budget. Pages assume a mathematical PDF page with roughly 25–30 usable lines, fewer when it contains displayed calculations. The ranges include introductory examples, notation, and explanation. They are planning estimates for the later measurements.

| Reader and cut | Document contents | Estimated pages |
| --- | --- | ---: |
| Second-year candidate with real and metric topology, after 0 | All nine layers. | 41–64 |
| General topology through local compactness, after 1 | Layers 2–9. Use finite compact shrinking as the elementary compact-cover argument within the assumed background. | 35–55 |
| General topology plus basic measures, before outer-measure extension, after 2 | Layers 3–9, beginning with the splitting criterion. | 29–45 |
| General topology and measure theory without integration, including the outer-measure criterion, after 3 | Layers 4–9. The specialized compactness, group geometry, and regular compact-content extension are still developed. This is one plausible cut for a third-year reader. | 25–39 |
| General topology, measure, and integration, after 3 | The same layers 4–9. Integration contributes no prerequisite or proof in this route. | 25–39 |
| Also knows simultaneous compactness and the compact-neighborhood arguments in topological groups, after 5 | Layers 6–9. Recall the Haar predicate in the theorem setup. | 16–25 |

The Lean estimate is **2,090–3,485 nonblank lines** across layers 1–9. The actual proof lengths determine the opportunity to shorten the PDF. In particular, a reader can know basic Borel measures while still needing the outer-measure criterion, which gives the additional cut after layer 2. Definitions used in the theorem statement can be recalled briefly at any cut.

## Mathlib policy and how Lean checks it

1. **Representations.** Use Mathlib's ambient group, set, number, topology and measurable-space types, its product topology, filters as Lean representations of neighborhood tests, the Borel generator, $[0,\infty]$ and its `tsum`, and the outer measure and measure structures. Apply constructors, coercions, definitional computation rules, and fields that express axioms of these representations. Examples are continuity of multiplication from `IsTopologicalGroup`, existence of compact neighborhoods from `LocallyCompactSpace`, σ-algebra closure fields, and countable additivity from `Measure.m_iUnion`. Derive the consequences used here locally. This includes the compactness bridge, compact shrinking, group thickenings, the Borel results, finite measure arithmetic, Carathéodory closure, and regular extension.
2. **Results at the starting background.** Standard logic, classical choice, quotient and extensionality principles about types and functions, elementary sets and finite combinatorics, group and ordered-field algebra, real completeness, and ordinary real or metric $\varepsilon$–$\delta$ results can be drawn from Mathlib or Lean. General-topology, infinite-sum and measure results need a local argument when they supply a step in the book. In particular, the proof uses a local finite-subsums theorem for $[0,\infty]$ and a local maximality argument from choice. Mathlib's Zorn, ultrafilter extension and product compactness theorems would hide that part of the work. Generic order and typeclass machinery can express the local argument, such as introduction and elimination rules for an infimum or supremum.
3. **The measure constructor.** Prove zero, monotonicity and subadditivity for the open-infimum formula, then construct `OuterMeasure.mk`. Prove the splitting criterion and disjoint-union equality locally, then give `Measure.mk` its outer measure, `m_iUnion` and `trim_le` fields. The latter is a representation condition. Mathlib's `OuterMeasure.trim` is the countable-cover infimum built from the function on measurable sets, extended by infinity. Unfold `trim`, `inducedOuterMeasure`, `extend` and the defining equation for `OuterMeasure.ofFunction` to expose that formula. For each measurable superset $A$ of $E$, the cover consisting of $A$ and empty sets bounds the trim at $E$ by $m(A)$. The measurable-superset formula gives `trim_le`. Conversely $m(E)$ bounds every measurable-cover cost from below by subadditivity, so computing the all-set values from measurable values also proves 2.10. The only bridge uses the defining formula for Mathlib's trim and the existing zero and scalar-action representations. `Measure.ofMeasurable` and `OuterMeasure.toMeasure` would supply results being measured here. Likewise, routine evaluation equations may express the imported representation, while facts such as `OuterMeasure.trim_eq_iInf`, `Measure.ext` and `borel_le_caratheodory` require local arguments.
4. **Dependency audit.** After `lake build`, run `lake env lean checks/CheckImports.lean` and `lake env lean checks/CheckPolicy.lean`. The first checks the production import graph for known Haar-proof modules. The second loads the private OLean environment, finds declarations by originating module, and examines constants in their types and bodies, including private helpers and references inserted by tactics or typeclass synthesis. It rejects local axioms, rejects unapproved external names, and recognizes only the explicitly staged placeholders. The checked-in allowlist contains the current interface vocabulary and instances. For each proof batch, add exact foundation or representation names as needed with a reason in that batch's log, and remove the placeholder entries whose proofs were completed. Review allowed definition and instance bodies where they could compute a mathematical answer. The audit checks direct external references from every local declaration. The semantic classification of approved constants and proof dependencies of their internal implementation remains a review responsibility.

Production code can import narrowly scoped Mathlib modules to obtain these representations and earlier mathematical results as source references. Since some representation imports already carry general theorems, absence of Mathlib's Haar imports is necessary but does not establish the proof policy. The dependency audit covers that distinction. `checks/CheckTruth.lean` stays external to the production import graph and continues to check the two theorem types against independent proofs.

## File layout

The file listed for each layer owns its numbered declarations, apart from the Haar predicate in `Haar/Measure/Regularity.lean`. The import graph follows their actual dependencies. The compactness and group files share the same compact-set type. The pointwise file can be developed independently of the measure files. The rectangle file can be developed independently of the sharp covering estimates and the extension. `Haar.lean` publicly imports each production file. All use the module system and exposed public sections specified in `PROCESS.md` §2.

`Haar/Basic.lean` remains the entry point for the two original theorem declarations. Their names, types and definition of regular Haar measure are preserved. The structure body moved verbatim to `Haar/Measure/Regularity.lean` so uniqueness can assume it while `Haar/Basic.lean` imports the uniqueness interface. The final two proofs will assemble the earlier outputs there.

## Risks, decisions and checks

| Decision | What was most likely to go wrong and what was checked |
| --- | --- |
| Normalized covering counts | A limit taken along a sequence could require a countable local basis. The pointwise statement quantifies over finite lists and arbitrary tails. Eventual disjoint additivity uses the tail from 5.11. |
| Classical choice and compactness | A short appeal to maximality or to general compactness would hide preparatory work. The plan derives the maximal family locally from choice and real least upper bounds. The chain well-order and initial-segment argument, and the filter-to-cover bridge in 1.2, are likely to be the hardest topology formalizations. |
| From compacts to opens to Borel | A compact content could be treated as the value of the final measure on each compact. The interface requires a lower bound on compact mass, which suffices for existence, and restricts the equality with the original supremum to opens. |
| Splitting and countable subadditivity | The proof could subtract $\infty$ or choose an unattainable infimum. The plans use inequalities, arbitrary summable positive errors, and the finite-sum definition of a nonnegative sum. The Lean work for sums, infinite values, and trim is a major estimate risk. |
| Finite rectangle uniqueness | Using $V^2$ for the upper bound would leave an uncontrolled ratio, or using right invariance would change the theorem. The checked section bound is inside $yV$ itself, since $W^{-1}Q\subset V$, and both neighborhood masses cancel for the same $V$. The Borel partition is finite. |
| Positive factor | Cancellation could use an infinite or zero quantity. The neighborhood is relatively compact and nonempty; 8.1–8.2 give positivity. The compact ratio uses two strictly positive finite masses. |
| Reader cut | A generic measure-theory cut could assume the splitting lemma without saying so. The cuts distinguish elementary measure theory and outer-measure construction. Knowing integration does not shorten this route. |
| Theorem and module boundary | Moving the regularity predicate could introduce a dependency cycle or change the theorem. The predicate is in an independent file and `CheckTruth.lean` checks exact type equality for both theorems. |
| Library policy | An imported theorem could enter through a private helper or tactic while the import check still passes. The policy audit loads private bodies, and a temporary use of `IsCompact.isClosed` was rejected before restoring the placeholder. |

The principal strain on `CONCEPT.md` §4 is the distance between the reader's mathematical definitions and Lean's representations of compactness, countable sums, and measures. Their bridges are counted in Lean and given short text only where needed under §5. The prerequisite cut is the human decision, after the layers have been proved and measured as specified in §3. The largest uncertainty before then is the size of the maximal-family induction and of the representation lemmas for countable sums. The interfaces establish well-formed statements. The mathematical arguments sketched here still need to be formalized.
