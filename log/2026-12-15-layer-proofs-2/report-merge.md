# Merge of the Haar proofs for layers 5–9

Lean proves both production theorems in `Haar/Basic.lean`. The build emitted no warnings. The five supplied proof files compiled together as delivered, so no production proof, statement or import needed repair. The layer check confirmed that every layer uses only its own declarations and declarations from earlier layers of the library.

## Policy merge and review

I merged the five policy blocks and moved the 13 existing interface allowances into the blocks for their layers. The resulting list has 621 distinct names, including 192 new names. A name shared by several runs appears in its earliest block. I compared the final list against the union of the five handoffs, checked for duplicate entries, and checked that the placeholder set is empty. The 36 former placeholders are all discharged. The four existing file-scoped allowances still pass their scope tests.

The main risk was an imported result taking the place of a proof required by the decomposition. I reviewed the new entries and the interface allowances against layer 0 and the Mathlib policy. I checked the uses in the local proofs and inspected the local Mathlib sources for the less obvious representation operations. The following names warranted particular scrutiny.

| Names | Decision |
| --- | --- |
| `Continuous.mk`, `ContinuousInv.continuous_inv`, `ContinuousMul.continuous_mul`, `IsTopologicalGroup.toContinuousInv`, `IsTopologicalGroup.toContinuousMul`, `Homeomorph`, `Homeomorph.mk`, `Homeomorph.continuous_toFun` | Kept. These provide the defining continuity data, or pack and read a homeomorphism. Layer 5 derives continuity of a fixed translation from the open rectangle basis and supplies both maps and continuity proofs to the constructor. |
| `inv_mul_cancel_left`, `mul_inv_cancel_left`, `inv_mul_cancel_right`, `inv_inv`, `inv_one`, `mul_one`, `mul_inv_rev` | Kept. These are elementary group identities without topology. The proofs of symmetrization, compact thickening, separation and the section inclusion use those identities locally. |
| `Equiv.symm`, `Equiv.symm_apply_apply`, `Equiv.apply_symm_apply`, `Equiv.injective`, `Fintype`, `Fintype.card`, `Fintype.equivFin`, `Finset.Subtype.fintype`, `Finset.fintype` | Kept. These supply ordinary finite enumeration and its inverse laws. The Mathlib enumeration is an equivalence with the indices of the finite enumeration. The centered cover and the measurable partition of the ambient set by realized patterns are proved locally. |
| `Finset.card`, `Finset.card_eq_zero`, `Finset.card_image_le`, `Finset.card_le_card`, `Finset.card_product`, `Finset.card_union_le`, `Finset.card_union_of_disjoint`, `Finset.disjoint_left`, `Finset.instSProd`, `Finset.mem_product` | Kept. These are finite-set operations and cardinality rules. Layer 7 constructs the joined, separated and refined covers and proves their coverage and the necessary disjointness before applying those rules. |
| `InfSet.sInf`, `Nat.instInfSet`, `Nat.sInf_def`, `Nat.find_min'`, `Finset.min'`, `Finset.min'_le`, `Finset.min'_mem` | Kept. The first four express the natural-number minimum used in 7.2. The last three locate the least index in a finite set of hits. The existence of a translate cover and the first-hit partition are supplied locally. |
| `MeasureTheory.OuterMeasure.mk` | Kept. It packages the zero, monotonicity and subadditivity proofs supplied by layer 6. Layer 6 proves open splitting and the compact bounds, and uses layer 3 for restriction to Borel sets. |
| `Finset.sum_singleton`, `Finset.sum_add_distrib`, `Finset.sum_const_zero`, `Finset.mul_sum`, `Finset.sum_mul`, `Finset.sum_comm` | Kept. These are elementary finite-sum rules of layer 0. Layer 6 uses the local finite-subsum and partial-sum formulas of layer 2 for countable sums and proves its budget estimate by induction. Layer 8 constructs the measurable partitions and identifies the summands before interchanging the finite sums. |
| `ENNReal.add_halves`, `ENNReal.half_pos`, `ENNReal.add_lt_add_iff_left`, `ENNReal.instDenselyOrdered`, `exists_between` | Kept. These supply individual arithmetic comparisons and ordinary order density for the extended numbers. The density instance comes from adjoining a top to the finite nonnegative reals. Layer 6 proves the cumulative budget, the choice of open supersets from the infimum and the countable union estimate. |
| `ENNReal.coe_add`, `ENNReal.coe_le_coe`, `ENNReal.coe_lt_top`, `ENNReal.coe_mul`, `ENNReal.coe_one`, `ENNReal.toNNReal`, `ENNReal.coe_toNNReal`, `ENNReal.toNNReal_pos`, `ENNReal.mul_ne_top`, `ENNReal.mul_pos` | Kept. These describe finite-value representation and arithmetic, including positivity and finiteness of a product. Layers 8 and 9 establish the hypotheses for cancellation, and use layer 2's local scaling rule for the regularity bounds. |
| `le_iSup_of_le`, `iInf_congr`, `iSup_congr` | Kept. The first is a bound from one indexed entry. The congruences substitute equal families under an order operation by function extensionality. Movement of a positive finite factor through an infimum or supremum uses the layer 2 proof. |

Every questioned entry fit the policy. No name was removed on mathematical grounds. The existing denials for `isOpen_univ`, `Finset.exists_nat_subset_range` and `finsum_eq_sum_of_support_subset` still pass.

## Decomposition decisions

| Layer | Proposals and rationale |
| --- | --- |
| 5 | Accepted the four supporting entries 5.4d, 5.8a, 5.9a and 5.9b in file order. The multiplication rectangle and symmetrization justify the Uses changes at 5.4a and 5.8. A single finite-subcover argument now explains both thickenings, whose two results select the corresponding inclusions. |
| 6 | Accepted all fifteen supporting entries in file order. The compact-test and open-superset bounds expose how the envelopes are used. The Uses for 6.5 trace 2.1 and 2.1g through 6.5e, where both sum identities occur. The prose records the halving induction and strict intermediate bound, then the compact-removal estimate and the empty compact as a witness for addition under the supremum. The Borel restriction, compact bounds and two regularity proofs each have their own supporting entry. |
| 7 | Accepted all fifteen proposed supporting entries and IDs. The cover arithmetic, product centers, denominator check, transfer to ratios, whole-group index and finite error tests now appear where the Lean proof uses them. The statement of 7.10 makes the existing Hausdorff topological-group hypotheses explicit. |
| 8 | Accepted all ten proposed supporting entries and IDs. The Uses cite 2.8d at the measurable pattern partition in 8.3b and 5.5 with 2.6 at the translated compact sides in 8.4c. Those are the steps that apply them. The row for 8.2a now gives the inverse-preimage identity and invariance field as its inputs. The 8.5 argument first cancels for arbitrary open supersets and then takes the two infima over compact interiors. It identifies the compact-neighborhood witness in the zero-factor case. |
| 9 | Accepted keeping the five results in file order and placing the compact-to-open-to-Borel transfer in the paragraph for 9.3. Removed 2.5 and 2.6 from its Uses because the regularity fields apply with the hypotheses already in hand. Rejected the proposed description of layer 9 as proved over staged statements of layers 5–8. That was the isolated run's status. The merged axiom and layer checks establish that the production proofs are fully proved. |

I checked each declaration table against the actual Lean file order, including private helpers. I checked that every ID is unique and that the new Uses references resolve to planned declarations. The existing M numbers are preserved. The measured nonblank lines for layers 5–9 are 209, 325, 381, 398 and 130. Layer 5 includes both its topology file and the 25-line regularity predicate file. The measures for all layers agree with a separate source count and total **2,616 nonblank lines**. Layer 8 exceeds its initial upper estimate by 38 lines. Its largest block proves the pattern partition and the finite sum comparison. The page ranges remain estimates for the Japanese manuscript.

## Verification

| Command | Outcome and what was checked |
| --- | --- |
| `lake build` | Passed with zero warnings. Building the assembled library checks that the callers of the formerly staged interfaces accept the supplied proofs. |
| `lake env lean checks/CheckImports.lean` | Passed. It inspected 3,515 imported modules and found no modules under any of the seven blocked prefixes. This checks for a transitive import of Mathlib's Haar or compact-content development. |
| `lake env lean checks/CheckPolicy.lean` | Passed. It audited 270 production declarations and found zero staged proofs. This checks references in elaborated proof terms, including private declarations and references generated during elaboration. |
| `lake env lean checks/CheckTruth.lean` | Passed. The two independent Mathlib proofs have exactly the production theorem types. All four proofs report the same three axioms. I added a permanent assertion on the production dependencies here, alongside the independent type comparisons, so the check fails on any unexpected axiom and prints the dependency lists for inspection. |
| `lake env lean checks/CheckLayers.lean` | Passed. The self-tests passed and every layer is proved with no later-layer dependency. The audit covers private and generated declaration references and tracks any dependence on a staged proof across layers. |
| Scratch file importing `Haar` and running `#print axioms` | Passed. It queried the fully qualified production theorems with only the production library imported, which checks against confusing them with the independent proofs. The scratch file was deleted. |

I checked the integration at the interfaces where the mathematics is easiest to misapply. Layer 5 uses the correct order of the group factors and keeps the rectangle cover centers in the compact set. Layer 6 uses the Borel agreement only on Borel sets and bounds the compact measure mass below by the content. Layer 7 transfers laws using the same positive normalization denominator and tests all relevant coordinates along the separation tail. Layer 8 uses one neighborhood with positive finite mass for both measures, including when one of the open superset masses is infinite. Layer 9 transfers the scalar first on opens and then on Borel sets. These checks found no integration problem.

The temporary handoffs in `incoming/` were removed after documenting the decisions.

### Production axiom output

```text
'Haar.exists_regularHaarMeasure' depends on axioms: [propext, Classical.choice, Quot.sound]
'Haar.regularHaarMeasure_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### Verbatim output of `checks/CheckLayers.lean`

```text
Self-tests passed (manifest, imports, references, lower-layer references, staged proofs)
Checked 10 production modules and 270 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Referenced lower layers | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (383) | 26 | — | — | — | — | pass | proved |
| 2 | Haar/Measure/Basic.lean (407) | 31 | 1 | — | — | — | pass | proved |
| 3 | Haar/Measure/Caratheodory.lean (213) | 20 | 2 | — | — | — | pass | proved |
| 4 | Haar/Topology/Pointwise.lean (170) | 8 | — | — | — | — | pass | proved |
| 5 | Haar/Topology/Group.lean (184), Haar/Measure/Regularity.lean (25) | 20 | 1 | — | — | — | pass | proved |
| 6 | Haar/Measure/CompactContent.lean (325) | 27 | 1, 2, 3 | — | — | — | pass | proved |
| 7 | Haar/Construction/Covering.lean (381) | 26 | 1, 4, 5, 6 | — | — | — | pass | proved |
| 8 | Haar/Uniqueness/Rectangles.lean (398) | 16 | 1, 2, 5 | — | — | — | pass | proved |
| 9 | Haar/Basic.lean (130) | 5 | 1, 2, 5, 6, 7, 8 | — | — | — | pass | proved |
```
