# Layer 7 — Covering counts produce invariant content

All seven staged theorems in [Haar/Construction/Covering.lean](Haar/Construction/Covering.lean) have proofs. The eleven staged declaration types are preserved. The auxiliary declarations make the finite cover arguments, denominator check and cluster comparison explicit.

## Declarations in file order

Proposed IDs are for supporting declarations. The names are in namespace `Haar`.

| Decomposition ID | Declaration | Statement |
| --- | --- | --- |
| 7.1 | `coverNumber` | Take the infimum of the natural cardinalities of finite sets of centers whose left translates cover the set. |
| 7.2 | `coverNumber_attained` | A least cover exists, bounds the size of every cover from below, and has size zero exactly for the empty set. |
| Proposed 7.3a | `translate_finset_cover` | Left multiplication of the centers covers the translated set with at most the original number of centers. |
| Proposed 7.3b | `coverNumber_translate` | Translating a compact set preserves the least cover size by applying the center construction in both directions. |
| Proposed 7.3c | `coverNumber_union_le` | Joining the two least covers bounds the least cover size of the union by the sum. |
| Proposed 7.3d | `covers_filter_meets` | Restricting a cover to translates that meet the covered set still covers it. |
| Proposed 7.3e | `coverNumber_separated_le` | If no translate meets both compacts, each compact uses a disjoint group of centers from a least cover of their union. The two counts sum to at most the union count. |
| 7.3 | `coverNumber_laws` | The count is monotone, left invariant, subadditive on unions and additive on separated pairs. |
| Proposed 7.4a | `refine_finset_cover` | The products of two sets of centers cover the original set, with at most one center per ordered pair. |
| 7.4 | `coverNumber_refinement` | The count for a direct cover is at most the product of the two counts for a refinement through an intermediate compact. |
| 7.5 | `normalizedCover` | Divide the covering count by that of the reference compact, in the reals. |
| Proposed 7.6a | `neighborhood_interior` | Every neighborhood index has nonempty interior. |
| Proposed 7.6b | `reference_count_pos` | The reference compact with interior has a positive count at every index, also after casting the count to a real. |
| 7.6 | `normalizedCover_bounds` | The ratios lie in the uniform coordinate intervals and the reference ratio is one. |
| Proposed 7.6c | `normalizedCover_laws` | The count laws from 7.3 pass to ratios with the common positive denominator. |
| 7.7a | `neighborhoodTails` | The tail specified by a symmetric open identity neighborhood consists of the neighborhood indices it contains. |
| Proposed 7.7b | `wholeNeighborhood` | The entire group is an index in the family of symmetric open identity neighborhoods. |
| 7.7 | `neighborhood_tails_fip` | Intersect the finitely many specified neighborhoods to find one index in every selected tail. |
| 7.9 | `CompactContent.LeftInvariant` | A compact content gives every left translate of a compact set its original mass. |
| Proposed 7.8a | `CoordinateErrorBound` | An expression changes by less than the tolerance if all its tested coordinates change by less than half the tolerance. |
| Proposed 7.8b | `coordinateError_const` | A constant expression satisfies the error bound for any finite test set. |
| Proposed 7.8c | `coordinateError_eval` | A coordinate expression satisfies the error bound if that coordinate is tested. |
| Proposed 7.8d | `coordinateError_add` | The sum of two coordinate expressions satisfies the error bound if both coordinates are tested. |
| Proposed 7.8e | `cluster_comparisons` | The cluster value preserves weak inequalities and equalities holding throughout a tail between expressions with the finite coordinate error bound. |
| 7.8 | `normalized_cluster_laws` | A nonnegative real cluster value gives a compact content with those coordinates, left invariance and reference mass one. |
| 7.10 | `exists_normalizedContent` | Every reference compact with nonempty interior admits a left-invariant compact content of reference mass one. |

## Dependence

| Lower layer | Declarations used by layer 7 |
| --- | --- |
| 1 | `CompactSet`, `compact_empty`, `compact_union`, `interior_subset`, `subset_interior_of_isOpen`, `open_finset_inter` |
| 4 | `HasFiniteIntersections`, `IsPointwiseCluster`, `exists_pointwise_cluster` |
| 5 | `leftTranslate`, `SymmetricOpenOne`, `compact_leftTranslate`, `translateCompact`, `finite_translate_cover`, `exists_separating_neighborhood` |
| 6 | `CompactContent`, its constructor `CompactContent.mk` and its projection `CompactContent.mass` |

The layer closes over the supplied lower layers. Its only origins of transitive `sorryAx` are the staged layer 5 proofs of `finite_translate_cover`, `compact_leftTranslate` and `exists_separating_neighborhood`. The bundled translation `translateCompact` also uses `compact_leftTranslate`. Layer 6 supplies the content structure. No rule 3 additions, lower-layer statement changes or later-layer results were needed.

## Measurement

```sh
awk 'NF { n++ } END { print n }' Haar/Construction/Covering.lean
```

The command counted **381 nonblank lines**, within the **270–460** estimate in `DECOMPOSITION.md`.

| Block | Nonblank lines |
| --- | ---: |
| Setup and namespace | 9 |
| Minimum covers, counting laws and refinement | 166 |
| Normalization, denominator, bounds and ratio laws | 53 |
| Neighborhood tails and their finite-intersection property | 29 |
| Invariance definition, finite error tests, comparison and content assembly | 114 |
| Existence and closing | 10 |

## Proposed changes to DECOMPOSITION.md

- Add 7.3a–7.3e before 7.3. These are unnumbered supporting steps for translating centers, comparing in both directions, joining covers, filtering a cover and bounding the separated count. In the text, the separated count can follow the filtering observation directly.
- Add 7.4a before 7.4 to expose the finite set of product centers. The two minimizing covers can then be plugged into that bookkeeping step.
- Add 7.6a and 7.6b before 7.6, and 7.6c immediately after it. The first two explain the hypotheses that make the denominator positive. The third records the transfer from the natural counts to the ratios once for all the comparisons in 7.8.
- Add 7.7b between 7.7a and 7.7 as a small Lean support definition. The whole group supplies the unrestricted tail for 7.8 and the intersection of an empty selection for 7.7.
- Add 7.8a–7.8e before 7.8. The error-bound definition and its three elementary cases can sit inside the prose proof of the comparison principle. The comparison principle expresses how a strict gap would survive the simultaneous test, and it applies both to the whole-group tail and to the separation tail from 5.11.
- Record 381 measured Lean lines. Retain the existing results, numbering and statement order.

## Allowlist additions

The 100 exact names below are in the `-- layer 7` block in [checks/CheckPolicy.lean](checks/CheckPolicy.lean). The counting lemmas concern ordinary finite sets. The coverage, separation and refinement arguments are proved in the layer. The real arithmetic is the elementary ordered-field arithmetic and absolute-value analysis of layer 0. During the audit I replaced the cast equivalence by the monotonicity direction needed in the proof and supplied the nonzero divisor for halving explicitly. This avoided elaborated references to the real floor structure.

| Name | Reason |
| --- | --- |
| `AddCommGroup.toDivisionAddCommMonoid` | Additive division structure inherited from a commutative additive group. |
| `AddGroup.toSubtractionMonoid` | Subtraction and its laws inherited from an additive group. |
| `AddGroupWithOne.toAddMonoidWithOne` | Addition and one inherited from an additive group with one. |
| `AddLeftCancelSemigroup.toIsLeftCancelAdd` | Left cancellation supplied by the additive semigroup. |
| `AddMonoidWithOne.toNatCast` | Natural-number cast supplied by addition and one. |
| `DivInvMonoid.toInv` | Inverse operation inherited from a division monoid. |
| `DivisionSemiring.toGroupWithZero` | Multiplicative group with zero inherited from a division semiring. |
| `DivisionSemiring.toSemiring` | Semiring structure inherited from a division semiring. |
| `Eq.le` | Equality implies a weak inequality. |
| `Field.toSemifield` | Semifield structure inherited from the real field. |
| `Finset.card_eq_zero` | A finite set has zero cardinality exactly when it is empty. |
| `Finset.card_image_le` | A finite image has at most as many elements as its domain. |
| `Finset.card_le_card` | An included finite set has at most as many elements. |
| `Finset.card_product` | The number of ordered pairs is the product of the two finite cardinalities. |
| `Finset.card_union_le` | The union of two finite sets has at most the sum of their cardinalities. |
| `Finset.card_union_of_disjoint` | Disjoint finite sets have additive cardinalities. |
| `Finset.decidableMem` | Finite-set membership decision from decidable equality. |
| `Finset.disjoint_left` | Finite-set disjointness excludes a common member. |
| `Finset.instOrderBot` | The empty finite set is least by inclusion. |
| `Finset.instSProd` | Cartesian product of finite sets. |
| `Finset.mem_product` | Membership in a finite Cartesian product tests both entries. |
| `GroupWithZero.toDivInvMonoid` | Division structure inherited from a group with zero. |
| `GroupWithZero.toMonoidWithZero` | Multiplication and zero structure inherited from a group with zero. |
| `IsLeftCancelAdd.addLeftReflectLE_of_addLeftReflectLT` | Strict additive order cancellation yields weak cancellation in a linear order. |
| `IsRightCancelAdd.addRightStrictMono_of_addRightMono` | Right addition preserves strict order by cancellation and weak monotonicity. |
| `IsStrictOrderedRing.toMulPosStrictMono` | Right multiplication by a positive factor preserves strict order. |
| `IsStrictOrderedRing.toPosMulStrictMono` | Left multiplication by a positive factor preserves strict order. |
| `LT.lt.le` | A strict inequality implies a weak inequality. |
| `LT.lt.ne'` | A strict inequality gives disequality in reverse order. |
| `Monoid.toSemigroup` | Associative multiplication inherited from a monoid. |
| `MonoidWithZero.toMulZeroOneClass` | Multiplication with zero and one inherited from a monoid with zero. |
| `MulPosReflectLE.toMulPosReflectLT` | Weak order reflection by a positive right factor gives strict reflection. |
| `MulPosStrictMono.toMulPosReflectLE` | Strict monotonicity of right multiplication by a positive factor reflects weak order. |
| `MulZeroClass.toMul` | Multiplication inherited from its structure with zero. |
| `MulZeroClass.toZero` | Zero inherited from its structure with multiplication. |
| `MulZeroOneClass.toMulZeroClass` | Multiplication and zero inherited from the structure also carrying one. |
| `Nat.AtLeastTwo` | Natural numeral vocabulary for numerals starting at two. |
| `Nat.cast_add` | The natural-number embedding preserves addition. |
| `Nat.cast_mul` | The natural-number embedding preserves multiplication. |
| `Nat.cast_nonneg` | The real embedding of a natural number is nonnegative. |
| `Nat.cast_pos` | The real embedding of a positive natural number is positive and conversely. |
| `Nat.cast_zero` | The natural-number embedding preserves zero. |
| `Nat.find_min'` | The least natural-number witness lies below any given witness. |
| `Nat.instAtLeastTwoHAddOfNat` | Supplies numeral evidence for two and larger natural literals. |
| `Nat.mono_cast` | The natural-number embedding into the reals preserves weak order. |
| `Nat.sInf_def` | A nonempty set of naturals has its least witness as the defining infimum. |
| `NegZeroClass.toZero` | Zero inherited from its structure with negation. |
| `NonAssocSemiring.toAddCommMonoidWithOne` | Commutative addition and one inherited from a semiring. |
| `NonAssocSemiring.toNonUnitalNonAssocSemiring` | Projects the operations independent of the unit and associativity laws. |
| `NonUnitalNonAssocSemiring.toDistrib` | Distributivity inherited from the semiring structure. |
| `PosMulReflectLE.toPosMulReflectLT` | Weak order reflection by a positive left factor gives strict reflection. |
| `PosMulStrictMono.toPosMulReflectLE` | Strict monotonicity of left multiplication by a positive factor reflects weak order. |
| `Real.decidableLE` | Decidable real weak order. |
| `Real.instAddCommSemigroup` | Associative and commutative real addition. |
| `Real.instAddLeftCancelSemigroup` | Left cancellation for real addition. |
| `Real.instAddSemigroup` | Associative real addition. |
| `Real.instField` | Real field operations and laws. |
| `Real.instIsOrderedRing` | Compatibility of real arithmetic with its order. |
| `Real.instIsStrictOrderedRing` | Compatibility of real multiplication with strict order. |
| `Real.instNontrivial` | The reals have distinct elements. |
| `Real.instRing` | Real ring operations and laws. |
| `Real.instZeroLEOneClass` | Zero is at most one in the real order. |
| `Real.semiring` | Real semiring operations and laws. |
| `Ring.toAddGroupWithOne` | Addition, subtraction and one inherited from a ring. |
| `Semifield.toCommSemiring` | Commutative semiring structure inherited from a semifield. |
| `Semifield.toDivisionSemiring` | Division semiring structure inherited from a semifield. |
| `Semiring.toNonAssocSemiring` | Semiring operations projected without multiplicative associativity. |
| `Set.decidableOfPred` | Decidable membership from a decidable defining predicate. |
| `Set.notMem_empty` | The empty set has no elements. |
| `SubNegZeroMonoid.toNegZeroClass` | Negation and zero inherited from the subtraction structure. |
| `SubtractionCommMonoid.toSubtractionMonoid` | Subtraction structure inherited from a commutative one. |
| `SubtractionMonoid.toSubNegMonoid` | Subtraction and negation inherited from the subtraction monoid. |
| `SubtractionMonoid.toSubNegZeroMonoid` | Subtraction, negation and zero inherited from the subtraction monoid. |
| `abs_add_le` | The real absolute value satisfies the triangle inequality. |
| `abs_zero` | The absolute value of zero is zero. |
| `addRightReflectLE_of_addLeftReflectLE` | Commutativity gives right additive order cancellation from left cancellation. |
| `add_div` | Dividing a sum distributes over addition. |
| `add_halves` | Two equal halves sum to the original real number. |
| `add_lt_add` | Strict inequalities add termwise. |
| `add_lt_add_left` | Adding the same term on the right preserves strict order. |
| `add_sub_add_comm` | The difference of two sums is the sum of the corresponding differences. |
| `contravariant_lt_of_covariant_le` | In a linear order, weak monotonicity gives strict reflection. |
| `div_le_div_of_nonneg_right` | Division by a common nonnegative real preserves weak order. |
| `div_le_iff₀` | An inequality with a positive denominator can be multiplied by that denominator. |
| `div_nonneg` | A quotient of nonnegative reals is nonnegative. |
| `div_self` | A nonzero real divided by itself is one. |
| `half_lt_self` | Halving a positive real strictly decreases it. |
| `half_pos` | The half of a positive real is positive. |
| `instIsRightCancelAddOfAddRightReflectLE` | Right additive order reflection supplies right additive cancellation. |
| `instMulZeroClassOfSemiring` | Multiplication with zero supplied by a semiring. |
| `instOfNatAtLeastTwo` | Numeral interpretation using the natural-number cast. |
| `instTransLELT` | Composition of a weak and a strict inequality. |
| `instTransLT` | Composition of two strict inequalities. |
| `instTransLTLE` | Composition of a strict and a weak inequality. |
| `lt_irrefl` | No element is strictly below itself. |
| `lt_trans` | Transitivity of strict inequality. |
| `sub_add_cancel` | Adding back a subtracted term restores the original value. |
| `sub_pos` | A real difference is positive exactly when its minuend is larger. |
| `sub_self` | A real number minus itself is zero. |
| `zero_div` | Zero divided by a real is zero. |

## Checks

| Command | Outcome |
| --- | --- |
| `lake build` | Passed with 29 warnings, all for staged `sorry` proofs in layers 5, 6, 8 and 9. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 imported modules and found no blocked imports. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 220 production declarations with 29 staged proofs, including the private bodies and generated references. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent proofs establish the exact existence and uniqueness types and report `propext`, `Classical.choice` and `Quot.sound`. |
| `lake env lean checks/CheckLayers.lean` | Passed. Layer 7 is proved over the staged statements of layer 5 and passes the layer order check. |

The commands used the supplied package copies without a package override.

### Verbatim CheckLayers output

```text
Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)
Checked 10 production modules and 220 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (383) | 26 | — | — | — | — | pass | proved |
| 2 | Haar/Measure/Basic.lean (407) | 31 | 1 | — | — | — | pass | proved |
| 3 | Haar/Measure/Caratheodory.lean (213) | 20 | 2 | — | — | — | pass | proved |
| 4 | Haar/Topology/Pointwise.lean (170) | 8 | — | — | — | — | pass | proved |
| 5 | Haar/Topology/Group.lean (75), Haar/Measure/Regularity.lean (25) | 16 | 1 | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslate_eq_preimage | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslateHomeomorph, Haar.leftTranslateHomeomorph._proof_1, Haar.leftTranslate_eq_preimage, Haar.translateCompact, Haar.translateCompact._proof_1 | 5 | pass | open |
| 6 | Haar/Measure/CompactContent.lean (75) | 12 | 1, 3 | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | 6 | pass | open |
| 7 | Haar/Construction/Covering.lean (381) | 26 | 1, 4, 5, 6 | — | Haar.CompactContent.LeftInvariant, Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws, _private.Haar.Construction.Covering.0.Haar.coverNumber_separated_le, _private.Haar.Construction.Covering.0.Haar.coverNumber_translate, _private.Haar.Construction.Covering.0.Haar.coverNumber_union_le, _private.Haar.Construction.Covering.0.Haar.normalizedCover_laws, _private.Haar.Construction.Covering.0.Haar.reference_count_pos | 5 | pass | proved over the staged statements of layers 5 |
| 8 | Haar/Uniqueness/Rectangles.lean (50) | 6 | 1, 5 | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | 8 | pass | open |
| 9 | Haar/Basic.lean (37) | 5 | 1, 5, 6, 7 | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | 5, 9 | pass | open |
```

## Risks checked

| Part | Most likely failure and what I checked |
| --- | --- |
| Attainment and the empty set | The natural infimum could use its empty-family convention. The finite translate cover from 5.7 gives a witness before the proof reads the infimum as a least witness. In the zero case the minimizing set of centers is empty and any alleged covered point would require one of its members. The converse uses the empty cover. |
| Monotonicity and translation | For a noncommutative group, the new center has to be `g * a`, and the reverse inequality has to apply the inverse translation to the entire translated compact. The proof checks both memberships via associativity and left cancellation, and obtains monotonicity by reusing a cover of the larger set. |
| Union and separation | The two covers in subadditivity can share centers. The joined cover uses the finite union inequality. For the reverse inequality the filters cover their respective compacts, their center sets are disjoint by the separation hypothesis, and their union is contained in the original minimizing set. Unused centers are allowed. |
| Refinement | Products of different pairs can coincide, and switching the order of the factors can invalidate coverage. The proof constructs the image of the finite Cartesian product under `(a,b) ↦ a * b` and uses the image cardinality bound. Coverage follows from `x = a * (b * z)`. |
| Normalization | A zero reference count would invalidate division and reference mass one, and an index-dependent bound would prevent the application of 4.6. Nonempty reference interior excludes a zero count at every index. Refinement gives the same bound `N(K,K₀)` for each index. |
| Tails | Intersecting neighborhoods must preserve openness, identity membership and inversion closure, and the empty selection must have a witness. The finite open intersection result supplies openness. Membership proves the other two properties and containment in each selected neighborhood. The empty intersection gives the whole group. |
| Cluster comparison | Separate witnesses for separate coordinates would not preserve the inequalities. One application of the cluster test works on the union coordinate and both summands together in the required tail. If the proposed limit inequality fails, each expression changes by less than half the gap, which would force a strict inequality of a real with itself. Equalities use both directions. |
| Content assembly | Without the separation tail, disjointness of compacts alone does not give count additivity at every index. The equality uses 5.11 with the explicit inclusion of the sampled neighborhood in the chosen separating neighborhood. All five mass properties and the reference identity are checked in real coordinates before or while bundling them as nonnegative reals. |
| Dependency and policy | The staged layer 5 proofs can be reached implicitly through bundled translation and a generated compactness proof. The layer check traverses those references and reports only layer 5 as a staged origin. The exact-name audit also checks the arithmetic instances and the private finite-cover and error-test helpers. |

The final checks found no unresolved issues in layer 7.
