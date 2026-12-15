# Layer 8 implementation report

Layer 8 proves the finite rectangle comparison and equality of compact cross masses. All six staged declarations retain their original signatures. The proof closes against the staged statements of layer 5 and the proved layers 1 and 2.

## Declarations in file order

The supporting IDs marked *proposed* are for the next revision of `DECOMPOSITION.md`. The names are in namespace `Haar`.

| ID | Declaration | Statement |
| --- | --- | --- |
| 8.3a *proposed* | `rectanglePatternCell` | The cell in the right ambient set whose membership in the right rectangle sides agrees with a specified pattern. |
| 8.3b *proposed* | `rectanglePatternCell_partition` | Enumerating the patterns gives pairwise disjoint measurable cells with union equal to the right ambient set. |
| 8.3c *proposed* | `rectangle_selected_mass` | In either coordinate, apply finite partition additivity after padding the selected subfamily by empty sets. The unselected entries contribute zero. |
| 8.3 | `finite_rectangle_bound` | A uniform bound on the left section masses gives the rectangle sum bound by that bound times the mass of the right ambient set. |
| 8.2a | `regular_leftTranslate` | A regular Haar measure gives a Borel set and its left translate equal mass. |
| 8.1 | `positive_compact_mass` | Some compact set has positive finite mass for each regular Haar measure. |
| 8.2 | `regular_positive_open` | Every nonempty open set has positive mass for a regular Haar measure. |
| 8.4a *proposed* | `compact_translate_partition` | A finite centered translate cover of a compact set yields disjoint Borel cells by assigning each point to its first containing translate. |
| 8.4b *proposed* | `rectangle_section_subset` | If the two sides have a common center and $WQ\subseteq V$, each left section over $y$ is contained in $yV$. |
| 8.4c *proposed* | `compact_mass_bound_of_subset` | Rectangles with right sides translating a compact $Q\subseteq V$ give `μ(K)ν(Q) ≤ ν(O)μ(V)`. |
| 8.4 | `compact_open_mass_bound` | Inner regularity on $V$ gives `μ(K)ν(V) ≤ ν(O)μ(V)` when $KV\subseteq O$. |
| 8.5a *proposed* | `compact_open_cross_bound` | Two compact-to-open comparisons with a single neighborhood give `μ(K)ν(L) ≤ ν(O)μ(P)` for open supersets $O,P$ of $K,L$. |
| 8.5b *proposed* | `compact_outerRegular_inf_interior` | The mass of a compact set is the infimum over the interiors of its compact neighborhoods. |
| 8.5c *proposed* | `compact_mass_mul_lower_bound` | A uniform lower bound on those interior masses multiplied by a fixed finite factor transfers to the scaled compact mass. |
| 8.5d *proposed* | `compact_cross_mass_le` | Take the two outer infima to get `μ(K)ν(L) ≤ ν(K)μ(L)`. |
| 8.5 | `compact_cross_mass` | Apply the comparison in both orders to obtain equality of the cross products. |

## Dependence

Direct references to earlier layers, grouped by the layer that declares them. The Lean names below are in namespace `Haar`.

- From layer 1, the proofs use `CompactSet` and its bundled data, `subset_interior_of_isOpen`, `compact_nhds_inside_open`, `compact_inside_open`, `isOpen_interior`, and `interior_subset`.
- From layer 2, the proofs use `measurable_open`, `measurable_compact`, `measurable_inter_pair`, `measurable_sdiff_pair`, `measurable_finset_union`, `measure_fin_partition`, `measure_fin_cover_le`, `measure_mono_on_measurable`, `measure_ext_on_measurable`, `measure_zero_apply`, and `ennreal_scale_bounds`.
- From layer 5, the proofs use `leftTranslate`, `setProduct`, `SymmetricOpenOne`, and `IsRegularHaarMeasure` with its fields `nonzero`, `leftInvariant`, `finiteOnCompacts`, `outerRegular`, and `innerRegularOnOpens`. Its staged dependencies are `leftTranslate_eq_preimage`, `isOpen_leftTranslate`, `compact_leftTranslate`, `finite_translate_cover`, `finite_centered_translate_cover`, `exists_left_thickening`, `exists_right_thickening`, and `exists_sym_square_subset`.

The earlier interfaces suffice as stated. The selected-family calculation applies the existing finite partition law with empty sets at the omitted indices. There were zero missing facts under rule 3, zero new staged statements, and zero dependencies on later layers.

## Measurement

```sh
rg -c '\S' Haar/Uniqueness/Rectangles.lean
```

The file has **398 nonblank lines**, 38 above the upper end of the **210–360** estimate. The initial manuscript estimate was 4–6 pages. The largest block is the pattern partition and finite sum comparison, where Lean enumerates the cells, represents both subfamilies with masks, and justifies the summand identities. The bounds also use explicit conversions between nested order bounds with proof binders and order bounds over subtypes of admissible compacts.

| Part | Nonblank lines |
| --- | ---: |
| File header, imports and namespace opening | 9 |
| 8.3 and its pattern and selected-family steps | 141 |
| 8.2a, 8.1 and 8.2 | 48 |
| 8.4 and its partition, section, and compact-subset steps | 106 |
| 8.5 and its common-neighborhood, cofinality, and infimum steps | 94 |

## Proposed changes to `DECOMPOSITION.md`

- Add the ten supporting rows in file order with the IDs proposed above. They give the manuscript explicit places for the pattern partition, the successive differences, the section inclusion, the common-neighborhood cancellation, and the outer infima. The empty-set padding in 8.3c can be a sentence in the proof.
- Update the uses of 8.3 to include 2.8d. The measurable pattern cells are obtained by removing the finite union of failed membership tests, using 2.8c and the complement axiom. Update the uses of 8.2a to 5.4b and the left-invariance field of 5.12. In 8.4 use 5.5 and 2.6 for the measurability of the translated compact right sides.
- In the paragraph for 8.5, first derive cancellation for arbitrary open supersets $O,P$. Then specialize to interiors of compact neighborhoods. They form the cofinal families by 1.11 and keep the fixed factors finite for the two infima. The zero case uses a compact neighborhood furnished by 1.11 in the whole space.
- Record the measured 398 nonblank lines. The six existing results retain their statements and order.

## Allowlist additions

The 57 exact names below are in the `-- layer 8` block. In particular, `Fintype.equivFin` numbers the finite pattern family so that 2.7 applies. `Finset.sum_comm`, `Finset.mul_sum`, and `Finset.sum_mul` are the elementary finite sum laws from layer 0. The membership partition, the weighted identity and the section bound are established in the layer.

| Name | Reason |
| --- | --- |
| `CommSemigroup.toCommMagma` | Projection to commutative multiplication. |
| `CompleteSemilatticeSup.toPartialOrder` | Projects the order underlying suprema. |
| `DivInvMonoid.toInv` | Projects the group inverse operation. |
| `DivisionMonoid.toDivInvMonoid` | Projects the underlying multiplication and inversion structure. |
| `DivisionMonoid.toInvolutiveInv` | Projects the axiom that inversion is involutive. |
| `ENNReal.coe_toNNReal` | A finite extended value equals the embedding of its finite component. |
| `ENNReal.instOrderBot` | The bottom of the nonnegative extended reals is zero. |
| `ENNReal.mul_ne_top` | The product of two finite extended values is finite. |
| `ENNReal.mul_pos` | Two nonzero extended nonnegative factors have positive product. |
| `ENNReal.toNNReal` | Reads the finite component of an extended nonnegative real. |
| `ENNReal.toNNReal_pos` | The finite component of a positive finite value is positive. |
| `Equiv.apply_symm_apply` | The forward map undoes the inverse of an equivalence. |
| `Equiv.injective` | An equivalence is injective by its inverse law. |
| `Equiv.symm` | Swaps the forward and inverse maps of an equivalence. |
| `Fin.instLinearOrder` | Orders finite indices by their natural values. |
| `Fin.instPartialOrder` | The partial order underlying the order on finite indices. |
| `Finset.Nonempty` | A finite set with a member. |
| `Finset.decidableMem` | Membership in a finite set is decidable with decidable equality. |
| `Finset.ext` | Membership determines a finite set. |
| `Finset.fintype` | The powerset of the finite universe enumerates all its finite subsets. |
| `Finset.mem_univ` | Every finite index belongs to the finite universe. |
| `Finset.min'` | Least member of a nonempty finite set in a linear order. |
| `Finset.min'_le` | The least member is below every member. |
| `Finset.min'_mem` | The least member belongs to the finite set. |
| `Finset.mul_sum` | Left distributivity over an elementary finite sum. |
| `Finset.sum_comm` | Interchange of two elementary finite sums. |
| `Finset.sum_const_zero` | A finite sum of zeros is zero. |
| `Finset.sum_mul` | Right distributivity over an elementary finite sum. |
| `Fintype` | Representation of a type by a finite enumeration. |
| `Fintype.card` | Length of a finite enumeration. |
| `Fintype.equivFin` | Labels a finite enumeration by consecutive finite indices. |
| `IsOrderedMonoid.toMulRightMono` | Projects right multiplication monotonicity. |
| `LinearOrder.toDecidableLT` | A linear order provides decidable strict comparison. |
| `Monoid.toSemigroup` | Projects the associative multiplication of a monoid. |
| `MulZeroClass.mul_zero` | Right absorption by zero. |
| `MulZeroClass.toMul` | Projects multiplication from a structure with absorbing zero. |
| `MulZeroClass.toZero` | Projects the absorbing zero. |
| `MulZeroClass.zero_mul` | Left absorption by zero. |
| `NonAssocSemiring.toNonUnitalNonAssocSemiring` | Projects the semiring operations and laws without the unit. |
| `NonUnitalCommSemiring.toCommSemigroup` | Projects commutative associative multiplication. |
| `NonUnitalNonAssocSemiring.toAddCommMonoid` | Projects the commutative addition used in finite sums. |
| `NonUnitalNonAssocSemiring.toDistrib` | Projects distributivity over addition. |
| `Semiring.toNonAssocSemiring` | Projects the distributive operations and laws without associativity. |
| `Set.mem_compl_iff` | Membership in a complement means nonmembership in the set. |
| `Set.mem_univ` | Every element belongs to the whole set. |
| `bot_le` | Bottom is a lower bound. |
| `instMulZeroClassOfSemiring` | A semiring has multiplication with absorbing zero. |
| `inv_inv` | Two group inversions give the original element. |
| `le_iSup_of_le` | A lower bound of one indexed value is below the supremum. |
| `le_refl` | Reflexivity of weak order. |
| `mul_inv_rev` | The inverse of a product reverses the order of the inverse factors. |
| `mul_le_mul'` | Multiplication preserves two weak factor inequalities in an ordered monoid. |
| `mul_le_mul_left` | Right multiplication preserves a weak order inequality. |
| `mul_mul_mul_comm` | The middle factors can be exchanged in an associative commutative product. |
| `mul_one` | Right multiplication by the group identity. |
| `ne_of_lt` | Strictly ordered values are distinct. |
| `not_le_of_gt` | A strict comparison rules out the reverse weak comparison. |

## Checks

| Command | Outcome |
| --- | --- |
| `lake build` | Passed with 30 expected `sorry` warnings from layers 5, 6, 7, and 9. The standard commands worked with the supplied dependencies. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 imported modules and found no blocked modules. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 229 production declarations with 30 staged proofs. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent proofs match both Haar theorem types and use only `propext`, `Classical.choice`, and `Quot.sound`. |
| `lake env lean checks/CheckLayers.lean` | Passed. Layer 8 references layers 1, 2, and 5. All its remaining transitive `sorryAx` dependencies originate in layer 5. |

Verbatim output of `lake env lean checks/CheckLayers.lean`

```text
Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)
Checked 10 production modules and 229 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (383) | 26 | — | — | — | — | pass | proved |
| 2 | Haar/Measure/Basic.lean (407) | 31 | 1 | — | — | — | pass | proved |
| 3 | Haar/Measure/Caratheodory.lean (213) | 20 | 2 | — | — | — | pass | proved |
| 4 | Haar/Topology/Pointwise.lean (170) | 8 | — | — | — | — | pass | proved |
| 5 | Haar/Topology/Group.lean (75), Haar/Measure/Regularity.lean (25) | 16 | 1 | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslate_eq_preimage | Haar.compact_leftTranslate, Haar.continuous_leftMul, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.exists_sym_square_subset, Haar.finite_centered_translate_cover, Haar.finite_translate_cover, Haar.isOpen_leftTranslate, Haar.leftTranslateHomeomorph, Haar.leftTranslateHomeomorph._proof_1, Haar.leftTranslate_eq_preimage, Haar.translateCompact, Haar.translateCompact._proof_1 | 5 | pass | open |
| 6 | Haar/Measure/CompactContent.lean (75) | 12 | 1, 3 | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | 6 | pass | open |
| 7 | Haar/Construction/Covering.lean (71) | 11 | 1, 4, 5, 6 | Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | Haar.CompactContent.LeftInvariant, Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | 5, 7 | pass | open |
| 8 | Haar/Uniqueness/Rectangles.lean (398) | 16 | 1, 2, 5 | — | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.regular_leftTranslate, Haar.regular_positive_open, _private.Haar.Uniqueness.Rectangles.0.Haar.compact_cross_mass_le, _private.Haar.Uniqueness.Rectangles.0.Haar.compact_mass_bound_of_subset, _private.Haar.Uniqueness.Rectangles.0.Haar.compact_open_cross_bound, _private.Haar.Uniqueness.Rectangles.0.Haar.compact_translate_partition | 5 | pass | proved over the staged statements of layers 5 |
| 9 | Haar/Basic.lean (37) | 5 | 1, 5, 6, 7 | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | 5, 9 | pass | open |
```

## Risks checked

| Part | Likely failure and what was checked |
| --- | --- |
| 8.3 | A pattern might fail to cover points of $O$ outside all the right sides, or a representative might be required for an empty cell. Lean checks the realized pattern at every point, including the empty pattern, and uses a representative only for a nonempty cell. In the empty case the cell mass is zero, so both products are zero even for an infinite weight. The proofs quantify over all `n`, including zero. |
| 8.2a | A left-translate image might be identified with the preimage under the forward map. The proof rewrites it as the preimage by left multiplication by $g^{-1}$ and applies the invariance field to the original Borel set. |
| 8.1 | Positivity of total mass could be assumed from nonzero measure without checking the measurable domain. The proof derives the zero measure by extensionality on Borel sets if total mass is zero. Inner regularity and compact finiteness then give a finite positive witness. |
| 8.2 | A cover by translates could omit opens whose interiors do not contain the identity. The proof uses the general finite translate cover, taking any point of the nonempty open set as an interior witness. The finite cover inequality uses measurable sets throughout. |
| 8.4 | A center outside $K$ or reversal of the group factors would invalidate one of the containment steps. Lean checks each center belongs to $K$, selects the first hit using a witnessed nonempty finite set, and computes $q^{-1}w\in V$ by inverting $w^{-1}q\in WQ\subseteq V$. Monotonicity then uses the left translate $yV$. The compact factor has separate zero and finite positive cases for the supremum. |
| 8.5 | Cancellation could mix neighborhoods or use zero or infinite factors. Lean checks the same $V$ in both inequalities, bounds it by the compact identity neighborhood, and proves positivity from $1\in V$. The two infima use cofinal compact interiors with finite fixed factors and an explicit witness in each zero-factor case. |
| Interfaces and audit | Unused typeclass arguments could drop from 8.1 and 8.2a. Their staged signatures are preserved with local unused-section-variable linter settings. The policy and layer checks inspect private and generated references and confirm the staged dependency on layer 5. There were no remaining issues in these checks. |

