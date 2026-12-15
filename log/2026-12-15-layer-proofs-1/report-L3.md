# Layer 3 implementation report

## Declarations in file order

All names are in namespace `Haar`. The two staged interface statements, `exists_split_sigmaAlgebra` and `measure_of_outer`, retain their original types. The definition of `SplitsOuter` is also unchanged. [Layer 3 source](Haar/Measure/Caratheodory.lean)

| ID | Declaration | Statement |
| --- | --- | --- |
| 3.2 | `SplitsOuter` | A set splits an outer measure if every test set has mass equal to the sum of its intersection and difference masses. |
| | `initialUnion` | Forms the union of the first $n$ sets of a sequence. |
| | `initialUnion_zero` | The initial union of length zero is empty. |
| | `initialUnion_succ` | Passing from length $n$ to $n+1$ adjoins the set at index $n$. |
| | `disjointPiece` | Forms the part of the set at index $n$ outside the preceding sets. |
| | `disjointPiece_pairwise` | The successive differences are pairwise disjoint. |
| | `iUnion_disjointPiece` | The successive differences have the same union as the original sequence. |
| | `splitsOuter_partialSum` | Repeated splitting by the first $n$ disjoint pieces gives their partial sum plus the mass of the remaining test set. |
| 3.1 | `outer_subadditive` | Outer mass of an arbitrary countable union is bounded by the sum of the individual outer masses. |
| | `outer_union_le` | The outer mass of a binary union is at most the sum of the two masses. |
| | `splitsOuter_of_le` | To show splitting, it suffices to bound the sum of the two cut masses by the mass of the test set. |
| | `splitsOuter_empty` | The empty set splits. |
| | `splitsOuter_compl` | The complement of a splitting set splits. |
| | `splitsOuter_inter` | The intersection of two splitting sets splits. |
| | `splitsOuter_union` | The union of two splitting sets splits. |
| | `splitsOuter_initialUnion` | Each initial union of a sequence of splitting sets splits. |
| 3.3 | `splitsOuter_disjointUnion` | A countable disjoint union of splitting sets splits, and its intersection with any test set has mass equal to the series of the intersection masses. |
| | `splitsOuter_iUnion` | A countable union of splitting sets splits. |
| 3.4 | `exists_split_sigmaAlgebra` | There is a σ-algebra whose measurable sets are exactly the splitting sets. |
| 3.5 | `measure_of_outer` | On a prescribed σ-algebra of splitting sets, a bundled measure agrees with the outer measure on measurable sets. |
| 2.1 | `ennreal_tsum_eq_finset_sup` | A nonnegative extended-real series is the supremum of its finite subsums. Staged layer 2 prerequisite. |
| 2.1 corollary | `ennreal_tsum_eq_nat_sup` | The same series is the supremum of the initial partial sums. Proved from the staged finite-subsums statement by cofinality of the initial ranges. |
| 2.2, sequence case | `ennreal_add_sup` | Adding a fixed extended nonnegative real preserves the supremum of a sequence. Proved using elementary extended arithmetic. |

The support declarations package the set identities, finite induction, and closure steps so they can be traced individually in the manuscript. Lean-generated auxiliaries are included in the policy audit.

## Dependence

The direct Haar import is `Haar.Measure.Basic` from layer 2. Its transitive Haar imports reach `Haar.Topology.Compact` from layer 1. The only reference to a declaration from another Haar module in the compiled layer is `Haar.exists_measure_of_measurable_values` (2.9), which packages the measure once the zero and countable-additivity laws have been proved.

The original staged interface did not contain 2.1 or 2.2. Layer 3 closes with the layer 2 adapter and the three temporary prerequisites below, using a staged proof only for the finite-subsums identity. A private-OLean scan confirmed that identity is the only direct `sorryAx` in the module. The four layer 3 theorems listed as 3.1 and 3.3–3.5 inherit it transitively. No layer 1 theorem or later-layer result enters the proof. I found no lower-layer statement that needed correction.

The following are under `-- Needed from layer 2 (to be moved there)`. They have an unused universe parameter `.{u}` solely to match Lean's forward-reference block. The coordinator can remove it and the block when moving them to `Haar/Measure/Basic.lean`.

```lean
theorem ennreal_tsum_eq_finset_sup (a : ℕ → ℝ≥0∞) :
    (∑' i, a i) = ⨆ s : Finset ℕ, ∑ i ∈ s, a i

theorem ennreal_tsum_eq_nat_sup (a : ℕ → ℝ≥0∞) :
    (∑' i, a i) = ⨆ n : ℕ, ∑ i ∈ Finset.range n, a i

theorem ennreal_add_sup (a : ℕ → ℝ≥0∞) (b : ℝ≥0∞) :
    (⨆ i, a i) + b = ⨆ i, (a i + b)
```

- `ennreal_tsum_eq_finset_sup` is staged for the layer 2 proof from order convergence and the definition of the series. It supplies termwise comparison of series via finite sums in 3.1. I entered it in `placeholders` so the existing audit admits exactly this temporary layer 2 proof while removing the completed entries for 3.4 and 3.5.
- `ennreal_tsum_eq_nat_sup` is proved relative to 2.1. It compares padded partial sums for binary subadditivity and takes the supremum of the repeated splitting identities in 3.3.
- `ennreal_add_sup` is proved for the sequences needed here and has only the standard axioms. The proof evaluates one term when the fixed addend is infinite. For a finite addend it bounds the supremum by the truncated difference of the translated supremum and adds the fixed term back.

## Measurement

```sh
awk 'NF { ++n } END { print n }' Haar/Measure/Caratheodory.lean
```

The file has **260 nonblank lines**, including **36 lines** from the temporary layer 2 section through the closing delimiters. The **224 lines** before that section fall within the estimate of 130–225 lines for layer 3. The raw total exceeds the upper estimate by 35 lines. The manuscript estimate of 3–5 pages remains an estimate.

| Block | Nonblank lines |
| --- | ---: |
| File setup and the splitting definition | 11 |
| Initial unions and successive differences | 44 |
| Exact finite repeated splitting | 26 |
| Countable and binary subadditivity, and the one-sided splitting test | 47 |
| Empty, complement and finite-union closure | 35 |
| Disjoint-union splitting and additivity | 32 |
| General union closure, σ-algebra and restriction | 29 |
| Temporary layer 2 section and file delimiters | 36 |

## Proposed changes to the decomposition

- Keep every planned layer 3 result and both staged interface types. Place the definition 3.2 and its elementary set notation before invoking the proof of 3.1. The definition is independent of subadditivity.
- Record `initialUnion`, `initialUnion_zero`, `initialUnion_succ`, `disjointPiece`, `disjointPiece_pairwise` and `iUnion_disjointPiece` as unnumbered support. The same successive differences give both arbitrary subadditivity and general union closure.
- Record `outer_union_le` and `splitsOuter_of_le` as unnumbered support. The former is obtained by padding a pair with empty sets. The latter isolates the inequality already supplied by subadditivity.
- Record `splitsOuter_partialSum` before 3.3. Its finite induction gives an equality with the remainder outside the finite union. Monotonicity then allows replacement by the remainder outside the whole union.
- Record `splitsOuter_empty`, `splitsOuter_compl`, `splitsOuter_inter`, `splitsOuter_union`, `splitsOuter_initialUnion` and `splitsOuter_iUnion` as support for 3.4. Closure under finite prefixes makes each successive difference split, so 3.3 applies.
- Give the initial-partial-sum form of 2.1 the unnumbered corollary `ennreal_tsum_eq_nat_sup`. Keep 2.2 general in layer 2 for the compact-indexed suprema used in layer 6. Its present proof takes the index $0$ where the general proof can take any member of the nonempty index type.

## Checks and review

| Check | Outcome |
| --- | --- |
| `lake build` | Passed. The build emitted 24 warnings, all staged `sorry` warnings. One is the temporary 2.1 statement and the other 23 belong to other layers. Standard Lake commands worked with the in-tree packages. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 imported modules and found none of the blocked Haar-proof or compact-content imports. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 101 production declarations and 24 staged proofs. |
| `lake env lean checks/CheckTruth.lean` | Passed. The independent Mathlib witnesses have the exact types of both repository Haar theorems and depend only on `propext`, `Classical.choice`, and `Quot.sound`. |
| Additional layer-specific inspection with `lake env lean --stdin` | The checked Haar import closure consisted of layers 1, 2 and 3. Inspection of private declaration bodies found only the adapter as a lower-module reference and only 2.1 as a direct placeholder. The axiom reports confirmed the transitive dependence of the layer 3 results and the absence of `sorryAx` in the sequence form of 2.2. |

| Part | Most likely failure and what I checked |
| --- | --- |
| Successive differences and arbitrary subadditivity | A point in more than one set could get lost or counted twice. I checked coverage by the least index and disjointness by comparing the two indices. The proof then uses only the disjoint-family field and termwise mass bounds for the differences. |
| Repeated splitting | The induction could split the original test set again or omit the last remainder. I checked that each step cuts the preceding remainder and recovers the whole intersection with the new piece by disjointness. |
| Countable additivity | Cancellation could be invalid when a mass is infinite. I checked that testing on the portion inside the union makes the residual term zero and gives the opposite series inequality directly. |
| Finite and countable closure | Subadditivity could be applied in the wrong direction or a successive difference could fail to split. I checked the two sets in the intersection remainder and showed that each difference intersects a splitting set with the complement of a splitting prefix. |
| Restriction | Packaging could hide countable additivity or require agreement on arbitrary sets. I checked that the zero and full disjoint countable-additivity laws are proved before packaging, and agreement has the prescribed measurable domain. |
| Extended addition and the series prerequisites | Treating infinity as a cancellable value or choosing a nonexistent supremum witness would invalidate the limit step. The infinity case of 2.2 uses index zero and the finite case checks the side conditions for truncated subtraction. The series convergence proof remains the explicit staged prerequisite. |
| Policy and load order | Elaborator-generated references could bypass the policy, or an import could reach a later layer. The audit read private bodies and the layer-specific check verified the transitive imports and direct lower-module references. |
| Build, external truth check and sizing | I checked the standard build for warnings outside the staged list, checked exact type equality of the independent witnesses, and counted the temporary prerequisites separately so their lines can be charged to layer 2. |

## Allowlist additions

The 97 exact names in the layer 3 block are listed below. Inferred projections are used for their operations or order structures. In particular, the complete-linear-order instance is used to obtain the complete lattice for supremum notation and its upper-bound rules. The extended subtraction names supply elementary arithmetic for 2.2 and its stated side conditions. [Policy check](checks/CheckPolicy.lean)

| Exact name | Reason |
| --- | --- |
| `AddCommMagma.toAdd` | Projects the addition operation from a commutative additive magma. |
| `AddCommMonoid.toAddCommSemigroup` | Projects the additive semigroup structure from a commutative additive monoid. |
| `AddCommMonoid.toAddMonoid` | Projects the additive monoid structure from a commutative additive monoid. |
| `AddCommMonoidWithOne.toAddMonoidWithOne` | Projects the additive monoid with one for numerals. |
| `AddCommSemigroup.toAddCommMagma` | Projects commutative addition from the additive semigroup. |
| `AddMonoid.toAddSemigroup` | Projects the additive semigroup for associativity. |
| `AddMonoid.toAddZeroClass` | Projects the additive identity laws. |
| `AddMonoidWithOne.toAddMonoid` | Projects the additive monoid from the structure with one. |
| `AddSemigroup.toAdd` | Projects the addition operation from a semigroup. |
| `AddZero.toAdd` | Projects the addition operation from the additive structure with zero. |
| `AddZero.toZero` | Projects the zero operation from the additive structure with zero. |
| `AddZeroClass.toAddZero` | Projects the operations of addition and zero. |
| `BoundedOrder.toOrderBot` | Projects the bottom element from a bounded order. |
| `CanonicallyOrderedAdd.toExistsAddOfLE` | Projects the additive difference axiom for ordered elements. |
| `Compl.compl` | Provides the complement operation. |
| `CompleteLattice.toCompleteSemilatticeInf` | Projects the complete infimum structure. |
| `CompleteLattice.toCompleteSemilatticeSup` | Projects the complete supremum structure. |
| `CompleteLinearOrder.toCompletelyDistribLattice` | Provides the lattice structure of a complete linear order for supremum notation. |
| `CompleteSemilatticeInf.toPartialOrder` | Projects the partial order from the complete infimum structure. |
| `CompleteSemilatticeSup.toSupSet` | Projects the supremum operation. |
| `CompletelyDistribLattice.toCompleteLattice` | Projects the complete lattice for the least-upper-bound rules. |
| `DistribLattice.toLattice` | Projects the lattice operations for sets. |
| `ENNReal.instAddCommMonoidWithOne` | Provides extended nonnegative real addition, zero and one. |
| `ENNReal.instCanonicallyOrderedAdd` | Provides the additive order of the extended nonnegative reals. |
| `ENNReal.instIsOrderedAddMonoid` | Provides monotonicity of extended nonnegative addition. |
| `ENNReal.instLinearOrder` | Provides the linear order of the extended nonnegative reals. |
| `ENNReal.instLinearOrderedAddCommMonoidWithTop` | Provides extended addition with an absorbing top element. |
| `ENNReal.instOrderedSub` | Provides ordered truncated subtraction on the extended nonnegative reals. |
| `ENNReal.instSub` | Provides extended nonnegative truncated subtraction. |
| `ENNReal.le_sub_of_add_le_left` | Elementary extended arithmetic allows a finite summand can be moved by truncated subtraction. |
| `Eq.le` | Converts equality into a weak inequality. |
| `Finset.exists_nat_subset_range` | Every finite set of naturals fits in an initial range. |
| `Finset.instPartialOrder` | Orders finite sets by inclusion. |
| `Finset.range` | Provides the finite initial segment of the naturals. |
| `Finset.sum_le_sum` | Finite sums preserve termwise inequalities. |
| `Finset.sum_le_sum_of_subset` | Adding nonnegative terms to a finite sum increases it weakly. |
| `Finset.sum_range_succ` | The next finite partial sum adds the next term. |
| `Finset.sum_range_zero` | The empty finite sum is zero. |
| `IsOrderedAddMonoid.toAddLeftMono` | Projects monotonicity under addition on the left. |
| `IsOrderedAddMonoid.toAddRightMono` | Projects monotonicity under addition on the right. |
| `LE.le.trans` | Transitivity of the weak order. |
| `Lattice.toSemilatticeInf` | Projects the infimum structure from a lattice. |
| `LinearOrder.toDecidableEq` | Provides decidable equality from the linear order. |
| `LinearOrder.toPartialOrder` | Projects the partial order from the linear order. |
| `LinearOrderedAddCommMonoidWithTop.toAddCommMonoid` | Projects the additive monoid for arithmetic with top. |
| `LinearOrderedAddCommMonoidWithTop.toLinearOrder` | Projects the linear order from the ordered additive structure with top. |
| `LinearOrderedAddCommMonoidWithTop.toOrderTop` | Projects the top element and its order law. |
| `MeasurableSpace.mk` | Packs the empty, complement and countable-union fields. |
| `MeasureTheory.OuterMeasure.empty` | Defining field for zero outer mass of the empty set. |
| `MeasureTheory.OuterMeasure.iUnion_nat` | Defining field for subadditivity on disjoint sequences. |
| `MeasureTheory.OuterMeasure.measureOf` | Defining field for evaluation on sets. |
| `MeasureTheory.OuterMeasure.mono` | Defining field for monotonicity under inclusion. |
| `Nat.find` | Selects the least natural satisfying a predicate. |
| `Nat.find_min` | No index below the least witness satisfies the predicate. |
| `Nat.find_spec` | The least witness satisfies the predicate. |
| `Nat.instLinearOrder` | Provides the linear order on natural indices. |
| `Nat.instPartialOrder` | Provides the partial order on natural indices. |
| `OrderTop.toTop` | Projects the greatest-element operation. |
| `SemilatticeInf.toPartialOrder` | Projects the order associated to infimum. |
| `Set.disjoint_left` | Expresses disjointness as having no common member. |
| `Set.ext` | Identifies sets with the same members. |
| `Set.iUnion_congr_Prop` | An indexed union is unchanged under an equivalent propositional index. |
| `Set.instBoundedOrder` | Provides the empty and universal sets as order bounds. |
| `Set.instCompl` | Provides set complementation. |
| `Set.instDistribLattice` | Provides union and intersection as lattice operations on sets. |
| `Set.inter_assoc` | Associativity of set intersection. |
| `Set.inter_empty` | Intersection with the empty set is empty. |
| `Set.inter_eq_right` | Intersecting a subset with its superset leaves the subset. |
| `Set.inter_iUnion` | Intersection distributes over a union by membership. |
| `Set.inter_self` | A set intersected with itself is unchanged. |
| `Set.inter_union_sdiff` | The intersection and difference of a cut cover the original set. |
| `Set.mem_iUnion` | Membership in an indexed union means membership in some piece. |
| `Set.mem_iUnion₂` | Membership in a doubly indexed union supplies both indices. |
| `Set.mem_inter_iff` | Membership in an intersection is conjunction. |
| `Set.mem_sdiff` | Membership in a difference is membership and exclusion. |
| `Set.mem_union` | Membership in a binary union is disjunction. |
| `Set.sdiff_compl` | Subtracting a complement is intersection. |
| `Set.sdiff_empty` | Subtracting the empty set leaves the original set. |
| `SummationFilter` | Vocabulary for the filter parameter of an infinite sum. |
| `add_assoc` | Associativity of addition. |
| `add_comm` | Commutativity of addition. |
| `add_le_add_left` | Adding the same term on the right preserves a weak inequality. |
| `add_le_add_right` | Adding the same term on the left preserves a weak inequality. |
| `add_top` | Addition of the extended value infinity gives infinity. |
| `add_zero` | Adding zero on the right leaves the value unchanged. |
| `iSup_le` | The supremum lies below every common upper bound. |
| `instIsBotZeroClass` | Identifies zero with the least element for this ordered representation. |
| `instTransLE` | Provides transitivity for chaining weak inequalities. |
| `le_add_of_nonneg_left` | Adding a nonnegative term on the left increases the value weakly. |
| `le_add_of_nonneg_right` | Adding a nonnegative term on the right increases the value weakly. |
| `le_antisymm` | Two opposite weak inequalities give equality. |
| `le_iSup` | Every term is below the supremum. |
| `lt_or_eq_of_le` | A weak inequality in a partial order is strict or an equality. |
| `lt_or_gt_of_ne` | Distinct terms in a linear order are strictly ordered. |
| `tsub_add_cancel_of_le` | Adding back the smaller term recovers the larger after truncated subtraction. |
| `zero_add` | Adding zero on the left leaves the value unchanged. |
| `zero_le` | Every extended nonnegative real is at least zero. |
