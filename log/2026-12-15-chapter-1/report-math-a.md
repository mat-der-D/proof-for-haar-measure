# Mathematics review of chapter 1

All 14 numbered items are mathematically correct, and all 11 proofs are complete for the reader specified in `CONCEPT.md` §3. I found two places where the Lean correspondence should be made more explicit and one criterion that chapter 5 needs in a general form. The mathematical ingredients for that criterion are already in the chapter.

I inspected the declarations and proof scripts in `Haar/Topology/Compact.lean` and used the starting background in `DECOMPOSITION.md` layer 0, including classical choice in its selection form. For Mathlib definitions, I used my knowledge of their interfaces, corroborated where possible by the local code. This was a source review without Lean elaboration.

## Findings

### 1.10 · Imprecise Lean correspondence

> 局所コンパクト空間で、$U$ を開集合、$x\in U$ とする。このとき、$x\in\operatorname{int} C$ かつ $C\subseteq U$ を満たすコンパクト集合 $C$ が存在する。

The witness in `Haar.compact_nhds_inside_open` is a bundled `CompactSet X`, and the two conclusions concern its underlying set `C.val`. The compactness proof lives in the witness itself. The item needs a remark accounting for this equivalent form. Explain that `Haar.CompactSet` is the subtype of sets equipped with a compactness proof. Its value and proof give the two parts of the manuscript's “compact set,” and any compact set in the manuscript's sense can be packed into that subtype.

### 1.11 · Imprecise Lean correspondence

> 局所コンパクト空間で、コンパクト集合 $K$ が開集合 $U$ に含まれているとする。このとき、コンパクト集合 $L$ で
> $$
> K\subseteq\operatorname{int} L\subseteq L\subseteq U
> $$
> を満たすものが存在する。

`Haar.compact_inside_open` uses the same bundled witness and concludes `K ⊆ interior L.val ∧ L.val ⊆ U`. The manuscript also displays the middle inclusion. It follows from the earlier definition of interior, so the item and its proof are correct. Add a remark referring back to the bundling in 1.10 and naming `Haar.interior_subset` for the middle inclusion. That declaration supplies exactly the additional link.

### Openness from open neighborhoods · Imprecise downstream statement

> こうして $X\setminus K$ の各点を含み、$X\setminus K$ に収まる開集合が得られた。これらの和集合が $X\setminus K$ なので、$K$ は閉じている。

This step in 1.8 correctly applies the criterion to $X\setminus K$. The interior paragraph gives the ingredients for the general statement, which the chapter leaves implicit. The plan for `continuous_leftMul` (5.4a) uses it for the inverse image of an arbitrary open set. State once that if each point of a set $A$ lies in an open subset of $A$, then $A$ is open. The union of all open subsets of $A$ equals $A$ under this hypothesis, including when $A$ is empty. This is the statement of `Haar.isOpen_of_open_subsets`.

## Numbered items and proofs

Numbers in this table are manuscript numbers. Each proof uses only the earlier chapter material and the stated starting background.

| Item | Statement against Lean | Proof |
| --- | --- | --- |
| 1.1 | **Pass.** By the Mathlib interface, `TopologicalSpace` gives an openness predicate with the whole-space, binary-intersection and arbitrary-union axioms. The family in the text represents that predicate, including the empty union. | Definition. |
| 1.2 | **Pass.** `Haar.open_finset_inter` assumes openness exactly at the selected finite set of indices and concludes openness of their intersection. | **Pass.** The empty intersection is $X$, and adjoining one index uses the binary-intersection axiom even when its open set already occurs at another index. |
| 1.3 | **Pass.** In Mathlib, `IsCompact K` requires a cluster point in $K$ for every proper filter containing $K$. The remark correctly identifies the equivalence in the space's universe and the independent-universe finite-subcover implication. The bridge check below verifies both claims. | Definition. |
| 1.4 | **Pass.** `Haar.compact_empty` has no extra hypothesis on the space. | **Pass.** The empty index set gives a subcover of the empty set for every cover, including a cover indexed by the empty set. |
| 1.5 | **Pass.** `Haar.compact_union` requires only compactness of the two sets, with overlaps allowed. | **Pass.** Both selected finite index sets come from the original cover. Their union remains finite when an index is selected twice, or when either selection is empty. |
| 1.6 | **Pass.** `Haar.compact_finset_union` requires compactness only at the selected indices. | **Pass.** Induction removes one index at a time and starts with the empty union. Equal sets at different indices pose no problem. |
| 1.7 | **Pass.** `Haar.compact_inter_closed` requires compactness of $K$ and closedness of $F$ in the ambient space, with no separation assumption. | **Pass.** Adjoin the complement at a fresh index, as Lean does with `Option`. Removing that index preserves coverage on $K\cap F$, even if an original index carried the same open set. An empty original family is allowed. |
| 1.8 | **Pass.** Mathlib's `T2Space` separation condition agrees with the unnumbered Hausdorff definition, and `Haar.compact_isClosed` concludes ambient closedness. | **Pass.** The separating neighborhoods apply to distinct points, the finite intersection retains $x$, and any point of $K$ in that intersection would be in a disjoint pair. If $K$ is empty the intersection may be $X$. If $K=X$ the complement is the empty union. |
| 1.9 | **Pass.** Mathlib's `LocallyCompactSpace.local_compact_nhds` quantifies over each point and each neighborhood, with a compact neighborhood inside it. The local bridge `Haar.mem_nhds_iff_open_subset` translates the filter membership for both neighborhoods. The class adds no Hausdorff hypothesis. | Definition. |
| 1.10 | **Pass mathematically.** `Haar.compact_nhds_inside_open` has exactly the stated hypotheses and produces compactness, interior membership and containment once the witness is unpacked. See the finding on the remark. | **Pass.** An open set containing $x$ is a neighborhood of $x$. The equivalence already proved for interiors converts the chosen compact neighborhood to the required conclusion. |
| 1.11 | **Pass mathematically.** `Haar.compact_inside_open` uses local compactness, compactness of $K$ and $K\subseteq U$ with $U$ open. The displayed chain follows by unpacking the witness and using interior containment. See the finding on the remark. | **Pass.** The union of the chosen interiors is an open subset of $L$ covering $K$. The union of the corresponding compact sets is finite. If $K=\varnothing$, the empty selection gives $L=\varnothing$. |
| 1.12 | **Pass.** `Haar.finite_compact_cover` assumes local compactness and Hausdorff separation, supplies a family on all the original indices, and imposes compactness and containment on the selected indices. It gives equality with the finite union. | **Pass.** Closedness of $K$ justifies intersecting with each $C_x$. Taking the finite image of $S$ and merging all pieces at each index handles repeated choices of $i(x)$. An unused index gives an empty union. If $K=\varnothing$ the construction permits $S=J=\varnothing$, including when $I=\varnothing$. |
| 1.13 | **Pass.** The ambient open-preimage definition is Mathlib's `Continuous` interface, and `Haar.compact_image` concludes compactness of the set image in the codomain. | **Pass.** The preimage cover uses the original indices, and the same finite selection covers the image. Injectivity and surjectivity are unnecessary, and the argument covers an empty image of an empty set. |
| 1.14 | **Pass.** Lean uses the canonical product topology, identified locally as the infimum of the two induced topologies in Mathlib's reverse-inclusion order. This represents the coarsest topology making both projections continuous. The two coordinate membership conditions are exactly membership in the rectangle. | **Pass.** The rectangle unions form a topology by the binary rectangle identity and distribution over unions. Projection preimages are rectangles, and every topology making the projections continuous contains every rectangle union. The empty union and the vacuous pointwise condition cover $W=\varnothing$, including an empty product. |

### Compactness bridge in 1.3

`Haar.compact_iff_openCover` states the equivalence with the open-cover criterion for `ι : Type u`, where `X : Type u`. In the reverse direction, any failure of a proper filter containing $K$ to have a cluster point in $K$ yields a cover indexed by the subtype $K$. That subtype is in `Type u`. Each chosen open set has its complement in the filter, so the intersection of $K$ with the complements from a finite subcover would belong to the filter. Coverage makes that intersection the empty set, contradicting properness. For an empty selection the intersection is $K$ itself, and the subcover condition then forces $K=\varnothing$.

The forward construction from a cover without a finite subcover works with indices in any universe. Its filter is generated by the intersections of $K$ with finitely many cover complements. Those intersections are nonempty by the supposition of no finite subcover, including for the empty selection. A cluster point in $K$ would lie in some cover member and would then have an open neighborhood disjoint from a filter member. This proves the independent-universe implication exposed by `Haar.compact_subcover`. Together the declarations justify 1.3 for arbitrary index sets.

## Unnumbered definitions and claims

- **Lines 7–19.** The metric-space motivation, openness of the empty set and the definition of closedness are correct. The empty union gives the claimed openness, and closedness throughout is relative to the named ambient space.
- **Lines 29–35.** The open-neighborhood and neighborhood definitions, the real-line example, and all four interior claims check out. Membership in the union defining the interior is exactly membership in some open subset of the given set. The open-cover definition allows empty and repeated members and sets extending outside the set covered.
- **Line 81.** The closed-subset consequence uses ambient closedness and $K\cap F=F$ with the inclusion in the right direction.
- **Lines 85 and 99–107.** The metric Hausdorff example follows from the triangle inequality. The singleton proof selects a single index containing the point. The topology on $\{0,1\}$ contains the whole space and the empty set, is closed under the required operations, and gives a genuine compact set that fails to be closed. The compact-neighborhood definition simply requires both properties.
- **Line 117.** The real-line example uses the assumed metric-space background that a closed bounded interval is compact and that an open neighborhood of $x$ contains an interval of positive radius about $x$.
- **Lines 167 and 179–200.** Continuity by inverse images, the projections, and the characterization of the coarsest topology are correct. The proof establishes existence before relying on the product topology and uses only the topology axioms and elementary set identities.

## Inputs to layers 2–9

The IDs in the middle column are from the **Uses** columns of `DECOMPOSITION.md`, which have a different numbering from the manuscript.

| Later layer | Layer 1 inputs in the plan | Where the chapter supplies them |
| --- | --- | --- |
| 2 | 1.8 | Manuscript 1.8 gives closedness of compacts for the Borel argument in 2.6. The open-preimage definition at line 167 also supplies the continuity vocabulary for 2.13. |
| 3–4 | None explicitly listed | The indexed set operations in these layers are part of the starting background. |
| 5 | 1.3, 1.7, 1.7a, 1.7b, 1.8, 1.9, 1.9a, 1.9b, 1.14 | Finite subcovers are part of manuscript 1.3. Continuous compact images, finite open intersections, compact closedness and the rectangle basis are manuscript 1.13, 1.2, 1.8 and 1.14. The interior facts are at line 31. The openness criterion is implicit as described above. Plan 1.9 is Lean's bundling of compact sets and is represented by ordinary compact sets in the text. |
| 6 | 1.4, 1.5, 1.5a, 1.8, 1.9, 1.9a, 1.9b, 1.11, 1.12 | Manuscript 1.4–1.6, 1.8, 1.11 and 1.12 supply the compactness results. Line 31 supplies the interior facts. Compact sets are available through 1.3. The refinement in 1.12 yields one piece per selected original index, which is what the finite subsum in 6.3 requires. |
| 7 | 1.5, 1.7b, 1.9b, 1.9c | Manuscript 1.5 and 1.2 give the compact union and finite open intersection. Line 31 gives interior containment and equality with the interior for an open set. The empty intersection gives the whole space, as needed for the neighborhood tails. |
| 8 | 1.9a, 1.9b, 1.9c, 1.10, 1.11 | Line 31 and manuscript 1.10–1.11 supply the needed interior facts and shrinkings. In particular, 1.11 places the interior of a compact neighborhood between $K$ and any open superset, which gives the cofinal family needed in 8.5b. |
| 9 | 1.9, 1.9a, 1.9b, 1.10 | Compact sets are defined in manuscript 1.3 and the interior facts are at line 31. Applying 1.10 to the identity in the whole space gives the reference compact with nonempty interior used in both Haar arguments. |
