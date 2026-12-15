# Staged interfaces for Haar layers 5–9

The interfaces now contain the planned declarations and the supporting statements their consumers need. There are 36 staged proofs across layers 5–9. All five new definitions have bodies. The two theorem statements in `Haar/Basic.lean` and the five fields of `IsRegularHaarMeasure` retain their original types. The report uses `Haar` names without the namespace prefix.

## Declarations in file order

The status compares each declaration with the Lean files before this pass. No existing statement in layers 5–9 was changed. The centered cover is a separate result because the general cover is still needed for covering numbers and for positivity on arbitrary nonempty opens.

### Layer 5

[Haar/Topology/Group.lean](Haar/Topology/Group.lean)

| ID | Declaration | Status | Statement |
| --- | --- | --- | --- |
| 5.1 | `leftTranslate` | Unchanged | Image of a set under left multiplication by a fixed element. |
| 5.2 | `setProduct` | Unchanged | Products with first factor in the first set and second factor in the second set. |
| 5.3 | `SymmetricOpenOne` | Unchanged | An open set containing the identity and closed under inversion. |
| 5.4b | `leftTranslate_eq_preimage` | New | The image $gA$ equals the preimage of $A$ under left multiplication by $g^{-1}$ on every set. |
| 5.4a | `continuous_leftMul` | New | Left multiplication by any fixed element of a topological group is continuous. |
| 5.4 | `leftTranslateHomeomorph` | New | The forward and inverse maps multiply on the left by $g$ and $g^{-1}$ respectively. |
| 5.4c | `isOpen_leftTranslate` | New | The left translate of an open set is open. |
| 5.5 | `compact_leftTranslate` | Unchanged | The left translate of a compact set is compact. |
| 5.6 | `translateCompact` | Unchanged | Left translation of a bundled compact set. |
| 5.7 | `finite_translate_cover` | Unchanged | Every compact set has a cover by finitely many left translates of a set with nonempty interior. |
| 5.7a | `finite_centered_translate_cover` | New | For open $W\ni1$ and compact $K$, choose centers `Fin n → K` whose translates of $W$ cover $K$. |
| 5.8 | `exists_sym_square_subset` | New | An open neighborhood of the identity contains the square of a symmetric open identity neighborhood. |
| 5.9 | `exists_right_thickening` | Unchanged | For compact $K\subseteq O$ open, some symmetric open identity neighborhood $V$ satisfies $KV\subseteq O$. |
| 5.10 | `exists_left_thickening` | Unchanged | For compact $K\subseteq O$ open, some symmetric open identity neighborhood $W$ satisfies $WK\subseteq O$. |
| 5.11 | `exists_separating_neighborhood` | Unchanged | For disjoint compacts in a Hausdorff topological group, some symmetric open identity neighborhood $V$ works for every $U\subseteq V$. No left translate of $U$ meets both compacts. |

[Haar/Measure/Regularity.lean](Haar/Measure/Regularity.lean)

| ID | Declaration | Status | Statement |
| --- | --- | --- | --- |
| 5.12 | `IsRegularHaarMeasure` | Unchanged | A nonzero Borel measure invariant under left-translation preimages of Borel sets, finite on compacts, outer regular on Borel sets and compact-inner-regular on opens. |

### Layer 6

[Haar/Measure/CompactContent.lean](Haar/Measure/CompactContent.lean)

| ID | Declaration | Status | Statement |
| --- | --- | --- | --- |
| 6.1 | `CompactContent` | Unchanged | Finite nonnegative masses on compact sets with zero, monotonicity, subadditivity and disjoint-pair additivity. |
| 6.2 | `CompactContent.openValue` | Unchanged | Supremum of the content of compact subsets of the input set. |
| 6.4 | `CompactContent.outerValue` | Unchanged | Infimum of open values over open supersets of an arbitrary input set. |
| 6.2a | `CompactContent.openValue_mono` | New | The compact-subset supremum is monotone under inclusion. |
| 6.3 | `CompactContent.openValue_subadditive` | New | In a locally compact Hausdorff space, the open value of a countable union of opens is bounded by the sum of their open values. |
| 6.4a | `CompactContent.outerValue_empty` | New | The empty set has outer value zero. |
| 6.4b | `CompactContent.outerValue_mono` | New | The outer value is monotone on all sets. |
| 6.5 | `CompactContent.outerValue_subadditive` | New | In a locally compact Hausdorff space, the outer value is subadditive on arbitrary countable unions. |
| 6.6 | `CompactContent.outerMeasure` | New | The outer measure has evaluation function `outerValue` and uses its three locally staged laws. |
| 6.7 | `CompactContent.outerMeasure_apply_open` | New | On an open set, the packaged outer measure equals the open value. |
| 6.8 | `CompactContent.opens_split` | New | Every open set splits the packaged outer measure for every test set. |
| 6.9 | `CompactContent.exists_regular_extension` | Unchanged | In a locally compact Hausdorff Borel space, the measure agrees with the outer value on Borel sets, dominates the content on compacts, is finite on compacts and satisfies both regularity formulas. |

### Layer 7

[Haar/Construction/Covering.lean](Haar/Construction/Covering.lean)

| ID | Declaration | Status | Statement |
| --- | --- | --- | --- |
| 7.1 | `coverNumber` | New | Natural infimum of the sizes of finite sets of centers covering $K$ by left translates of $U$. |
| 7.2 | `coverNumber_attained` | New | For compact $K$ and $U$ of nonempty interior, a minimum cover exists, each cover size bounds the minimum, and the minimum is zero exactly when $K$ is empty. |
| 7.3 | `coverNumber_laws` | New | For compact $K,L$ and $U$ of nonempty interior, the count is monotone, left invariant, subadditive on the union and additive when no translate of $U$ meets both. |
| 7.4 | `coverNumber_refinement` | New | For compact $K,L$ and nonempty interiors of $L,U$, $N(K,U)\le N(K,L)N(L,U)$. |
| 7.5 | `normalizedCover` | New | At compact coordinate $K$, divide $N(K,U)$ by $N(K_0,U)$ in the reals, with $U$ a symmetric open identity neighborhood. |
| 7.6 | `normalizedCover_bounds` | New | If $K_0$ has nonempty interior, all ratios lie in the coordinate intervals $[0,N(K,K_0)]$ and the reference ratio is always one. |
| 7.7a | `neighborhoodTails` | New | For each symmetric open identity neighborhood $V$, take the set of neighborhood indices contained in $V$. |
| 7.7 | `neighborhood_tails_fip` | New | These tails have the finite-intersection property, including the empty-family test. |
| 7.9 | `CompactContent.LeftInvariant` | Unchanged | Left translation of a bundled compact set preserves its content. |
| 7.8 | `normalized_cluster_laws` | New | In a Hausdorff topological group, a nonnegative cluster point along the specified tails with reference compact of nonempty interior gives an invariant compact content with those real coordinates and reference mass one. |
| 7.10 | `exists_normalizedContent` | Unchanged | Every reference compact with nonempty interior in a Hausdorff topological group admits an invariant compact content of mass one. |

### Layer 8

[Haar/Uniqueness/Rectangles.lean](Haar/Uniqueness/Rectangles.lean)

| ID | Declaration | Status | Statement |
| --- | --- | --- | --- |
| 8.3 | `finite_rectangle_bound` | New | For disjoint measurable $E_i$ and measurable $F_i\subseteq O$ with index `Fin n`, the pointwise section bound $b$ on measurable $O$ yields $\sum_i\mu(E_i)\nu(F_i)\le b\nu(O)$. The two coordinates may lie in different measurable spaces. |
| 8.2a | `regular_leftTranslate` | New | A regular Haar measure assigns equal mass to a Borel set and its left translate. |
| 8.1 | `positive_compact_mass` | New | In the Hausdorff Borel setting, a regular Haar measure has positive finite mass on some compact. |
| 8.2 | `regular_positive_open` | New | In the Hausdorff topological group setting, a regular Haar measure is positive on nonempty opens. |
| 8.4 | `compact_open_mass_bound` | New | For regular Haar measures on a Hausdorff topological group, compact $K$, open $O$ and symmetric open $V\ni1$ with $KV\subseteq O$, $\mu(K)\nu(V)\le\nu(O)\mu(V)$. |
| 8.5 | `compact_cross_mass` | Unchanged | For regular Haar measures on a locally compact Hausdorff topological group, $\mu(K)\nu(L)=\nu(K)\mu(L)$ on compact pairs. |

### Layer 9

[Haar/Basic.lean](Haar/Basic.lean)

| ID | Declaration | Status | Statement |
| --- | --- | --- | --- |
| 9.1a | `CompactContent.openValue_leftInvariant` | New | The compact-content supremum of a left-invariant content is unchanged under left translation of any set. |
| 9.1 | `CompactContent.outerValue_leftInvariant` | New | The outer value of a left-invariant content is unchanged under preimages by left translations of any set. |
| 9.2 | `exists_regularHaarMeasure` | Unchanged | Every locally compact Hausdorff topological group with its Borel structure admits a regular left Haar measure. |
| 9.3 | `regular_eq_smul_of_compact` | New | For a fixed $c>0$ in $\mathbb R_{\ge 0}$, the identity $\nu(K)=c\mu(K)$ for all compacts implies $\nu=c\mathbin{\cdot}\mu$ as measures. |
| 9.4 | `regularHaarMeasure_unique` | Unchanged | Two regular left Haar measures in the setting of 9.2 differ by a positive scalar in $\mathbb R_{\ge 0}$. |

## Consumer map

The tables give the inputs and hypotheses to pass to each consumer. The IDs above and in [DECOMPOSITION.md](DECOMPOSITION.md) identify the Lean names, including dependencies in layers 1–4.

| Consumer | Declarations to apply and hypotheses |
| --- | --- |
| 5.4b | Unfold `leftTranslate` (5.1), using left multiplication by $g^{-1}$ and the two cancellation identities. |
| 5.4a | Apply `open_prod_basis` (1.14) to the preimage of an open under multiplication, using the continuous multiplication field. At $(g,x)$ take the second factor of the rectangle and apply `isOpen_of_open_subsets` (1.7a) to the fixed-$g$ preimage. |
| 5.4, 5.4c | For the homeomorphism, `continuous_leftMul` (5.4a) supplies both continuous fields. For openness, rewrite the translate using `leftTranslate_eq_preimage` (5.4b) and apply continuity of left multiplication by $g^{-1}$. |
| 5.5, 5.6 | Apply `compact_image` (1.7) to the compactness proof and the forward continuity field of `leftTranslateHomeomorph` (5.4). Bundle the resulting compactness in `translateCompact`. |
| 5.7 | Apply `compact_subcover` (1.3) to the left translates of the interior, open by 1.9a and 5.4c. For $v\in\operatorname{int}V$, the center $xv^{-1}$ gives coverage at $x$. Widen to $V$ using `interior_subset` (1.9b). |
| 5.7a | Apply `compact_subcover` (1.3) to the family `fun x : K => leftTranslate x.val W`. Apply 5.4c to `IsOpen W` and use $1\in W$ for coverage at each center. Enumerate the selected indices by `Fin n`. |
| 5.8 | Apply 1.14 at $(1,1)$ to the open multiplication preimage and use continuity of inversion to symmetrize an intersection of the two rectangle factors. |
| 5.9, 5.10 | Apply 1.14 in the open multiplication preimage at $(x,1)$ for 5.9 and $(1,x)$ for 5.10, using $x\in K\subseteq O$. Apply 1.3 to the factors around $x$ and `open_finset_inter` (1.7b) to the factors around the identity, then use inversion continuity. |
| 5.11 | Apply `compact_isClosed` (1.8) to $L$, 5.9 with $O=G\setminus L$, and 5.8 to the resulting $T$. At any $U\subseteq V$ use symmetry and $u^{-1}v\in V^2\subseteq T$. |
| 6.2a, 6.4b | Use the indexed bound rules at 6.2 and 6.4. An admissible compact subset of the smaller set remains admissible in the larger one. An admissible open superset of the larger set is also admissible for the smaller one. |
| 6.3 | Apply `finite_compact_cover` (1.12) to each compact $K\subseteq\bigcup_n U_n$ and the given open family. Apply the union and monotonicity fields of 6.1 and `ennreal_tsum_eq_finset_sup` (2.1) to the selected indices. |
| 6.4a | In 6.4 choose the empty open set. In 6.2 each compact subset of the empty set is empty and has content zero by 6.1. |
| 6.5 | Use 6.4 to choose open supersets with summable errors when the comparison series is finite. Apply 6.3 to their union and 2.1 and 2.1g to the bound on partial sums. In the infinite case use the top bound. |
| 6.6, 6.7 | Package 6.4a, 6.4b and 6.5. For open $U$, compare all open supersets using 6.2a, and insert $U$ itself into 6.4 for the reverse bound. |
| 6.8 | Apply `splitsOuter_of_le` (3.2a) with 6.6. For an open $W\supseteq A$ and a compact $K\subseteq W\cap U$, use 1.8 to make $W\setminus K$ open and 6.1 to add the mass of $K$ to that of each compact $J\subseteq W\setminus K$. Apply 2.2 over the inhabited subtypes of admissible compacts and 6.4 at the two cuts. |
| 6.9 | Apply `exists_split_sigmaAlgebra` (3.4) to 6.6, `borel_le_of_opens` (2.4) with 6.8, then `measure_of_outer` (3.5) with the resulting Borel splitting hypothesis. Use 6.2, 6.4 and 1.11 for the compact bounds. Use 6.7 on opens, 2.5 and 2.6 for measurability, and 2.14 for the upper bound on the supremum of compact measure masses. |
| 7.1, 7.2 | In the natural infimum for 7.1, use 5.7 with compact $K$ and nonempty $\operatorname{int}U$ to get a witness. Apply the defining natural minimum and the empty finite-cover case to get attainment, the lower bound for other covers, and the zero criterion. |
| 7.3 | Apply 7.2 under the given interior hypothesis to $K,L$, their compact union (1.5), and compact translates (5.5). In the additivity case split a minimum cover by which compact each translate meets, using the given nonintersection condition. |
| 7.4 | Apply 7.2 to $(K,L)$ and $(L,U)$ and use 7.2's upper bound on $N(K,U)$ for the finite image of pairs of centers under multiplication in that order. |
| 7.5, 7.6 | Use 7.1 in the ratio. Apply `subset_interior_of_isOpen` (1.9c) to the neighborhood containing $1$, and 1.9b to the reference interior. Apply 7.2 to show a positive denominator and 7.4 with $L=K_0$ for the bound. |
| 7.7 | In the family defined by 7.7a, apply 1.7b to the finitely many defining neighborhoods. The intersection contains $1$ and is closed under inversion by 5.3. The whole group witnesses the empty selection in `HasFiniteIntersections` (4.1). |
| 7.8 | Use 7.2, 7.3, 7.5 and 7.6 on each neighborhood index. Apply `IsPointwiseCluster` (4.5) on the whole-group tail for the universal laws, and on the 7.7a tail supplied by 5.11 for a disjoint pair. Test the affected coordinates together, including `translateCompact` (5.6) for invariance. Bundle the assumed nonnegative coordinates in 6.1, with invariance in the form 7.9. |
| 7.10 | Apply `exists_pointwise_cluster` (4.6) to 7.7, with ratios 7.5 and the `Set.Icc` bounds from 7.6. Pass the lower endpoints and the resulting cluster hypothesis to 7.8 with the same reference compact. |
| 8.3 | For each membership pattern, use 2.8c and 2.8g to make its cell in $O$ measurable. Apply `measure_fin_partition` (2.7) to the finite partitions of $O$, of each $F_i$, and to the $E_i$ selected by a pattern, using finite enumeration. Apply the section hypothesis at a point of each nonempty cell. The empty cells have zero mass. |
| 8.2a | Rewrite by 5.4b and apply `IsRegularHaarMeasure.leftInvariant` at $g^{-1}$ to the original Borel set. If measurability of the image is needed, apply 2.13 with 5.4a at $g^{-1}$. |
| 8.1 | Apply `measure_mono_on_measurable` (2.14) to Borel subsets of the whole open group (2.5), and 2.10 and 2.11 to exclude zero total mass. Apply the inner regularity field of 5.12 there, then its compact finiteness field. |
| 8.2 | Apply 8.1 and `finite_translate_cover` (5.7) with $U$ of nonempty interior by 1.9c. For `measure_fin_cover_le` (2.8), the compact is Borel by 2.6 and the translates are open by 5.4c, hence Borel by 2.5. Apply 8.2a to each translate. |
| 8.4 | For each compact $Q\subseteq V$, apply `exists_left_thickening` (5.10) to $Q,V$ and apply 5.7a to $K$ and the resulting $W$. Form the disjoint Borel cells with 2.5, 2.6, 2.8c, 2.8d and 2.8g. With $F_i=x_iQ$, apply 5.4b and 2.13 for measurability, then use center membership and $KV\subseteq O$. Apply 8.3 with $b=\mu(V)$, using 2.14 and 8.2a on the section bound by $yV$. Use 2.7 on the partition of $K$, then the compact finiteness and inner regularity fields of 5.12 with `ennreal_scale_bounds` (2.3), or the zero case of $\mu(K)$. |
| 8.5 | Use 1.11 and 1.9a–1.9b for cofinal open supersets contained in compacts. Intersect the two 5.9 neighborhoods with a symmetric one from 5.8 inside the compact neighborhood supplied by 1.10. Apply 8.2 and 2.14 with 5.12 to get positive finite masses of the common $V$. Apply 8.4 with the measures in opposite order, cancel the positive finite product, then use the two outer regularity formulas with 2.3 on the inhabited cofinal families and handle zero factors directly. Exchange the measures for the other inequality. |
| 9.1a | Unfold 6.2 and reindex by `translateCompact` (5.6) and its inverse. Transport compact-subset membership by 5.1 and group cancellation, and apply 7.9 to the reindexed masses. |
| 9.1 | Reindex the open supersets in 6.4 by left translation in both directions, with openness from 5.4c and the preimage identity from 5.4b. Apply 9.1a to their costs. |
| 9.2 | Apply `compact_nhds_inside_open` (1.10) at $1\in G$ and 7.10 to that reference compact. Apply 6.9 to the normalized content. Its compact lower bound, normalization and 2.11 give nonzero mass. Use 2.13 with 5.4a before using Borel agreement on the two sides of 9.1. The remaining three fields of 5.12 come directly from 6.9. |
| 9.3 | Apply the inner regularity fields of 5.12 on each open, then the outer regularity fields on each Borel set. Use 2.3 with the positive finite scalar at both steps and the assumed compact equality at the first. Finish with `measure_scale_apply` and `measure_ext_on_measurable` (2.12 and 2.10). |
| 9.4 | Use 1.10 for a compact reference neighborhood at $1$, 1.9a–1.9b for its interior, 8.2 for positivity there, and 2.5, 2.6 and 2.14 to transfer positivity to the compact. Use the finite-on-compacts fields and 8.5 at $K,L$ to form $c=\nu(L)/\mu(L)$ as a positive finite scalar and supply the compact comparison to 9.3. |

## Statement corrections and mathematical checks

| Part | Likely failure and what was checked |
| --- | --- |
| 5 and 8.4, centered cover | The general 5.7 concludes there is a finite set of centers in the group. It is too weak for $x_iQ\subseteq KV$ in 8.4, which needs $x_i\in K$. The new 5.7a makes center membership part of the conclusion. Its stronger conclusion uses an open neighborhood containing $1$, so $xW$ already contains its proposed center for each $x\in K$. The general statement was retained because $V$ in 5.7 can have interior away from the identity. |
| 5 and 7, side and separation | Checked $k^{-1}\ell=u^{-1}v$ for $k=gu$ and $\ell=gv$. Thus right thickening $KT$ is the one needed. The quantified tail includes every $U\subseteq V$ and gives exactly the separation premise of 7.3. Left thickening $WQ$ in 8.4 serves a different calculation. |
| 6, envelopes and splitting | An equality of the bundled measure with the original content on compacts would require more than the staged content laws. The existing 6.9 correctly supplies a lower bound and finite upper bound. In 6.8, $W\setminus K$ is open because the space is Hausdorff and contains $A\setminus U$ because $K\subseteq U$. Use 2.2 on inhabited families of compact subsets, each containing the empty compact. The Lean expressions have nested proof binders, so package the admissible compacts before commuting addition with their suprema. This handles infinite values without subtraction. |
| 7, quantifiers and normalization | Attainment alone is too weak for cover refinement. The staged 7.2 also explicitly provides minimality against every finite cover and the zero criterion. In 7.4 the refined centers are $ab$ from covers by $aL$ and $bU$. The reference count is positive for every neighborhood index by nonempty reference interior and 7.2. Bounds are uniform in $U$, and the same index subtype is used for the ratios, the tails and 4.6. The cluster law takes nonnegativity as a hypothesis supplied by 4.6. |
| 8.3 and 8.4, sections | Checked the disjointness assumption for the $E_i$ and that the $F_i$ may overlap. Empty membership cells contribute zero even if their putative section mass is infinite. For 8.4, $x^{-1}y=w^{-1}q\in WQ\subseteq V$, giving $y^{-1}x\in V$ by symmetry and the section inclusion in $yV$. Using $1\in V$ makes $K\subseteq O$ redundant in the staged 8.4. |
| 8.5 and 9.4, finite cancellation | Both neighborhood masses in 8.5 must come from the same $V$ and be positive and finite. Taking infima with zero factors also needs an inhabited admissible family, supplied by the compact shrinkings. The reference masses in 9.4 are positive by the nonempty interior and finite by compactness. The orientation of 8.5 yields $\nu(K)=(\nu(L)/\mu(L))\mu(K)$, the orientation required by 9.3. |
| 6 and 9, Borel boundary | 9.1 and 9.1a require no measurable-space instance. The two agreements of $\mu$ with the outer value in 9.2 use the Borel set and its Borel preimage. The Borel predicate and both final statements were kept exactly. I found no mathematical defect in the original Lean statement of 6.9 or either final theorem. |

## Earlier layers and policy

- Layer 1 now exposes the proved `isOpen_of_open_subsets` (1.7a), which the fixed-factor continuity argument uses. It also proves `subset_interior_of_isOpen` (1.9c) directly from the union defining the interior. The likely gap was access to the local test for openness, or using the already available inclusion in the wrong direction. The layer-1 proof supplies the needed direction with the open set itself as the witness.
- Layer 2 proves `measurable_inter_pair` (2.8g) for the rectangle cells. It writes the intersection as the difference from the measurable complement using `measurable_sdiff_pair` and a σ-algebra field. This keeps Borel closure in layer 2 and avoids importing a measure-domain convenience theorem.
- Layer 3 exposes the existing proved `splitsOuter_of_le` (3.2a) so layer 6 can use the one-sided criterion. Its proof and type are unchanged apart from visibility. This avoids repeating the reverse inequality supplied by outer subadditivity. Layer 4 already supplied exactly the finite-coordinate cluster statement.
- The allowlist adds homeomorphism and outer-measure constructors, the two elementary group cancellation identities, finite cardinality, the natural infimum operation and instance, and the cast, division, one and representation names for real and nonnegative real values. The reasons are next to the entries in [CheckPolicy.lean](checks/CheckPolicy.lean). The audit covers generated constants and records exactly the direct placeholders. The four existing file-scoped exceptions retain their scopes.

## Checks

| Command | Outcome and likely failure checked |
| --- | --- |
| `lake build` | Passed. All 36 warnings are the expected `sorry` warnings in layers 5–9. No warning comes from the additions to layers 1–3. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 modules. No blocked Haar, compact-content, or other blocked proof module entered the production imports. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 202 production declarations with 36 staged proofs. This checks exact names in types and bodies as well as placeholder registration. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent proofs still have exactly the two production theorem types and report only `propext`, `Classical.choice` and `Quot.sound`. |
| `lake env lean checks/CheckLayers.lean` | Passed. All layers pass import and declaration order and layers 1–4 remain proved. The reported references are for the current elaborated interfaces and bodies. The consumer map records additional references expected when the proof holes are filled. |

Temporary Lean applications checked the separation premise of 7.3, the fit from 7.6 and 7.7 into 4.6, the use of 6.8 with the packaged outer measure, translation of the Borel agreement by 9.1, and the two applications of 8.4 with the same neighborhood. These check applications of the interfaces. Mathematical proofs of the staged results belong to the subsequent runs.

Verbatim output of `checks/CheckLayers.lean`

```text
Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)
Checked 10 production modules and 202 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (383) | 26 | — | — | — | — | pass | proved |
| 2 | Haar/Measure/Basic.lean (407) | 31 | 1 | — | — | — | pass | proved |
| 3 | Haar/Measure/Caratheodory.lean (213) | 20 | 2 | — | — | — | pass | proved |
| 4 | Haar/Topology/Pointwise.lean (170) | 8 | — | — | — | — | pass | proved |
| 5 | Haar/Topology/Group.lean (75), Haar/Measure/Regularity.lean (25) | 16 | 1 | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslate_eq_preimage | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslateHomeomorph, Haar.leftTranslateHomeomorph._proof_1, Haar.leftTranslate_eq_preimage, Haar.translateCompact, Haar.translateCompact._proof_1 | 5 | pass | open |
| 6 | Haar/Measure/CompactContent.lean (75) | 12 | 1, 3 | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | 6 | pass | open |
| 7 | Haar/Construction/Covering.lean (71) | 11 | 1, 4, 5, 6 | Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | Haar.CompactContent.LeftInvariant, Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | 5, 7 | pass | open |
| 8 | Haar/Uniqueness/Rectangles.lean (50) | 6 | 1, 5 | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | 8 | pass | open |
| 9 | Haar/Basic.lean (37) | 5 | 1, 5, 6, 7 | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | 5, 9 | pass | open |
```

## Human decisions

No human decision is needed for these interfaces. The prerequisite choice remains with the human after the completed proof layers are measured, as specified in [CONCEPT.md](CONCEPT.md).
