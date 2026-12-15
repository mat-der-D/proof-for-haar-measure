# Layer 9 — Assemble the two Haar theorems

All five planned declarations are proved over the existing lower-layer interfaces. The five staged statements and their file order are preserved, along with the definition of `IsRegularHaarMeasure`. [Lean source](Haar/Basic.lean)

## Declarations in file order

| ID | Declaration in `Haar` | Statement |
| --- | --- | --- |
| 9.1a | `CompactContent.openValue_leftInvariant` | For a left-invariant compact content, the supremum over compact subsets of any set is preserved by left translation. |
| 9.1 | `CompactContent.outerValue_leftInvariant` | The outer value of a left-invariant compact content is preserved by left-translation preimages of arbitrary sets. |
| 9.2 | `exists_regularHaarMeasure` | Every locally compact Hausdorff topological group has a regular left Haar measure on its Borel sets. |
| 9.3 | `regular_eq_smul_of_compact` | If two regular Haar measures have proportional masses on all compacts with a fixed positive finite factor, they are proportional as measures with that factor. |
| 9.4 | `regularHaarMeasure_unique` | Two regular left Haar measures differ by a strictly positive finite scalar. |

## Dependence

The direct imports are `Haar.Construction.Covering` (layer 7) and `Haar.Uniqueness.Rectangles` (layer 8). The following are the direct references to lower-layer declarations in each elaborated type and body. Names are in namespace `Haar`.

| ID | Lower-layer references |
| --- | --- |
| 9.1a | `CompactSet` (1.9), `leftTranslate` (5.1), `translateCompact` (5.6), `CompactContent` and `CompactContent.mass` (6.1), `CompactContent.openValue` (6.2), `CompactContent.LeftInvariant` (7.9). |
| 9.1 | `leftTranslate` (5.1), `leftTranslate_eq_preimage` (5.4b), `isOpen_leftTranslate` (5.4c), `CompactContent` (6.1), `CompactContent.openValue` (6.2), `CompactContent.outerValue` (6.4), `CompactContent.LeftInvariant` (7.9). |
| 9.2 | `CompactSet` (1.9), `compact_nhds_inside_open` (1.10), `measure_zero_apply` (2.11), `measurable_preimage_continuous` (2.13), `continuous_leftMul` (5.4a), `IsRegularHaarMeasure` and `IsRegularHaarMeasure.mk` (5.12), `CompactContent` and `CompactContent.mass` (6.1), `CompactContent.outerValue` (6.4), `CompactContent.exists_regular_extension` (6.9), `CompactContent.LeftInvariant` (7.9), `exists_normalizedContent` (7.10). |
| 9.3 | `CompactSet` (1.9), `ennreal_scale_bounds` (2.3), `measure_ext_on_measurable` (2.10), `measure_scale_apply` (2.12), `IsRegularHaarMeasure` and its fields `innerRegularOnOpens` and `outerRegular` (5.12). |
| 9.4 | `CompactSet` (1.9), `isOpen_interior` (1.9a), `interior_subset` (1.9b), `compact_nhds_inside_open` (1.10), `measurable_open` (2.5), `measurable_compact` (2.6), `measure_mono_on_measurable` (2.14), `IsRegularHaarMeasure` and `IsRegularHaarMeasure.finiteOnCompacts` (5.12), `regular_positive_open` (8.2), `compact_cross_mass` (8.5). |

Both main theorems close with the lower-layer interfaces as supplied, using proved declarations from layers 1–2 and staged results where needed. The per-declaration traversal of the private OLean dependency graph found these direct sources of inherited `sorryAx`.

| ID | Staged proofs reached |
| --- | --- |
| 9.1a | `compact_leftTranslate` (5.5). |
| 9.1 | `leftTranslate_eq_preimage` (5.4b), `isOpen_leftTranslate` (5.4c), and `compact_leftTranslate` (5.5) through 9.1a. |
| 9.2 | `continuous_leftMul` (5.4a), the three layer 5 sources of 9.1, `CompactContent.exists_regular_extension` (6.9), and `exists_normalizedContent` (7.10). |
| 9.3 | None. |
| 9.4 | `regular_positive_open` (8.2) and `compact_cross_mass` (8.5). |

`#print axioms` reports the inherited axiom on both main theorems. The origin scan and the absence of a direct `sorry` in the layer establish that it enters exclusively from lower layers. Rule 3 required zero additions or changes to earlier-layer interfaces. Every part closed using the planned prerequisites.

## Measurement

```sh
awk 'NF {n++} END {print n}' Haar/Basic.lean
```

**130 nonblank lines**, within the estimate of **90–155** in `DECOMPOSITION.md`. The 2–3 page range remains a manuscript estimate. The two reindexing proofs take 44 lines together. The largest single block is uniqueness, where positivity, the finite-value coercions and cancellation account for most of the work.

| Block | Nonblank lines |
| --- | ---: |
| Module headers, variable declarations and namespace delimiters | 11 |
| 9.1a, reindex the compact subsets | 19 |
| 9.1, reindex the open supersets | 25 |
| 9.2, normalize the content and supply the five fields | 16 |
| 9.3, transfer the scale to opens and then to Borel sets | 22 |
| 9.4, obtain positive finite reference masses and solve the compact cross-mass equation | 37 |

## Allowlist additions

The audit required the following 36 names. The finite-value coercion laws only identify the number represented before and after embedding. In particular, `ENNReal.toNNReal_pos` is used after establishing both hypotheses, nonzero mass and mass below infinity. The indexed-bound rules and congruences serve the local reindexing and regularity arguments. [Policy check](checks/CheckPolicy.lean)

| Exact name | Reason |
| --- | --- |
| `DivInvMonoid.toInv` | Inverse operation of the group structure. |
| `DivisionMonoid.toInvolutiveInv` | Involutivity field of group inversion. |
| `DivisionSemiring.toGroupWithZero` | Inherited multiplicative structure with nonzero inverses. |
| `ENNReal.coe_mul` | The finite-value embedding preserves multiplication. |
| `ENNReal.coe_one` | The finite-value embedding preserves one. |
| `ENNReal.coe_toNNReal` | Reading back the finite part and embedding recovers a finite value. |
| `ENNReal.instCharZero` | Natural numbers embed faithfully in the extended nonnegative reals. |
| `ENNReal.instIsOrderedRing` | Extended nonnegative arithmetic order structure. |
| `ENNReal.toNNReal` | Reads the finite component of an extended nonnegative value. |
| `ENNReal.toNNReal_pos` | Reading the finite component preserves strict positivity below infinity. |
| `GroupWithZero.toMonoidWithZero` | Inherited multiplication with zero and one. |
| `InvolutiveInv.toInv` | Inverse operation of the involutive inverse structure. |
| `IsOrderedRing.toZeroLEOneClass` | The defining order comparison between zero and one. |
| `LinearOrderedCommGroupWithZero.toLinearOrderedCommMonoidWithZero` | Inherited ordered multiplication with zero. |
| `LinearOrderedCommMonoidWithZero.toPosMulStrictMono` | Strict monotonicity field for positive multiplication. |
| `MonoidWithZero.toMulZeroOneClass` | Inherited multiplication with zero and one. |
| `MulZeroClass.toMul` | Multiplication operation of the structure with zero. |
| `MulZeroClass.toZero` | Zero of the multiplicative structure with zero. |
| `MulZeroOneClass.toMulZeroClass` | Inherited multiplication and zero structure. |
| `NNReal.instDiv` | Division of finite nonnegative reals. |
| `NNReal.instLinearOrder` | Order of finite nonnegative reals. |
| `NNReal.instLinearOrderedCommGroupWithZero` | Ordered multiplication and positive division of finite nonnegative reals. |
| `NNReal.instSemifield` | Arithmetic of finite nonnegative reals. |
| `NeZero.charZero_one` | One is nonzero in characteristic zero. |
| `PosMulReflectLE.toPosMulReflectLT` | Positive multiplication reflects strict inequalities. |
| `PosMulStrictMono.toPosMulReflectLE` | Positive strict monotonicity reflects weak inequalities in a linear order. |
| `Semifield.toDivisionSemiring` | Inherited arithmetic with division. |
| `div_mul_cancel₀` | Multiplying by a nonzero denominator cancels finite real division. |
| `div_pos` | A quotient of positive finite reals is positive. |
| `iInf_congr` | Pointwise equal families have equal infima. |
| `iSup_congr` | Pointwise equal families have equal suprema. |
| `instMulZeroClassOfSemiring` | Multiplication and zero supplied by a semiring. |
| `inv_inv` | Applying group inversion twice returns the original element. |
| `le_iSup_of_le` | A lower bound for one entry is below the indexed supremum. |
| `ne_of_lt` | Strict inequality implies that the two values differ. |
| `zero_lt_one` | Zero is strictly less than one. |

## Proposed changes to DECOMPOSITION.md

- Record 130 measured nonblank Lean lines for layer 9 and mark its five declarations proved over the staged statements of layers 5–8.
- Keep the IDs, statements and order of all five results. The separate supremum, infimum and regularity-transfer declarations already match the steps of the argument.
- Remove 2.5 and 2.6 from the Uses column for 9.3. It has the hypotheses of both regularity formulas directly. The proof uses 2.5 and 2.6 in 9.4 to compare the masses of the reference compact and its interior.
- Describe 9.3 as the compact-to-open-to-Borel transfer in its own paragraph. In 9.4, stop the calculation once the compact comparison has been supplied to 9.3. This places the two approximation steps where the Lean proof carries them.

## Checks

Lake used the existing in-tree packages with Git transports disabled. The normal package configuration worked.

| Command | Outcome |
| --- | --- |
| `lake build` | Passed. All 31 warnings came from the staged proofs of layers 5–8. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 imported modules and found zero under the blocked prefixes. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 202 production declarations and found 31 registered staged proofs. All five layer 9 entries were removed from `placeholders`. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent witnesses have the exact production theorem types and use only `propext`, `Classical.choice` and `Quot.sound`. The check also verifies equivalence of the repository's predicate with Mathlib's Haar and regularity classes together. |
| `lake env lean checks/CheckLayers.lean` | Passed. Layer 9 has zero direct placeholders and reports only lower-layer origins for inherited `sorryAx`. |
| `lake env lean --stdin` with `#print axioms` | Confirmed the axiom dependencies of the five production declarations. A separate stdin audit using the layer check's private-environment traversal located the individual sources listed above. |

### Production axiom output

```text
'Haar.CompactContent.openValue_leftInvariant' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
'Haar.CompactContent.outerValue_leftInvariant' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
'Haar.exists_regularHaarMeasure' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
'Haar.regular_eq_smul_of_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
'Haar.regularHaarMeasure_unique' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]
```

### Verbatim output of CheckLayers.lean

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
| 9 | Haar/Basic.lean (130) | 5 | 1, 2, 5, 6, 7, 8 | — | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique | 5, 6, 7, 8 | pass | proved over the staged statements of layers 5, 6, 7, 8 |
```

## Risks checked

| Part | Most likely failure and what was checked |
| --- | --- |
| 9.1a | An index could move in the wrong direction or lose compactness. A compact subset of $gU$ moves back by $g^{-1}$, and a compact subset of $U$ moves forward by $g$. In both cases `translateCompact` supplies compactness and `LeftInvariant` supplies the same content. Both inequalities work without a maximizing compact or a finite supremum. |
| 9.1 | The two translated supersets could be interchanged. For a superset of $A$, the inverse translate covers the preimage. For a superset of the preimage, the forward translate covers $A$. Both chosen supersets are open by 5.4c, and both have the same costs by 9.1a. |
| 9.2 | The extension could be evaluated on a non-Borel set or assumed to equal the content on compacts. The preimage is shown Borel before using agreement. The proof of nonzeroness uses the compact lower bound $1\le\mu(L)$ alone. |
| 9.3 | The transfer could assume all masses are finite or apply inner regularity directly to a Borel set. The scale rule covers arbitrary extended values and every proof-indexed bound. The inner formula is used on opens, and the outer formula is used on each Borel set before measurable extensionality. |
| 9.4 | The scale could be inverted or cancellation could use a zero or infinite mass. The identity belongs to the interior of the reference compact, giving positivity for both measures there and hence on the compact. Compact finiteness lets both masses be read in `ℝ≥0`. The cross-mass identity gives $\nu(K)=c\mu(K)$ with $c=\nu(L)/\mu(L)$ after cancelling the positive finite $\mu(L)$. |
| Policy and layer order | Elaborated terms could hide a proof shortcut or inherit a local placeholder. The private-OLean audits checked the exact references and identified only the listed staged origins. The independent truth check confirmed both theorem types. |

The checks found no unresolved issue within layer 9.
