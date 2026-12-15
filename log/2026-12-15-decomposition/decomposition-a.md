# Haar measure proof decomposition

Use normalized covering numbers for existence and finite double counting for uniqueness. Both arguments apply to every locally compact Hausdorff group in the stated regular Borel class. The stack introduces the compactness and measure theory these two arguments need. It contains no integration layer.

## Choice of route and sources

For existence, count the translates of a small open identity neighborhood needed to cover a compact set. Divide by the count for a fixed compact set with interior. The ratios are bounded one compact set at a time. A simultaneous cluster value preserves their inequalities and the eventual additivity on disjoint compacts. From this content take a supremum over compact subsets of an open set and then an infimum over open supersets of an arbitrary set. Those two operations explain the regularity in the theorem's statement. The content bounds the resulting measure from below on compacts, which suffices for nonzeroness. Equality with the content on every compact would need an extra hypothesis.

For uniqueness, compare the two measures using the relation $y^{-1}x\in V$, for one common small symmetric identity neighborhood $V$. On a compact portion of this relation, finitely many rectangles suffice. Counting those rectangles by their two coordinates gives the two estimates that cancel the masses of $V$. This retains the central idea of exchanging the order in a Fubini proof and costs one finite partition argument. It takes no construction of integrals, product measures, or change-of-variables theory. Counting the number of translates in an ordinary cover gives an upper bound on the measure of the covered set. A cover can overlap, so that bound alone does not compare the measures in both directions.

The offline sources were three files in pinned Mathlib. Its existence and content files point to P. R. Halmos, *Measure Theory* (1950), §§53–54, for the covering and extension arguments. Its uniqueness file gives the integral comparison that motivates exchanging the two coordinates. The finite rectangle comparison below is derived here. The existence file also points to the Gleason exposition and flags the compact-content equality in its Step 9. The external texts were identified through the local sources. [Pinned Haar existence](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/MeasureTheory/Measure/Haar/Basic.lean), [pinned compact content](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/MeasureTheory/Measure/Content.lean), [pinned Haar uniqueness](https://github.com/leanprover-community/mathlib4/blob/31ce06eaadf4a200c0e1407c5f10953cf606b8f8/Mathlib/MeasureTheory/Measure/Haar/Unique.lean).

A Cartan-style comparison of positive continuous functions can make existence and uniqueness part of one construction, but it brings compactly supported cutoffs, a function comparison argument, and a passage from functionals to Borel measures into the stack. Beginning with a positive linear functional and using a Riesz-type representation would likewise require a local proof of the part of representation that does the measure construction. A direct Fubini uniqueness proof would trade the finite comparison for integration and a justified exchange on the particular product domain, an important qualification in the absence of countability. For the lowest candidate, each of these choices adds preparation above their background. The finite comparison asks the reader to follow one additional compact approximation on each coordinate. That cost is reflected in layers 7 and 8. The general compactness cost of the covering construction is confined to the bounded-coordinate lemma in layer 2. The text can prove it with one maximality argument and completeness of the real line.

## Layers and result order

The identifiers below are stable planning references. **D** is a definition, **M** is a numbered main result in the text when its layer is included, and **S** is a small Lean result used in the text as an unnumbered step. An **S** can still receive a sentence of proof where the lowest reader needs it. Each numbered definition or main result has a single Lean declaration. A row names its immediate mathematical inputs. Elementary algebra, set identities, definitions from the same layer, and logical rules are implicit when clear. The tables include planned declarations beyond the interfaces now in Lean.

### 0. Reader's background

Use algebra and finite sums, completeness and elementary inequalities of the real numbers, ε–δ continuity, and metric open sets and compactness. There are no local results at this layer. The manuscript assumes this material. It introduces the group axioms and notation with the topological-group vocabulary before using them. Classical choice is part of the proof's logical setting. The one application of maximality is shown explicitly in layer 2.

### 1. General topology used by the proof

Turn pointwise neighborhoods into finite covers and uniform statements over compact sets. Introduce topology, product topology, Hausdorffness, compactness by open covers, local compactness by a basis of compact neighborhoods, and the topological-group axioms alongside their Lean types.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 1.0 | D (Lean support) | `Haar.Topology.filterOfFip` | Subsets containing a finite intersection of a family with the finite intersection property form a proper filter. | Filter fields, finite intersections |
| 1.1 | S | `Haar.Topology.compact_iff_finite_open_subcover` | Lean's filter definition of compactness agrees with the finite open subcover condition. An open cover with no finite subcover yields a proper filter from the compact set and the complements of the cover. In the other direction, a filter with no cluster point on the set gives an open cover by neighborhoods whose complements belong to the filter. | 1.0, neighborhood and filter definitions |
| 1.2 | M | `Haar.Topology.compact_isClosed` | A compact set in a Hausdorff space is closed. Separate a point from each point of the compact set and take a finite subcover. | 1.1 |
| 1.3 | S | `Haar.Topology.compact_finite_union_image` | The union of finitely many continuous images of compact sets is compact. | 1.1 |
| 1.3a | S | `Haar.Topology.compact_of_closed_subset` | A closed subset of a compact set is compact, by adding its complement to an open cover. | 1.1 |
| 1.4 | M | `Haar.Topology.compact_open_shrink` | A compact subset of an open set has an open neighborhood whose closure is compact and lies inside the open set. First shrink at a point using the local compactness axiom, then take a finite subcover. | 1.1–1.3 |
| 1.5 | M | `Haar.Topology.compact_tube` | If a product open set contains $K\times\{y\}$ with $K$ compact, it contains $K\times W$ for some open neighborhood $W$ of $y$. Take finitely many product neighborhoods and intersect their second factors. | 1.1, product topology |
| 1.6 | S | `Haar.Topology.compact_prod` | The product of two compact sets is compact. Apply the tube argument to the open cover at each point of the second factor, then take a second finite subcover. | 1.1, 1.5 |
| 1.7 | M | `Haar.Topology.compact_open_rectangles` | A compact subset of a product open set is covered by finitely many open rectangles contained in the open set. | 1.1, product topology |
| 1.8 | D | `Haar.Topology.leftTranslation` | Left translation by $g$ is the homeomorphism with inverse left translation by $g^{-1}$. | Group operations and their continuity |
| 1.9 | S | `Haar.Topology.continuous_leftQuotient` | The map $(x,y)\mapsto y^{-1}x$ is continuous. | Group and product topology axioms |
| 1.10 | S | `Haar.Topology.compact_translation_pairs` | The pairs $(x,y)$ with $x\in K$ and $y^{-1}x\in L$ form a compact set for compact $K,L$. They are the image of $K\times L$ by $(x,z)\mapsto(x,xz^{-1})$. | 1.3, 1.6, group topology axioms |
| 1.11 | M | `Haar.Topology.compact_mul_small` | For compact $K\subset U$ open and any open identity neighborhood $W$, choose a symmetric open identity neighborhood $V\subset W$ with compact closure and $KV\subset U$. | 1.3a, 1.4, 1.5, group topology axioms |
| 1.12 | S | `Haar.Topology.small_square` | Every open identity neighborhood contains $V^{-1}V$ for some open identity neighborhood $V$. | Continuity of inversion and multiplication |

For the single-compact-neighborhood convention for local compactness, the basis convention follows by separating the chosen point from the compact complement of the target open set inside the given compact neighborhood. This is the same finite separation used in 1.2. No countable neighborhood base is used.

### 2. Simultaneous bounded cluster values

Choose one cluster value for all compact-set coordinates of the normalized covering ratios. Present the finite-coordinate test directly so the proof has no need of a general product compactness theorem or a course on filters.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 2.1 | M | `Haar.Topology.ultrafilter_of_fip` | A family of subsets with the finite intersection property is contained in a maximal proper filter. Generate the filter by finite intersections, and use Zorn's lemma since the union of a nonempty chain is again a proper filter. Maximality decides every set or its complement. | 1.0, classical maximality |
| 2.2 | M | `Haar.Topology.bounded_coordinate_limit` | A real coordinate valued in a bounded closed interval has an ε-limit along that maximal filter. Bisect repeatedly, keep a half whose inverse image belongs to the filter, and use the nested interval theorem. | 2.1, real completeness |
| 2.3 | M | `Haar.Topology.bounded_common_cluster` | A family of bounded nonnegative real coordinates has one cluster vector along the given tails. For any tail in the family, any finite set of coordinates, and any positive ε, an index in that tail approximates those coordinates simultaneously. | 2.1, 2.2, finite intersection |

### 3. Measures and Borel restriction

Introduce σ-algebras, the Borel σ-algebra, outer measures, measures, and the extended nonnegative numbers used for their values. Obtain the one extension needed here, from an outer measure whose open sets satisfy the splitting condition to its Borel restriction.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 3.1 | M | `Haar.MeasureConstruction.series_eq_sup_partial` | A nonnegative extended sum is the supremum of its initial partial sums. For the Lean comparison with `tsum`, finite subsums converge to their supremum, including the case where the finite subsums are unbounded. Initial segments are cofinal among finite subsets of the naturals. | Real completeness, order and sum definitions |
| 3.2 | S | `Haar.MeasureConstruction.ennreal_approximation_rules` | Addition preserves suprema of increasing nonnegative sums. Adding two independently indexed nonempty suprema gives the supremum of pairwise sums. Multiplication by a finite positive scalar preserves infima and suprema, by the inverse order map. Finite values admit arbitrary positive error bounds. | 3.1, extended order and finite real arithmetic |
| 3.3 | M | `Haar.MeasureConstruction.borel_open` | Every open set belongs to the Borel σ-algebra. | `borel`, `BorelSpace`, introduction rule for generated sets |
| 3.3a | S | `Haar.MeasureConstruction.borel_le_of_opens` | A σ-algebra containing the opens contains all Borel sets. | Induction rule for generated sets |
| 3.4 | S | `Haar.MeasureConstruction.borel_compact` | Compact sets are Borel in a Hausdorff space. | 1.2, 3.3, complement |
| 3.5 | S | `Haar.MeasureConstruction.borel_preimage_continuous` | Continuous inverse images of Borel sets are Borel. The sets whose inverse images are Borel form a σ-algebra containing the opens. | 3.3, 3.3a, continuity |
| 3.6 | S | `Haar.MeasureConstruction.measure_finUnion` | On a finite measurable partition, the measure of a union of cells equals the sum of their masses. | Countable additivity, measure of the empty set |
| 3.7 | S | `Haar.MeasureConstruction.measure_ext_measurable` | A measure is determined by its values on its σ-algebra. | Measure representation adapter below |
| 3.8 | S | `Haar.MeasureConstruction.scale_apply` | A finite scalar multiplies the value of a measure on each set. | Pointwise scalar action on the representation |
| 3.9 | D | `Haar.MeasureConstruction.Splits` | A set $A$ splits an outer measure $m$ if $m(S)=m(S\cap A)+m(S\setminus A)$ for every set $S$. | Outer measure vocabulary |
| 3.10 | M | `Haar.MeasureConstruction.splitting_sigmaAlgebra` | Splitting sets form a σ-algebra. Complements exchange the two terms. Two successive splits give finite closure, and iteration for disjoint sets gives the partial-sum lower bounds on each test set. Take a supremum and use subadditivity on the union. Reduce general unions to disjoint ones by successive differences. | 3.1–3.3, 3.9, outer measure axioms |
| 3.11 | S | `Haar.MeasureConstruction.splitting_countably_additive` | The outer measure is countably additive on disjoint sequences of splitting sets. Restrict the finite splitting lower bounds to their union, then use subadditivity in the opposite direction. | 3.1, 3.10 |
| 3.12 | M | `Haar.MeasureConstruction.exists_borel_measure_of_open_splits` | If every open set splits an outer measure, a Borel measure has the same values on Borel sets. | 3.3a, 3.10, 3.11, packing adapter |

The elementary definition rules in 3.3 and 3.3a are used again for 3.5 and 3.12. The extended-order rules in 3.2 can be separate small Lean lemmas if their hypotheses differ. Present their applications where they arise. The text introduces the measure of the empty set, monotonicity, subadditivity, and countable additivity with the measure vocabulary. The Lean proofs use the defining fields of `OuterMeasure` and `Measure`. Countable subadditivity on measurable sets also follows by disjointization. No general extension theorem for premeasures is required.

### 4. Extension of compact content

Use the preceding Borel restriction on the concrete outer measure needed for Haar existence. The proof shows where each form of regularity comes from.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 4.1 | D | `Haar.MeasureConstruction.CompactSet` | A compact set with its compactness witness. | Layer 1 |
| 4.2 | D | `Haar.MeasureConstruction.CompactContent` | A finite nonnegative function on compacts, zero on the empty set, monotone, subadditive on unions, and additive on disjoint pairs. | 4.1 |
| 4.3 | D | `Haar.MeasureConstruction.openValue` | The value $v(U)$ is the supremum of content over compact subsets of $U$. | 4.2 |
| 4.4 | D | `Haar.MeasureConstruction.outerValue` | The value $m(A)$ is the infimum of $v(U)$ over open supersets of $A$. | 4.3 |
| 4.5 | M | `Haar.MeasureConstruction.openValue_iUnion_le` | For a countable family of opens, $v(\bigcup U_n)\le\sum v(U_n)$. For each compact subset of the union, take finitely many compact pieces inside the respective opens. Merge pieces with the same index before applying subadditivity. | 1.1, 1.3, 1.4, 3.1, 4.2, 4.3 |
| 4.6 | M | `Haar.MeasureConstruction.content_outerMeasure` | The outer envelope is an outer measure. For countable subadditivity choose open supersets with errors bounded by $\varepsilon 2^{-n-1}$ when the sum of the outer values is finite, and take their union. | 3.1, 3.2, 4.4, 4.5 |
| 4.7 | S | `Haar.MeasureConstruction.outerValue_open` | The outer value of an open set is its open value, by monotonicity and its own use as a superset. | 4.3, 4.4 |
| 4.8 | M | `Haar.MeasureConstruction.open_splits_content` | Every open $U$ splits the outer envelope. For an open test superset $W$, take compact $K\subset W\cap U$ and compact $L\subset W\setminus K$. Their contents add and the sum is at most $v(W)$. Take the supremum in $L$, use $W\setminus U\subset W\setminus K$, then take the supremum in $K$ and the infimum in $W$. | 1.2, 3.2, 3.9, 4.2, 4.6, 4.7 |
| 4.9 | M | `Haar.MeasureConstruction.exists_measure_for_content` | The outer envelope agrees on every Borel set with a Borel measure. | 3.12, 4.6, 4.8 |
| 4.10 | S | `Haar.MeasureConstruction.content_le_outerValue` | On compact sets the outer value dominates the content. | 4.3, 4.4 |
| 4.11 | S | `Haar.MeasureConstruction.outerValue_lt_top` | The outer value on a compact set is finite, by bounding $v$ of its relatively compact open neighborhood by the content of that neighborhood's closure. | 1.4, 4.2–4.4 |
| 4.12 | S | `Haar.MeasureConstruction.outerValue_preimage` | A homeomorphism preserving content on compact images preserves the outer value under inverse images. It sends the compact candidates and the open candidates bijectively to those in the corresponding supremum and infimum. | 1.3, homeomorphism rules, 4.3, 4.4 |

In 4.8, taking the infimum first over open supersets of an arbitrary test set is valid because both terms in its split are bounded by the corresponding terms for each such open superset. The reverse inequality is outer subadditivity. The proof never subtracts an infinite value.

### 5. Invariant content from covering numbers

Normalize finite covers at one compact set and make identities for covers persist in the bounded cluster vector. The arguments use independent small neighborhoods suited to each finite set of constraints.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 5.1 | D | `Haar.Existence.coverNumber` | $N(K,V)$ is the least number of left translates of an open identity neighborhood $V$ covering compact $K$. A finite cover exists since all translates of $V$ cover the group. | 1.1, 1.8, well-order of the naturals |
| 5.2 | S | `Haar.Existence.coverNumber_rules` | Cover numbers are zero for the empty set, positive for nonempty sets, monotone in the compact set, subadditive on unions, and invariant under left translation. | 5.1, elementary group algebra |
| 5.3 | M | `Haar.Existence.coverNumber_union_eq_small` | For disjoint compact $K,L$, the cover number of $K\cup L$ is the sum of their cover numbers for all sufficiently small $V$. A single translate meeting both would relate a point of $K$ to a point of $L$ by an element of $V^{-1}V$, which is impossible once $K V^{-1}V$ misses $L$. | 1.2, 1.11, 1.12, 5.1, 5.2 |
| 5.4 | D | `Haar.Existence.normalizedCover` | $r_V(K)=N(K,V)/N(K_0,V)$, with $K_0$ compact and with nonempty interior. | 5.1, 5.2 |
| 5.5 | M | `Haar.Existence.normalizedCover_bounded` | For each compact $K$, a cover by $b_K$ left translates of the interior of $K_0$ gives $N(K,V)\le b_K N(K_0,V)$ for every $V$. | 1.1, 1.8, 5.1, 5.2, 5.4 |
| 5.5a | S | `Haar.Existence.cluster_preserves_affine_order` | Equalities and weak inequalities between finite affine expressions in the coordinates pass to the cluster vector when they hold throughout some tail. A strict violation would survive a sufficiently small perturbation of those finitely many coordinates. | 2.3, elementary real inequalities |
| 5.6 | M | `Haar.Existence.exists_invariant_content` | There is a left-invariant compact content assigning $K_0$ the value $1$. Use tails consisting of $V$'s contained in prescribed open identity neighborhoods. Finite intersections of those neighborhoods give the finite intersection property. Transfer the permanent and eventual identities to the common cluster vector. | 2.3, 4.2, 5.2–5.5a |

Use real coordinates for the cluster inequalities and then view their nonnegative values in `ℝ≥0`. When compact sets are represented as subtypes, their equality depends only on the underlying set.

### 6. Existence

Assemble the compact content and its Borel measure into the existing statement. This is the first place where both approximation formulas are applied to one measure.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 6.1 | D | `Haar.IsRegularHaarMeasure` | A Borel measure that is nonzero, invariant under left translations, finite on compact sets, outer regular on Borel sets and compact-inner-regular on open sets. | Layers 1 and 3 |
| 6.2 | M | `Haar.exists_regularHaarMeasure` | Every locally compact Hausdorff group has a measure satisfying 6.1. Choose $K_0$ as the compact closure of an open identity neighborhood. The measure gives it at least mass $1$. The envelopes give compact finiteness and regularity, and translation preserves both envelopes. | 1.4, 1.8, 3.3–3.5, 4.7, 4.9–4.12, 5.6 |

### 7. Finite rectangle comparison

Prove the counting identity used for uniqueness in a form that works for measurable sets in two arbitrary spaces. Only single-coordinate measures and finite sums occur.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 7.1 | S | `Haar.Uniqueness.rectangle_atoms` | Each of the two supporting measurable sets can be partitioned into finitely many measurable cells of fixed membership in the corresponding rectangle sides. Sections are unions of cells. | σ-algebra operations, finite membership patterns |
| 7.2 | M | `Haar.Uniqueness.finite_rectangles_compare` | Suppose a finite union of measurable rectangles $R\subset K\times U$ has sections of $\nu$-mass at least $a$ over each point of $K$, and sections of $\mu$-mass at most $b$ over each point of $U$. If `μ$K$` and `ν$U$` are finite, then $\mu(K)a\le\nu(U)b$. | 3.6, 7.1, finite distributivity |

The cells $K_i,U_j$ give a common finite sum of $\mu(K_i)\nu(U_j)$ over cell pairs contained in $R$. Ignore empty cells when applying the pointwise bounds. Summing the lower bounds by rows and upper bounds by columns gives the inequality, including zero masses. The lemma uses the convention $0\cdot\infty=0$. In the Haar application all masses in these bounds are finite.

### 8. Uniqueness on compacts and on Borel sets

Use compact containment to make the rectangle argument local, then read the scale from one compact set with interior. Extend the scale by the same two envelopes that explain the existence proof.

| ID | Kind | Lean declaration | Statement | Uses |
|---|---|---|---|---|
| 8.1 | S | `Haar.Uniqueness.positive_open_of_nonzero` | A nonzero regular invariant measure is positive on every nonempty open. Inner regularity of the whole space gives a compact of positive mass. Finitely many left translates of the open cover it. | 1.1, 1.8, 3.3–3.7, 6.1 |
| 8.2 | D | `Haar.Uniqueness.ComparisonHypotheses` | Local comparison needs left invariance, finiteness on compacts, positivity on nonempty opens, outer approximation on compacts, and inner approximation on opens. | Layers 1 and 3 |
| 8.3 | M | `Haar.Uniqueness.window_comparison` | For compact $K\subset U$ relatively compact open and symmetric relatively compact open $V\ni1$ with $KV\subset U$, one has $\mu(K)\nu(V)\le\nu(U)\mu(V)$ under the comparison hypotheses. | 1.7–1.10, 3.3–3.5, 3.2, 7.2, 8.2 |
| 8.4 | M | `Haar.Uniqueness.compact_cross_mul` | For any two compacts $K,C$, $\mu(K)\nu(C)=\nu(K)\mu(C)$. Use the same small symmetric $V$ for both compacts, then take the infima of the masses of their open supersets. | 1.4, 1.11, 3.2, 8.2, 8.3 |
| 8.5 | M | `Haar.regularHaarMeasure_unique` | For two measures satisfying 6.1 there is a finite scalar $c>0$ with $\nu=c\mu$. Choose a compact $C$ with interior. Apply 8.4 with this fixed $C$, divide by $\mu(C)>0$, and first take suprema on opens, then infima on Borel sets. | 1.4, 3.2, 3.7, 3.8, 6.1, 8.1, 8.4 |

For 8.3, fix a compact $L\subset V$. The compact set of pairs with $x\in K$ and $y^{-1}x\in L$ lies in the open set given by $y\in U$ and $y^{-1}x\in V$, since $y\in xL^{-1}\subset KV\subset U$. Choose a finite rectangle cover inside this open set and intersect all first sides with $K$. For each $x\in K$ the section contains $xL^{-1}$. For each $y\in U$ the other section is contained in $yV$. Invariance and 7.2 give $\mu(K)\nu(L^{-1})\le\nu(U)\mu(V)$. Inversion bijects the compact subsets of symmetric $V$ to themselves, so inner regularity gives the claimed bound on taking the supremum in $L$.

For 8.4, given relatively compact open $U\supset K$ and $P\supset C$, choose $V$ with $KV\subset U$ and $CV\subset P$. Applying 8.3 to $K$ and then to $C$ with the measures exchanged gives

$$
\mu(K)\nu(V)\le\nu(U)\mu(V),
\qquad
\nu(C)\mu(V)\le\mu(P)\nu(V).
$$

Multiply the first inequality by $\nu(C)$ and the second by $\nu(U)$, combine, and cancel $\nu(V)>0$, which is finite. This gives $\mu(K)\nu(C)\le\nu(U)\mu(P)$. The relatively compact opens are cofinal for these infima by 1.4. For finite factors the infima commute with multiplication, with the zero-factor cases immediate. Exchange the two measures for the reverse bound. This argument works on the original group, and does not require a product σ-algebra or a countable exhaustion.

## Length estimates and candidate cuts

Lean counts are source lines for declarations and proof bodies, including the small helpers specific to the layer. Text counts are typeset Japanese pages using roughly 28–32 lines per page, with a displayed formula taking two to four lines. The low estimates use short proofs for the small steps and the high estimates leave room for a first introduction to the vocabulary and for examples where needed to read a definition. These are planning ranges and have not been measured from completed proofs or manuscript pages. For calibration, the relevant compact-cover construction in the pinned Haar file runs from the cover number near line 94 to the content near line 475, about 380 source lines. The pinned compact-content extension has about 275 lines from the open envelope to its Borel measure, including library API that this proof does without. Its general splitting machinery is in a separate file. For the finite comparison, the estimate is by the number of finite-set and section equalities to prove, without a matching file to count.

| Layer | Lean lines | Text pages | Estimate basis |
|---|---:|---:|---|
| 0. Assumed background | 0 | 0 | No local declarations or manuscript section. |
| 1. General topology | 220–380 | 5–8 | Four compactness arguments of roughly 20–35 Lean lines each, group lemmas, the filter-to-open-cover bridge and the topological vocabulary. |
| 2. Bounded cluster values | 125–230 | 3–5 | Maximality and the filter construction, real bisection, then the finite-coordinate test and transfer rule. |
| 3. Borel restriction | 240–420 | 6–10 | About half for extended sums and the encoding of Borel sets, half for splitting, additivity, and packing. |
| 4. Compact-content extension | 220–360 | 5–8 | Two envelopes with three substantial arguments, compact pieces, countable subadditivity, and open splitting. |
| 5. Invariant content | 260–410 | 5–8 | Finite cover combinatorics and translations account for most of the Lean estimate, followed by limit transfer. |
| 6. Existence | 40–75 | 1–2 | Five fields of the final predicate, with the formulas for the two approximations. |
| 7. Finite rectangles | 110–200 | 2–4 | Membership partitions, identification of sections, and the finite double sum. |
| 8. Uniqueness | 170–295 | 4–7 | Positivity, the local window estimate, cancellation and the two approximations. |
| **Total** | **1,385–2,370** | **31–52** | Sum of the estimates. |

| Candidate background | Cut | Manuscript after the cut |
|---|---|---|
| Lowest candidate in §3 | After 0 | Layers 1–8, around 31–52 pages. |
| General topology, including topology of groups, without the bounded-coordinate compactness argument | After 1 | Layers 2–8, around 26–44 pages. The text starts with the simultaneous cluster argument. |
| General topology including arbitrary product compactness or the bounded-coordinate consequence | After 2 | Layers 3–8, around 23–39 pages. The text starts with Borel sets and the splitting criterion. |
| General topology and measure theory without integration, including the Carathéodory restriction of an outer measure | After 3 | Layers 4–8, around 17–29 pages. The extension from compact contents stays in the manuscript because it is particular to the proof. This is a candidate third-year background if those prerequisites are met. |
| General topology, measure theory and integration | After 3 | The same layers 4–8 and page range apply. The integration prerequisite yields no further reduction on this route. |
| Also knows the compact-content extension on locally compact Hausdorff spaces | After 4 | Layers 5–8, around 12–21 pages. The manuscript starts with covering numbers and includes the finite rectangle proof. |

The cuts after 3 and 4 assume the topology in the cut after 2. A year of study is a proxy for knowledge, so the final prerequisite choice should name the actual results assumed. At any cut the first retained layer states the specific incoming result it uses, such as 2.3 or 3.12, with a trace to Lean.

## Lean layout and statement

| File | Declarations |
|---|---|
| `Haar/Topology/Local.lean` | Layer 1. The interfaces needed farther up include the finite open subcover property, compact closedness, shrinking, the rectangle cover, left translation, the continuous quotient, compact translation pairs, and the small identity neighborhoods. The other general topology lemmas stay in this file. |
| `Haar/Topology/Cluster.lean` | Layer 2. The current interface is the common cluster lemma. This file needs only real and finite set vocabulary at the interface stage. Its proof will use the elementary filter construction from layer 1. |
| `Haar/Measure/Foundations.lean` | Layer 3, including generated Borel sets, measure representation, and splitting. |
| `Haar/Measure/Content.lean` | Layer 4, including the compact content, its envelopes, and the extension with its laws. |
| `Haar/Existence/Covering.lean` | Layer 5, from covering numbers to a normalized invariant compact content. |
| `Haar/Uniqueness/Rectangles.lean` | Layer 7, including the finite rectangle comparison. |
| `Haar/Uniqueness/Comparison.lean` | 8.2–8.4. The hypotheses talk about compact outer approximation and positivity so that the file can be imported by `Basic.lean`. |
| `Haar/Basic.lean` | 6.1–6.2 and 8.1, 8.5. The existing declaration bodies for 6.1 and signatures for 6.2 and 8.5 are unchanged. This file imports the two routes, so the final proofs can be filled in without moving the statement or creating a cycle. |
| `Haar.lean` | Public imports of all production files. |

The interface stage gives the main bridge statements and their needed definitions. The text can use the open-cover definition directly, leaving its equivalence with Lean’s filter representation as a local Lean proof. Lower results are listed here so their proofs can be split or combined where the Lean implementation warrants it. `ComparisonHypotheses` is a Lean-facing declaration. The text can invoke its five clauses in 8.3 and 8.4 without a second numbered definition of Haar measure.

## Mathlib dependency policy

The base policy admits Lean's logic, equality, classical choice and recursors, and reviewed Mathlib facts for finite sets and indexing, group algebra, natural arithmetic, real arithmetic and order completeness, elementary real series, and metric and real topology at the candidate's level. Ordinary algebraic and order laws also apply to the number types used here. A theorem that moves a substantive argument between layers must be local. The generic set-inclusion form of Zorn's lemma, `zorn_subset_nonempty`, is an explicit foundational allowance in layer 2. The text states it as the maximality principle from classical choice, and its application to filters is proved and counted here.

Mathlib representations may be used for sets, finite collections, order structures, `ℝ`, `ℝ≥0`, `ℝ≥0∞`, sums, `TopologicalSpace`, `Continuous`, `IsOpen`, `IsCompact`, `LocallyCompactSpace`, `T2Space`, `Homeomorph`, `IsTopologicalGroup`, `Filter`, `MeasurableSpace`, `BorelSpace`, `OuterMeasure`, and `Measure`. Use their constructors, defining fields, induction principles, coercions and notation. For example, countable additivity is a field of a measure. Lean defines compactness using filters, so layer 1 proves its equivalence with the open-cover condition used in the text. Algebraic or order automation has the same policy as a named theorem and must introduce only approved proof dependencies.

Import only modules needed to obtain these interfaces and the elementary facts. Some modules bring substantial lemmas transitively. Prove locally the general topology of layer 1, the filter and cluster argument, the ENNReal sum and approximation lemmas used by the proof, Borel generation and the splitting argument, compact-content extension, positivity, and both Haar arguments. Do not invoke Mathlib's arbitrary-product compactness, general Carathéodory restriction, compact-content extension, regularity API, Haar proof, or product/integration machinery. A foundational lemma needed in a future proof is reviewed by exact name and added to the Lean check with its reason. An allowed type class instance may supply its primitive operations and laws. Review any imported data definition or nontrivial instance whose use could hide a mathematical construction.

**Packing a measure.** First prove locally that the proposed function is zero at the empty set and countably additive on the final Borel σ-algebra. Then use `Measure.ofMeasurable` with those proofs, and `Measure.ofMeasurable_apply` to read the values back. The adapter supplies the canonical values outside the σ-algebra required by Mathlib's `trim_le` field. It has no work left to do on Borel measurability or additivity. `Measure.ext` is the corresponding representation adapter for equality from the values on the σ-algebra. Confine these three names to `Haar/Measure/Foundations.lean`. The estimate counts the verification on the Borel σ-algebra and the adapter calls. It omits a second construction of canonical values on arbitrary sets, since those values play no role in the stated theorem. For scaling, the proposed local lemma reads the pointwise action on the outer-measure field. This is a narrow interpretation of §4 for interoperability with the already approved statement.

**Running the check.** After building, run `lake env lean checks/CheckImports.lean` and `lake env lean checks/CheckLayerPolicy.lean`. The first checks the full Haar import graph. The second imports the implementation visibility of every production module and inspects constants in declaration types and bodies, including private helpers. It rejects unapproved proof-valued Mathlib constants and direct dependencies on selected proof modules, and rejects selected modules even as transitive imports. An inferred scalar tower instance in the signatures is explicitly allowed. The existing vocabulary imports bring in `OuterMeasure.Caratheodory`, so that module is blocked at the declaration-use level. A test in the check rejects a standard Mathlib topology theorem and confirms that Lean can see a stored proof body.

The interface build completed with only the expected `sorry` warnings. The import check inspected 3,513 modules, the layer check inspected 76 declarations, and the independent truth check confirmed the original theorem types. The checks used a local Lake package override pointing to the vendored directories because default validation invokes Git.

The check detects the elaborated references emitted by tactics such as simplification. It does not establish that an allowed definition or instance is mathematically elementary. Review those imports and their proof-bearing fields when the dependency list changes, and audit non-Mathlib packages by the same rule. During the interface phase the check allows `sorryAx`. As proofs are completed, check absence of `sorryAx` for each completed result and ultimately both theorems. At this stage the dependency check has only interface elaboration to audit.

## Risks and verification of decisions

| Decision or check | Most likely failure and what was checked |
|---|---|
| Covering route | The ratios might be treated as a convergent sequence or as a normalized measure on all compacts. The cluster statement quantifies over arbitrary tails and finite coordinates, and the existence proof only takes the lower content bound. |
| Bounded cluster lemma | A closure argument can lose the stipulation that all tested coordinates come from the same index. The maximal filter gives a nonempty intersection of the tail and the finitely many inverse images of intervals. |
| Compact extension | A compact piece could cross the open set assigned to it, or an infinite value could be subtracted. Checked that each local piece uses shrinking inside its designated open and that both splitting inequalities use order and addition. |
| Finite uniqueness | An orientation error could tacitly use right invariance. Checked that all sections compared by invariance are left translates, $xL^{-1}$ and $yV$, and that symmetry is used before taking the supremum and cancellation. |
| Arbitrary groups | A product measurability or σ-finiteness assumption could enter the argument. Checked that the only product set used analytically is a finite union of rectangles and that all mass computations are on individual sections. |
| Reader cuts | Integration could be imposed without removing any text, or a cut could assume an unfamiliar compactness argument. Cut after 3 for both measure backgrounds and distinguish the topology cuts before and after the cluster lemma. |
| Lean statements | Importing the upper layers could create a cycle or change a theorem type. Checked that comparison has its own explicit local hypotheses, and the existing import and truth checks display or compare the original theorem types. |
| Mathlib policy | Using a packing function could accidentally outsource the mathematics, or a tactic could use an implicit library result. Checked the constructor takes additivity on the final domain and checked elaborated proof references as well as imports. |
| Length and scope | The statement interfaces could be mistaken for measured proofs. Estimates are calibrated by the pinned source and proof obligations, and local proof measurements remain the next step. |

The expected Lean bottlenecks are the filter existence and interval-limit argument in layer 2, the bridge between extended-real partial sums and `tsum` in layer 3, and the open splitting and summable errors in layer 4. Layer 7 risks disproportionately long subtype and finite-partition bookkeeping. Start with finite index membership patterns and with sections as ordinary sets. In layer 8 the main obligation is coordinating the two compact shrinkages and keeping track of finite positive factors. The mathematical route above has been checked on paper. The interfaces elaborate, with their proofs still to be written.

The principal strain on `CONCEPT.md` is the space required to reach the second-year reader while keeping the Haar idea visible. The generalized splitting criterion and the finite rectangle comparison each earn their place by being used immediately. The interpretation of what counts as Lean preparation treats representation adapters and classical maximality as infrastructure and records them explicitly. The prerequisite decision remains with the human after the proofs and layer lengths have been measured. There is no prerequisite, cost, or publication decision needed to complete this decomposition.
