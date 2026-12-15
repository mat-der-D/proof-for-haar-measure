# Layer 6 — Compact content extends to a regular Borel measure

All eight staged proofs are complete. The twelve planned declarations retain their types and file order. Fifteen private supporting declarations make the intermediate steps explicit. The final extension has Borel agreement, a lower bound and a finite upper bound on compact masses, outer regularity on Borel sets, and compact inner regularity on opens.

## Declarations in file order

Names beginning with `CompactContent` and the halving declarations are in `Haar`.

| ID or use | Declaration | Statement |
| --- | --- | --- |
| 6.1 | `CompactContent` | A finite nonnegative mass on compact sets with zero, monotonicity, subadditivity and disjoint additivity fields. |
| 6.2 | `CompactContent.openValue` | The supremum of the content over compact subsets of a set. |
| 6.4 | `CompactContent.outerValue` | The infimum of the open values of open supersets. |
| Support for 6.2 | `CompactContent.mass_le_openValue` | The content of a compact subset bounds the open value below. |
| 6.2a | `CompactContent.openValue_mono` | Inclusion increases the open value weakly. |
| Support for 6.3 | `CompactContent.mass_finset_union_le` | The content of a finite compact union is at most the sum of the contents. |
| 6.3 | `CompactContent.openValue_subadditive` | The open value of a countable union of opens is at most the sum of their open values. |
| Support for 6.4 | `CompactContent.outerValue_le_openValue` | Every open superset bounds the outer value above. |
| Support for 6.4 | `CompactContent.le_outerValue` | A lower bound on all open superset costs bounds the outer value below. |
| 6.4a | `CompactContent.outerValue_empty` | The outer value of the empty set is zero. |
| 6.4b | `CompactContent.outerValue_mono` | Inclusion increases the outer value weakly. |
| Support for 6.5 | `CompactContent.exists_open_superset_lt` | A strict upper bound on the outer value admits an open superset below that bound. |
| Support for 6.5 | `halvingRemainder` | The remaining budget after $n$ halvings is $\varepsilon 2^{-n}$. |
| Support for 6.5 | `halvingRemainder_pos` | Every finite number of halvings preserves positivity. |
| Support for 6.5 | `sum_halvingRemainder_add` | The first $n$ allocations plus the remainder after $n$ halvings equal the starting budget. |
| Support for 6.5 | `CompactContent.outerValue_iUnion_le_add` | If the comparison sum is finite, a positive error budget bounds the excess for the union. |
| 6.5 | `CompactContent.outerValue_subadditive` | The outer value of a countable union of arbitrary sets is bounded by the sum of their outer values. |
| 6.6 | `CompactContent.outerMeasure` | The outer value bundled using its zero, monotonicity and subadditivity properties. |
| 6.7 | `CompactContent.outerMeasure_apply_open` | The outer measure agrees with the open value on opens. |
| Support for 6.8 | `CompactContent.add_openValue_le` | A bound on each compact test plus a fixed summand bounds the open supremum plus that summand. |
| Support for 6.8 | `CompactContent.mass_add_openValue_sdiff_le` | The ambient open value bounds the sum of a compact subset's content and the value of what remains. |
| 6.8 | `CompactContent.opens_split` | Every open set splits this outer measure. |
| Support for 6.9 | `CompactContent.exists_borel_extension` | Restricting the outer measure gives a measure agreeing with it on Borel sets. |
| Support for 6.9 | `CompactContent.compact_outerValue_bounds` | The outer value of a compact set dominates its content and is finite. |
| Support for 6.9 | `CompactContent.measure_outer_regular` | Borel agreement with the outer value gives the open-superset infimum formula. |
| Support for 6.9 | `CompactContent.measure_inner_regular` | Borel agreement with the outer value gives the compact-subset supremum formula on opens. |
| 6.9 | `CompactContent.exists_regular_extension` | There is a Borel measure with the agreement, compact bounds and two regularity formulas above. |

## Dependence

The only direct import is `Haar.Measure.Caratheodory`. I checked the direct lower-layer constants in the elaborated types and bodies.

- Layer 1 supplies `CompactSet`, `compact_empty`, `compact_union`, `compact_finset_union`, `isOpen_of_open_subsets`, `compact_isClosed`, `isOpen_interior`, `interior_subset`, `compact_inside_open` and `finite_compact_cover`.
- Layer 2 supplies `ennreal_tsum_eq_finset_sup`, `ennreal_tsum_eq_range_sup`, `ennreal_add_sup`, `borel_le_of_opens`, `measurable_open`, `measurable_compact` and `measure_mono_on_measurable`.
- Layer 3 supplies `SplitsOuter`, `splitsOuter_of_le`, `exists_split_sigmaAlgebra` and `measure_of_outer`.

All referenced lower-layer declarations are proved. Layer 6 closes without staged dependencies. Rule 3 required zero additions. The earlier interfaces supplied the required statements, and there was no dependency on a later layer.

## Measurement

```sh
awk 'NF {n++} END {print n}' Haar/Measure/CompactContent.lean
```

The command reports **325 nonblank lines**, within the planned 250–400. The 5–8 page estimate is for the manuscript and remains an estimate.

| File block | Nonblank lines |
| --- | ---: |
| Header, structure and envelopes | 23 |
| Compact tests, finite compact unions and open subadditivity | 66 |
| Outer envelope bounds, empty value and monotonicity | 24 |
| Strict approximation, dyadic budget and outer subadditivity | 79 |
| Outer measure, agreement on opens and splitting | 62 |
| Borel restriction, compact bounds, regularity and assembly | 71 |

Bundling the compact pieces and rewriting the proof-indexed suprema and infima account for much of the Lean bookkeeping. The largest single block chooses the open approximations and proves the partial-sum error bound.

## Allowlist additions

| Name | Reason |
| --- | --- |
| `AddMonoidWithOne.toNatCast` | Numeral representation through the natural cast. |
| `CompleteSemilatticeInf.toInfSet` | Projection to the infimum operation. |
| `CompleteSemilatticeSup.toPartialOrder` | Projection to the underlying partial order. |
| `ENNReal.add_halves` | Elementary halving identity, including at infinity. |
| `ENNReal.add_lt_add_iff_left` | Elementary strict order cancellation with a finite common addend. |
| `ENNReal.coe_add` | Representation of finite addition in the extended type. |
| `ENNReal.coe_le_coe` | Representation of finite comparison in the extended type. |
| `ENNReal.coe_lt_top` | Representation law that every finite embedding lies below infinity. |
| `ENNReal.half_pos` | Elementary positivity of half a nonzero extended nonnegative value. |
| `ENNReal.instDenselyOrdered` | Elementary density for the extended interval. Between finite endpoints one can take their midpoint, and below an infinite upper endpoint one can add one to the lower endpoint. |
| `ENNReal.instDivInvMonoid` | Extended division and its algebraic structure. |
| `ENNReal.instOrderBot` | The bottom-order structure with zero as the least value. |
| `Finset.decidableMem` | Decidable finite membership used to bundle compact pieces. |
| `Finset.sum_add_distrib` | Elementary distribution of a finite sum over addition. |
| `Finset.sum_singleton` | Elementary evaluation of a one-term sum. |
| `Nat.AtLeastTwo` | Numeric class for representing numerals of at least two. |
| `Nat.instAtLeastTwoHAddOfNat` | Instance of the numeric class for two. |
| `OrderBot.toBot` | Projection to the bottom element. |
| `add_le_add` | Elementary weak monotonicity of addition in two arguments. |
| `bot_le` | Defining lower-bound rule for bottom. |
| `exists_between` | The elementary interval-density rule used to choose a strict intermediate bound. |
| `instOfNatAtLeastTwo` | Interprets the numeral through the natural cast. |
| `instTransLELT` | Transitivity of a weak comparison followed by a strict one. |
| `le_iSup_of_le` | A lower bound of one entry lies below the supremum. |
| `le_of_lt` | Strict comparison implies weak comparison. |
| `le_refl` | Reflexivity of weak comparison. |
| `lt_of_le_of_ne` | A weak comparison of distinct values is strict. |
| `ne_of_lt` | Strict comparison implies distinctness. |

## Proposed changes to DECOMPOSITION.md

- Record the 325-line measurement. Keep all existing IDs, kinds and statements.
- Add the private declarations above as unnumbered support near their uses. The compact-test and open-superset bounds explain how to use the two envelopes. The finite-union lemma exposes the induction on the number of compact pieces.
- For 6.5, cite both 2.1 and 2.1g. In the paragraph, derive the geometric budget by keeping track of the half left at each step. The final comparison can assume the union's value exceeds the sum, choose a strict intermediate bound, and use the gap from the sum as the error budget. This proves the same limiting inference via order and accounts for the infinite case.
- For 6.8, place the compact-removal estimate before the splitting argument. Mention the empty compact as an admissible index when applying 2.2 to each compact supremum.
- For 6.9, present the Borel restriction, compact bounds and the two regularity formulas as four supporting steps. The Borel agreement is what permits using the bundled measure in the last three steps.

## Verification and risks checked

| Part | Likely failure and what was checked |
| --- | --- |
| Open subadditivity | Multiple pieces with the same index would charge that open value repeatedly. The proof takes one compact piece per selected index from 1.12, inducts over that finite set, and compares its subsum with the full sum through 2.1. The empty cover gives the empty compact union and zero sum. |
| Outer envelope and error budget | An infimum need not be attained, and strict addition requires a finite term. The proof chooses costs below strict bounds, establishes finiteness of every summand from the finite full sum, and sums the budgets using the halving identity on finite prefixes. If the comparison sum is infinite, it cannot lie strictly below the proposed union value. |
| Splitting | The remainder open set must contain the right cut, and adding a fixed term to a supremum needs a nonempty family. Hausdorff compact closedness gives openness of $W\setminus K$. Containment follows from $K\subseteq U$, and the empty compact witnesses both nonempty families. The estimates use addition and order comparisons throughout, which also apply at infinite values. |
| Borel restriction | Introducing the splitting sigma-algebra next to the Borel one initially caused Lean to select the wrong measurable-space instance. The proof now names the ambient instance, transports each Borel proof through the defining equality, and passes the ambient instance explicitly to 3.5. |
| Compact bounds and regularity | Compact content could be confused with compact measure mass, or an all-set agreement used outside its domain. The lower bound follows by testing each open superset, and a compact neighborhood of the given compact set gives a finite upper bound. Every use of agreement for the regularity formulas has an open or compact Borel witness. |
| Interfaces and policy | Downstream code could fail against a changed declaration, or elaboration could hide an imported theorem. The library build checks the existing uses, and the policy check audits private and generated references. The layer check traces the import order and the origins of any staged proofs. |

These checks found no unresolved issue in layer 6. The default Lake commands used the existing package copies.

| Command | Outcome |
| --- | --- |
| `lake build` | Passed. The 28 warnings are the expected staged `sorry` warnings in layers 5, 7, 8 and 9. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 modules and found zero blocked imports. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 221 production declarations with 28 staged proofs. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent proofs match both Haar theorem types and depend only on `propext`, `Classical.choice` and `Quot.sound`. |
| `lake env lean checks/CheckLayers.lean` | Passed. Layer 6 reports `proved` with references to layers 1, 2 and 3. |

Verbatim output of `lake env lean checks/CheckLayers.lean`

```text
Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)
Checked 10 production modules and 221 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (383) | 26 | — | — | — | — | pass | proved |
| 2 | Haar/Measure/Basic.lean (407) | 31 | 1 | — | — | — | pass | proved |
| 3 | Haar/Measure/Caratheodory.lean (213) | 20 | 2 | — | — | — | pass | proved |
| 4 | Haar/Topology/Pointwise.lean (170) | 8 | — | — | — | — | pass | proved |
| 5 | Haar/Topology/Group.lean (75), Haar/Measure/Regularity.lean (25) | 16 | 1 | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslate_eq_preimage | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslateHomeomorph, Haar.leftTranslateHomeomorph._proof_1, Haar.leftTranslate_eq_preimage, Haar.translateCompact, Haar.translateCompact._proof_1 | 5 | pass | open |
| 6 | Haar/Measure/CompactContent.lean (325) | 27 | 1, 2, 3 | — | — | — | pass | proved |
| 7 | Haar/Construction/Covering.lean (71) | 11 | 1, 4, 5, 6 | Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | Haar.CompactContent.LeftInvariant, Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | 5, 7 | pass | open |
| 8 | Haar/Uniqueness/Rectangles.lean (50) | 6 | 1, 5 | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | 8 | pass | open |
| 9 | Haar/Basic.lean (37) | 5 | 1, 5, 6, 7 | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | 5, 9 | pass | open |
```

