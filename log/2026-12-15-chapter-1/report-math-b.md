# Chapter 1 mathematical audit

All 12 proofs are correct and complete at the stated prerequisite level. All 14 numbered items agree mathematically with their Lean declarations. Items 1.11 and 1.12 need remarks explaining the form of their Lean conclusions. Every mathematical input cited from layer 1 in the later Uses columns is available in the chapter.

I compared the manuscript with the local Lean source. Mathlib’s definitions and product instance were checked from my knowledge of Mathlib and against the way the local proofs use them. The Mathlib source was unavailable in this copy, and I did not run Lean. I treated simultaneous selection from nonempty sets as available, as specified in layer 0 of `DECOMPOSITION.md`.

## Findings

### 1.11. Imprecise Lean correspondence

> 局所コンパクト空間 $X$ で、$x$ が開集合 $U$ に属するとする。あるコンパクト集合 $C\subseteq U$ に対し、$x\in\operatorname{int} C$ となる。

The statement is correct. The missing remark is about the existential witness. `Haar.compact_nhds_inside_open` quantifies over `C : Haar.CompactSet X`, and both the interior and the inclusion are expressed using `C.val`. Add a remark explaining that `Haar.CompactSet X` is the subtype `{C : Set X // IsCompact C}`. Unpack a Lean witness with `Subtype.val` and `Subtype.property`, and use `Subtype.mk` to pack a set with its compactness proof. The open-cover meaning of compactness is already linked to `IsCompact` in 1.3. [Manuscript, lines 134–140](manuscript/01-compactness.md#L134) · [Lean, lines 293–294 and 310–317](Haar/Topology/Compact.lean#L310)

### 1.12. Imprecise Lean correspondence

> 局所コンパクト空間 $X$ で、コンパクト集合 $K$ が開集合 $U$ に含まれるとする。あるコンパクト集合 $L$ に対して
> $$
> K\subseteq\operatorname{int} L\subseteq L\subseteq U
> $$
> となる。

The statement is correct. The Lean existential again uses `Haar.CompactSet X`. Its explicit inclusions are `K ⊆ interior L.val` and `L.val ⊆ U`. The middle inclusion in the displayed chain is supplied by `Haar.interior_subset`, which holds for every set. Add a remark referring to the subtype explanation in 1.11 and naming `Haar.interior_subset` as the bridge for the displayed chain. The proof already has the middle inclusion available from the paragraph defining the interior. [Manuscript, lines 144–156 and 37](manuscript/01-compactness.md#L144) · [Lean, lines 300–304 and 319–322](Haar/Topology/Compact.lean#L319)

## Numbered items and proofs

The numbers in this table are manuscript numbers. The Lean name in each row is the item's `lean` attribute.

| Item | Statement check | Proof check |
| --- | --- | --- |
| 1.1 `Haar.open_finset_inter` | Pass. Openness is required only on the selected finite set, and Lean allows the index type an independent universe. | Pass. The empty intersection is the ambient space, which is open by axiom. Removing one index reduces the induction step to the binary axiom, even if distinct indices name the same open set. |
| 1.2 `Haar.isOpen_of_open_subsets` | Pass. For every point of the set, there is an open set containing the point and contained in the given set. The hypothesis is vacuous for the empty set in both versions. | Pass. The hypothesis gives one inclusion into the union of all open subsets, and each member of that union is contained in the given set. The union axiom then gives openness. |
| 1.3 `IsCompact` | Pass. The definition ranges over open covers with arbitrary index sets, including the empty family. The two named bridges together justify that scope, as detailed below. | Definition. |
| 1.4 `Haar.compact_empty` | Pass. The ambient space is arbitrary, and the declaration concerns the empty subset. | Pass. The empty finite selection covers the empty set for every cover, including the empty cover. |
| 1.5 `Haar.compact_union` | Pass. The only set hypotheses are compactness of both sets. The union need not be disjoint. | Pass. Taking the union of the two finite index sets preserves each of the two covers. An index selected twice is included once, and either selection may be empty. |
| 1.6 `Haar.compact_finset_union` | Pass. Only the sets at the chosen finite indices must be compact. There is no nonemptiness or disjointness hypothesis. | Pass. Item 1.4 handles the empty union, and 1.5 allows the next set to overlap or coincide with earlier sets. |
| 1.7 `Haar.compact_inter_closed` | Pass. Closedness is in the ambient space, and neither a Hausdorff hypothesis nor closedness of the compact factor is required. | Pass. Adjoining the complement adds one index, as `Option` does in Lean. Discarding that index leaves a cover of the intersection because its points never lie in the complement, even if the enlarged cover has repeated values. If the intersection is empty, the surviving selection may be empty. |
| 1.8 `Haar.compact_image` | Pass. Global continuity and compactness of the source subset suffice, with arbitrary topologies on source and target. | Pass. The same finite indices of the pulled-back cover cover the image. Each image point has a preimage in the compact set by the definition of image. Injectivity is unnecessary, and the argument also covers an empty image. |
| 1.9 `Haar.compact_isClosed` | Pass. The paper's disjoint open-neighborhood condition matches Mathlib's `T2Space`. Local compactness is unnecessary. | Pass. Each point of the compact set differs from the fixed outside point. Only the finitely selected outside neighborhoods are intersected. When the compact set is empty, the intersection is the whole space. If there is no outside point, the criterion in 1.2 is vacuous. |
| 1.10 `LocallyCompactSpace` | Pass. The outer quantifiers are over every point and every neighborhood of it. The compact witness must itself be a neighborhood of that point and lie inside the specified neighborhood. The named `nhds` bridge applies to both sets. | Definition. |
| 1.11 `Haar.compact_nhds_inside_open` | Same hypotheses and mathematical conclusion. See the missing remark above. | Pass. An open set containing the point is a neighborhood by taking the set itself, and being a compact neighborhood supplies the required interior membership. |
| 1.12 `Haar.compact_inside_open` | Same hypotheses and equivalent conclusion. See the missing remark above. | Pass. The interiors form an open cover, the finite union of their compact sets is compact, and each selected interior is an open subset of that union. For empty $K$, the finite union can be empty. |
| 1.13 `Haar.finite_compact_cover` | Pass. The family is defined on all original indices, but compactness and containment are required only for the selected indices. Both local compactness and Hausdorffness appear, and the union equals $K$. | Pass. Hausdorffness closes $K$ before intersecting it with each compact neighborhood. All pieces assigned the same original index are merged by finite union. Unused indices give empty pieces, and $K=\varnothing$ gives $F=J=\varnothing$, including when $I=\varnothing$. |
| 1.14 `Haar.open_prod_basis` | Pass. Both directions concern the two-factor product, and for each point both open factors must contain its corresponding coordinate. | Pass. Rectangles are intersections of projection inverse images. The sets having rectangles around all their points form a topology containing those inverse images, so minimality gives the other direction. The empty set, empty unions, and empty factors are covered by the pointwise condition. |

### Mathlib definitions and the named bridges

- In 1.3, Mathlib's `IsCompact K` asserts that every proper filter finer than the principal filter on $K$ has a cluster point in $K$. `Haar.compact_iff_openCover` gives the equivalence for index types in the ambient type's universe. `Haar.compact_subcover` gives the forward implication with independent universes. For the reverse implication, the unrestricted paper property implies its same-universe instance, which suffices by `Haar.compact_iff_openCover`. The local reverse proof uses the subtype of points of $K$ as the index type. The remark correctly describes both bridges. [Lean, lines 93–153](Haar/Topology/Compact.lean#L93)
- In 1.10, Mathlib's `LocallyCompactSpace.local_compact_nhds` uses membership in `𝓝 x` for both the given set and the compact set. `Haar.mem_nhds_iff_open_subset` gives exactly an open set containing $x$ and contained in the neighborhood. No separation axiom is part of either definition. [Lean, lines 18–37 and 310–317](Haar/Topology/Compact.lean#L18)
- The background topology axioms are the `TopologicalSpace` fields used locally. Mathlib's `IsClosed` is openness of the complement, `interior` is the union of open subsets, `Continuous` is the open-preimage condition, and `T2Space` is separation of distinct points by disjoint open neighborhoods. Mathlib's product instance is the infimum of the two projection-induced topologies, as the `change` step in `Haar.open_prod_basis` confirms. Mathlib orders finer topologies lower, so this infimum has the smallest collection of opens that makes both projections continuous. It is the product topology defined in the chapter. [Lean, lines 243–308 and 375–415](Haar/Topology/Compact.lean#L375)

## Unnumbered definitions and claims

- **Topology and set notation, lines 7–17.** The axioms imply that the empty set is open via the empty union. Indexed union and intersection have the stated existential and universal meanings, including for empty index sets. Repeating a set under different indices does not change either operation.
- **Neighborhood, interior, and continuity, lines 27–39.** A neighborhood contains an open set containing the point. An open neighborhood therefore contains the point itself. The interior is open by the union axiom, lies in the original set, equals it when it is open, and contains exactly the points for which the set is a neighborhood. The neighborhood examples in $\mathbb R$ and the metric-space interpretation of continuity use the assumed metric-space background.
- **Covers and closed subsets, lines 43 and 89.** An open cover may extend outside the covered set. A finite subcover uses a finite subset of the original index set. The closed-subset consequence explicitly assumes ambient closedness, and $A=K\cap A$ reduces it to 1.7.
- **Hausdorffness and examples, lines 101–105.** The triangle inequality makes the open half-distance balls disjoint. The three specified opens on $\{0,1\}$ satisfy the topology axioms. A cover of a singleton has a member containing its point, and the complement of $\{1\}$ in the example is indeed nonopen.
- **Compact neighborhoods, lines 122 and 132.** Compactness and neighborhood membership are both required. In $\mathbb R$, a ball of positive radius fits inside any neighborhood of its center, and a closed interval of a smaller positive radius is compact and contains an open neighborhood by the metric-space facts available to the reader. The previews of the two finite-cover arguments use the hypotheses of the propositions that follow them.
- **Products, lines 182–187.** The projection inverse images are the two stated strips. The discrete topology ensures the candidate family is nonempty. Taking the opens common to all candidate topologies preserves all the topology axioms and the requirement on the strips, so the coarsest candidate exists. The definition of open rectangle uses open factors and is valid for empty factors.

## Inputs needed by later layers

I used the Uses columns to identify direct dependencies. The references below use manuscript numbers, which differ from the planning IDs in `DECOMPOSITION.md`.

| Later layer | Layer 1 inputs available in the chapter |
| --- | --- |
| 2 | Compact sets are closed in a Hausdorff space (1.9), as needed to show they are Borel. |
| 3–4 | The Uses columns name no layer 1 declaration. The earlier indexed-set conventions are available, including the empty intersection needed for the finite-intersection property. |
| 5 | A finite subcover (1.3), finite intersections of opens (1.1), local openness (1.2), compact images (1.8), compact closedness (1.9), openness of the interior and its containment in the set (line 37), and rectangles in open subsets of a product (1.14). These supply the left-translation, finite-cover, thickening, and separation arguments. |
| 6 | The empty compact and binary and finite compact unions (1.4–1.6), compact closedness (1.9), the two interior facts (line 37), compact enlargement inside an open set (1.12), and finite compact refinement (1.13). In 1.13, having one compact piece per selected original index gives the finite subsum that the subadditivity argument requires. |
| 7 | Compact binary unions (1.5), finite intersections of opens including the empty case (1.1), and the facts that an interior lies in its set and equals the set for an open set (line 37). These give the compact union domain, nonempty neighborhood interiors, and the finite-intersection property for the tails. |
| 8 | The interior facts (line 37) and both forms of compact shrinking (1.11–1.12). The pointwise form gives a compact identity neighborhood. The compact-set form makes interiors of compact neighborhoods cofinal among open supersets of the compact set. |
| 9 | The interior is open and lies in its set (line 37), and 1.11 applied to the whole group gives a compact neighborhood of the identity with nonempty interior. This supplies the reference compact set for existence and a compact set with positive mass for the uniqueness comparison. |

Planning item 1.9, `Haar.CompactSet`, also appears in the Uses columns for layers 5, 6, and 9. The plan classifies it as Lean support. Its mathematical meaning is already available whenever the chapter quantifies over compact subsets. Planning item 1.3, `Haar.compact_subcover`, is available as the content of the open-cover definition itself. The singleton and closed-subset results are also present in unnumbered text.
