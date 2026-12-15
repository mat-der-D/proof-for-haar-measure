module

public meta import Lean.Elab.Command

/-! Audit the production declarations' elaborated types and proof terms.
Run with lake env lean checks/CheckPolicy.lean after lake build. The private OLean
level includes theorem bodies and private helpers from the entire library. -/

open Lean Elab Command

/-- External references allowed in the production library. Entries are exact names.
Review new entries against the policy in DECOMPOSITION.md. -/
private meta def allowedReferences : NameSet :=
  [`Algebra.id, `BorelSpace, `ChainCompletePartialOrder.instOfCompleteLattice,
   `ChainCompletePartialOrder.toPartialOrder, `CommSemiring.toSemiring,
   `CompleteAtomicBooleanAlgebra.toCompleteBooleanAlgebra,
   `CompleteBooleanAlgebra.toCompleteDistribLattice, `CompleteBooleanAlgebra.toCompleteLattice,
   `CompleteDistribLattice.toFrame, `CompleteLattice.toConditionallyCompleteLattice,
   `CompleteLinearOrder.toConditionallyCompleteLinearOrderBot,
   `ConditionallyCompleteLattice.toConditionallyCompletePartialOrder,
   `ConditionallyCompleteLinearOrder.toConditionallyCompleteLattice,
   `ConditionallyCompleteLinearOrderBot.toConditionallyCompleteLinearOrder,
   `ConditionallyCompletePartialOrder.toConditionallyCompletePartialOrderInf,
   `ConditionallyCompletePartialOrder.toConditionallyCompletePartialOrderSup,
   `ConditionallyCompletePartialOrderInf.toInfSet,
   `ConditionallyCompletePartialOrderSup.toPartialOrder,
   `ConditionallyCompletePartialOrderSup.toSupSet, `Continuous, `DFunLike.coe, `Disjoint, `Distrib.toAdd,
   `Distrib.toMul, `DivInvMonoid.toMonoid, `DivInvOneMonoid.toInvOneClass,
   `DivisionMonoid.toDivInvOneMonoid, `ENNReal, `ENNReal.instAdd, `ENNReal.instAddCommMonoid,
   `ENNReal.instCommSemiring, `ENNReal.instCompleteLinearOrder, `ENNReal.instLE,
   `ENNReal.instPartialOrder, `ENNReal.instSMulNNRealOfMulAction, `ENNReal.instTop,
   `ENNReal.instTopologicalSpace, `ENNReal.instZero,
   `ENNReal.ofNNReal, `Fin.fintype, `Finset, `Finset.instSetLike, `Finset.sum, `Finset.univ,
   `Function.onFun, `Group, `Group.toDivInvMonoid, `Group.toDivisionMonoid, `HeytingAlgebra.toOrderBot,
   `InvOneClass.toInv, `InvOneClass.toOne, `IsClosed, `IsCompact, `IsOpen, `IsScalarTower.right,
   `IsTopologicalGroup, `LocallyCompactSpace, `MeasurableSet, `MeasurableSpace, `MeasurableSpace.instLE,
   `MeasureTheory.Measure, `MeasureTheory.Measure.instFunLike,
   `MeasureTheory.Measure.instMulActionOfIsScalarTowerENNReal, `MeasureTheory.Measure.instZero,
   `MeasureTheory.OuterMeasure, `MeasureTheory.OuterMeasure.instFunLikeSetENNReal,
   `Monoid.toMulAction, `Monoid.toMulOneClass, `MulOne.toMul, `MulOneClass.toMulOne, `NNReal,
   `NNReal.instOne, `NNReal.instPartialOrder, `NNReal.instSemiring, `NNReal.instZero,
   `Order.Frame.toHeytingAlgebra, `Pairwise, `PartialOrder.toPreorder, `Preorder.toLE,
   `Preorder.toLT, `Real, `Real.instAddGroup, `Real.instLT, `Real.instPreorder, `Real.instSub,
   `Real.instZero, `Real.lattice, `Semiring.toMonoid, `Set, `Set.Icc, `Set.Nonempty, `Set.iUnion,
   `Set.image, `Set.instCompleteAtomicBooleanAlgebra, `Set.instEmptyCollection, `Set.instLE,
   `Set.instMax, `Set.instMembership, `Set.instMin, `Set.instSDiff, `Set.ofPred, `Set.preimage,
   `SetLike.instMembership, `SummationFilter.unconditional, `T2Space, `Top.top, `TopologicalSpace,
   `abs, `borel, `iInf, `iSup, `instDistribOfSemiring, `interior, `tsum,
   -- Layer 1
   `Bot.bot, -- Bottom element projection.
   `ClusterPt, -- Filter cluster point vocabulary.
   `Compl.compl, -- Complement operation projection.
   `ConditionallyCompleteLattice.toLattice, -- Inherited lattice structure.
   `Continuous.isOpen_preimage, -- Defining field of continuity.
   `Disjoint.le_bot, -- The common lower bound lies below bottom by disjointness.
   `Filter, -- Filter vocabulary.
   `Filter.NeBot, -- Proper filter vocabulary.
   `Filter.NeBot.mk, -- Constructor from inequality with bottom.
   `Filter.NeBot.ne', -- Defining inequality of a proper filter.
   `Filter.instBot, -- The improper filter as bottom.
   `Filter.instCompleteLatticeFilter, -- Filter order and lattice operations.
   `Filter.instInf, -- Binary filter infimum by pairwise intersections.
   `Filter.instInfSet, -- Infimum operation on families of filters.
   `Filter.instMembership, -- Set membership in a filter.
   `Filter.instPartialOrder, -- Filters ordered by reverse inclusion.
   `Filter.inter_sets, -- Filter intersection field.
   `Filter.mem_inf_iff, -- Definitional membership equation for binary filter infimum.
   `Filter.mk, -- Filter constructor.
   `Filter.principal, -- Filter of supersets of a given set.
   `Filter.sets_of_superset, -- Filter upward closure field.
   `Filter.univ_sets, -- Filter whole-space membership field.
   `Finset.eraseNone, -- Finite set of the values in the some entries.
   `Finset.filter, -- Finite set restricted by a predicate.
   `Finset.image, -- Image of a finite set.
   `Finset.induction_on, -- Finite set induction.
   `Finset.instEmptyCollection, -- Empty finite set notation.
   `Finset.instInsert, -- Finite set insertion notation.
   `Finset.instMax, -- Finite set union notation.
   `Finset.instPartialOrder, -- Finite sets ordered by inclusion.
   `Finset.instSingleton, -- Singleton finite set notation.
   `Finset.mem_eraseNone, -- Membership means the corresponding some entry was present.
   `Finset.mem_filter, -- Membership in a finite set restricted by a predicate.
   `Finset.mem_image, -- Membership in a finite image.
   `Finset.mem_insert, -- Membership after finite set insertion.
   `Finset.mem_singleton, -- Membership in a singleton finite set.
   `Finset.mem_union, -- Membership in a finite set union.
   `Finset.notMem_empty, -- The empty finite set has no elements.
   `IsClosed.isOpen_compl, -- Defining field of closedness.
   `IsClosed.mk, -- Closedness constructor from openness of the complement.
   `Lattice.toSemilatticeInf, -- Inherited meet structure.
   `LocallyCompactSpace.local_compact_nhds, -- Defining compact neighborhood field.
   `OrderHom, -- Order-preserving map vocabulary in finite index bookkeeping.
   `OrderHom.instFunLike, -- Evaluation of order-preserving maps.
   `SProd.sprod, -- Set product operation projection.
   `SemilatticeInf.toMin, -- Inherited binary infimum operation.
   `Set.Elem, -- Subtype of elements of a set.
   `Set.ext, -- Set extensionality by membership.
   `Set.iInter, -- Indexed intersection.
   `Set.iInter_congr_Prop, -- Bounded intersection respects equivalent index predicates.
   `Set.iUnion_congr_Prop, -- Bounded union respects equivalent index predicates.
   `Set.instCompl, -- Set complement notation.
   `Set.instSProd, -- Cartesian product of sets notation.
   `Set.instSingletonSet, -- Singleton set notation.
   `Set.inter_eq_right, -- A set intersected with a superset is unchanged.
   `Set.mem_iInter₂, -- Membership in a doubly indexed intersection.
   `Set.mem_iUnion, -- Membership in an indexed union.
   `Set.mem_iUnion₂, -- Membership in a doubly indexed union.
   `Set.mem_inter_iff, -- Membership in a binary intersection.
   `Set.mem_sUnion, -- Membership in a union of a set of sets.
   `Set.mem_union, -- Membership in a binary union.
   `Set.sUnion, -- Union of a set of sets.
   `Set.univ, -- Whole set.
   `T2Space.t2, -- Defining Hausdorff separation field.
   `TopologicalSpace.induced, -- Topology defined by open preimages.
   `TopologicalSpace.instCompleteLattice, -- Lattice of topologies used to define the product.
   `TopologicalSpace.instPartialOrder, -- Topologies ordered by reverse inclusion of opens.
   `TopologicalSpace.isOpen_inter, -- Topology intersection axiom.
   `TopologicalSpace.isOpen_sUnion, -- Topology arbitrary union axiom.
   `TopologicalSpace.isOpen_univ, -- Topology whole-space axiom.
   `TopologicalSpace.mk, -- Topology constructor.
   `iInf_le, -- Indexed infimum is a lower bound.
   `inf_le_left, -- Binary infimum is below the left factor.
   `inf_le_right, -- Binary infimum is below the right factor.
   `instTopologicalSpaceProd, -- Product topology defined as an infimum of induced topologies.
   `le_antisymm, -- Antisymmetry of the order.
   `le_iInf, -- Greatest-lower-bound rule for an indexed infimum.
   `le_inf, -- Greatest-lower-bound rule for a binary infimum.
   `le_trans, -- Transitivity of the order.
   `nhds, -- Neighborhood filter vocabulary.
   `nhds_def, -- Defining equation as an infimum of principal filters.
   -- Layer 2
   `AddCommMonoid.toAddMonoid, -- Additive monoid inherited from a commutative one.
   `AddCommMonoidWithOne.toAddMonoidWithOne, -- Additive monoid with one inherited from a commutative one.
   `AddMonoid.toAddZeroClass, -- Addition and zero inherited from an additive monoid.
   `AddMonoidWithOne.toAddMonoid, -- Additive monoid inherited from an additive monoid with one.
   `AddZero.toAdd, -- Addition inherited from addition with zero.
   `AddZero.toZero, -- Zero inherited from addition with zero.
   `AddZeroClass.toAddZero, -- Underlying addition and zero.
   `BooleanAlgebra.toCompl, -- Complement inherited from a Boolean algebra.
   `BorelSpace.measurable_eq, -- Identifies the chosen sigma-algebra with the Borel one.
   `BoundedOrder.toOrderBot, -- Least element inherited from a bounded order.
   `CanonicallyOrderedAdd.toExistsAddOfLE, -- The ordered addition structure supplies a difference witness.
   `CommMagma.toMul, -- Multiplication inherited from a commutative magma.
   `CommSemiring.toCommMonoid, -- Multiplicative monoid inherited from a commutative semiring.
   `CommSemiring.toNonUnitalCommSemiring, -- Underlying nonunital commutative semiring.
   `CompleteLattice.toCompleteSemilatticeInf, -- Infimum structure inherited from a complete lattice.
   `CompleteLattice.toCompleteSemilatticeSup, -- Supremum structure inherited from a complete lattice.
   `CompleteLinearOrder.toCompletelyDistribLattice, -- Complete lattice structure of a complete linear order.
   `CompleteSemilatticeInf.toPartialOrder, -- Partial order inherited from the infimum structure.
   `CompleteSemilatticeSup.toSupSet, -- Supremum operation inherited from the supremum structure.
   `CompletelyDistribLattice.toCompleteLattice, -- Complete lattice inherited from the distributive structure.
   `Disjoint.symm, -- Disjointness is symmetric.
   `DistribLattice.toLattice, -- Lattice inherited from a distributive lattice.
   `ENNReal.add_le_add_iff_left, -- Cancellation of a finite term in an extended-real inequality.
   `ENNReal.coe_eq_zero, -- A finite value is zero exactly when its embedding is zero.
   `ENNReal.coe_ne_top, -- A finite value embeds below infinity.
   `ENNReal.instAddCommMonoidWithOne, -- Extended addition with zero and one.
   `ENNReal.instCanonicallyOrderedAdd, -- Order and extended addition structure.
   `ENNReal.instInv, -- Extended reciprocal operation.
   `ENNReal.instIsOrderedAddMonoid, -- Monotone extended addition structure.
   `ENNReal.instIsOrderedMonoid, -- Monotone extended multiplication structure.
   `ENNReal.instLinearOrder, -- Linear order of extended nonnegative reals.
   `ENNReal.instOne, -- Extended multiplicative identity.
   `ENNReal.instOrderTop, -- Infinity is the order top.
   `ENNReal.inv_mul_cancel, -- A nonzero finite value times its reciprocal equals one.
   `Equiv, -- Type of equivalences.
   `Equiv.instEquivLike, -- Equivalence representation with its inverse.
   `Equiv.mk, -- Constructor for an equivalence from mutually inverse maps.
   `EquivLike.toFunLike, -- Coercion of an equivalence to its forward map.
   `ExistsAddOfLE.exists_add_of_le, -- Defining field giving the nonnegative gap for an ordered pair.
   `Filter.Eventually, -- Filter membership notation for predicates.
   `Filter.atTop, -- Filter defined using principal upper tails.
   `Filter.inter_mem, -- Closure under binary intersection from the filter fields.
   `Filter.le_principal_iff, -- Comparing to a principal filter tests membership of its generator.
   `Filter.map, -- Filter pushforward defined by inverse images.
   `Filter.mem_iInf_of_mem, -- Infimum projection for filter membership.
   `Filter.mem_map, -- Defining membership test for a pushed-forward filter.
   `Filter.mem_of_superset, -- Upward closure field of a filter.
   `Filter.univ_mem, -- Universal-set field of a filter.
   `Fin.sum_univ_eq_sum_range, -- Finite reindexing from bounded naturals to an initial segment.
   `Finset.coe_empty, -- Underlying set of the empty finset.
   `Finset.coe_insert, -- Underlying set of a finset with one element inserted.
   `Finset.mem_insert_of_mem, -- An old member remains after insertion.
   `Finset.mem_insert_self, -- The inserted element belongs to the new finset.
   `Finset.mem_range, -- Membership in an initial segment of the naturals.
   `Finset.mem_singleton_self, -- The singleton contains its specified element.
   `Finset.range, -- Finite initial segment of the naturals.
   `Finset.subset_union_left, -- The left finset is contained in its union.
   `Finset.subset_union_right, -- The right finset is contained in its union.
   `Finset.sum_congr, -- Pointwise equal finite summands have equal sums.
   `Finset.sum_empty, -- The empty sum is zero.
   `Finset.sum_insert, -- The finite sum after inserting a fresh index.
   `Finset.sum_le_sum, -- Finite sums preserve termwise inequalities.
   `Finset.sum_le_sum_of_subset, -- Adding finitely many nonnegative summands increases a sum weakly.
   `Finset.sum_range_succ, -- Adding the last term to an initial partial sum.
   `Finset.sum_range_zero, -- The zeroth partial sum is zero.
   `Finset.sum_subset, -- Appending finitely many zero terms leaves the sum unchanged.
   `Function.HasFiniteSupport, -- Predicate that the support in the finite-sum definition is finite.
   `Function.support, -- Set of nonzero entries.
   `HasSum, -- Sum defined as convergence of finite subsums.
   `IsOrderedAddMonoid.toAddLeftMono, -- Monotonicity field of ordered addition.
   `IsOrderedMonoid.toMulLeftMono, -- Monotonicity field of ordered multiplication.
   `LE.le.trans, -- Transitivity of weak inequalities or inclusion.
   `LinearOrder.toDecidableEq, -- Decidable equality inherited from a linear order.
   `LinearOrder.toPartialOrder, -- Partial order inherited from a linear order.
   `MeasurableSpace.GenerateMeasurable, -- Inductive definition of generated measurable sets.
   `MeasurableSpace.GenerateMeasurable.basic, -- Generator constructor for measurable sets.
   `MeasurableSpace.GenerateMeasurable.rec, -- Induction on generated measurable sets.
   `MeasurableSpace.MeasurableSet', -- Measurable-set field of a sigma-algebra.
   `MeasurableSpace.measurableSet_compl, -- Complement closure field of a sigma-algebra.
   `MeasurableSpace.measurableSet_empty, -- Empty-set field of a sigma-algebra.
   `MeasurableSpace.measurableSet_iUnion, -- Countable-union field of a sigma-algebra.
   `MeasurableSpace.mk, -- Constructor from the defining sigma-algebra fields.
   `MeasureTheory.Measure.m_iUnion, -- Countable additivity field on disjoint measurable sets.
   `MeasureTheory.Measure.toOuterMeasure, -- Underlying outer measure used to evaluate sets.
   `MeasureTheory.OuterMeasure.empty, -- Zero-at-empty defining field.
   `MulOne.toOne, -- One inherited from multiplication with one.
   `MulZeroOneClass.toMulOneClass, -- Multiplication with one inherited from multiplication with zero and one.
   `Nat.instLinearOrder, -- Natural number order and its decision procedures.
   `Nat.instPreorder, -- Natural number comparisons.
   `NonUnitalCommSemiring.toNonUnitalNonAssocCommSemiring, -- Underlying nonunital nonassociative commutative semiring.
   `NonUnitalCommSemiring.toNonUnitalSemiring, -- Underlying nonunital semiring.
   `NonUnitalNonAssocCommSemiring.toCommMagma, -- Commutative multiplication of the underlying semiring structure.
   `NonUnitalSemiring.toSemigroupWithZero, -- Multiplicative semigroup with zero of a nonunital semiring.
   `OrderIso, -- Type of order isomorphisms.
   `OrderIso.apply_symm_apply, -- Evaluation of the forward map on its inverse.
   `OrderIso.le_iff_le, -- The defining order comparison of an order isomorphism.
   `OrderIso.symm, -- The inverse map bundled as an order isomorphism.
   `OrderTop.toTop, -- Top element projection.
   `RelIso.mk, -- Constructor for an equivalence with a relation comparison field.
   `Semigroup.toMul, -- Multiplication inherited from a semigroup.
   `SemigroupWithZero.toSemigroup, -- Multiplicative semigroup inherited from a semigroup with zero.
   `SemilatticeInf.toPartialOrder, -- Partial order inherited from the binary infimum structure.
   `Set.Finite, -- Predicate of finiteness for a set.
   `Set.Finite.mem_toFinset, -- Enumerating a finite set preserves membership.
   `Set.Finite.toFinset, -- Enumeration of a finite set as a finset.
   `Set.Ici, -- Closed upper interval for filter tails.
   `Set.Iio, -- Open lower ray.
   `Set.Ioi, -- Open upper ray.
   `Set.biUnion_empty, -- A union over the empty set is empty.
   `Set.biUnion_insert, -- Inserting an index adds its set to the union.
   `Set.compl_union, -- De Morgan law for two sets.
   `Set.disjoint_left, -- Disjointness means no common member.
   `Set.disjoint_sdiff_right, -- A set is disjoint from any set with it removed.
   `Set.indicator, -- Restriction by zeroing values outside a set.
   `Set.indicator_univ, -- The universal set indicator leaves a function unchanged.
   `Set.instBooleanAlgebra, -- Boolean operations on sets.
   `Set.instBoundedOrder, -- Inclusion with the empty and universal sets as bounds.
   `Set.instDistribLattice, -- Inclusion with union and intersection.
   `Set.instInsert, -- Set insertion instance.
   `Set.inter_univ, -- Intersection with the universal set leaves a set unchanged.
   `Set.preimage_iUnion, -- Inverse image commutes with union by membership.
   `Set.sdiff_eq, -- Difference is intersection with the complement.
   `Set.union_sdiff_cancel, -- For nested sets, the smaller and the difference recover the larger.
   `Set.union_sdiff_self, -- Removing the overlap from the second set leaves the union unchanged.
   `SetLike.coe, -- Coercion to the underlying set.
   `Summable, -- Existence of a sum in the topology.
   `SummationFilter.HasSupport, -- Representation predicate used by the definition of tsum.
   `SummationFilter.support, -- Indices eventually present in a summation filter.
   `TopologicalSpace.GenerateOpen, -- Inductive definition of generated open sets.
   `TopologicalSpace.GenerateOpen.basic, -- Generator constructor for open sets.
   `TopologicalSpace.GenerateOpen.rec, -- Induction on generated open sets.
   `add_le_add_right, -- Monotonicity of adding a fixed term on the left.
   `compl_compl, -- Double complement.
   `finsum, -- Finite-support sum used in the definition of tsum.
   `finsum_def, -- Computes a finite-support sum on its actual support, by definition.
   `iInf_le_of_le, -- An indexed infimum is below an upper bound of one entry.
   `iSup_le, -- Least upper bound rule.
   `instFunLikeOrderIso, -- Coercion of an order isomorphism to its forward map.
   `instMulZeroOneClassOfSemiring, -- Multiplication, zero and one supplied by a semiring.
   `le_iSup, -- An indexed supremum is an upper bound.
   `le_max_left, -- The left entry is at most the maximum.
   `le_max_right, -- The right entry is at most the maximum.
   `le_of_eq, -- Equality implies weak inequality.
   `le_of_not_gt, -- Excluding a strict inequality gives the reverse weak inequality.
   `le_self_add, -- A nonnegative addend cannot decrease a sum.
   `le_top, -- Every value is at most the top element.
   `lt_of_le_of_lt, -- A weak inequality followed by a strict one yields a strict inequality.
   `lt_of_lt_of_le, -- A strict inequality followed by a weak one yields a strict inequality.
   `mul_assoc, -- Associativity of multiplication.
   `mul_comm, -- Commutativity of multiplication.
   `mul_le_mul_right, -- Monotonicity of left multiplication in the ordered monoid.
   `ne_of_gt, -- Strict inequality excludes equality.
   `not_lt_of_ge, -- A reverse weak inequality excludes a strict inequality.
   `one_mul, -- Multiplicative identity.
   `tsum_def, -- Defining cases for the value assigned to a sum.
   `zero_add, -- Additive identity.
   -- Layer 3
   `AddCommMagma.toAdd, -- Projects the addition operation from a commutative additive magma.
   `AddCommMonoid.toAddCommSemigroup, -- Projects the additive semigroup structure from a commutative additive monoid.
   `AddCommSemigroup.toAddCommMagma, -- Projects commutative addition from the additive semigroup.
   `AddMonoid.toAddSemigroup, -- Projects the additive semigroup for associativity.
   `AddSemigroup.toAdd, -- Projects the addition operation from a semigroup.
   `IsOrderedAddMonoid.toAddRightMono, -- Projects monotonicity under addition on the right.
   `MeasureTheory.OuterMeasure.iUnion_nat, -- Defining field for subadditivity on disjoint sequences.
   `MeasureTheory.OuterMeasure.measureOf, -- Defining field for evaluation on sets.
   `MeasureTheory.OuterMeasure.mono, -- Defining field for monotonicity under inclusion.
   `Nat.find, -- Selects the least natural satisfying a predicate.
   `Nat.find_min, -- No index below the least witness satisfies the predicate.
   `Nat.find_spec, -- The least witness satisfies the predicate.
   `Nat.instPartialOrder, -- Provides the partial order on natural indices.
   `Set.inter_assoc, -- Associativity of set intersection.
   `Set.inter_empty, -- Intersection with the empty set is empty.
   `Set.inter_iUnion, -- Intersection distributes over a union by membership.
   `Set.inter_self, -- A set intersected with itself is unchanged.
   `Set.inter_union_sdiff, -- The intersection and difference of a cut cover the original set.
   `Set.mem_sdiff, -- Membership in a difference is membership and exclusion.
   `Set.sdiff_compl, -- Subtracting a complement is intersection.
   `Set.sdiff_empty, -- Subtracting the empty set leaves the original set.
   `SummationFilter, -- Vocabulary for the filter parameter of an infinite sum.
   `add_assoc, -- Associativity of addition.
   `add_comm, -- Commutativity of addition.
   `add_le_add_left, -- Adding the same term on the right preserves a weak inequality.
   `add_zero, -- Adding zero on the right leaves the value unchanged.
   `instTransLE, -- Provides transitivity for chaining weak inequalities.
   `LE.le.trans_eq, -- Substitute an equality at the upper end of an inequality.
   `lt_or_eq_of_le, -- A weak inequality in a partial order is strict or an equality.
   `lt_or_gt_of_ne, -- Distinct terms in a linear order are strictly ordered.
   -- Layer 4
   `AddCommGroup.toAddGroup, -- Projection to the underlying additive group.
   `AddGroup.addLeftReflectLE_of_addLeftMono, -- Additive cancellation for a weak inequality.
   `AddGroup.toSubNegMonoid, -- Projection to the subtraction structure of an additive group.
   `BddAbove, -- Predicate for the existence of an upper bound.
   `ConditionallyCompleteLattice.toSupSet, -- Projection to the supremum operation.
   `IsChain, -- Predicate expressing pairwise comparability of distinct members.
   `IsLeftCancelAdd.addLeftStrictMono_of_addLeftMono, -- Strict inequality is preserved by adding a fixed term on the left.
   `Maximal, -- Predicate for membership and maximality under the order.
   `Real.instAdd, -- Real addition.
   `Real.instAddCommGroup, -- Real commutative additive group laws.
   `Real.instAddCommMonoid, -- Real commutative additive monoid laws.
   `Real.instAddMonoid, -- Real additive monoid laws.
   `Real.instConditionallyCompleteLinearOrder, -- Real order and least-upper-bound structure from layer 0.
   `Real.instIsOrderedAddMonoid, -- Monotonicity of real addition.
   `Real.instLE, -- Real weak order relation.
   `Real.instSupSet, -- Real supremum operation.
   `Real.linearOrder, -- Real linear order laws.
   `Real.partialOrder, -- Real partial order laws.
   `Set.decidableEq, -- Classical decidable equality on sets for finite-set operations.
   `Set.mem_insert_iff, -- Membership equation for set insertion.
   `SubNegMonoid.toAddMonoid, -- Projection to the additive monoid.
   `SubNegMonoid.toSub, -- Projection to subtraction.
   `SupSet.sSup, -- Supremum operation.
   `abs_sub_lt_iff, -- An absolute difference bound is two strict difference bounds.
   `csSup_le, -- The real supremum of a nonempty set lies below every upper bound.
   `instDistribLatticeOfLinearOrder, -- Minimum and maximum give the lattice operations of a linear order.
   `instIsLeftCancelAddOfAddLeftReflectLE, -- Additive cancellation from reflection of weak inequalities.
   `le_csSup, -- Each member of a bounded-above real set lies below its supremum.
   `lt_add_of_pos_right, -- Adding a positive quantity strictly increases a real number.
   `lt_csSup_iff, -- Strictly below a real supremum, some member of the set is larger.
   `lt_of_not_ge, -- Negating the reverse weak inequality gives strict inequality.
   `sub_lt_comm, -- The elementary equivalence a - b < c ↔ a - c < b.
   `sub_lt_iff_lt_add', -- Moves a subtracted term across a strict inequality.
   `sub_lt_self, -- Subtracting a positive quantity strictly decreases a real number.
   `upperBounds, -- Set of upper bounds of a set.
   -- Layer 5
   `Homeomorph, -- Bundled equivalence with a continuity field in each direction.
   `Homeomorph.mk, -- Packs the locally specified inverse maps and their continuity.
   `inv_mul_cancel_left, -- An inverse group element cancels the forward left multiplication.
   `mul_inv_cancel_left, -- Forward left multiplication cancels its inverse.
   `Continuous.mk, -- Constructs continuity from openness of preimages.
   `ContinuousInv.continuous_inv, -- Defining continuity field for inversion.
   `ContinuousMul.continuous_mul, -- Defining continuity field for multiplication.
   `DivInvMonoid.toInv, -- Projects the inversion operation.
   `DivisionMonoid.toInvolutiveInv, -- Projects the involutive inversion structure.
   `Equiv.symm, -- Exchanges the forward and inverse maps.
   `Equiv.symm_apply_apply, -- The inverse map cancels the forward map.
   `Finset.Subtype.fintype, -- Represents the members of a finite set as a finite type.
   `Fintype.card, -- Cardinality of a finite type.
   `Fintype.equivFin, -- Elementary enumeration of a finite type by a finite initial segment.
   `Homeomorph.continuous_toFun, -- Defining continuity field of the forward map.
   `InvolutiveInv.toInv, -- Projects the operation from the involutive inversion structure.
   `IsTopologicalGroup.toContinuousInv, -- Projects the continuity structure for inversion.
   `IsTopologicalGroup.toContinuousMul, -- Projects the continuity structure for multiplication.
   `Monoid.toSemigroup, -- Projects multiplication with its associativity law.
   `inv_inv, -- Inversion applied twice gives the original element.
   `inv_mul_cancel_right, -- Associativity and inverse cancellation give (x * v⁻¹) * v = x.
   `inv_one, -- The identity is its own inverse.
   `mul_one, -- Right identity law.
   -- Layer 6
   `MeasureTheory.OuterMeasure.mk, -- Packs the locally stated outer-measure laws.
   `AddMonoidWithOne.toNatCast, -- Supplies natural numerals from the additive monoid with one.
   `CompleteSemilatticeInf.toInfSet, -- Projects the infimum operation.
   `CompleteSemilatticeSup.toPartialOrder, -- Projects the underlying partial order.
   `ENNReal.add_halves, -- Adding two halves gives the original extended value.
   `ENNReal.add_lt_add_iff_left, -- Strict comparison cancels a common finite addend.
   `ENNReal.coe_add, -- The finite-value embedding preserves addition.
   `ENNReal.coe_le_coe, -- The finite-value embedding represents the same comparison.
   `ENNReal.coe_lt_top, -- Every embedded finite value lies strictly below infinity.
   `ENNReal.half_pos, -- Halving a nonzero extended nonnegative value gives a positive value.
   `ENNReal.instDenselyOrdered, -- Extends real order density to the interval with infinity adjoined.
   `ENNReal.instDivInvMonoid, -- Extended division operation and its algebraic structure.
   `ENNReal.instOrderBot, -- Zero is the bottom element of the extended interval.
   `Finset.decidableMem, -- Decidable membership for a finite collection.
   `Finset.sum_add_distrib, -- A finite sum of pairwise additions is the sum of the two finite sums.
   `Finset.sum_singleton, -- A one-term finite sum evaluates to its sole summand.
   `Nat.AtLeastTwo, -- Class used to represent numerals of at least two.
   `Nat.instAtLeastTwoHAddOfNat, -- Supplies the numeral class for two.
   `OrderBot.toBot, -- Projects the bottom element from the order structure.
   `add_le_add, -- Addition preserves a pair of weak inequalities.
   `bot_le, -- The bottom element lies below every value.
   `exists_between, -- Elementary density rule, giving an intermediate value in a strict interval.
   `instOfNatAtLeastTwo, -- Interprets a numeral of at least two using the natural cast.
   `instTransLELT, -- Chains a weak inequality with a strict one.
   `le_iSup_of_le, -- A lower bound of one entry is below the indexed supremum.
   `le_of_lt, -- Strict comparison implies weak comparison.
   `le_refl, -- Reflexivity of weak comparison.
   `lt_of_le_of_ne, -- Weak comparison of distinct values is strict.
   `ne_of_lt, -- Strict comparison implies distinctness.
   -- Layer 7
   `Finset.card, -- Cardinality of a finite set of centers.
   `InfSet.sInf, -- Infimum operation for taking the least attainable cardinality.
   `Nat.instInfSet, -- Natural-number infimum defined by the least witness when one exists.
   `DivInvMonoid.toDiv, -- Projection to division for real covering ratios.
   `Real.instDivInvMonoid, -- Real division with the usual field operations.
   `Real.instNatCast, -- Casts natural covering counts into the reals.
   `Real.instOne, -- Real multiplicative identity for reference normalization.
   `NNReal.toReal, -- Reads the real coordinate stored in a finite nonnegative number.
   `AddCommGroup.toDivisionAddCommMonoid, -- Additive division structure inherited from a commutative additive group.
   `AddGroup.toSubtractionMonoid, -- Subtraction and its laws inherited from an additive group.
   `AddGroupWithOne.toAddMonoidWithOne, -- Addition and one inherited from an additive group with one.
   `AddLeftCancelSemigroup.toIsLeftCancelAdd, -- Left cancellation supplied by the additive semigroup.
   `DivisionSemiring.toGroupWithZero, -- Multiplicative group with zero inherited from a division semiring.
   `DivisionSemiring.toSemiring, -- Semiring structure inherited from a division semiring.
   `Eq.le, -- Equality implies a weak inequality.
   `Field.toSemifield, -- Semifield structure inherited from the real field.
   `Finset.card_eq_zero, -- A finite set has zero cardinality exactly when it is empty.
   `Finset.card_image_le, -- A finite image has at most as many elements as its domain.
   `Finset.card_le_card, -- An included finite set has at most as many elements.
   `Finset.card_product, -- The number of ordered pairs is the product of the two finite cardinalities.
   `Finset.card_union_le, -- The union of two finite sets has at most the sum of their cardinalities.
   `Finset.card_union_of_disjoint, -- Disjoint finite sets have additive cardinalities.
   `Finset.disjoint_left, -- Finite-set disjointness excludes a common member.
   `Finset.instOrderBot, -- The empty finite set is least by inclusion.
   `Finset.instSProd, -- Cartesian product of finite sets.
   `Finset.mem_product, -- Membership in a finite Cartesian product tests both entries.
   `GroupWithZero.toDivInvMonoid, -- Division structure inherited from a group with zero.
   `GroupWithZero.toMonoidWithZero, -- Multiplication and zero structure inherited from a group with zero.
   `IsLeftCancelAdd.addLeftReflectLE_of_addLeftReflectLT, -- Strict additive order cancellation yields weak cancellation in a linear order.
   `IsRightCancelAdd.addRightStrictMono_of_addRightMono, -- Right addition preserves strict order by cancellation and weak monotonicity.
   `IsStrictOrderedRing.toMulPosStrictMono, -- Right multiplication by a positive factor preserves strict order.
   `IsStrictOrderedRing.toPosMulStrictMono, -- Left multiplication by a positive factor preserves strict order.
   `LT.lt.le, -- A strict inequality implies a weak inequality.
   `LT.lt.ne', -- A strict inequality gives disequality in reverse order.
   `MonoidWithZero.toMulZeroOneClass, -- Multiplication with zero and one inherited from a monoid with zero.
   `MulPosReflectLE.toMulPosReflectLT, -- Weak order reflection by a positive right factor gives strict reflection.
   `MulPosStrictMono.toMulPosReflectLE, -- Strict monotonicity of right multiplication by a positive factor reflects weak order.
   `MulZeroClass.toMul, -- Multiplication inherited from its structure with zero.
   `MulZeroClass.toZero, -- Zero inherited from its structure with multiplication.
   `MulZeroOneClass.toMulZeroClass, -- Multiplication and zero inherited from the structure also carrying one.
   `Nat.cast_add, -- The natural-number embedding preserves addition.
   `Nat.cast_mul, -- The natural-number embedding preserves multiplication.
   `Nat.cast_nonneg, -- The real embedding of a natural number is nonnegative.
   `Nat.cast_pos, -- The real embedding of a positive natural number is positive and conversely.
   `Nat.cast_zero, -- The natural-number embedding preserves zero.
   `Nat.find_min', -- The least natural-number witness lies below any given witness.
   `Nat.mono_cast, -- The natural-number embedding into the reals preserves weak order.
   `Nat.sInf_def, -- A nonempty set of naturals has its least witness as the defining infimum.
   `NegZeroClass.toZero, -- Zero inherited from its structure with negation.
   `NonAssocSemiring.toAddCommMonoidWithOne, -- Commutative addition and one inherited from a semiring.
   `NonAssocSemiring.toNonUnitalNonAssocSemiring, -- Projects the operations independent of the unit and associativity laws.
   `NonUnitalNonAssocSemiring.toDistrib, -- Distributivity inherited from the semiring structure.
   `PosMulReflectLE.toPosMulReflectLT, -- Weak order reflection by a positive left factor gives strict reflection.
   `PosMulStrictMono.toPosMulReflectLE, -- Strict monotonicity of left multiplication by a positive factor reflects weak order.
   `Real.decidableLE, -- Decidable real weak order.
   `Real.instAddCommSemigroup, -- Associative and commutative real addition.
   `Real.instAddLeftCancelSemigroup, -- Left cancellation for real addition.
   `Real.instAddSemigroup, -- Associative real addition.
   `Real.instField, -- Real field operations and laws.
   `Real.instIsOrderedRing, -- Compatibility of real arithmetic with its order.
   `Real.instIsStrictOrderedRing, -- Compatibility of real multiplication with strict order.
   `Real.instNontrivial, -- The reals have distinct elements.
   `Real.instRing, -- Real ring operations and laws.
   `Real.instZeroLEOneClass, -- Zero is at most one in the real order.
   `Real.semiring, -- Real semiring operations and laws.
   `Ring.toAddGroupWithOne, -- Addition, subtraction and one inherited from a ring.
   `Semifield.toCommSemiring, -- Commutative semiring structure inherited from a semifield.
   `Semifield.toDivisionSemiring, -- Division semiring structure inherited from a semifield.
   `Semiring.toNonAssocSemiring, -- Semiring operations projected without multiplicative associativity.
   `Set.decidableOfPred, -- Decidable membership from a decidable defining predicate.
   `Set.notMem_empty, -- The empty set has no elements.
   `SubNegZeroMonoid.toNegZeroClass, -- Negation and zero inherited from the subtraction structure.
   `SubtractionCommMonoid.toSubtractionMonoid, -- Subtraction structure inherited from a commutative one.
   `SubtractionMonoid.toSubNegMonoid, -- Subtraction and negation inherited from the subtraction monoid.
   `SubtractionMonoid.toSubNegZeroMonoid, -- Subtraction, negation and zero inherited from the subtraction monoid.
   `abs_add_le, -- The real absolute value satisfies the triangle inequality.
   `abs_zero, -- The absolute value of zero is zero.
   `addRightReflectLE_of_addLeftReflectLE, -- Commutativity gives right additive order cancellation from left cancellation.
   `add_div, -- Dividing a sum distributes over addition.
   `add_halves, -- Two equal halves sum to the original real number.
   `add_lt_add, -- Strict inequalities add termwise.
   `add_lt_add_left, -- Adding the same term on the right preserves strict order.
   `add_sub_add_comm, -- The difference of two sums is the sum of the corresponding differences.
   `contravariant_lt_of_covariant_le, -- In a linear order, weak monotonicity gives strict reflection.
   `div_le_div_of_nonneg_right, -- Division by a common nonnegative real preserves weak order.
   `div_le_iff₀, -- An inequality with a positive denominator can be multiplied by that denominator.
   `div_nonneg, -- A quotient of nonnegative reals is nonnegative.
   `div_self, -- A nonzero real divided by itself is one.
   `half_lt_self, -- Halving a positive real strictly decreases it.
   `half_pos, -- The half of a positive real is positive.
   `instIsRightCancelAddOfAddRightReflectLE, -- Right additive order reflection supplies right additive cancellation.
   `instMulZeroClassOfSemiring, -- Multiplication with zero supplied by a semiring.
   `instTransLT, -- Composition of two strict inequalities.
   `instTransLTLE, -- Composition of a strict and a weak inequality.
   `lt_irrefl, -- No element is strictly below itself.
   `lt_trans, -- Transitivity of strict inequality.
   `sub_add_cancel, -- Adding back a subtracted term restores the original value.
   `sub_pos, -- A real difference is positive exactly when its minuend is larger.
   `sub_self, -- A real number minus itself is zero.
   `zero_div, -- Zero divided by a real is zero.
   -- Layer 8
   `CommSemigroup.toCommMagma, -- Projection to commutative multiplication.
   `DivisionMonoid.toDivInvMonoid, -- Projects the underlying multiplication and inversion structure.
   `ENNReal.coe_toNNReal, -- A finite extended value equals the embedding of its finite component.
   `ENNReal.mul_ne_top, -- The product of two finite extended values is finite.
   `ENNReal.mul_pos, -- Two nonzero extended nonnegative factors have positive product.
   `ENNReal.toNNReal, -- Reads the finite component of an extended nonnegative real.
   `ENNReal.toNNReal_pos, -- The finite component of a positive finite value is positive.
   `Equiv.apply_symm_apply, -- The forward map undoes the inverse of an equivalence.
   `Equiv.injective, -- An equivalence is injective by its inverse law.
   `Fin.instLinearOrder, -- Orders finite indices by their natural values.
   `Fin.instPartialOrder, -- The partial order underlying the order on finite indices.
   `Finset.Nonempty, -- A finite set with a member.
   `Finset.ext, -- Membership determines a finite set.
   `Finset.fintype, -- The powerset of the finite universe enumerates all its finite subsets.
   `Finset.mem_univ, -- Every finite index belongs to the finite universe.
   `Finset.min', -- Least member of a nonempty finite set in a linear order.
   `Finset.min'_le, -- The least member is below every member.
   `Finset.min'_mem, -- The least member belongs to the finite set.
   `Finset.mul_sum, -- Left distributivity over an elementary finite sum.
   `Finset.sum_comm, -- Interchange of two elementary finite sums.
   `Finset.sum_const_zero, -- A finite sum of zeros is zero.
   `Finset.sum_mul, -- Right distributivity over an elementary finite sum.
   `Fintype, -- Representation of a type by a finite enumeration.
   `IsOrderedMonoid.toMulRightMono, -- Projects right multiplication monotonicity.
   `LinearOrder.toDecidableLT, -- A linear order provides decidable strict comparison.
   `MulZeroClass.mul_zero, -- Right absorption by zero.
   `MulZeroClass.zero_mul, -- Left absorption by zero.
   `NonUnitalCommSemiring.toCommSemigroup, -- Projects commutative associative multiplication.
   `NonUnitalNonAssocSemiring.toAddCommMonoid, -- Projects the commutative addition used in finite sums.
   `Set.mem_compl_iff, -- Membership in a complement means nonmembership in the set.
   `Set.mem_univ, -- Every element belongs to the whole set.
   `mul_inv_rev, -- The inverse of a product reverses the order of the inverse factors.
   `mul_le_mul', -- Multiplication preserves two weak factor inequalities in an ordered monoid.
   `mul_le_mul_left, -- Right multiplication preserves a weak order inequality.
   `mul_mul_mul_comm, -- The middle factors can be exchanged in an associative commutative product.
   `not_le_of_gt, -- A strict comparison rules out the reverse weak comparison.
   -- Layer 9
   `ENNReal.coe_mul, -- The finite-value embedding preserves multiplication.
   `ENNReal.coe_one, -- The finite-value embedding preserves one.
   `ENNReal.instCharZero, -- Natural numbers embed faithfully in the extended nonnegative reals.
   `ENNReal.instIsOrderedRing, -- Extended nonnegative arithmetic order structure.
   `IsOrderedRing.toZeroLEOneClass, -- The defining order comparison between zero and one.
   `LinearOrderedCommGroupWithZero.toLinearOrderedCommMonoidWithZero, -- Inherited ordered multiplication with zero.
   `LinearOrderedCommMonoidWithZero.toPosMulStrictMono, -- Strict monotonicity field for positive multiplication.
   `NNReal.instDiv, -- Division of finite nonnegative reals.
   `NNReal.instLinearOrder, -- Order of finite nonnegative reals.
   `NNReal.instLinearOrderedCommGroupWithZero, -- Ordered multiplication and positive division of finite nonnegative reals.
   `NNReal.instSemifield, -- Arithmetic of finite nonnegative reals.
   `NeZero.charZero_one, -- One is nonzero in characteristic zero.
   `div_mul_cancel₀, -- Multiplying by a nonzero denominator cancels finite real division.
   `div_pos, -- A quotient of positive finite reals is positive.
   `iInf_congr, -- Pointwise equal families have equal infima.
   `iSup_congr, -- Pointwise equal families have equal suprema.
   `zero_lt_one, -- Zero is strictly less than one.
  ].foldl
    (fun names name => names.insert name) {}

/-- Classical maximality and measure representation have exact, file-scoped allowances. -/
private meta def scopedReferences : List (Name × Name) :=
  [(`zorn_subset_nonempty, `Haar.Topology.Pointwise),
   (`MeasureTheory.Measure.ofMeasurable, `Haar.Measure.Basic),
   (`MeasureTheory.Measure.ofMeasurable_apply, `Haar.Measure.Basic),
   (`MeasureTheory.Measure.ext, `Haar.Measure.Basic)]

/-- The production proof is complete, so no declaration may use a placeholder. -/
private meta def placeholders : NameSet := {}

private meta def declarationModule (env : Environment) (decl : Name) : Option Name := do
  let index ← env.getModuleIdxFor? decl
  env.header.moduleNames[index.toNat]?

private meta def referenceAllowed (env : Environment) (owner decl ref : Name) : Bool :=
  if ref == `sorryAx then
    placeholders.contains decl
  else if let some (_, scope) := scopedReferences.find? (fun entry => entry.1 == ref) then
    owner == scope
  else
    (declarationModule env ref).any (fun origin =>
      (`Haar).isPrefixOf origin || (`Init).isPrefixOf origin) ||
      allowedReferences.contains ref

run_cmd do
  let env ← liftIO <| importModules #[{ module := `Haar }] {} (level := .private)
  for (ref, scope) in scopedReferences do
    unless (env.find? ref).isSome do
      throwError "Scoped reference is missing: {ref}"
    unless referenceAllowed env scope `Haar.policyTest ref &&
        !referenceAllowed env `Haar.Basic `Haar.policyTest ref do
      throwError "Incorrect file scope for {ref}"
  for (ref, owner) in [(`isOpen_univ, `Haar.Topology.Compact),
      (`Finset.exists_nat_subset_range, `Haar.Measure.Basic),
      (`finsum_eq_sum_of_support_subset, `Haar.Measure.Basic)] do
    unless (env.find? ref).isSome &&
        !referenceAllowed env owner `Haar.policyTest ref do
      throwError "Expected the policy to reject {ref}"
  let mut audited : Nat := 0
  let mut pending : NameSet := {}
  let mut violations : Array MessageData := #[]
  for (decl, info) in env.constants.map₁ do
    let some owner := declarationModule env decl | continue
    unless (`Haar).isPrefixOf owner do
      continue
    audited := audited + 1
    if let .axiomInfo _ := info then
      violations := violations.push m!"{decl}: local axiom"
    let mut refs : NameSet := {}
    for ref in info.type.getUsedConstants do
      refs := refs.insert ref
    if let some body := info.value? (allowOpaque := true) then
      for ref in body.getUsedConstants do
        refs := refs.insert ref
    else if info matches .thmInfo _ | .defnInfo _ | .opaqueInfo _ then
      violations := violations.push m!"{decl}: no body available to audit"
    if refs.contains `sorryAx then
      pending := pending.insert decl
    for ref in refs do
      unless referenceAllowed env owner decl ref do
        violations := violations.push m!"{decl}: unapproved reference {ref}"
  if audited == 0 then
    throwError "No production declarations were audited"
  for decl in placeholders do
    unless pending.contains decl do
      violations := violations.push m!"{decl}: placeholder entry has no visible sorry"
  for violation in violations do
    logError violation
  logInfo m!"Audited {audited} production declarations with {pending.toList.length} staged proofs"
