# Decomposition of the Haar theorem

## Route and sources

Use **normalized covering numbers for existence** and **finite rectangle comparison for uniqueness**. Count the fewest left translates of a small identity neighborhood needed to cover a compact set. Divide by the count for a fixed compact neighborhood of the identity. A simultaneous cluster value gives a left-invariant content. For disjoint compacts, a sufficiently small translate cannot meet both, which gives additivity. Take suprema of content over compact subsets of open sets and then infima over open supersets to obtain an outer measure. The splitting criterion gives its restriction to Borel sets. The two formulas give regularity, and the extended mass of the reference compact is at least one.

For uniqueness, turn a finite translate cover of a compact set into a disjoint Borel partition. Pair each cell with a translate of a second compact set. Counting the rectangles by their two coordinates gives an inequality. Apply it twice with the same identity neighborhood and the measures exchanged. Cancel the neighborhood masses and use outer regularity to compare the two measures on compact sets. The two regularity formulas then propagate the comparison to Borel sets.

The covering and extension arguments follow the Weil-style compact-content construction attributed to P. R. Halmos, *Measure Theory* (1950), Chapter X, §§53–54, in the pinned Mathlib sources. The existence file flags the compact-set equality in Step 9 of Jonathan Gleason's exposition. Layer 6 uses the lower bound on compact mass and needs no continuity condition on the content. Mathlib's integral comparison motivates exchanging the coordinates in the finite argument, which is derived locally. The external texts were identified through the local sources. [Covering construction](.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Haar/Basic.lean) · [Compact contents](.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Content.lean) · [Integral comparison](.lake/packages/mathlib/Mathlib/MeasureTheory/Measure/Haar/Unique.lean)

| Alternative | Trade-off for the lowest reader |
| --- | --- |
| Cartan-style construction or a positive functional with Riesz representation | Continuous cutoffs and the passage from a functional to a Borel measure add preparation. Compact covers expose additivity and the two regularity formulas directly. |
| Uniqueness by Tonelli | Integration and a justified interchange on the chosen product domain add prerequisites. The rectangle proof uses only section masses and finite additivity, on the original group. |
| Uniqueness directly from covering counts | Counting a finite cover gives an upper bound on mass and can count overlaps. Finite sections give the complementary estimate using the regularity of the given measures. |

## Layers and numbering

Names are in namespace `Haar` unless qualified. IDs such as **3.2** are planning references. **D** marks a definition, **M** a numbered result in an included layer of the Japanese text, and **S** a supporting declaration whose justification goes inside a proof or an unnumbered passage. Each numbered item in the text traces to one Lean declaration. Definitions used only for Lean are marked as such. The tables follow the proved Lean declarations in layers 1–9. The Uses column gives immediate mathematical inputs. Background operations and defining fields are implicit where clear.

### 0. Starting background

Use ordinary sets and functions, elementary logic and induction, finite sums, natural-number minima, elementary algebra, real completeness, and the topology and ε–δ analysis of metric spaces. Use classical choice in its usual selection form. Layer 4 states Zorn's lemma as a set-theoretic principle and proves the application it needs. Introduce group axioms in layer 5.

**Estimate** — 0 Lean lines and 0 separate pages. The notation review is included in layers 1 and 5.

### 1. Compactness and local compactness

Pass from metric spaces to open sets, neighborhoods and continuity in arbitrary spaces. Develop compactness by open covers and construct the compact neighborhoods and finite compact pieces used later.

**File** — `Haar/Topology/Compact.lean`. **Measured** — 383 nonblank Lean lines. **Estimated** — 5–8 pages. The filter bridge, compact shrinking and the finite compact cover account for most of the Lean work.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 1.1 | S | `mem_nhds_iff_open_subset` | A set is a neighborhood of a point exactly when it contains an open neighborhood of that point. | Filter and topology definitions |
| 1.1b | S | `filter_empty_mem_iff_bot` | A filter contains the empty set exactly when it is the bottom filter. | Filter fields and order |
| 1.1a | D (Lean support) | `filterOfFip` | The supersets of finite intersections of a family, with a fixed set included in each intersection, form a filter. | Filter fields and finite intersections |
| 1.1c | S | `filterOfFip_neBot` | The filter is proper if each finite intersection with the fixed set is nonempty. | 1.1a, 1.1b |
| 1.1d | S | `clusterPt_iff_open_inter` | A point is a cluster point of a filter exactly when each of its open neighborhoods meets every member of the filter. | 1.1, 1.1b, filter infimum |
| 1.2a | S | `compact_subcover_of_filter` | Filter compactness gives a finite open subcover for any index type. | 1.1a, 1.1c, 1.1d |
| 1.2 | S | `compact_iff_openCover` | Lean's filter-based compactness agrees with the finite-open-subcover property used as the definition in the text. Lean quantifies over index types in the universe of the space. | 1.1b, 1.1d, 1.2a |
| 1.3 | S | `compact_subcover` | An indexed open cover of a compact set admits a finite subcover, with independent universes for the index type and the space. | 1.2a |
| 1.4 | S | `compact_empty` | The empty set is compact. | 1.2 |
| 1.5 | S | `compact_union` | The union of two compact sets is compact. | 1.2 |
| 1.5a | S | `compact_finset_union` | A finite union of compact sets is compact. | 1.4, 1.5, induction |
| 1.6a | S | `compact_inter_closed` | The intersection of a compact set and a closed set is compact. | 1.2, 1.3, add the complement to the cover |
| 1.6 | S | `compact_closedSubset` | A closed subset of a compact set is compact. | 1.6a |
| 1.7 | S | `compact_image` | A continuous image of a compact set is compact. | 1.2, 1.3, pull back the open cover |
| 1.7a | S | `isOpen_of_open_subsets` | A set is open if each of its points lies in an open subset of it. | Open-union axiom |
| 1.7b | S | `open_finset_inter` | An intersection of finitely many open sets is open. | Topology fields, induction |
| 1.8 | M | `compact_isClosed` | A compact set in a Hausdorff space is closed. | 1.3, 1.7a, 1.7b, separate an outside point from each point of the compact set |
| 1.9 | D (Lean support) | `CompactSet` | A set bundled with a compactness proof. | Compactness vocabulary |
| 1.9a | S | `isOpen_interior` | The interior of a set is open. | Interior definition, open-union axiom |
| 1.9b | S | `interior_subset` | The interior of a set is contained in the set. | Interior definition |
| 1.9c | S | `subset_interior_of_isOpen` | An open set is contained in its interior. | Interior definition |
| 1.10 | S | `compact_nhds_inside_open` | A point in an open set in a locally compact space lies in the interior of a compact subset of the open set. | 1.1, local compactness field, interior definition |
| 1.11 | M | `compact_inside_open` | If $K$ is compact and $O$ is open with $K\subseteq O$, some compact $L$ satisfies $K\subseteq\operatorname{int} L\subseteq L\subseteq O$. | 1.3, 1.5a, 1.9a, 1.9b, 1.10 |
| 1.12 | M | `finite_compact_cover` | In a locally compact Hausdorff space, an open cover $(U_i)$ of compact $K$ has finitely many compact pieces $L_i\subseteq K\cap U_i$, one per selected index, with union $K$. | 1.3, 1.5a, 1.6a, 1.8, 1.9a, 1.9b, 1.10 |
| 1.13 | S | `compact_singleton` | A singleton is compact. | 1.2 |
| 1.14 | M | `product_topology_least` | Among the topologies on a two-factor product making both projections continuous there is a least one, and its open sets are exactly the sets containing an open rectangle about each of their points. `open_prod_basis` (S) is the rectangle criterion alone. | 1.7a, product and induced topologies |

For 1.2, an open cover with no finite subcover generates a proper filter from the compact set and the complements of the covering sets. The compact set is included in every generating intersection, including the empty selection. No point of the set is a cluster point of that filter. Conversely, if a proper filter containing the set has no cluster point there, choose at each point an open neighborhood disjoint from some member of the filter. A finite subcover would force an empty finite intersection in the filter. Indexing this cover by the points of the compact set explains why the universe in 1.2 suffices.

Define local compactness by the basis of compact neighborhoods supplied by Lean's class. A compact neighborhood of a point contains that point in its interior. In 1.11, take a finite cover by interiors of compact neighborhoods contained in $O$ and unite the compact neighborhoods. For 1.12, choose a compact neighborhood of each point inside one original $U_i$. Take a finite cover by their interiors, intersect the compact neighborhoods with $K$, then merge those with the same index. This produces one compact piece per selected index, as needed for countable subadditivity in 6.3.

### 2. Measurable sets and measure arithmetic

Introduce $[0,\infty]$, countable sums of nonnegative numbers, σ-algebras, Borel sets and measures. Show how to use finite partitions and the approximation operations used later. On paper a measure is a function on its σ-algebra.

**File** — `Haar/Measure/Basic.lean`. **Measured** — 407 nonblank Lean lines. **Estimated** — 5–8 pages. Most formal work is the comparison of finite subsums with `tsum`, followed by reindexing finite families and working with the Borel generator.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 2.1a | S | `finset_eventually_atTop` | A property holds eventually in the finite-set inclusion filter exactly when it holds on all supersets of some finite set. | Filter fields and order |
| 2.1b | S | `ennreal_hasSum_iff_rays` | Finite subsums converge to a value exactly when they eventually pass every upper and lower ray test about it. | 2.1a, summation and order-topology definitions |
| 2.1c | S | `ennreal_hasSum_finset_sup` | The supremum of the finite subsums satisfies the convergence tests. | 2.1b, finite sums and order bounds |
| 2.1d | S | `ennreal_eq_finset_sup_of_hasSum` | Any limit of the finite subsums is their supremum. | 2.1b, finite sums and order bounds |
| 2.1e | S | `ennreal_finset_sup_eq_sum_of_support` | If the summands vanish outside a finite set, the supremum of the subsums equals the sum over that set. | Finite sums and order bounds |
| 2.1 | M | `ennreal_finset_sums_converge` | For an arbitrary index type, the finite subsums of nonnegative extended reals converge, in the sense of the two ray conditions, to the supremum of the finite subsums, and to no other value. `ennreal_tsum_eq_finset_sup` (S) identifies Lean's `tsum` with that supremum. | 2.1a, 2.1c–2.1e, summation definition |
| 2.1f | S | `ennreal_tsum_mono` | A termwise inequality implies an inequality of sums of nonnegative extended reals. | 2.1, finite sums |
| 2.1g | S | `ennreal_tsum_eq_range_sup` | For a sequence indexed by the natural numbers, the sum equals the supremum of its initial partial sums. | 2.1, cofinality of the initial segments |
| 2.1h | S | `ennreal_tsum_eq_sum_of_support` | A family vanishing outside a finite index set sums to the sum over that set. | 2.1, 2.1e |
| 2.2 | S | `ennreal_add_sup` | Addition by a fixed extended nonnegative number preserves suprema of nonempty families. | Extended arithmetic and order bounds |
| 2.3a | D (Lean support) | `ennreal_scale_orderIso` | Multiplication by a positive finite scalar is an order isomorphism with inverse given by multiplying by its reciprocal. | Extended arithmetic and multiplication by the inverse scalar |
| 2.3 | S | `ennreal_scale_bounds` | Multiplication by a positive finite scalar preserves indexed infima and suprema. | 2.3a, order bounds |
| 2.4 | M | `borel_le_of_opens` | A σ-algebra containing every open set contains all Borel sets. | Generated σ-algebra and Borel definitions |
| 2.5 | S | `measurable_open` | Open sets are Borel. | Generated σ-algebra and Borel definitions |
| 2.6 | S | `measurable_compact` | Compact sets in a Hausdorff space are Borel. | 1.8, 2.5, complements |
| 2.13 | S | `measurable_preimage_continuous` | A continuous map pulls Borel sets back to Borel sets. | 2.4, 2.5, continuity and σ-algebra closure under inverse images |
| 2.7 | S | `measure_fin_partition` | The mass of a disjoint measurable union indexed by $\operatorname{Fin}(n)$ is the sum of the masses of its pieces. | 2.1h, countable additivity, padding by empty sets |
| 2.8a | D (Lean support) | `pairSequence` | The sequence has its first set at zero and its second set at each positive index. | Natural-number indices |
| 2.8b | S | `measurable_union_pair` | The union of two measurable sets is measurable. | 2.8a, countable union field |
| 2.8c | S | `measurable_sdiff_pair` | The difference of two measurable sets is measurable. | 2.8b, complements |
| 2.8g | S | `measurable_inter_pair` | The intersection of two measurable sets is measurable. | 2.8c, complements |
| 2.8d | S | `measurable_finset_union` | A finite union of measurable sets is measurable. | 2.8b, induction |
| 2.14a | S | `measure_disjoint_union` | The mass of the union of two disjoint measurable sets is the sum of their masses. | 2.7, 2.8a |
| 2.14 | S | `measure_mono_on_measurable` | For nested measurable sets, the smaller has at most the mass of the larger. | 2.8c, 2.14a, decompose the larger into the smaller and the difference |
| 2.8e | S | `measure_union_le_on_measurable` | The mass of the union of two measurable sets is at most the sum of their masses. | 2.8c, 2.14, 2.14a |
| 2.8f | S | `measure_finset_union_le` | The mass of a finite union of measurable sets is at most the sum of their masses. | 2.8d, 2.8e, induction |
| 2.8 | S | `measure_fin_cover_le` | The mass of a measurable set covered by a family of measurable sets indexed by a finite subset of any index type is at most the sum of their masses. | 2.8d, 2.8f, 2.14 |
| 2.9 | S | `exists_measure_of_measurable_values` | A function with value zero at the empty set and countable additivity on disjoint measurable sequences gives a measure agreeing with it on measurable sets. Lean representation adapter. | `Measure.ofMeasurable`, `Measure.ofMeasurable_apply` |
| 2.10 | S | `measure_ext_on_measurable` | Measures agreeing on all measurable sets are equal. Lean representation adapter. | `Measure.ext` |
| 2.11 | S | `measure_zero_apply` | The zero measure assigns mass zero to every set. | Zero instance and evaluation |
| 2.12 | S | `measure_scale_apply` | Scaling a measure by a finite nonnegative scalar multiplies its value on every set by that scalar. | Scalar action and evaluation equations |

For 2.1, order finite index sets by inclusion and use the defining neighborhood test for convergence of their sums. Read that test from the interval neighborhoods of the extended nonnegative reals, with only a lower bound needed at infinity. Every sum lies below or at the supremum, and any lower bound strictly below it is exceeded by some finite sum and hence by all larger finite sums. Initial segments of the naturals are cofinal among the finite index sets. For 2.13, the sets whose inverse images are Borel form a σ-algebra containing the opens.

### 3. The outer-measure criterion

Introduce an outer measure as a monotone, countably subadditive function on all sets with value zero at the empty set. Show how splitting sets provide a σ-algebra and how countable additivity follows on a σ-algebra of splitting sets.

**File** — `Haar/Measure/Caratheodory.lean`. **Measured** — 213 nonblank Lean lines. **Estimated** — 3–5 pages. The disjoint-union splitting argument and the passage to general countable unions are the main proof blocks.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 3.2 | D | `SplitsOuter` | A set $A$ splits an outer measure $m$ if $m(E)=m(E\cap A)+m(E\setminus A)$ for every test set $E$. | Outer-measure vocabulary |
| 3.1a | D (Lean support) | `initialUnion` | The union of the first $n$ terms of a sequence of sets. | Indexed unions |
| 3.1b | S | `initialUnion_zero` | The union of the first zero terms is empty. | 3.1a |
| 3.1c | S | `initialUnion_succ` | Increasing the length from $n$ to $n+1$ adjoins the set at index $n$. | 3.1a |
| 3.1d | D (Lean support) | `disjointPiece` | The piece at index $n$ consists of points in that set outside its predecessors. | 3.1a |
| 3.1e | S | `disjointPiece_pairwise` | The successive differences are pairwise disjoint. | 3.1d, order of natural numbers |
| 3.1f | S | `iUnion_disjointPiece` | The successive differences have the same union as the original sequence. | 3.1d, least index containing each point |
| 3.3a | S | `splitsOuter_partialSum` | Splitting by the first $n$ disjoint pieces gives an equality with their partial sum and the mass of the remainder outside their union. | 3.1b, 3.1c, 3.2, induction |
| 3.1 | S | `outer_subadditive` | An outer measure is countably subadditive for arbitrary sequences. | 2.1f, 3.1d–3.1f, disjoint-family subadditivity and monotonicity fields |
| 3.1g | S | `outer_union_le` | The outer mass of a two-set union is at most the sum of the masses. | 2.1h, 3.1, pad by empty sets |
| 3.2a | S | `splitsOuter_of_le` | To prove splitting, it suffices to bound the sum of the two cut masses by the mass of the test set. | 3.1g, 3.2 |
| 3.4a | S | `splitsOuter_empty` | The empty set splits. | 3.2, outer-measure zero field |
| 3.4b | S | `splitsOuter_compl` | The complement of a splitting set splits. | 3.2, exchange the two terms |
| 3.4c | S | `splitsOuter_inter` | The intersection of two splitting sets splits. | 3.1g, 3.2, 3.2a |
| 3.4d | S | `splitsOuter_union` | The union of two splitting sets splits. | 3.4b, 3.4c, De Morgan's law |
| 3.4e | S | `splitsOuter_initialUnion` | Every finite prefix union of a sequence of splitting sets splits. | 3.1b, 3.1c, 3.4a, 3.4d, induction |
| 3.3 | S | `splitsOuter_disjointUnion` | A countable disjoint union of splitting sets $A_i$ splits, and the outer mass of its intersection with $E$ is $\sum_i m(E\cap A_i)$. | 2.1g, 2.2, 3.1, 3.2a, 3.3a, monotonicity |
| 3.4f | S | `splitsOuter_iUnion` | A countable union of splitting sets splits. | 3.1d–3.1f, 3.3, 3.4b, 3.4c, 3.4e |
| 3.4 | M | `exists_split_sigmaAlgebra` | There is a σ-algebra whose measurable sets are exactly the splitting sets. | 3.2, 3.4a, 3.4b, 3.4f |
| 3.5 | M | `measure_of_outer` | If each set in a prescribed σ-algebra splits $m$, a measure agrees with $m$ on that σ-algebra. | 3.3 with the union as test set, zero field, 2.9 |

For 3.3, let $S=\bigcup_i A_i$. Repeated splitting gives $m(E)\ge\sum_{i<n}m(E\cap A_i)+m(E\setminus S)$. Take the supremum over $n$ and bound $m(E\cap S)$ by the series using subadditivity. Subadditivity on the two pieces gives the reverse splitting inequality. To obtain the sum equality, apply the partial-sum bound again with $E\cap S$ as the test set. Its remainder is empty, so no cancellation at infinity is needed. For 3.4, complements swap the two terms of a split. For intersections, split by $A$ and then split $E\cap A$ by $B$. Subadditivity combines the two terms making up $E\setminus(A\cap B)$ and supplies the reverse inequality for the whole split. Disjointify a general countable union by successive differences. Layer 6 uses Borel generation to check the premise of 3.5.

### 4. Simultaneous real cluster values

Choose one cluster value for all coordinates of the normalized covering ratios. The finite-coordinate statement uses arbitrary tails and keeps the presentation independent of nets and product compactness.

**File** — `Haar/Topology/Pointwise.lean`. **Measured** — 170 nonblank Lean lines. **Estimated** — 3–5 pages. Count the proof of the chain condition, the maximal-family rules, the real limit and the simultaneous test.

State **Zorn's lemma** as a principle of classical set theory. A partially ordered set in which every chain has an upper bound has a maximal element. In the application the partially ordered set is the family of extensions of the given family with the finite-intersection property. The starting family bounds the empty chain. Lean's set-inclusion form `zorn_subset_nonempty` handles that case by taking the starting member as an argument.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 4.1 | D | `HasFiniteIntersections` | Every finite subfamily, including the empty one, has a common point. | Finite sets |
| 4.2 | S | `chain_union_fip` | The union of a nonempty inclusion chain of finite-intersection families has the finite-intersection property. | 4.1, among finitely many chosen chain members one contains all the others |
| 4.3 | S | `exists_maximal_fip` | A given finite-intersection family extends to a maximal one. | 4.1, 4.2, `zorn_subset_nonempty` |
| 4.3a | S | `mem_of_meets_finite_intersections` | A set meeting every finite intersection of a maximal family belongs to the family. | 4.1, maximality, adjoining a set |
| 4.4 | S | `maximal_fip_rules` | A maximal such family is closed under supersets and finite intersections and contains either each set or its complement. | 4.1, 4.3a |
| 4.5 | D | `IsPointwiseCluster` | For each prescribed tail, finite set of coordinates and positive error, one index in the tail approximates the proposed point on all those coordinates to that error. | Finite sets and real absolute value |
| 4.5a | S | `exists_real_cluster` | For one bounded real coordinate, the supremum of the qualifying thresholds lies in the bounding interval, and every strict error test about it belongs to the maximal family. | 4.1, 4.4, real least upper bounds |
| 4.6 | M | `exists_pointwise_cluster` | A family of real tuples with each coordinate in some interval $[0,b_j]$ has a pointwise cluster value in those intervals along any family of tails with the finite-intersection property. | 4.1, 4.3, 4.5, 4.5a |

For 4.3a, adjoining a set that meets every finite intersection preserves the property, so maximality forces membership. In 4.4, supersets of members and finite intersections satisfy this test. If adjoining $A$ fails the test, a finite intersection of old members lies in its complement. Given a maximal family $\mathcal F$, take the supremum $h_j$ of thresholds $a$ with $\{i:a\le f(i)_j\}\in\mathcal F$ in 4.5a. The threshold $0$ qualifies, and thresholds greater than $b_j$ give the empty set. A qualifying threshold above $h_j-\varepsilon$ and the complement of the test at $h_j+\varepsilon$ put the strict $\varepsilon$-test in $\mathcal F$. For 4.6, extend the tails to a maximal family, apply 4.5a to each coordinate, and intersect the finitely many tests with the prescribed tail to get one witness index.

### 5. Compact sets in a topological group

Introduce groups, continuity of their operations, and the class in the two Haar theorems. Obtain the finite translate covers and uniform thickenings used in the proofs.

**Files** — `Haar/Topology/Group.lean` and `Haar/Measure/Regularity.lean`. **Measured** — 209 nonblank Lean lines (184 and 25, respectively). **Estimated** — 4–6 pages. Most of the work is uniform thickening and its separation corollary.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 5.1 | D | `leftTranslate` | $gA$ is the image of $A$ under $x\mapsto gx$. | Group multiplication |
| 5.2 | D | `setProduct` | $AB$ consists of the products $ab$ with $a\in A,\ b\in B$. | Group multiplication |
| 5.3 | D | `SymmetricOpenOne` | A symmetric open identity neighborhood contains $1$ and is stable under inversion. | Topological group vocabulary |
| 5.4b | S | `leftTranslate_eq_preimage` | The image $gA$ equals the inverse image of $A$ under left translation by $g^{-1}$, for every set $A$. | 5.1, group laws |
| 5.4d | S | `exists_mul_rectangle` | If $ab$ lies in an open set, there are open neighborhoods of $a$ and $b$ whose product lies in the set. | 1.14, 5.2, continuity of multiplication |
| 5.4a | S | `continuous_leftMul` | Left multiplication by any fixed group element is continuous. | 1.7a, 5.4d |
| 5.4 | D | `leftTranslateHomeomorph` | Left translation is a homeomorphism, with inverse given by left translation by the inverse element. | 5.4a for both directions, group laws |
| 5.4c | S | `isOpen_leftTranslate` | Every left translate of an open set is open. | 5.4a, 5.4b |
| 5.5 | S | `compact_leftTranslate` | A left translate of a compact set is compact. | 1.7, 5.1, 5.4 |
| 5.6 | D (Lean support) | `translateCompact` | Left translation as a function on bundled compact sets. | 1.9, 5.5 |
| 5.7 | M | `finite_translate_cover` | Finitely many left translates of a set with nonempty interior cover any compact set. | 1.3, 1.9a, 1.9b, 5.1, 5.4c |
| 5.7a | S | `finite_centered_translate_cover` | For an open neighborhood of $1$, a finite cover of a compact set can be indexed by $\operatorname{Fin}(n)$ with centers in the compact set. | 1.3, 5.1, 5.4c, finite enumeration |
| 5.8a | S | `exists_symmetric_open_one_subset` | Every open identity neighborhood contains a symmetric open identity neighborhood. | 5.3, continuity of inversion |
| 5.8 | S | `exists_sym_square_subset` | Each open identity neighborhood contains the square of a symmetric open identity neighborhood. | 5.4d at $(1,1)$, 5.8a on the intersection of the two rectangle factors |
| 5.9a | S | `exists_mul_rectangles_near_one` | For $x$ in open $O$, some open neighborhoods $A$ of $x$ and $B$ of $1$ satisfy $AB\subseteq O$ and $BA\subseteq O$. | 5.4d applied in both orders |
| 5.9b | S | `exists_two_sided_thickening` | For compact $K\subseteq O$ open, one symmetric open identity neighborhood $V$ satisfies both $KV\subseteq O$ and $VK\subseteq O$. | 1.3, 1.7b, 5.8a, 5.9a |
| 5.9 | M | `exists_right_thickening` | For compact $K\subseteq O$ open, some symmetric open identity neighborhood $V$ has $KV\subseteq O$. | 5.9b, right inclusion |
| 5.10 | S | `exists_left_thickening` | For compact $K\subseteq O$ open, some symmetric open identity neighborhood $W$ has $WK\subseteq O$. | 5.9b, left inclusion |
| 5.11 | M | `exists_separating_neighborhood` | For disjoint compacts $K,L$, there is a symmetric open identity neighborhood $V$ such that no left translate of any $U\subseteq V$ meets both $K$ and $L$. | 1.8, 5.8, 5.9 applied to $G\setminus L$ |
| 5.12 | D | `IsRegularHaarMeasure` | A nonzero Borel measure invariant under inverse images by left translations, finite on compact sets, outer regular on Borel sets and compact-inner-regular on open sets. | 2.4–2.6, 2.13, 5.1, 5.4 |

For 5.7, fix $v\in\operatorname{int} V$ so that the translate by $xv^{-1}$ contains $x$. For 5.7a, index the open cover by $x\in K$ and use $xW$, which contains $x$ because $1\in W$. Select and enumerate the finite subcover with those centers.

For 5.9a, take rectangles about $(x,1)$ and $(1,x)$ in the open multiplication preimage of $O$. Intersect the two factors near $x$ and the two near $1$. For 5.9b, cover $K$ by finitely many of the neighborhoods of $x$, intersect the associated identity neighborhoods, and take a symmetric open identity neighborhood inside that intersection by 5.8a. Results 5.9 and 5.10 select the right and left inclusions. For 5.11, choose $T$ with $KT\subseteq G\setminus L$, then take symmetric $V$ with $V^{-1}V=V^2\subseteq T$. If $k=gu\in K$ and $\ell=gv\in L$ with $u,v\in U\subseteq V$, then $k^{-1}\ell=u^{-1}v\in T$, contradicting $KT\cap L=\varnothing$. This works for each $U$ in the tail specified by $V$.

In 5.12 the outer formula is $\mu(A)=\inf_{O\supseteq A,\ O\text{ open}}\mu(O)$ for Borel $A$, and the inner formula is $\mu(O)=\sup_{K\subseteq O,\ K\text{ compact}}\mu(K)$. The inverse image under $x\mapsto gx$ is the left translate by $g^{-1}$. The formulas and the five fields of the Lean structure specify the same class.

### 6. Compact content extends to a regular Borel measure

The first envelope assigns values to open sets. The second assigns values to arbitrary sets for the splitting proof. Restrict the resulting outer measure to the Borel sets and obtain the required approximation formulas and compact mass bounds.

**File** — `Haar/Measure/CompactContent.lean`. **Measured** — 325 nonblank Lean lines. **Estimated** — 5–8 pages. The main blocks are finite compact refinement, countable error budgeting and open splitting.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 6.1 | D | `CompactContent` | A finite nonnegative function on compact sets, zero on the empty set, monotone, subadditive on unions, and additive on disjoint pairs. | 1.4, 1.5, 1.9 |
| 6.2 | D | `CompactContent.openValue` | $b(U)$ is the supremum of the contents of compact subsets of any set $U$. | 6.1 |
| 6.4 | D | `CompactContent.outerValue` | $m^*(A)$ is the infimum of $b(U)$ over open supersets $U$ of $A$. | 6.2 |
| 6.2b | S | `CompactContent.mass_le_openValue` | The content of a compact subset is a lower bound on the open value. | 6.2, supremum bound |
| 6.2a | S | `CompactContent.openValue_mono` | Inclusion of sets increases the compact-content supremum weakly. | 6.2, 6.2b |
| 6.3a | S | `CompactContent.mass_finset_union_le` | The content of a finite compact union is at most the sum of the contents. | 1.5a, 6.1, induction |
| 6.3 | M | `CompactContent.openValue_subadditive` | In a locally compact Hausdorff space the open value of a countable union of open sets is at most the sum of their open values. | 1.12, 2.1, 6.2, 6.2b, 6.3a |
| 6.4c | S | `CompactContent.outerValue_le_openValue` | The cost of any open superset bounds the outer value above. | 6.4, infimum bound |
| 6.4d | S | `CompactContent.le_outerValue` | A common lower bound on the costs of all open supersets bounds the outer value below. | 6.4, infimum rule |
| 6.4a | S | `CompactContent.outerValue_empty` | The outer value at the empty set is zero. | 6.1, 6.2, 6.4c, choose the empty open superset |
| 6.4b | S | `CompactContent.outerValue_mono` | Inclusion increases the outer value weakly on arbitrary sets. | 6.4c, 6.4d, inclusion of the indexing families |
| 6.5a | S | `CompactContent.exists_open_superset_lt` | If the outer value is strictly below $b$, there is an open superset whose open value is strictly below $b$. | 6.4d |
| 6.5b | D (Lean support) | `halvingRemainder` | Start with budget $\varepsilon$ and halve the remainder at each step. | Recursion on the natural numbers |
| 6.5c | S | `halvingRemainder_pos` | A positive starting budget leaves a positive remainder at every finite step. | 6.5b, positivity of halves |
| 6.5d | S | `sum_halvingRemainder_add` | The first $n$ allocations plus the remainder at step $n$ equal the starting budget. | 6.5b, induction |
| 6.5e | S | `CompactContent.outerValue_iUnion_le_add` | If the comparison sum is finite, the outer value of the union is at most that sum plus any prescribed positive budget. | 2.1, 2.1g, 6.3, 6.4c, 6.5a–6.5d |
| 6.5 | M | `CompactContent.outerValue_subadditive` | In a locally compact Hausdorff space the outer value of a countable union of arbitrary sets is at most the sum of their outer values. | 6.5e, order density and a positive gap |
| 6.6 | D | `CompactContent.outerMeasure` | Bundle the outer value using its value at the empty set, monotonicity and countable subadditivity. | 6.4a, 6.4b, 6.5 |
| 6.7 | S | `CompactContent.outerMeasure_apply_open` | On opens the outer measure agrees with the open value. | 6.2a, 6.4c, 6.4d, 6.6 |
| 6.8a | S | `CompactContent.add_openValue_le` | An upper bound on every compact test plus a fixed summand bounds the open value plus that summand. | 1.4, 2.2, 6.2, 6.2b |
| 6.8b | S | `CompactContent.mass_add_openValue_sdiff_le` | For compact $K\subseteq W$, the value $b(W)$ bounds $h(K)+b(W\setminus K)$. | 1.5, 6.1, 6.2b, 6.8a |
| 6.8 | M | `CompactContent.opens_split` | Every open set splits this outer measure. | 1.8, 3.2a, 6.4c, 6.4d, 6.6, 6.8a, 6.8b |
| 6.9a | S | `CompactContent.exists_borel_extension` | Restrict the outer measure to obtain a measure agreeing with the outer value on Borel sets. | 2.4, 3.4, 3.5, 6.6, 6.8 |
| 6.9b | S | `CompactContent.compact_outerValue_bounds` | The outer value of a compact set dominates its content and is finite. | 1.9a, 1.9b, 1.11, 6.1, 6.2b, 6.4c, 6.4d |
| 6.9c | S | `CompactContent.measure_outer_regular` | Agreement on Borel sets gives the open-superset infimum formula there. | 2.5, 6.4c, 6.4d, 6.7 |
| 6.9d | S | `CompactContent.measure_inner_regular` | Agreement on Borel sets gives the compact-subset supremum formula on opens. | 2.5, 2.6, 2.14, 6.2, 6.7, 6.9b |
| 6.9 | M | `CompactContent.exists_regular_extension` | In a locally compact Hausdorff space the content gives a Borel measure agreeing with $m^*$ on Borel sets, dominating the content and finite on compact sets, outer regular on Borel sets and compact-inner-regular on opens. | 2.6, 6.9a–6.9d |

For 6.3, each compact subset of the union is a finite union of compact pieces as in 1.12. Merging pieces with the same cover index before applying subadditivity gives a finite subsum of the open values. Take the supremum over compact subsets. For 6.5, when the sum of the outer values is finite, use 6.5a to cover each $A_n$ by an open set of cost below $m^*(A_n)+\varepsilon 2^{-n-1}$. Each allocation is half the previous remainder. Induction gives the equality of the finite expenditure plus the new remainder with $\varepsilon$. Use 2.1 and 2.1g to bound the sums and apply 6.3 to the covering union. If the union value were above the sum, choose a value strictly between them and take the gap from the sum as $\varepsilon$. The bound from 6.5e contradicts that choice. The inequality holds directly when the sum is infinite.

For 6.8b, if $K\subseteq W$ is compact, each compact $J\subseteq W\setminus K$ is disjoint from $K$ and has $K\cup J\subseteq W$. Disjoint additivity bounds $h(K)+h(J)$ by $b(W)$, where $h$ is the content. Take the supremum over $J$ using 6.8a. The empty compact is an admissible index whenever 6.8a adds a fixed value to a compact supremum. For 6.8, let $A$ be the test set, $U$ open and $W$ an open superset of $A$. For $K\subseteq W\cap U$ compact, the open set $W\setminus K$ contains $A\setminus U$. The estimate from 6.8b gives $b(W)\ge h(K)+m^*(A\setminus U)$. Take the supremum over $K$ and use $b(W\cap U)\ge m^*(A\cap U)$, then take the infimum over $W$. Subadditivity gives the reverse inequality in 3.2a.

For 6.9, the Borel sets split by 2.4 and 3.4, and 3.5 gives the measure. For a compact $K$, every open superset of $K$ has open value at least $h(K)$. The compact neighborhood $L$ from 1.11 gives $m^*(K)\le b(\operatorname{int}L)\le h(L)<\infty$. On an open $U$,
$$
\mu(U)=b(U)=\sup_{K\subseteq U,\ K\text{ compact}}h(K)
\ \le\ \sup_{K\subseteq U,\ K\text{ compact}}\mu(K)
\ \le\ \mu(U).
$$
Outer regularity on Borel sets follows from 6.4 and 6.7. These steps use the bundled measure only on Borel sets. Arbitrary test sets still occur in 6.5, 6.8 and the invariance of the *outer value* in 9.1. In existence, the inverse image of a Borel set under left translation is Borel by 2.13 and 5.4a, so the Borel restriction suffices for the invariance field.

### 7. Covering counts produce invariant content

Normalize translate counts at a fixed compact set with nonempty interior. Transfer their laws to a simultaneous cluster value. Keep the coordinates real until their nonnegativity and the content laws have been established.

**File** — `Haar/Construction/Covering.lean`. **Measured** — 381 nonblank Lean lines. **Estimated** — 6–9 pages. This includes finite cover bookkeeping, normalizing and coercing the counts, and transfer of finite equalities and inequalities.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 7.1 | D | `coverNumber` | $N(K,U)$ is the infimum in $\mathbb N$ of cardinalities of finite sets of centers of left translates of $U$ covering $K$. The minimum is attained under 7.2. | 5.1, natural-number infimum |
| 7.2 | S | `coverNumber_attained` | For compact $K$ and $U$ with nonempty interior, a cover attains the minimum, every cover bounds it from above, and the count is zero exactly for the empty set. | 5.7, 7.1, natural-number minima |
| 7.3a | S | `translate_finset_cover` | Left multiplying the centers covers the translated set with at most the original number of centers. | 5.1, finite images, group laws |
| 7.3b | S | `coverNumber_translate` | Applying the cover translation in both directions preserves the least cover size. | 5.5, 7.2, 7.3a |
| 7.3c | S | `coverNumber_union_le` | Joining two least covers gives the upper bound on the least cover size of the union. | 1.5, 7.2, finite union cardinalities |
| 7.3d | S | `covers_filter_meets` | Keeping only the translates that meet the covered set still gives a cover. | 5.1, finite-set filtering |
| 7.3e | S | `coverNumber_separated_le` | If no translate meets both compacts, their counts sum to at most the union count. | 1.5, 7.2, 7.3d, cardinality of disjoint finite subsets |
| 7.3 | M | `coverNumber_laws` | For compact $K,L$ and $U$ with nonempty interior, the count is monotone in the compact set, left invariant, subadditive on unions and additive on the pair when no translate of $U$ meets both. | 7.2, 7.3b, 7.3c, 7.3e |
| 7.4a | S | `refine_finset_cover` | Forming ordered products of the centers of two covers gives the refined cover, with at most one center per pair. | 5.1, group associativity, finite products and images |
| 7.4 | M | `coverNumber_refinement` | For compacts $K,L$ with $L$ of nonempty interior and $U$ of nonempty interior, $N(K,U)\le N(K,L)N(L,U)$. | 7.2, 7.4a |
| 7.5 | D | `normalizedCover` | For a reference compact $K_0$ and symmetric open identity neighborhood $U$, $f_U(K)=N(K,U)/N(K_0,U)$ in the reals. | 7.1 |
| 7.6a | S | `neighborhood_interior` | Each neighborhood index has nonempty interior. | 1.9c, 5.3 |
| 7.6b | S | `reference_count_pos` | The count for the reference compact with interior is positive at each neighborhood index, also as a real number. | 1.9b, 7.2, 7.6a |
| 7.6 | S | `normalizedCover_bounds` | If $K_0$ has nonempty interior, $f_U(K)\in[0,N(K,K_0)]$ and $f_U(K_0)=1$ for every index $U$. | 7.4, 7.5, 7.6b, ordered real arithmetic |
| 7.6c | S | `normalizedCover_laws` | The count laws pass to ratios with their common positive denominator. | 7.3, 7.5, 7.6a, 7.6b, ordered real arithmetic |
| 7.7a | D (Lean support) | `neighborhoodTails` | For each symmetric open identity neighborhood $V$, take the tail of symmetric open identity neighborhoods contained in $V$. | 5.3, set inclusion |
| 7.7b | D (Lean support) | `wholeNeighborhood` | The whole group is an index in the family of symmetric open identity neighborhoods. | 5.3, whole-space axiom |
| 7.7 | S | `neighborhood_tails_fip` | The symmetric open identity neighborhood tails have the finite-intersection property. | 1.7b, 4.1, 5.3, 7.7a, 7.7b |
| 7.9 | D | `CompactContent.LeftInvariant` | Left translates of a compact set preserve its content. | 5.6, 6.1 |
| 7.8a | D (Lean support) | `CoordinateErrorBound` | If all tested coordinates change by less than half a given tolerance, the expression changes by less than that tolerance. | Real absolute value |
| 7.8b | S | `coordinateError_const` | A constant satisfies the error bound for any test set. | 7.8a |
| 7.8c | S | `coordinateError_eval` | A tested coordinate satisfies the error bound. | 7.8a |
| 7.8d | S | `coordinateError_add` | The sum of two tested coordinates satisfies the error bound. | 7.8a, real triangle inequality |
| 7.8e | S | `cluster_comparisons` | The cluster value preserves inequalities and equalities between two expressions with a common finite error test when the comparisons hold throughout a tail. | 4.5, 7.8a, real order and addition |
| 7.8 | S | `normalized_cluster_laws` | A pointwise cluster value of the normalized counts with nonnegative coordinates gives a compact content with those real coordinates, left invariance and reference value one. Assume a Hausdorff topological group and a reference compact with nonempty interior. | 4.5, 5.6, 5.11, 6.1, 7.2, 7.5, 7.6, 7.6c, 7.7a, 7.7b, 7.8b–7.8e, 7.9 |
| 7.10 | M | `exists_normalizedContent` | In a Hausdorff topological group, every compact reference set with nonempty interior admits a left-invariant compact content of reference mass one. | 4.6, 7.6, 7.7, 7.8 |

For 7.3, combine minimizing covers for subadditivity. In the separated case, divide a minimum cover of $K\cup L$ into translates meeting $K$, translates meeting $L$, and any unused translates. The first two groups cover their respective sets and are disjoint groups of indices. For 7.4, refine each of the $N(K,L)$ translates with a copy of a single cover of $L$ by translates of $U$. The refined cover may repeat translates, which only decreases the cardinality when duplicates are removed. A fixed cover of $K$ by translates of $\operatorname{int} K_0$ would also supply a uniform bound, since the same centers cover it by translates of $K_0$. The minimum version specifies one bound and exposes the refinement argument. The denominator is positive because $K_0$ is nonempty.

For 7.8, the expressions compared are constants, single coordinates and sums of two coordinates. Test all the required coordinates at once. A strict gap between the cluster expressions gives a tolerance of half the gap on each expression by 7.8e. The errors in the two expressions together are strictly smaller than the gap. Treat an equality as two weak inequalities. Apply this comparison to the laws for the normalized ratios from 7.6c. Use the tail from 5.11 for disjoint additivity and the whole-group tail for the other laws. For 7.10, first use 4.6 with bound $N(K,K_0)$ at coordinate $K$, then bundle the resulting nonnegative real values in $\mathbb R_{\ge 0}$. This chooses one content without requiring a countable neighborhood basis or convergence of the full family.

### 8. Finite rectangle comparison proves proportionality on compacts

Compare masses using two finite sums over Borel cells. Apply the bound with one common neighborhood to remove its masses from the comparison.

**File** — `Haar/Uniqueness/Rectangles.lean`. **Measured** — 398 nonblank Lean lines. **Estimated** — 4–6 pages. The largest block constructs the measurable pattern partition and reindexes the two finite sums.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 8.3a | D | `rectanglePatternCell` | The cell in the right ambient set consists of points whose memberships in the right sides give the specified pattern. | Finite sets and membership |
| 8.3b | S | `rectanglePatternCell_partition` | Enumerating all patterns gives pairwise disjoint measurable cells with union equal to the right ambient set. | 2.8c, 2.8d, 8.3a, complement closure and finite enumeration |
| 8.3c | S | `rectangle_selected_mass` | In a disjoint measurable family, pad a selected subfamily with empty sets to compute the mass of its union by a finite sum. | 2.7, empty-set axioms |
| 8.3 | M | `finite_rectangle_bound` | On two measurable spaces, let $E_i$ be disjoint measurable sets and $F_i\subseteq O$ measurable, with indices in $\operatorname{Fin}(n)$. If every $y\in O$ gives a union of the $E_i$ with $y\in F_i$ of $\mu$-mass at most $b$, then $\sum_i\mu(E_i)\nu(F_i)\le b\nu(O)$ for measurable $O$. | 2.7, 8.3a–8.3c, finite double sums |
| 8.2a | S | `regular_leftTranslate` | A regular Haar measure assigns the same mass to a Borel set and its image under left translation. | 5.4b, left-invariance field of 5.12 |
| 8.1 | S | `positive_compact_mass` | A regular Haar measure on a Hausdorff Borel group gives some compact set positive finite mass. | 2.5, 2.10, 2.11, 2.14, 5.12 |
| 8.2 | S | `regular_positive_open` | A regular Haar measure on a Hausdorff topological group gives positive mass to every nonempty open set. | 1.9c, 2.5, 2.6, 2.8, 5.4c, 5.7, 8.1, 8.2a |
| 8.4a | S | `compact_translate_partition` | A finite centered translate cover gives disjoint Borel cells of the compact set by assigning each point to its first containing translate. | 2.5, 2.6, 2.8c, 2.8d, 2.8g, 5.4c, 5.7a, least finite index |
| 8.4b | S | `rectangle_section_subset` | If $W,V$ are symmetric open identity neighborhoods, $WQ\subseteq V$, $x\in gW$ and $y\in gQ$, then $x\in yV$. | 5.1–5.3, group laws |
| 8.4c | S | `compact_mass_bound_of_subset` | Under the hypotheses of 8.4, for compact $Q\subseteq V$ one has $\mu(K)\nu(Q)\le\nu(O)\mu(V)$. | 2.5–2.7, 2.8d, 2.14, 5.4c, 5.5, 5.10, 8.2a, 8.3, 8.4a, 8.4b |
| 8.4 | M | `compact_open_mass_bound` | For regular left Haar measures $\mu,\nu$ on a Hausdorff topological group, compact $K$, open $O$, and symmetric open $V\ni1$ with $KV\subseteq O$, one has $\mu(K)\nu(V)\le\nu(O)\mu(V)$. | 2.3, 5.12, 8.4c |
| 8.5a | S | `compact_open_cross_bound` | Comparing with one common identity neighborhood gives $\mu(K)\nu(L)\le\nu(O)\mu(P)$ for any open supersets $O\supseteq K$ and $P\supseteq L$. | 1.9a, 1.9b, 1.10, 2.5, 2.6, 2.14, 5.8, 5.9, 5.12, 8.2, 8.4 |
| 8.5b | S | `compact_outerRegular_inf_interior` | The mass of a compact set is the infimum over the interiors of its compact neighborhoods. | 1.9a, 1.9b, 1.11, 2.5, 2.6, 2.14, 5.12 |
| 8.5c | S | `compact_mass_mul_lower_bound` | A common lower bound on all such interior masses multiplied by a fixed finite factor also bounds the scaled compact mass below. | 1.11, 2.3, 8.5b, zero-factor case |
| 8.5d | S | `compact_cross_mass_le` | Taking both outer infima gives $\mu(K)\nu(L)\le\nu(K)\mu(L)$. | 1.9a, 1.9b, 2.5, 2.6, 2.14, 5.12, 8.5a, 8.5c |
| 8.5 | M | `compact_cross_mass` | For regular left Haar measures $\mu,\nu$ on a locally compact Hausdorff topological group and compact $K,L$, $\mu(K)\nu(L)=\nu(K)\mu(L)$. | 8.5d in both measure orders |

For 8.1, zero mass of the whole group would give zero on every Borel set by monotonicity. Inner regularity then yields a compact of positive mass when the measure is nonzero. For 8.2, cover that compact by finitely many left translates of the nonempty open set. Their equal masses cannot all vanish.

For 8.3, partition $O$ by the patterns $P$ of membership in the $F_i$, and call the measurable cells $D_P$. Finite additivity and distributivity give
$$
\sum_i\mu(E_i)\nu(F_i)=\sum_P\nu(D_P)\sum_{i\in P}\mu(E_i).
$$
If a cell is nonempty, evaluate the section bound at any point of it. Empty cells contribute zero, including when an inner sum is infinite, by $0\cdot\infty=0$. Thus the right side is at most $b\nu(O)$. The argument uses neither a product measure nor an integration theorem.

For 8.4c, fix a compact $Q\subseteq V$ and use 5.10 to choose a symmetric open $W\ni1$ with $WQ\subseteq V$. Take the centered finite cover from 5.7a, and use 8.4a to form the Borel cells $E_i$. The other sides $F_i=x_iQ$ are compact by 5.5 and Borel by 2.6. They lie in $O$ since $Q\subseteq V$ and $x_i\in K$. If $x=x_iw\in E_i$ and $y=x_iq\in F_i$, then $x^{-1}y=w^{-1}q\in WQ\subseteq V$. Symmetry gives $x\in yV$, so the union in 8.3 has mass at most $\mu(V)$ by monotonicity and left invariance. The rectangle sum is $\mu(K)\nu(Q)$. In 8.4, take the supremum over compact $Q\subseteq V$ by inner regularity of $\nu$. Multiplication by positive finite $\mu(K)$ preserves the supremum. When $\mu(K)=0$, the inequality holds directly.

For 8.5a, start with arbitrary open supersets $O\supseteq K$ and $P\supseteq L$. Apply 5.9 to $K,O$ and $L,P$. Intersect the two resulting symmetric open neighborhoods with a symmetric open neighborhood whose square lies in the interior of a compact neighborhood of the identity, using 5.8 and 1.10. The last neighborhood lies in its square because it contains $1$. The common neighborhood $V$ has finite mass for both measures by compact finiteness and positive mass by 8.2. Apply 8.4 in the orders $(\mu,\nu,K,O)$ and $(\nu,\mu,L,P)$ using the same $V$. Multiply the inequalities and cancel the product of the two neighborhood masses to obtain $\mu(K)\nu(L)\le\nu(O)\mu(P)$.

For 8.5b–8.5d, take the two infima over interiors of compact neighborhoods. By 1.11 these interiors form cofinal families among open supersets. Their masses are finite by compact finiteness, as are the two compact masses. For a positive finite fixed factor, pass it through the infimum using 2.3. For a zero fixed factor, use any compact neighborhood from 1.11 in the whole space to read the bound at one index. Exchange the measures in 8.5 for the reverse inequality.

### 9. Assemble the two Haar theorems

Show that invariance survives the two envelopes. Read the proportionality constant from a compact with interior and use the regularity formulas to obtain equality of measures.

**File** — `Haar/Basic.lean`. **Measured** — 130 nonblank Lean lines. **Estimated** — 2–3 pages. This includes the translation reindexings, the scale extraction and the two regularity transfers.

| ID | Kind | Declaration | Statement | Uses |
| --- | --- | --- | --- | --- |
| 9.1a | S | `CompactContent.openValue_leftInvariant` | The compact-content supremum of a left-invariant content is preserved by left translation of any set. | 1.9, 5.1, 5.6, 6.2, 7.9, reindex compact subsets by translation and its inverse |
| 9.1 | S | `CompactContent.outerValue_leftInvariant` | The outer value of a left-invariant compact content is invariant under inverse images by left translations on all sets. | 5.1, 5.4b, 5.4c, 6.4, 7.9, 9.1a, reindex open supersets by translation and its inverse |
| 9.2 | M | `exists_regularHaarMeasure` | Every locally compact Hausdorff topological group has a regular left Haar measure on Borel sets. | 1.9, 1.10, 2.11, 2.13, 5.4a, 5.12, 6.9, 7.10, 9.1 |
| 9.3 | S | `regular_eq_smul_of_compact` | In the Hausdorff Borel setting, if two regular Haar measures satisfy $\nu(K)=c\mu(K)$ on all compacts for a fixed $c\in\mathbb R_{\ge0}$ with $c>0$, then $\nu=c\mu$. | 1.9, 2.3, 2.10, 2.12, 5.12 |
| 9.4 | M | `regularHaarMeasure_unique` | On every locally compact Hausdorff topological group with its Borel structure, any two regular left Haar measures differ by a strictly positive finite scalar. | 1.9a, 1.9b, 1.10, 2.5, 2.6, 2.14, 5.12, 8.2, 8.5, 9.3 |

For 9.2, take a compact neighborhood of $1$ in the whole group using 1.10. The extended mass of this compact is at least one. Invariance on Borel sets follows by applying 9.1 to the two Borel values supplied by 6.9.

For 9.3, transfer the compact comparison to opens by taking the supremum, then to Borel sets by taking the infimum. The scalar commutes with both operations by 2.3. Equality on measurable sets gives $\nu=c\mu$.

For 9.4, choose a compact neighborhood $L$ of $1$. Its nonempty interior has positive mass for both measures and $L$ has finite mass. Set $c=\nu(L)/\mu(L)$ in the finite nonnegative reals and cancel $\mu(L)$ in 8.5 for each compact $K$. Apply 9.3 to the resulting equation $\nu(K)=c\mu(K)$.

## Estimates and candidate cuts

Lean estimates count nonblank production source lines, including representation bridges and supporting lemmas. They exclude checks. Budget about 3–10 lines for a definition, 5–20 for an elementary calculation and 20–45 for a substantial argument, with extra room for reindexing, coercions and representation work. The pinned covering and content files calibrate the two construction layers. Page estimates assume about 25–30 usable lines per Japanese PDF page, with space for displayed formulas, definitions and examples. The estimates are planning ranges.

| Cut | Prerequisites added by this point | Layers retained | Estimated pages |
| --- | --- | --- | ---: |
| After 0 (chosen) | The reader of `CONCEPT.md` §3 | 1–9 | 37–58 |
| After 1 | General topology through local compactness and finite compact shrinking | 2–9 | 32–50 |
| After 2 | Basic Borel measures and extended nonnegative sums | 3–9 | 27–42 |
| After 3 | Outer measures and their restriction by splitting | 4–9 | 24–37 |
| After 4 | Simultaneous bounded cluster values, for example from product compactness | 5–9 | 21–32 |
| After 5 | Topological groups and their compact-neighborhood arguments | 6–9 | 17–26 |
| After 6 | The regular compact-content extension | 7–9 | 12–18 |

The cuts are cumulative. State the particular incoming result required at the first retained layer and briefly recall vocabulary in the theorem statements. The cut after 3 also serves readers who know integration. A year of study only serves as a proxy for the results a reader knows.

| Layer | Initial Lean estimate | Measured nonblank Lean lines |
| ---: | ---: | ---: |
| 1 | 200–340 | 383 |
| 2 | 215–355 | 407 |
| 3 | 130–225 | 213 |
| 4 | 125–230 | 170 |
| 5 | 175–300 | 209 |
| 6 | 250–400 | 325 |
| 7 | 270–460 | 381 |
| 8 | 210–360 | 398 |
| 9 | 90–155 | 130 |
| **Total** | **1,665–2,825** | **2,616** |

The measured total counts layers 1–9. The page ranges remain estimates for the Japanese manuscript. Lean retains the layers below any eventual cut.

## Mathlib policy and Lean checks

- **Representations.** Use Lean and Mathlib types for sets, finite collections, groups, numbers, topologies, filters, Borel and measurable spaces, outer measures and measures. Their constructors, defining fields, coercions, induction principles and definitional computations are available under the exact-name check. For example, `IsTopologicalGroup` supplies continuity of the operations, `LocallyCompactSpace` supplies the compact neighborhood basis, and `Measure.m_iUnion` supplies the defining countable additivity on disjoint measurable sequences. Locally prove the consequences needed by the proof, including the compactness bridge, finite shrinkings, Borel generation and preimages, nonnegative sum identities, splitting, extensions and both Haar arguments.
- **Starting background.** Lean's `Init` logic, choice, equality and recursors are available. Review exact names for the elementary results in layer 0, order rules and representation laws. Record new approvals with their reason when the proofs are developed. The initial allowlist contains the current interface vocabulary and instances. An inferred instance such as `IsScalarTower.right` supplies representation laws. Review external data definitions and instances for mathematical work hidden in the implementation.
- **Maximality.** Allow exactly `zorn_subset_nonempty` in `Haar/Topology/Pointwise.lean`. The local proof still supplies the initial family, the upper bound for each nonempty chain and all the consequences of maximality used for the cluster value.
- **Measure representation.** Allow exactly `MeasureTheory.Measure.ofMeasurable`, `MeasureTheory.Measure.ofMeasurable_apply` and `MeasureTheory.Measure.ext` in `Haar/Measure/Basic.lean`. The packing adapter takes proofs of zero and countable additivity on the measurable sets. The other two operations read back values and prove extensionality on that domain. The construction verifies the outer measure and the splitting mathematics locally. Computing canonical all-set values of the bundled measure via `trim` is outside the proof budget. Interpret scaling via the pointwise representation and account for that bridge in layer 2.
- **Proof dependencies.** The production library excludes Mathlib's Haar proof and compact-content extension. The exact-name audit also prevents the use of imported general-topology, Carathéodory, regularity, product and integration results in place of the local steps. Some basic vocabulary modules carry substantial results transitively. Presence in the environment alone confers no permission to use their declarations.

Run `lake build`, then run `lake env lean` on each of `checks/CheckImports.lean`, `checks/CheckPolicy.lean`, `checks/CheckTruth.lean`, and `checks/CheckLayers.lean`. The import check inspects the transitive module list for known Haar-proof imports. The policy check loads private OLean data, identifies production declarations by their originating modules, and inspects constants in their types and bodies, including private declarations and references emitted by tactics or instance synthesis. It checks that the four scoped exceptions exist and are denied outside their assigned files. The check rejects local axioms, unapproved external names and missing definition or proof bodies. The placeholder list is empty and the check rejects any direct use of `sorryAx`. The audit checks direct references across all local declarations. Review of approved external definitions and their internal proof dependencies remains necessary.

All nine layers are proved. The independent truth check compares the two theorem types with proofs from Mathlib. It reports the axioms of both proofs of each theorem and requires that the production proofs depend only on `propext`, `Classical.choice` and `Quot.sound`. Its imports stay outside the production library.

The layer check verifies its module manifest against the sources and the loaded library. It rejects imports and declaration references to later layers, including references through private and generated declarations. It counts nonblank source lines and reports which lower layers are reached through declarations in the layer being measured. References to declarations in another layer end that traversal. A separate traversal follows dependencies on staged proofs across the whole production library to report their origin layers and each layer's proof status.

## Lean layout

| File | Layer and interface |
| --- | --- |
| `Haar/Topology/Compact.lean` | 1, finite open subcovers, compact closedness and compact shrinking |
| `Haar/Measure/Basic.lean` | 2, Borel generation and preimages, finite measure arithmetic and the three representation operations |
| `Haar/Measure/Caratheodory.lean` | 3, splitting σ-algebra and measure restriction |
| `Haar/Topology/Pointwise.lean` | 4, bounded simultaneous cluster values |
| `Haar/Topology/Group.lean` | 5, translates, thickenings and separation |
| `Haar/Measure/Regularity.lean` | 5, the unchanged five-field Haar predicate |
| `Haar/Measure/CompactContent.lean` | 6, compact content, its two envelopes and the Borel extension |
| `Haar/Construction/Covering.lean` | 7, normalized invariant content |
| `Haar/Uniqueness/Rectangles.lean` | 8, compact cross-mass equality |
| `Haar/Basic.lean` | 9, the existing two theorem statements and final proofs |
| `Haar.lean` | Public imports of every production file |

The import graph follows mathematical dependencies. Pointwise compactness can be built independently of the measure files. The rectangle proof can be built independently of the covering numbers and extension. `Haar/Basic.lean` assembles both branches. The assembled library proves all nine layers in this order.

## Risks, decisions and checks

| Decision | Most likely failure and what was checked |
| --- | --- |
| Nine layers and measure predicate location | Moving the predicate or the adapters could force an import cycle or change the Haar statements. The predicate is shared independently, and the truth check compared the original theorem types. |
| Compactness and finite shrinking | Shrinking could require an unproved normality or product compactness theorem. The proof uses the compact neighborhood basis and finite subcovers. Compact pieces are intersected with the closed compact set and merged by original index. |
| Separate Borel and Carathéodory layers | A cut could silently assume the extension criterion. Layer 2 starts from measures as given. Layer 3 proves the restriction of an outer measure and is a separate prerequisite boundary. The disjoint-union equality uses a test set with empty remainder to avoid cancelling infinity. |
| Borel measure adapters | Bundling could hide countable additivity or drop a value needed later. The adapter takes the full measurable-domain laws. Every bundled value above layer 6 is on a Borel set, including preimages under translations. |
| Zorn and real cluster values | A maximality appeal could hide the extension theorem for the particular families or lose the common index. The empty chain and nonempty chain cases are supplied locally, and one finite intersection includes the tail and every coordinate test. |
| Separation and normalized bounds | The order of factors or the normalization could require commutativity or an index-dependent bound. Checked $k^{-1}\ell=u^{-1}v$, cover refinement with one fixed compact reference, and positivity of the denominator. |
| Compact-content extension | Compact mass could be mistaken for the original content or the open-splitting proof could subtract infinity. Checked the compact lower bound, the finite upper bound from one compact neighborhood, and the split via two suprema and an infimum. |
| Finite uniqueness | A section bound by $yV^2$ or right invariance would leave the wrong neighborhood factor. Checked $W^{-1}Q\subseteq V$, the section bound by $yV$, and cancellation for the same $V$ with finite positive masses. |
| Final scale | The reference mass could be zero or infinite. Its compactness bounds both masses and its nonempty interior supplies positivity by 8.2. |
| Policy | An unapproved result could enter via a private declaration or the names of adapters could be allowed globally. The private proof rejection and the scope checks exercise these cases. |
| Readership and estimates | Assuming integration or quoting interface lengths as proof lengths could misstate the prerequisites. Each cut names the actual incoming results. The table records completed Lean measurements alongside the initial ranges, and the page ranges still await the manuscript. |

The strain on `CONCEPT.md` §§3–5 is the cost of the compactness bridge, extended sums and the finite partitions at the lowest reader level. Charge Lean representation work to the layer that owns it and give it manuscript space only where it helps explain the mathematics. The human fixed the prerequisites after measurement: the cut after 0, so every layer is in the text, with Zorn's lemma stated as a fact (`log/2026-12-15-prerequisites.md`).

## Changes from the drafts

- **From B** — Keep its nine-layer order, production file layout, regularity predicate and one-partition rectangle argument. Keep its separation-tail statement and cover refinement bound. The same separation argument supplies A's eventual additivity, while B's tail interface makes the precise group calculation reusable. The bound with $N(K,K_0)$ is the minimum-cover version of A's fixed-cover bound.
- **From A** — State Zorn as a principle and keep its application local. Use the three named measure adapters, the Borel-only restriction, the continuous-preimage lemma and a compact with interior to fix the final scalar. Put all three adapters in B's existing measure basics file. Retain B's exact-name policy and add file scoping and body-availability checks.
- **Additional consolidation** — Use Mathlib's compact-neighborhood-basis definition of local compactness, so no weak-to-strong equivalence is needed. Keep the open rectangle basis and omit general tube and product-compactness arguments. State finite shrinking with one piece per cover index. Remove the planned trim and measurable-hull calculations. In the splitting proof, use the intersection with the union as the test set for the sum equality.
- **Coordinator's three decisions** — All three apply. The all-set outer values remain available in the mathematics of layers 3, 6 and 9. Higher layers only use the bundled extension on Borel sets.
