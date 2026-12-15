# Layer 5 — Compact sets in a topological group

Layer 5 is proved. All ten proofs inhabit their staged types. The proof shares a single finite-subcover argument between the right and left thickenings, with separate declarations for the two conclusions used in later layers.

## Declarations in file order

Names are in the `Haar` namespace. IDs in parentheses are proposed additions to the decomposition.

### `Haar/Topology/Group.lean`

| ID | Declaration | Statement |
| --- | --- | --- |
| 5.1 | `leftTranslate` | Defines the left translate of a set as its image under left multiplication. |
| 5.2 | `setProduct` | Defines the products whose first and second factors lie in the respective sets. |
| 5.3 | `SymmetricOpenOne` | Defines an open set containing the identity and closed under inversion. |
| 5.4b | `leftTranslate_eq_preimage` | The left translate by $g$ equals the preimage under left multiplication by $g^{-1}$. |
| (5.4d) | `exists_mul_rectangle` | If $ab$ lies in an open set, there are open neighborhoods of $a$ and $b$ whose product lies in that set. |
| 5.4a | `continuous_leftMul` | Left multiplication by a fixed element is continuous. |
| 5.4 | `leftTranslateHomeomorph` | Left multiplication by $g$ defines a homeomorphism with inverse given by left multiplication by $g^{-1}$. |
| 5.4c | `isOpen_leftTranslate` | A left translate of an open set is open. |
| 5.5 | `compact_leftTranslate` | A left translate of a compact set is compact. |
| 5.6 | `translateCompact` | Left translation gives a function on bundled compact sets. |
| 5.7 | `finite_translate_cover` | Finitely many left translates of any set with nonempty interior cover a compact set. |
| 5.7a | `finite_centered_translate_cover` | A compact set is covered by translates of an open identity neighborhood with centers indexed by `Fin n` and belonging to the compact set. |
| (5.8a) | `exists_symmetric_open_one_subset` | Every open identity neighborhood contains a symmetric open identity neighborhood. |
| 5.8 | `exists_sym_square_subset` | Every open identity neighborhood contains the square of a symmetric open identity neighborhood. |
| (5.9a) | `exists_mul_rectangles_near_one` | Given $x\in O$ with $O$ open, some open neighborhoods $A\ni x$ and $B\ni1$ satisfy $AB\subseteq O$ and $BA\subseteq O$. |
| (5.9b) | `exists_two_sided_thickening` | Given compact $K\subseteq O$ with $O$ open, one symmetric open identity neighborhood $V$ satisfies both $KV\subseteq O$ and $VK\subseteq O$. |
| 5.9 | `exists_right_thickening` | Given compact $K\subseteq O$ with $O$ open, some symmetric open identity neighborhood $V$ satisfies $KV\subseteq O$. |
| 5.10 | `exists_left_thickening` | Under the same hypotheses, some symmetric open identity neighborhood $W$ satisfies $WK\subseteq O$. |
| 5.11 | `exists_separating_neighborhood` | For disjoint compacts in a Hausdorff group, a symmetric open identity neighborhood $V$ works for every $U\subseteq V$ so that no left translate of $U$ meets both compacts. |

### `Haar/Measure/Regularity.lean`

| ID | Declaration | Statement |
| --- | --- | --- |
| 5.12 | `IsRegularHaarMeasure` | The existing five-field predicate requires a nonzero measure, left invariance on Borel sets, finiteness on compacts, outer regularity on Borel sets, and compact inner regularity on opens. |

## Dependence

The only lower-layer references in layer 5 are to the following declarations from layer 1.

| Layer 1 declaration | Application |
| --- | --- |
| `Haar.open_prod_basis` (1.14) | Find a rectangle in the open multiplication preimage. |
| `Haar.isOpen_of_open_subsets` (1.7a) | Prove openness of the preimage under fixed left multiplication using the second rectangle factor. |
| `Haar.compact_image` (1.7) | Take the continuous image of a compact set under the translation homeomorphism. |
| `Haar.CompactSet` (1.9) | Bundle a translated compact set. |
| `Haar.isOpen_interior` (1.9a) | Make the interior translates into an open cover. |
| `Haar.interior_subset` (1.9b) | Enlarge each selected interior translate to a translate of the original set. |
| `Haar.compact_subcover` (1.3) | Select finite subcovers for both translate covers and for uniform thickening. |
| `Haar.open_finset_inter` (1.7b) | Intersect the selected identity neighborhoods in the uniform thickening. |
| `Haar.compact_isClosed` (1.8) | Use the open complement of the second compact in the separation argument. |

All of these dependencies were already proved. The layer therefore closes over proved lower-layer declarations and has no dependency on staged proofs. There are no rule 3 additions, lower-layer statement defects, or later-layer prerequisites.

## Measurement

```sh
awk 'FNR == 1 { n = 0 } /[^[:space:]]/ { n++; total++ } ENDFILE { print FILENAME, n } END { print "Total", total }' Haar/Topology/Group.lean Haar/Measure/Regularity.lean
```

| File | Nonblank lines |
| --- | ---: |
| `Haar/Topology/Group.lean` | 184 |
| `Haar/Measure/Regularity.lean` | 25 |
| **Total** | **209** |

The total falls within the estimate of 175–300 Lean lines in `DECOMPOSITION.md`. In `Group.lean`, the preamble, three definitions, and translate/preimage identity account for 29 lines. The multiplication rectangle, continuity, homeomorphism, and open and compact translates take 38. The two covers take 29. Symmetrization and the square lemma take 24. The two-sided thickening and its specializations take 46, and separation takes 17. The namespace close accounts for one line. The page estimate of 4–6 awaits the Japanese manuscript.

## Allowlist additions

| Name | Reason |
| --- | --- |
| `Continuous.mk` | Constructs continuity from the defining openness condition on preimages. |
| `ContinuousInv.continuous_inv` | Defining continuity field for inversion. |
| `ContinuousMul.continuous_mul` | Defining continuity field for multiplication. |
| `DivInvMonoid.toInv` | Projection to the inversion operation. |
| `DivisionMonoid.toInvolutiveInv` | Projection to the involutive inversion structure. |
| `Equiv.symm` | Interchanges the maps of a bundled equivalence. |
| `Equiv.symm_apply_apply` | Reads the law that the inverse map cancels the forward map. |
| `Finset.Subtype.fintype` | Represents the subtype of members of a finite set as a finite type. |
| `Fintype.card` | Cardinality of the finite type used to index the chosen centers. |
| `Fintype.equivFin` | Elementary finite enumeration by `Fin (Fintype.card α)`. Its construction enumerates the underlying finite collection. The finite subcover is selected locally using 1.3. |
| `Homeomorph.continuous_toFun` | Defining continuity field for the forward map. |
| `InvolutiveInv.toInv` | Projection to the inversion operation from its involutive structure. |
| `IsTopologicalGroup.toContinuousInv` | Projection to the defining continuity structure for inversion. |
| `IsTopologicalGroup.toContinuousMul` | Projection to the defining continuity structure for multiplication. |
| `Monoid.toSemigroup` | Projection to multiplication with its associativity law. |
| `inv_inv` | Inversion twice gives the original element. |
| `inv_mul_cancel_right` | Elementary group calculation $(xv^{-1})v=x$. |
| `inv_one` | The identity is its own inverse. |
| `mul_one` | Right identity law. |

The allowlist audit found these references in the elaborated terms, including the private proofs and inferred projections. The ten completed proofs were removed from `placeholders`.

## Proposed changes to `DECOMPOSITION.md`

- Add the four supporting results marked with proposed IDs in the declaration table, in file order. Result 5.4d extracts the multiplication rectangle once for continuity, the square lemma, and thickening. Result 5.8a gives the common symmetrization step for the square lemma and thickening. Results 5.9a and 5.9b expose the pointwise and finite-subcover stages of thickening.
- Update the Uses column for 5.4a to cite 5.4d and 1.7a, with 1.14 used in 5.4d. For 5.8, cite 5.4d at $(1,1)$ and 5.8a for the intersection of the two rectangle factors. Keep the continuity of the group operations explicit in the supporting steps.
- Replace the separate thickening instructions for 5.9–5.10 with one rectangle argument. At each $x\in K$, take rectangles about $(x,1)$ and $(1,x)$. Intersect their two factors near $x$ and their two near $1$. After taking a finite cover by the resulting factors near $x$, intersect the corresponding identity factors and apply 5.8a. Results 5.9 and 5.10 each select the appropriate inclusion from 5.9b. This shares the finite-subcover step and preserves the statements used by 5.11 and layer 8.
- Record 209 measured nonblank Lean lines. The existing result IDs, statements, and order still apply.

## Checks

Lake used the package copies under `.lake/packages` with Git transports disabled. The standard commands succeeded with the existing manifest.

| Command | Outcome |
| --- | --- |
| `lake build` | Passed with 26 staged `sorry` warnings, all in layers 6–9. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 imports and found zero under the blocked prefixes. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 206 production declarations and found the 26 registered placeholders. |
| `lake env lean checks/CheckTruth.lean` | Passed. Both independent proofs match the production theorem types and use only `propext`, `Classical.choice`, and `Quot.sound`. |
| `lake env lean checks/CheckLayers.lean` | Passed. Layer 5 is `proved`, references only layer 1, and has no direct or transitive `sorryAx` dependency. |

| Part | Most likely error and what I checked |
| --- | --- |
| Translation and continuity | The inverse multiplier or rectangle factor could be on the wrong side. Checked both cancellation directions and that the rectangle proof fixes the first coordinate at $g$. The compactness proof uses the forward continuity field. |
| General finite cover | The center has to be $xv^{-1}$ when $v$ is chosen from the interior. Lean caught an initial use of the cancellation law with the inverse in the opposite position. The corrected witness uses $(xv^{-1})v=x$, and the proof enlarges each selected translate using 1.9b. |
| Centered finite cover | Enumerating centers from the whole group could lose membership in $K$. The subcover indices have type $K$, and the enumeration ranges over the selected subtype of those indices. Checked that the proof takes the preimage index of each selected center and needs no inhabitance of $K$. |
| Symmetric square and thickenings | The factor order matters in a noncommutative group. Checked that the square uses one neighborhood contained in both rectangle factors, and that the two-sided proof uses each rectangle with its own factor order. The finite intersection contains $1$ even for an empty selection. |
| Separation | The final contradiction needs right thickening and must apply to every $U\subseteq V$. Checked that for two points $gu,gv$ in the same translate, $u^{-1}v\in V^2\subseteq T$ and $(gu)(u^{-1}v)=gv$. Hence membership in $KT$ contradicts membership in $L$. |
| Interfaces and policy | A changed statement or an imported theorem in a private body could escape a surface review. Checked the staged signatures, rebuilt the consumer modules, and ran the import, exact-reference, and layer-order audits. Reviewed the finite enumeration allowance against the local Mathlib implementation. |
| Measurement | Leaving out the predicate file would undercount the layer. Counted both files independently and matched the two counts against the layer checker. |

No unresolved problems were found.

### Verbatim output of `checks/CheckLayers.lean`

```text
Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)
Checked 10 production modules and 206 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (383) | 26 | — | — | — | — | pass | proved |
| 2 | Haar/Measure/Basic.lean (407) | 31 | 1 | — | — | — | pass | proved |
| 3 | Haar/Measure/Caratheodory.lean (213) | 20 | 2 | — | — | — | pass | proved |
| 4 | Haar/Topology/Pointwise.lean (170) | 8 | — | — | — | — | pass | proved |
| 5 | Haar/Topology/Group.lean (184), Haar/Measure/Regularity.lean (25) | 20 | 1 | — | — | — | pass | proved |
| 6 | Haar/Measure/CompactContent.lean (75) | 12 | 1, 3 | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | Haar.CompactContent.exists_regular_extension, Haar.CompactContent.openValue_mono, Haar.CompactContent.openValue_subadditive, Haar.CompactContent.opens_split, Haar.CompactContent.outerMeasure, Haar.CompactContent.outerMeasure_apply_open, Haar.CompactContent.outerValue_empty, Haar.CompactContent.outerValue_mono, Haar.CompactContent.outerValue_subadditive | 6 | pass | open |
| 7 | Haar/Construction/Covering.lean (71) | 11 | 1, 4, 5, 6 | Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | Haar.coverNumber_attained, Haar.coverNumber_laws, Haar.coverNumber_refinement, Haar.exists_normalizedContent, Haar.neighborhood_tails_fip, Haar.normalizedCover_bounds, Haar.normalized_cluster_laws | 7 | pass | open |
| 8 | Haar/Uniqueness/Rectangles.lean (50) | 6 | 1, 5 | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | Haar.compact_cross_mass, Haar.compact_open_mass_bound, Haar.finite_rectangle_bound, Haar.positive_compact_mass, Haar.regular_leftTranslate, Haar.regular_positive_open | 8 | pass | open |
| 9 | Haar/Basic.lean (37) | 5 | 1, 5, 6, 7 | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | Haar.CompactContent.openValue_leftInvariant, Haar.CompactContent.outerValue_leftInvariant, Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique, Haar.regular_eq_smul_of_compact | 9 | pass | open |
```
