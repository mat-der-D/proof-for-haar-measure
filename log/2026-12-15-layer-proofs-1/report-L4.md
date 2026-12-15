# Layer 4 — Simultaneous real cluster values

Layer 4 is complete in [Haar/Topology/Pointwise.lean](Haar/Topology/Pointwise.lean). The original definitions and theorem statement are preserved.

## Declarations in file order

| Decomposition ID | Declaration in `Haar` | Statement |
| --- | --- | --- |
| 4.1 | `HasFiniteIntersections` | Every finite subfamily has a common index, including the empty subfamily. |
| 4.2 | `chain_union_fip` | The union of a nonempty inclusion chain of families with the finite-intersection property has that property. |
| 4.3 | `exists_maximal_fip` | Every finite-intersection family extends to an inclusion-maximal finite-intersection family. |
| Proposed 4.3a | `mem_of_meets_finite_intersections` (private) | A set meeting every finite intersection of a maximal family already belongs to that family. |
| 4.4 | `maximal_fip_rules` | A maximal family is closed under supersets and finite intersections and contains either each set or its complement. |
| 4.5 | `IsPointwiseCluster` | Every prescribed tail and every finite coordinate test with positive error admit a single index satisfying all tests. |
| Proposed 4.5a | `exists_real_cluster` (private) | For a bounded real coordinate, the supremum of the qualifying thresholds lies in the bounding interval, and every strict error test about it belongs to the maximal family. |
| 4.6 | `exists_pointwise_cluster` | Real tuples with coordinate bounds in intervals `[0, bound j]` have a simultaneous cluster value in those intervals along any finite-intersection family of tails. |

## Dependence

Layer 4 closes independently of the staged statements in layers 1–3 and uses no lower-layer repository declarations. Its four direct imports are Mathlib modules for real completeness, finite-set operations and the scoped Zorn principle. There are no rule 3 additions, changes requested to lower-layer statements, or dependencies on later-layer results.

Layer 4 uses `zorn_subset_nonempty` only in `exists_maximal_fip`. The starting family supplies the initial member, and `chain_union_fip` supplies the upper bound for each nonempty chain. The existing file-scoped allowance covers this use.

## Measurement

```sh
awk 'NF { n++ } END { print n }' Haar/Topology/Pointwise.lean
```

The command counted **170 nonblank lines**, within the estimate of **125–230** in `DECOMPOSITION.md`. The largest blocks are the maximal-family rules and adjoining lemma (56), the real-coordinate argument (38), and the chain-union proof (29). The simultaneous theorem and namespace end take 21 lines, the setup and two definitions take 18, and the Zorn extension takes 8.

## Allowlist additions

The 66 new names below are in the `-- layer 4` block in [checks/CheckPolicy.lean](checks/CheckPolicy.lean). The supremum entries supply the defining consequences of real completeness from layer 0. The order and algebra names supply elementary inequality rules and their instance arguments. The finite-set and set entries supply operations, induction and membership equations.

| External name | Reason |
| --- | --- |
| `AddCommGroup.toAddGroup` | Projection to the underlying additive group. |
| `AddGroup.addLeftReflectLE_of_addLeftMono` | Additive cancellation for a weak inequality. |
| `AddGroup.toSubNegMonoid` | Projection to the subtraction structure of an additive group. |
| `AddMonoid.toAddZeroClass` | Projection to addition and its zero laws. |
| `AddZero.toAdd` | Projection to the addition operation. |
| `AddZeroClass.toAddZero` | Projection to addition and zero. |
| `BddAbove` | Predicate for the existence of an upper bound. |
| `Compl.compl` | Complement operation. |
| `ConditionallyCompleteLattice.toLattice` | Projection to the underlying lattice. |
| `ConditionallyCompleteLattice.toSupSet` | Projection to the supremum operation. |
| `DistribLattice.toLattice` | Projection to the underlying lattice. |
| `Finset.filter` | Finite-set filtering operation. |
| `Finset.image` | Finite-set image operation. |
| `Finset.induction_on` | Empty and insertion induction for finite sets. |
| `Finset.instEmptyCollection` | Empty finite-set notation. |
| `Finset.instInsert` | Finite-set insertion notation. |
| `Finset.instMax` | Finite-set union notation. |
| `Finset.instSingleton` | Finite singleton notation. |
| `Finset.mem_filter` | Membership equation for a finite filter. |
| `Finset.mem_image` | Membership equation for a finite image. |
| `Finset.mem_insert` | Membership equation for finite-set insertion. |
| `Finset.mem_insert_of_mem` | Insertion preserves existing members. |
| `Finset.mem_insert_self` | Membership of the element inserted. |
| `Finset.mem_singleton` | Membership equation for a finite singleton. |
| `Finset.mem_union` | Membership equation for finite-set union. |
| `Finset.notMem_empty` | The empty finite set has no members. |
| `IsChain` | Predicate expressing pairwise comparability of distinct members. |
| `IsLeftCancelAdd.addLeftStrictMono_of_addLeftMono` | Strict inequality is preserved by adding a fixed term on the left. |
| `IsOrderedAddMonoid.toAddLeftMono` | Projection to monotonicity of left addition. |
| `Lattice.toSemilatticeInf` | Projection to the infimum semilattice. |
| `Maximal` | Predicate for membership and maximality under the order. |
| `Real.instAdd` | Real addition. |
| `Real.instAddCommGroup` | Real commutative additive group laws. |
| `Real.instAddCommMonoid` | Real commutative additive monoid laws. |
| `Real.instAddMonoid` | Real additive monoid laws. |
| `Real.instConditionallyCompleteLinearOrder` | Real order and least-upper-bound structure from layer 0. |
| `Real.instIsOrderedAddMonoid` | Monotonicity of real addition. |
| `Real.instLE` | Real weak order relation. |
| `Real.instSupSet` | Real supremum operation. |
| `Real.linearOrder` | Real linear order laws. |
| `Real.partialOrder` | Real partial order laws. |
| `SemilatticeInf.toPartialOrder` | Projection to the underlying partial order. |
| `Set.decidableEq` | Classical decidable equality on sets for finite-set operations. |
| `Set.instCompl` | Set complement notation. |
| `Set.instInsert` | Set insertion notation. |
| `Set.mem_insert_iff` | Membership equation for set insertion. |
| `Set.mem_sUnion` | Membership equation for union over a set of sets. |
| `Set.sUnion` | Union over a set of sets. |
| `SubNegMonoid.toAddMonoid` | Projection to the additive monoid. |
| `SubNegMonoid.toSub` | Projection to subtraction. |
| `SupSet.sSup` | Supremum operation. |
| `abs_sub_lt_iff` | An absolute difference bound is two strict difference bounds. |
| `csSup_le` | The real supremum of a nonempty set lies below every upper bound. |
| `instDistribLatticeOfLinearOrder` | Minimum and maximum give the lattice operations of a linear order. |
| `instIsLeftCancelAddOfAddLeftReflectLE` | Additive cancellation from reflection of weak inequalities. |
| `le_csSup` | Each member of a bounded-above real set lies below its supremum. |
| `le_trans` | Transitivity of weak inequality. |
| `lt_add_of_pos_right` | Adding a positive quantity strictly increases a real number. |
| `lt_csSup_iff` | Strictly below a real supremum, some member of the set is larger. |
| `lt_of_lt_of_le` | Transitivity of strict followed by weak inequality. |
| `lt_of_not_ge` | Negating the reverse weak inequality gives strict inequality. |
| `not_lt_of_ge` | A reverse weak inequality excludes a strict inequality. |
| `sub_lt_comm` | The elementary equivalence `a - b < c ↔ a - c < b`. |
| `sub_lt_iff_lt_add'` | Moves a subtracted term across a strict inequality. |
| `sub_lt_self` | Subtracting a positive quantity strictly decreases a real number. |
| `upperBounds` | Set of upper bounds of a set. |

## Proposed changes to DECOMPOSITION.md

- Add 4.3a, an unnumbered supporting result, immediately before 4.4. The adjoining argument is shared by all three maximal-family rules, so the text can explain it once.
- Add 4.5a, an unnumbered supporting result, between 4.5 and 4.6. Put the threshold-supremum argument in 4.5a and use 4.6 to intersect the finitely many coordinate tests with the prescribed tail. This gives a separate declaration for the real argument and leaves the existing numbered result 4.6 as the simultaneous theorem.
- Record 170 nonblank Lean lines for layer 4.

## Verification

| Command | Outcome |
| --- | --- |
| `lake build` | Passed with only the 24 expected `sorry` warnings from other layers. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 imported modules and found no blocked proof imports. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 75 production declarations with 24 staged proofs. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent Mathlib proofs still establish the exact types of the two Haar statements. |

The commands used the existing package copies. A separate stdin check imported layer 4 alone, checked the original 4.6 signature, and ran `#print axioms` for all six proofs, including both private ones. Each used only `propext`, `Classical.choice`, and `Quot.sound`.

## Risks checked

| Part | Most likely failure and what was checked |
| --- | --- |
| Finite-intersection definition | Ignoring the empty test could permit an empty index type. Lean checked that applying the hypothesis to the empty finite subfamily yields an index and hence a contradiction when the index type is empty. |
| Chain union | A finite test could pick members from different families with no single witness. The induction puts all selected sets in one chain member and uses the nonempty-chain hypothesis even when the test is empty. |
| Zorn extension | An inadmissible upper bound or an omitted empty-chain case could invalidate the application. The union satisfies the finite-intersection property, and the scoped form of Zorn takes the original tail family as its starting member. |
| Adjoining and maximal-family rules | A test after adjoining a set could be mistaken for a test among old members. The adjoining proof filters to old members and handles the newly adjoined set separately. For the complement rule, failure of membership produces a finite old intersection contained in the complement. |
| Real coordinate | The threshold set could lack a bound, or a weak inequality at either endpoint could fail to imply the strict error test. The empty intersection gives eligibility at zero, a singleton test proves the bound by `b`, and a qualifying threshold strictly above `h - ε` combines with rejection of the threshold at `h + ε`. |
| Simultaneous test | Separate witnesses could satisfy the coordinate tests while missing simultaneous membership in the tail. The proof forms one finite family by adjoining the prescribed tail to the image of the finite set of coordinates, then applies the finite-intersection property once. A separate Lean example confirmed tail nonemptiness with an empty coordinate test. |
| Dependencies and policy | Elaboration could insert an unapproved theorem or hide a placeholder in a helper. The production audit examined private bodies and inferred references, and the transitive axiom check found no `sorryAx` in this layer. |
