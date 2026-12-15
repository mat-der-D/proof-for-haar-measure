# Layer 2 — Measurable sets and measure arithmetic

All 14 planned results are proved in [Haar/Measure/Basic.lean](Haar/Measure/Basic.lean). The eight declarations that were already in the file retain their original statements. Six layer 2 entries were removed from the placeholder list.

## Declarations in file order

Names are in namespace `Haar`. Supporting steps inherit the indicated planning result.

| ID | Declaration | Statement |
| --- | --- | --- |
| 2.1 support | `finset_eventually_atTop` (private) | A property holds eventually along finite sets ordered by inclusion exactly when it holds on all supersets of some finite set. |
| 2.1 support | `ennreal_hasSum_iff_rays` (private) | The finite subsums converge to a proposed value exactly when they eventually pass every upper and lower ray test about it. |
| 2.1 support | `ennreal_hasSum_finset_sup` (private) | The supremum of the finite subsums satisfies both ray tests. |
| 2.1 support | `ennreal_eq_finset_sup_of_hasSum` (private) | Any limit of the finite subsums equals their supremum. |
| 2.1 support | `ennreal_finset_sup_eq_sum_of_support` (private) | If the summands vanish outside a finite set, the supremum of all finite subsums is the sum over that set. |
| 2.1 | `ennreal_tsum_eq_finset_sup` | The unconditional nonnegative sum equals the supremum of its finite subsums, for any index type. |
| 2.1 support | `ennreal_tsum_eq_range_sup` | For a sequence indexed by the naturals, the sum also equals the supremum over initial segments. |
| 2.1 support | `ennreal_tsum_eq_sum_of_support` | A summand family vanishing outside a finite set sums to the finite sum over that set. |
| 2.2 | `ennreal_add_sup` | Addition by a fixed extended nonnegative number preserves the supremum of a nonempty family. |
| 2.3 support | `ennreal_scale_orderIso` | Multiplication by a positive finite scalar is an order isomorphism with inverse given by multiplying by its reciprocal. |
| 2.3 | `ennreal_scale_bounds` | Multiplication by a positive finite scalar preserves indexed suprema and infima. |
| 2.4 | `borel_le_of_opens` | A sigma-algebra containing the open sets contains the Borel sigma-algebra. |
| 2.5 | `measurable_open` | Open sets are measurable for the Borel structure. |
| 2.6 | `measurable_compact` | Compact sets in a Hausdorff space are Borel. |
| 2.13 | `measurable_preimage_continuous` | The inverse image of a Borel set under a continuous map is Borel. |
| 2.7 | `measure_fin_partition` | The measure of a disjoint measurable union indexed by `Fin n` equals the sum of the measures of its pieces. |
| 2.8 and 2.14 support | `pairSequence` (private) | Two sets give a sequence taking the first at zero and the second at every positive index. |
| 2.8 support | `measurable_union_pair` | Two measurable sets have a measurable union. |
| 2.14 support | `measurable_sdiff_pair` | The difference of two measurable sets is measurable. |
| 2.8 support | `measurable_finset_union` | A union over a finite index set of measurable sets is measurable. |
| 2.14 support | `measure_disjoint_union` | The measure of a disjoint union of two measurable sets is the sum of their measures. |
| 2.14 | `measure_mono_on_measurable` | For nested measurable sets, the smaller has at most the mass of the larger. |
| 2.8 support | `measure_union_le_on_measurable` | Removing an overlap gives the two-set subadditivity inequality for measurable sets. |
| 2.8 support | `measure_finset_union_le` | The mass of a finite union of measurable sets is bounded by the sum of their masses. |
| 2.8 | `measure_fin_cover_le` | The mass of a measurable set covered by finitely many measurable sets is bounded by the sum of the cover masses. |
| 2.9 | `exists_measure_of_measurable_values` | Values satisfying zero and disjoint countable additivity on measurable sets are represented by a measure. |
| 2.10 | `measure_ext_on_measurable` | Measures agreeing on measurable sets are equal. |
| 2.11 | `measure_zero_apply` | The zero measure evaluates to zero on every set. |
| 2.12 | `measure_scale_apply` | Scaling a measure by a finite nonnegative scalar multiplies its value on every set by that scalar. |

## Dependence

Layer 2 closed against the staged lower-layer interfaces. Its only lower-layer proof dependency is `Haar.compact_isClosed` (1.8), used by `Haar.measurable_compact` (2.6). A check on the private Lean environment for `Haar.Measure.Basic` found that its only Haar modules are `Haar.Topology.Compact` and the layer 2 file itself. It also found that `Haar.measurable_compact` is the sole layer 2 declaration whose proof inherits `sorryAx`, through the staged 1.8. The layer has zero direct placeholders.

Rule 3 required zero additions. The staged statement of 1.8 supplies exactly the closedness needed, and the earlier-layer interface required zero changes. The layer needed no results from later layers. The dependency on 1.8 agrees with `DECOMPOSITION.md` and clarifies the statement in `STATUS.md` that layer 2 has no repository dependencies.

## Measurement

```sh
awk 'NF { n++ } END { print n }' Haar/Measure/Basic.lean
```

The result was **392 nonblank lines**, 37 above the estimate's upper end of 355. The 5–8 page estimate is still a planning estimate.

| Source block | Nonblank lines | Main work |
| --- | ---: | --- |
| Unconditional and finite sums | 134 | Construct the filter of finite tails, derive the ray test from the generated topology, identify its unique limit, handle the defining cases of `tsum`, and compare initial segments and finite support. |
| Extended addition and scaling | 55 | Use cancellation for finite addition, handle addition by infinity, and prove the reciprocal and order-bound formulas. |
| Borel sets | 43 | Induct on generated measurability and construct the sigma-algebra of sets with measurable preimage. |
| Finite measure arithmetic | 132 | Pad by empty sets, reindex, prove measurable closure, add disjoint pairs, and bound each step of a finite union. |
| Measure adapters and evaluation | 19 | Package measurable values, use extensionality, and evaluate zero and scalar multiplication. |
| File structure | 9 | Module, imports, section and namespace. |

## Proposed updates to DECOMPOSITION.md

- Keep 2.1 as the sole numbered result for the finite-subsum supremum. List `ennreal_tsum_eq_range_sup` and `ennreal_tsum_eq_sum_of_support` as supporting declarations. The first records cofinality and the second is the form used when padding a partition. State 2.1 for any index set and specialize the initial-segment version to the naturals.
- List `ennreal_scale_orderIso` as support for 2.3. It separates constructing the inverse scale from using the order isomorphism to move the two bounds.
- Present 2.13 immediately after the Borel results 2.4–2.6. Its entire argument is about the generator and the inverse-image sigma-algebra.
- Present 2.14 before 2.8 and put `measure_disjoint_union` between 2.7 and 2.14. Disjoint pair additivity makes the monotonicity proof a single decomposition of the larger set.
- Under 2.8, record binary union and difference closure, finite union closure, the two-set inequality, and the finite-union bound as supporting steps. The proof removes overlap at each insertion, then bounds the mass of the covered set by that of the union. The cover is indexed by an arbitrary finite subset of its index type.
- Let the 2.11 row say “every set” to match the pointwise zero representation. Replace the layer's Lean line estimate with the measured 392 lines.

## Checks

| Command | Outcome |
| --- | --- |
| `lake build` | Passed with 19 warnings, all from staged declarations in other layers. |
| `lake env lean checks/CheckImports.lean` | Passed. It inspected 3,515 transitive imports and found none of the excluded Haar proof modules. |
| `lake env lean checks/CheckPolicy.lean` | Passed. It audited 104 production declarations, including private declarations and generated code, with 19 staged proofs. |
| `lake env lean checks/CheckTruth.lean` | Passed. Both independent proofs have the exact production theorem types and use only `propext`, `Classical.choice` and `Quot.sound`. |
| Additional private-environment audit | Passed for all 42 layer 2 declarations, counting generated declarations. The audit checked the Haar import list and transitive axiom dependencies. |

The ordinary Lake commands succeeded with the in-tree package copies. Temporary verification files were removed after the checks.

## Risks and review

| Part | Likely failure and what was checked |
| --- | --- |
| 2.1, finite subsums and the limit | A finite supremum could be treated as attained, or convergence to infinity could be given an upper test. The lower-ray proof takes a finite subsum strictly above any strict lower bound and uses monotonicity along supersets. The upper test uses only the supremum bound and is vacuous at infinity. The converse tests an enlarged finite set containing a chosen subsum. The code handles the finite-support and chosen-limit cases of the actual `tsum` definition with these local results. |
| 2.1, initial segments and padding | Reindexing could omit an endpoint or fail on the empty family. The cofinality proof uses an initial segment of length at least one more than each index. Padding keeps precisely the terms below `n`, with a finite-sum identity that also applies when `n = 0`. |
| 2.2–2.3 | Adding infinity or cancelling a zero or infinite factor could invalidate a bound. Addition by infinity uses nonemptiness to show the supremum of the translated family is infinity. Finite addition uses the nonnegative gap below an upper bound. Scaling first checks both conditions for the reciprocal identity, then proves the two bounds by order comparison with the inverse. |
| 2.4–2.6 and 2.13 | The proof could identify the inverse-image sigma-algebra with the wrong Borel structure, or assume compact sets are closed without Hausdorffness. Lean checks formation of the inverse-image sigma-algebra on the target and uses continuity on its open generators. Compact measurability uses the Hausdorff hypothesis of 1.8. |
| 2.7, 2.14 and 2.8 | Padding could change the union or disjointness, and a union could double count overlap in an equality. Membership in a padded cell gives an original `Fin n` index, which proves both the union equality and disjointness. For a two-set bound the equality applies after removing the overlap. Monotonicity and the cover bound then use weak inequalities, including at infinite mass. |
| 2.9–2.12 | Bundling could conceal missing measure laws, or use an evaluation rule with an extra measurability assumption. Both laws are explicit arguments of the existing packing adapter. Its readback and extensionality apply on measurable sets. The zero and scalar-action evaluations reduce definitionally on arbitrary sets. |
| Policy and imports | A proof term could pick up an imported limit, topology or measure theorem through elaboration. The exact-name check includes private and generated declarations. The finite-support `finsum` rewrite only computes a finite sum, and the extended arithmetic facts only provide the underlying finite cancellation, coercion and order laws. The private-environment audit isolates the permitted dependency on 1.8. |

The checks found no remaining issue in these parts. The staged proof of 1.8 is the expected outstanding dependency.

## Allowlist additions

The following 185 exact names are the new entries in the `-- layer 2` block of [CheckPolicy.lean](checks/CheckPolicy.lean). The three pre-existing scoped measure adapters keep their existing allowances.

### Algebraic structure projections

- `AddCommMonoid.toAddMonoid` — Additive monoid inherited from a commutative one.
- `AddCommMonoidWithOne.toAddMonoidWithOne` — Additive monoid with one inherited from a commutative one.
- `AddMonoid.toAddZeroClass` — Addition and zero inherited from an additive monoid.
- `AddMonoidWithOne.toAddMonoid` — Additive monoid inherited from an additive monoid with one.
- `AddZero.toAdd` — Addition inherited from addition with zero.
- `AddZero.toZero` — Zero inherited from addition with zero.
- `AddZeroClass.toAddZero` — Underlying addition and zero.
- `CanonicallyOrderedAdd.toExistsAddOfLE` — The ordered addition structure supplies a difference witness.
- `CommMagma.toMul` — Multiplication inherited from a commutative magma.
- `CommSemiring.toCommMonoid` — Multiplicative monoid inherited from a commutative semiring.
- `CommSemiring.toNonUnitalCommSemiring` — Underlying nonunital commutative semiring.
- `IsOrderedAddMonoid.toAddLeftMono` — Monotonicity field of ordered addition.
- `IsOrderedMonoid.toMulLeftMono` — Monotonicity field of ordered multiplication.
- `MulOne.toOne` — One inherited from multiplication with one.
- `MulZeroOneClass.toMulOneClass` — Multiplication with one inherited from multiplication with zero and one.
- `NonUnitalCommSemiring.toNonUnitalNonAssocCommSemiring` — Underlying nonunital nonassociative commutative semiring.
- `NonUnitalCommSemiring.toNonUnitalSemiring` — Underlying nonunital semiring.
- `NonUnitalNonAssocCommSemiring.toCommMagma` — Commutative multiplication of the underlying semiring structure.
- `NonUnitalSemiring.toSemigroupWithZero` — Multiplicative semigroup with zero of a nonunital semiring.
- `Semigroup.toMul` — Multiplication inherited from a semigroup.
- `SemigroupWithZero.toSemigroup` — Multiplicative semigroup inherited from a semigroup with zero.
- `instMulZeroOneClassOfSemiring` — Multiplication, zero and one supplied by a semiring.

### Order and set structure projections

- `BooleanAlgebra.toCompl` — Complement inherited from a Boolean algebra.
- `BoundedOrder.toOrderBot` — Least element inherited from a bounded order.
- `Compl.compl` — Complement operation.
- `CompleteLattice.toCompleteSemilatticeInf` — Infimum structure inherited from a complete lattice.
- `CompleteLattice.toCompleteSemilatticeSup` — Supremum structure inherited from a complete lattice.
- `CompleteLinearOrder.toCompletelyDistribLattice` — Complete lattice structure of a complete linear order.
- `CompleteSemilatticeInf.toPartialOrder` — Partial order inherited from the infimum structure.
- `CompleteSemilatticeSup.toSupSet` — Supremum operation inherited from the supremum structure.
- `CompletelyDistribLattice.toCompleteLattice` — Complete lattice inherited from the distributive structure.
- `DistribLattice.toLattice` — Lattice inherited from a distributive lattice.
- `Lattice.toSemilatticeInf` — Binary infimum structure inherited from a lattice.
- `LinearOrder.toDecidableEq` — Decidable equality inherited from a linear order.
- `LinearOrder.toPartialOrder` — Partial order inherited from a linear order.
- `OrderTop.toTop` — Top element projection.
- `SemilatticeInf.toPartialOrder` — Partial order inherited from the binary infimum structure.
- `SetLike.coe` — Coercion to the underlying set.
- `Set.instBooleanAlgebra` — Boolean operations on sets.
- `Set.instBoundedOrder` — Inclusion with the empty and universal sets as bounds.
- `Set.instCompl` — Set complement instance.
- `Set.instDistribLattice` — Inclusion with union and intersection.
- `Set.instInsert` — Set insertion instance.

### Order rules and extended arithmetic

- `ENNReal.add_le_add_iff_left` — Cancellation of a finite term in an extended-real inequality.
- `ENNReal.coe_eq_zero` — A finite value is zero exactly when its embedding is zero.
- `ENNReal.coe_ne_top` — A finite value embeds below infinity.
- `ENNReal.instAddCommMonoidWithOne` — Extended addition with zero and one.
- `ENNReal.instCanonicallyOrderedAdd` — Order and extended addition structure.
- `ENNReal.instInv` — Extended reciprocal operation.
- `ENNReal.instIsOrderedAddMonoid` — Monotone extended addition structure.
- `ENNReal.instIsOrderedMonoid` — Monotone extended multiplication structure.
- `ENNReal.instLinearOrder` — Linear order of extended nonnegative reals.
- `ENNReal.instOne` — Extended multiplicative identity.
- `ENNReal.instOrderTop` — Infinity is the order top.
- `ENNReal.inv_mul_cancel` — A nonzero finite value times its reciprocal equals one.
- `ExistsAddOfLE.exists_add_of_le` — Defining field giving the nonnegative gap for an ordered pair.
- `LE.le.trans` — Transitivity of weak inequalities or inclusion.
- `Nat.instLinearOrder` — Natural number order and its decision procedures.
- `Nat.instPreorder` — Natural number comparisons.
- `add_le_add_right` — Monotonicity of adding a fixed term on the left.
- `iInf_le` — An indexed infimum is a lower bound.
- `iInf_le_of_le` — An indexed infimum is below an upper bound of one entry.
- `iSup_le` — Least upper bound rule.
- `le_antisymm` — Order antisymmetry.
- `le_iInf` — Greatest lower bound rule.
- `le_iSup` — An indexed supremum is an upper bound.
- `le_max_left` — The left entry is at most the maximum.
- `le_max_right` — The right entry is at most the maximum.
- `le_of_eq` — Equality implies weak inequality.
- `le_of_not_gt` — Excluding a strict inequality gives the reverse weak inequality.
- `le_self_add` — A nonnegative addend cannot decrease a sum.
- `le_top` — Every value is at most the top element.
- `le_trans` — Transitivity of weak inequalities.
- `lt_of_le_of_lt` — A weak inequality followed by a strict one yields a strict inequality.
- `lt_of_lt_of_le` — A strict inequality followed by a weak one yields a strict inequality.
- `mul_assoc` — Associativity of multiplication.
- `mul_comm` — Commutativity of multiplication.
- `mul_le_mul_right` — Monotonicity of left multiplication in the ordered monoid.
- `ne_of_gt` — Strict inequality excludes equality.
- `not_lt_of_ge` — A reverse weak inequality excludes a strict inequality.
- `one_mul` — Multiplicative identity.
- `zero_add` — Additive identity.

### Equivalence representation

- `Equiv` — Type of equivalences.
- `Equiv.instEquivLike` — Equivalence representation with its inverse.
- `Equiv.mk` — Constructor for an equivalence from mutually inverse maps.
- `EquivLike.toFunLike` — Coercion of an equivalence to its forward map.
- `OrderIso` — Type of order isomorphisms.
- `OrderIso.apply_symm_apply` — Evaluation of the forward map on its inverse.
- `OrderIso.le_iff_le` — The defining order comparison of an order isomorphism.
- `OrderIso.symm` — The inverse map bundled as an order isomorphism.
- `RelIso.mk` — Constructor for an equivalence with a relation comparison field.
- `instFunLikeOrderIso` — Coercion of an order isomorphism to its forward map.

### Filter and topology representation

- `Continuous.isOpen_preimage` — The defining field of continuity.
- `Filter` — Filter type.
- `Filter.Eventually` — Filter membership notation for predicates.
- `Filter.atTop` — Filter defined using principal upper tails.
- `Filter.instCompleteLatticeFilter` — Filter order with arbitrary infima.
- `Filter.instInfSet` — Filter infimum operation.
- `Filter.instMembership` — Membership in the underlying family of a filter.
- `Filter.instPartialOrder` — Reverse inclusion order on filters.
- `Filter.inter_mem` — Closure under binary intersection from the filter fields.
- `Filter.le_principal_iff` — Comparing to a principal filter tests membership of its generator.
- `Filter.map` — Filter pushforward defined by inverse images.
- `Filter.mem_iInf_of_mem` — Infimum projection for filter membership.
- `Filter.mem_map` — Defining membership test for a pushed-forward filter.
- `Filter.mem_of_superset` — Upward closure field of a filter.
- `Filter.mk` — Constructor for a filter from its closure fields.
- `Filter.principal` — Filter of supersets of a given set.
- `Filter.univ_mem` — Universal-set field of a filter.
- `IsClosed.isOpen_compl` — The defining field of closedness.
- `Set.Ici` — Closed upper interval for filter tails.
- `Set.Iio` — Open lower ray.
- `Set.Ioi` — Open upper ray.
- `TopologicalSpace.GenerateOpen` — Inductive definition of generated open sets.
- `TopologicalSpace.GenerateOpen.basic` — Generator constructor for open sets.
- `TopologicalSpace.GenerateOpen.rec` — Induction on generated open sets.
- `nhds` — Neighborhood filter vocabulary.
- `nhds_def` — Defining infimum of principal filters of open neighborhoods.

### Finite sets and finite sums

- `Fin.sum_univ_eq_sum_range` — Finite reindexing from bounded naturals to an initial segment.
- `Finset.coe_empty` — Underlying set of the empty finset.
- `Finset.coe_insert` — Underlying set of a finset with one element inserted.
- `Finset.induction_on` — Induction on finite sets by insertion.
- `Finset.instEmptyCollection` — Empty finite set instance.
- `Finset.instInsert` — Insertion of one element into a finite set.
- `Finset.instMax` — Union of two finite sets.
- `Finset.instPartialOrder` — Inclusion order on finite sets.
- `Finset.instSingleton` — Singleton finite set instance.
- `Finset.mem_insert` — Membership of a finset after insertion.
- `Finset.mem_insert_of_mem` — An old member remains after insertion.
- `Finset.mem_insert_self` — The inserted element belongs to the new finset.
- `Finset.mem_range` — Membership in an initial segment of the naturals.
- `Finset.mem_singleton_self` — The singleton contains its specified element.
- `Finset.notMem_empty` — The empty finset has no members.
- `Finset.range` — Finite initial segment of the naturals.
- `Finset.subset_union_left` — The left finset is contained in its union.
- `Finset.subset_union_right` — The right finset is contained in its union.
- `Finset.sum_congr` — Pointwise equal finite summands have equal sums.
- `Finset.sum_empty` — The empty sum is zero.
- `Finset.sum_insert` — The finite sum after inserting a fresh index.
- `Finset.sum_le_sum_of_subset` — Adding finitely many nonnegative summands increases a sum weakly.
- `Finset.sum_range_succ` — Adding the last term to an initial partial sum.
- `Finset.sum_range_zero` — The zeroth partial sum is zero.
- `Finset.sum_subset` — Appending finitely many zero terms leaves the sum unchanged.
- `Set.Finite` — Predicate of finiteness for a set.
- `Set.Finite.mem_toFinset` — Enumerating a finite set preserves membership.
- `Set.Finite.toFinset` — Enumeration of a finite set as a finset.

### Elementary sets

- `Disjoint.symm` — Disjointness is symmetric.
- `Set.biUnion_empty` — A union over the empty set is empty.
- `Set.biUnion_insert` — Inserting an index adds its set to the union.
- `Set.compl_union` — De Morgan law for two sets.
- `Set.disjoint_left` — Disjointness means no common member.
- `Set.disjoint_sdiff_right` — A set is disjoint from any set with it removed.
- `Set.ext` — Set extensionality by membership.
- `Set.indicator` — Restriction by zeroing values outside a set.
- `Set.indicator_univ` — The universal set indicator leaves a function unchanged.
- `Set.inter_univ` — Intersection with the universal set leaves a set unchanged.
- `Set.mem_iUnion` — Membership in an indexed union is existential.
- `Set.mem_sUnion` — Membership in a union is existential.
- `Set.preimage_iUnion` — Inverse image commutes with union by membership.
- `Set.sUnion` — Union of a family of sets.
- `Set.sdiff_eq` — Difference is intersection with the complement.
- `Set.union_sdiff_cancel` — For nested sets, the smaller and the difference recover the larger.
- `Set.union_sdiff_self` — Removing the overlap from the second set leaves the union unchanged.
- `Set.univ` — Universal set.
- `compl_compl` — Double complement.

### Summation representation

- `Function.support` — Set of nonzero entries.
- `HasSum` — Sum defined as convergence of finite subsums.
- `Summable` — Existence of a sum in the topology.
- `SummationFilter.HasSupport` — Representation predicate used by the definition of tsum.
- `SummationFilter.support` — Indices eventually present in a summation filter.
- `finsum` — Finite-support sum used in the definition of tsum.
- `finsum_eq_sum_of_support_subset` — Finite-support sum evaluated over a finite set containing its support.
- `tsum_def` — Defining cases for the value assigned to a sum.

### Measure and sigma-algebra representation

- `BorelSpace.measurable_eq` — Identifies the chosen sigma-algebra with the Borel one.
- `MeasurableSpace.GenerateMeasurable` — Inductive definition of generated measurable sets.
- `MeasurableSpace.GenerateMeasurable.basic` — Generator constructor for measurable sets.
- `MeasurableSpace.GenerateMeasurable.rec` — Induction on generated measurable sets.
- `MeasurableSpace.MeasurableSet'` — Measurable-set field of a sigma-algebra.
- `MeasurableSpace.measurableSet_compl` — Complement closure field of a sigma-algebra.
- `MeasurableSpace.measurableSet_empty` — Empty-set field of a sigma-algebra.
- `MeasurableSpace.measurableSet_iUnion` — Countable-union field of a sigma-algebra.
- `MeasurableSpace.mk` — Constructor from the defining sigma-algebra fields.
- `MeasureTheory.Measure.m_iUnion` — Countable additivity field on disjoint measurable sets.
- `MeasureTheory.Measure.toOuterMeasure` — Underlying outer measure used to evaluate sets.
- `MeasureTheory.OuterMeasure.empty` — Zero-at-empty defining field.
