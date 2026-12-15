# Layer 1 report

All six staged theorems in `Haar/Topology/Compact.lean` are proved with their original statements. The file also implements every supporting declaration named in the layer 1 table. The three planned numbered results follow the same proof order as the table. [Lean source](Haar/Topology/Compact.lean)

## Declarations in file order

| Plan ID | Declaration in `Haar` | Statement |
| --- | --- | --- |
| 1.1 | `mem_nhds_iff_open_subset` | A set belongs to the neighborhood filter of a point exactly when it contains an open set containing the point. |
| | `filter_empty_mem_iff_bot` (private) | A filter containing the empty set is the bottom filter, and conversely. |
| 1.1a | `filterOfFip` | The supersets of finite intersections of a family, intersected throughout with a fixed set, form a filter. |
| 1.1a | `filterOfFip_neBot` (private) | This filter is proper if every finite intersection with the fixed set has a point. |
| | `clusterPt_iff_open_inter` (private) | A point clusters along a filter exactly when each open neighborhood meets every filter member. |
| 1.2 | `compact_subcover_of_filter` (private) | Filter compactness gives a finite open subcover for any index type. |
| 1.2 | `compact_iff_openCover` | Filter compactness is equivalent to the finite-open-subcover property for covers indexed in the universe of the space. |
| 1.3 | `compact_subcover` | An indexed open cover of a compact set has a finite subcover, with independent universes for the index type and space. |
| 1.4 | `compact_empty` | The empty set is compact. |
| 1.5 | `compact_union` | The union of two compact sets is compact. |
| 1.5 | `compact_finset_union` | The union of finitely many compact sets is compact. |
| 1.6 | `compact_inter_closed` | The intersection of a compact set with a closed set is compact. |
| 1.6 | `compact_closedSubset` | A closed subset of a compact set is compact. |
| 1.7 | `compact_image` | A continuous image of a compact set is compact. |
| | `isOpen_of_open_subsets` (private) | A set is open if each point lies in an open subset of the set. |
| | `open_finset_inter` | A finite intersection of open sets is open. |
| 1.8 | `compact_isClosed` | A compact set in a Hausdorff space is closed. |
| 1.9 | `CompactSet` | Bundles a set with a proof of compactness. |
| | `isOpen_interior` | The interior of any set is open. |
| | `interior_subset` | The interior is contained in the original set. |
| 1.10 | `compact_nhds_inside_open` | A point in an open set in a locally compact space belongs to the interior of a compact subset of that open set. |
| 1.11 | `compact_inside_open` | A compact subset of an open set lies in the interior of some compact subset of the open set. |
| 1.12 | `finite_compact_cover` | An indexed open cover of a compact set has finitely many compact pieces contained in the compact set and their respective cover members, one piece per selected original index, whose union is the compact set. |
| 1.13 | `compact_singleton` | A singleton is compact. |
| 1.14 | `open_prod_basis` | A set in the product is open exactly when each point lies in an open rectangle in the set. |

## Dependence

Layer 1 closes independently. There are no lower-layer repository declarations to name, since layer 0 is starting background. The sole direct import is `Mathlib.Topology.Separation.Hausdorff`. An isolated private-visibility import of `Haar.Topology.Compact` found it to be the only `Haar` module in its transitive imports. The same check inspected the axioms of all 37 declarations originating in the file, including private and generated declarations. Their axioms were limited to `propext`, `Classical.choice`, and `Quot.sound`.

Rule 3 produced no deferred declarations, corrections to lower-layer interfaces, or dependencies on later-layer results. The neighborhood-filter and compactness bridges use elementary order properties and the topology and filter fields. The rectangle proof uses the product definition and the greatest-lower-bound property of two topologies, with the topology axioms for the rectangle condition proved locally.

## Measurement

```sh
awk 'NF {n++} END {print n}' Haar/Topology/Compact.lean
```

The result is **380 nonblank lines**, 40 above the upper end of the **200–340** estimate in `DECOMPOSITION.md`. The measurement includes source comments and excludes the policy check. The estimate of 5–8 Japanese pages remains a manuscript estimate.

| Part | Nonblank lines |
| --- | ---: |
| Module and section setup | 10 |
| Neighborhood and filter bridges through `compact_subcover` | 129 |
| Empty set, unions, closed intersections and subsets, and continuous images | 82 |
| Local test for openness, finite open intersections, and Hausdorff closedness | 47 |
| Bundled compact sets, interiors, and compact neighborhoods and shrinking | 65 |
| Singleton compactness | 6 |
| Product rectangles and namespace close | 41 |

The filter bridge is the largest block. It constructs both filters from their fields and handles properness, cluster points, and the two directions of the equivalence explicitly. Finite sets contribute bookkeeping for the empty and insert cases, deleting the extra cover member in the closed-intersection argument, and grouping several chosen neighborhoods under one original index. The product argument also budgets the topology axioms and both comparisons with the induced topologies.

## Allowlist additions

Each row below is an exact name added under `-- layer 1`. The topology-specific projections are defining fields. The filter-infimum membership equation and the neighborhood-filter equation read their representations. The remaining proof-valued rules express elementary order or set reasoning. I found no uncertain allowance. [Policy check](checks/CheckPolicy.lean)

| Name | Reason |
| --- | --- |
| `Bot.bot` | Bottom element projection. |
| `ClusterPt` | Filter cluster point vocabulary. |
| `Compl.compl` | Complement operation projection. |
| `ConditionallyCompleteLattice.toLattice` | Inherited lattice structure. |
| `Continuous.isOpen_preimage` | Defining field of continuity. |
| `Disjoint.le_bot` | The common lower bound lies below bottom by disjointness. |
| `Filter` | Filter vocabulary. |
| `Filter.NeBot` | Proper filter vocabulary. |
| `Filter.NeBot.mk` | Constructor from inequality with bottom. |
| `Filter.NeBot.ne'` | Defining inequality of a proper filter. |
| `Filter.instBot` | The improper filter as bottom. |
| `Filter.instCompleteLatticeFilter` | Filter order and lattice operations. |
| `Filter.instInf` | Binary filter infimum by pairwise intersections. |
| `Filter.instInfSet` | Infimum operation on families of filters. |
| `Filter.instMembership` | Set membership in a filter. |
| `Filter.instPartialOrder` | Filters ordered by reverse inclusion. |
| `Filter.inter_sets` | Filter intersection field. |
| `Filter.mem_inf_iff` | Definitional membership equation for binary filter infimum. |
| `Filter.mk` | Filter constructor. |
| `Filter.principal` | Filter of supersets of a given set. |
| `Filter.sets_of_superset` | Filter upward closure field. |
| `Filter.univ_sets` | Filter whole-space membership field. |
| `Finset.eraseNone` | Finite set of the values in the some entries. |
| `Finset.filter` | Finite set restricted by a predicate. |
| `Finset.image` | Image of a finite set. |
| `Finset.induction_on` | Finite set induction. |
| `Finset.instEmptyCollection` | Empty finite set notation. |
| `Finset.instInsert` | Finite set insertion notation. |
| `Finset.instMax` | Finite set union notation. |
| `Finset.instPartialOrder` | Finite sets ordered by inclusion. |
| `Finset.instSingleton` | Singleton finite set notation. |
| `Finset.mem_eraseNone` | Membership means the corresponding some entry was present. |
| `Finset.mem_filter` | Membership in a finite set restricted by a predicate. |
| `Finset.mem_image` | Membership in a finite image. |
| `Finset.mem_insert` | Membership after finite set insertion. |
| `Finset.mem_singleton` | Membership in a singleton finite set. |
| `Finset.mem_union` | Membership in a finite set union. |
| `Finset.notMem_empty` | The empty finite set has no elements. |
| `IsClosed.isOpen_compl` | Defining field of closedness. |
| `IsClosed.mk` | Closedness constructor from openness of the complement. |
| `Lattice.toSemilatticeInf` | Inherited meet structure. |
| `LocallyCompactSpace.local_compact_nhds` | Defining compact neighborhood field. |
| `OrderHom` | Order-preserving map vocabulary in finite index bookkeeping. |
| `OrderHom.instFunLike` | Evaluation of order-preserving maps. |
| `SProd.sprod` | Set product operation projection. |
| `SemilatticeInf.toMin` | Inherited binary infimum operation. |
| `Set.Elem` | Subtype of elements of a set. |
| `Set.ext` | Set extensionality by membership. |
| `Set.iInter` | Indexed intersection. |
| `Set.iInter_congr_Prop` | Bounded intersection respects equivalent index predicates. |
| `Set.iUnion_congr_Prop` | Bounded union respects equivalent index predicates. |
| `Set.instCompl` | Set complement notation. |
| `Set.instSProd` | Cartesian product of sets notation. |
| `Set.instSingletonSet` | Singleton set notation. |
| `Set.inter_eq_right` | A set intersected with a superset is unchanged. |
| `Set.mem_iInter₂` | Membership in a doubly indexed intersection. |
| `Set.mem_iUnion` | Membership in an indexed union. |
| `Set.mem_iUnion₂` | Membership in a doubly indexed union. |
| `Set.mem_inter_iff` | Membership in a binary intersection. |
| `Set.mem_sUnion` | Membership in a union of a set of sets. |
| `Set.mem_union` | Membership in a binary union. |
| `Set.sUnion` | Union of a set of sets. |
| `Set.univ` | Whole set. |
| `T2Space.t2` | Defining Hausdorff separation field. |
| `TopologicalSpace.induced` | Topology defined by open preimages. |
| `TopologicalSpace.instCompleteLattice` | Lattice of topologies used to define the product. |
| `TopologicalSpace.instPartialOrder` | Topologies ordered by reverse inclusion of opens. |
| `TopologicalSpace.isOpen_inter` | Topology intersection axiom. |
| `TopologicalSpace.isOpen_sUnion` | Topology arbitrary union axiom. |
| `TopologicalSpace.isOpen_univ` | Topology whole-space axiom. |
| `TopologicalSpace.mk` | Topology constructor. |
| `iInf_le` | Indexed infimum is a lower bound. |
| `inf_le_left` | Binary infimum is below the left factor. |
| `inf_le_right` | Binary infimum is below the right factor. |
| `instTopologicalSpaceProd` | Product topology defined as an infimum of induced topologies. |
| `le_antisymm` | Antisymmetry of the order. |
| `le_iInf` | Greatest-lower-bound rule for an indexed infimum. |
| `le_inf` | Greatest-lower-bound rule for a binary infimum. |
| `le_trans` | Transitivity of the order. |
| `nhds` | Neighborhood filter vocabulary. |
| `nhds_def` | Defining equation as an infimum of principal filters. |

## Proposed updates to the decomposition

- Keep every existing ID and numbered result. Record `filterOfFip_neBot` under 1.1a and specify that the generated intersections all include the fixed set. In 1.2 that set is the compact candidate $K$, so the finite-intersection condition includes the empty selection.
- Record `filter_empty_mem_iff_bot` and `clusterPt_iff_open_inter` as unnumbered Lean support for 1.2. They expose the two representation steps used to pass between proper filters and open neighborhoods.
- Record `compact_subcover_of_filter` as the forward direction of 1.2 and the implementation of 1.3. State the same-universe quantification of 1.2 in the Lean-facing description and the arbitrary index universe of 1.3. The reverse implication uses a cover indexed by the points of $K$, so quantification in the universe of $X$ suffices. The common forward proof preserves the generality of the staged subcover theorem.
- Give `compact_finset_union` its own supporting entry under 1.5. Give `compact_inter_closed` the complement-cover argument under 1.6, followed by `compact_closedSubset` as its immediate special case. The intersection form is the direct input to 1.12, where the closed set is $K$ by 1.8.
- Record `isOpen_of_open_subsets` and `open_finset_inter` before 1.8. The former is also used in 1.14. The latter can serve the finite intersections in 5.9, 5.10, and 7.7.
- Record `isOpen_interior` and `interior_subset` after 1.9 as consequences of the union definition of interior. They justify the open cover and the containment of the compact pieces in 1.11–1.12. In particular, `interior_subset` supplies the middle inclusion in the displayed chain for 1.11.
- Record the measured 380 lines for layer 1. No numbered step was removed or moved, and the staged result signatures retain their assumptions and conclusions.

## Verification

| Command or review | Outcome and what was checked |
| --- | --- |
| `lake build` | Passed with exactly 19 `sorry` warnings, all in staged later layers. Building the downstream files exercised the staged layer 1 interfaces. |
| `lake env lean checks/CheckImports.lean` | Passed. The check inspected 3,515 modules for indirect imports of the blocked Mathlib Haar proof dependencies and found none. |
| `lake env lean checks/CheckPolicy.lean` | Passed. It audited 100 production declarations, including private bodies and tactic-generated references, with 19 staged proofs. All six proved layer 1 entries were removed from `placeholders`. |
| `lake env lean checks/CheckTruth.lean` | Passed. It checked exact type equality of the independent Haar proofs and found only standard axioms in those proofs. |
| Original layer 1 signature check via `lake env lean --stdin` | Passed. Each of the six original statements elaborated with its new theorem as the proof. |
| Isolated layer 1 import and axiom check via `lake env lean --stdin` | Passed for all 37 declarations in the layer, including private and generated declarations. The isolated check ruled out both transitive `sorryAx` and indirect imports from other repository layers. |

Lake used the existing in-tree packages with the normal commands.

| Proof part | Likely mistake and what was checked |
| --- | --- |
| Neighborhood and filter bridges | The filter order could be used in the wrong direction or the generated filter could contain the empty set. The open-neighborhood filter is a lower bound in reverse inclusion. With the fixed set included, every finite intersection, including the empty selection, has a witness when a finite subcover fails. In the converse the filter member $K$ is intersected with the finitely many complements, so the subcover forces the empty set into the filter. |
| Empty set, unions, closed intersections, and continuous images | The empty family could be mishandled, the extra complement index could survive, or the image proof could require injectivity. The finite inductions cover the empty case. A point of the closed subset cannot use the extra index, and the image argument uses a witness in the original compact set for each image point. |
| Hausdorff closedness | The two roles of the separating opens could be swapped. The neighborhoods of points of $K$ supply the finite subcover, and the intersection uses only the corresponding neighborhoods of the outside point. The empty intersection is the whole space. |
| Local compactness and finite shrinking | Shrinking could use a separation assumption beyond the statements or lose coverage when several neighborhoods choose the same cover index. Pointwise shrinking uses only the local compactness field. For 1.12, each finite piece intersects $K$ with its compact neighborhood, then every piece with a given original index enters the same union. Both directions of the coverage equality and containment in $K ∩ U_i$ are verified. |
| Singleton and product rectangles | The singleton could implicitly require a closed point. Its subcover needs only the member that covers that point. For product openness, each projection cylinder satisfies the rectangle condition, and each rectangle is an intersection of two product-open cylinders. The two inclusions use the reverse-inclusion order on topologies. |

These checks found no unresolved mathematical or dependency problem.
