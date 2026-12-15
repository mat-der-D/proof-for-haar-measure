# Chapter 1 report

## Numbered items

| Item | Lean declaration | Statement correspondence |
| --- | --- | --- |
| Definition 1.1 | `TopologicalSpace` | The family of open sets is the predicate `IsOpen` on subsets, with precisely the axioms for the whole space, binary intersections and arbitrary unions. |
| Lemma 1.2 | `Haar.open_finset_inter` | A finite index set of open sets has open intersection, including the empty intersection. |
| Definition 1.3 | `IsCompact` | The following remark gives the equivalence of filter compactness and the open-cover definition via `Haar.compact_iff_openCover`, and explains the independent index universe via `Haar.compact_subcover`. |
| Lemma 1.4 | `Haar.compact_empty` | The empty subset of any topological space is compact. |
| Lemma 1.5 | `Haar.compact_union` | The union of two compact subsets of the same space is compact. |
| Lemma 1.6 | `Haar.compact_finset_union` | Compactness is required only at indices in the finite set, and the result concerns the union over those indices. |
| Lemma 1.7 | `Haar.compact_inter_closed` | The intersection of a compact set with an ambient closed set is compact. |
| Theorem 1.8 | `Haar.compact_isClosed` | In a Hausdorff space, the `T2Space` hypothesis, a compact set is closed in the ambient space. |
| Definition 1.9 | `LocallyCompactSpace` | The definition quantifies over every neighborhood of every point, as does `LocallyCompactSpace.local_compact_nhds`. The following remark identifies neighborhood membership with the paper definition via `Haar.mem_nhds_iff_open_subset`. |
| Lemma 1.10 | `Haar.compact_nhds_inside_open` | Local compactness gives a compact subset of the given open set with the given point in its interior. The paper writes the compact witness as a set with the stated property. |
| Theorem 1.11 | `Haar.compact_inside_open` | Local compactness gives a compact witness inside the open superset with the original compact set in its interior. The displayed chain also makes explicit the inclusion of the interior in the witness, proved in the first section. |
| Theorem 1.12 | `Haar.finite_compact_cover` | Both space hypotheses are present. The theorem returns a finite set of original indices and a family on all indices, with compactness and containment required on the selected indices and equality with the selected union. |
| Lemma 1.13 | `Haar.compact_image` | For a continuous map between topological spaces, the image of a compact set is compact. |
| Proposition 1.14 | `Haar.open_prod_basis` | Openness in the two-factor product is equivalent to having an open rectangle about each point within the set. The preceding prose specifies the usual product topology by its defining property of being the coarsest topology making both projections continuous. |

## Remaining declarations in `Haar/Topology/Compact.lean`

The table follows source order and uses the source spellings for private declarations.

| Declaration | Treatment |
| --- | --- |
| `mem_nhds_iff_open_subset` | Named in the remark after Definition 1.9. The first section defines a neighborhood directly by the existence of an open neighborhood inside it. The filter calculation is representation work. |
| `filter_empty_mem_iff_bot` | Part of the filter proof of the compactness equivalence cited after Definition 1.3. Its argument is omitted. |
| `filterOfFip` | Marked Lean support. Its construction belongs to the filter proof cited after Definition 1.3. |
| `filterOfFip_neBot` | Establishes a filter property inside that bridge. Its argument is omitted. |
| `clusterPt_iff_open_inter` | Gives the filter cluster-point criterion used inside that bridge. Its argument is omitted. |
| `compact_subcover_of_filter` | Proves the forward direction of the bridge and supplies the general index-universe version. Its filter argument is omitted. |
| `compact_iff_openCover` | Named in the remark after Definition 1.3 together with its universe scope. Its proof is representation work. |
| `compact_subcover` | The step of taking a finite subcover is part of Definition 1.3. The same remark names the declaration for full index-universe generality. |
| `compact_closedSubset` | The unnumbered consequence immediately after Lemma 1.7 uses the identity $K\cap F=F$ for an ambient closed $F\subseteq K$. |
| `isOpen_of_open_subsets` | The end of the proof of Theorem 1.8 writes the complement as a union of open subsets. The last paragraph of the proof of Proposition 1.14 uses the union argument with rectangles. |
| `CompactSet` | Marked Lean support. Ordinary sets with an explicit compactness property supply the paper witnesses in 1.10 and 1.11. |
| `isOpen_interior` | The interior paragraph in the first section proves openness by the union axiom. |
| `interior_subset` | The same paragraph gives containment in the original set, directly from the sets forming the union. |
| `subset_interior_of_isOpen` | The same paragraph gives equality for open sets by including the set itself in the union. |
| `compact_singleton` | The example after Theorem 1.8 gives the one-member subcover argument and uses it in the two-point example. |

## Terms, notation and style

- Use 開近傍 for an open set containing the point and 近傍 for a set containing such an open set. The distinction lets a compact neighborhood be closed, as in the real interval example. Write interiors as $\operatorname{int} A$ and ambient complements as $X\setminus A$. For the product construction use 直積位相, 射影 and 開長方形. The glossary gives the Lean counterparts and locates the representation vocabulary in its remarks.
- Write an indexed cover as $(U_i)_{i\in I}$ and select a finite subset $J\subseteq I$. This preserves the original indices, including when different indices name the same open set. In 1.12, $S$ indexes the selected points of $K$, and $J=i(S)$ indexes the compact pieces. Chapter 6 can use those pieces in a finite subsum of the original series.
- Introduce open and closed sets through the metric-space vocabulary already familiar to the reader. The two-point topology isolates the hypothesis needed for closedness, and the real interval supplies an example of local compactness immediately after the definition. Use short である調 prose and give the reason at the step that uses it, especially when switching from a cover to a finite intersection or from an image cover to inverse images.
- Keep the product argument with continuous images in the last section. This puts the two results used for translations and multiplication together. The product proof constructs unions of rectangles and checks the projection property directly, so it needs only the topology axioms and the inverse-image definition of continuity.

## Places to test with a reader

- In 1.8 the same finite selection indexes a union on the compact-set side and an intersection on the outside-point side. A reader may follow the finite cover and still lose track of why the intersection misses the whole compact set. The proof names the two families separately and tests a hypothetical point in both.
- In 1.12 a reader may follow the compact neighborhoods up to $S$ and then expect one piece per point. The image $J$, the index condition in the formula for $L_i$, and the membership proof from $y$ to $L_{i(x)}$ are the places to test. This is the bookkeeping that Chapter 6 needs.
- In 1.14, “coarsest” quantifies over possible collections of open sets on one underlying set. That is a new kind of comparison. The chapter spells out the inclusion of collections and proves both that every admissible topology contains the rectangles and that their unions make the projections continuous. This is the most abstract step in the chapter.

## Guide and decomposition

- The four chapter numbers highlighted in the task remain 1.8, 1.11, 1.12 and 1.14. Other planning IDs differ from the manuscript numbers. In particular, the plan's 1.3 finite-subcover result is absorbed into Definition 1.3, the plan's 1.7 continuous-image result is Lemma 1.13, and the plan's 1.7b finite-intersection result is Lemma 1.2. The plan's 1.6a supplies the numbered result at 1.7 because 1.12 needs an ambient closed intersection. The closed-subset consequence stays immediately after it. I would add a sentence to Guide §3 directing later authors to resolve planning IDs by Lean name before writing numbered references.
- Finite open intersections (1.2) are numbered for the Hausdorff proof, the group's thickening argument and the finite-intersection argument for the neighborhood tails. The empty set and the binary union are cited in the finite-union induction. The finite union, closed intersection, and pointwise compact-neighborhood lemmas are cited in the local compactness section. The continuous-image lemma and product criterion are numbered for Chapter 5. The basic interior facts can be read together in their definition paragraph. The open-subset criterion can be supplied by the union axiom where it is used, including in the continuity proof for left multiplication.
- In the decomposition table, the Uses entry for planning ID 1.5 lists 1.2. The Lean proof also calls `compact_subcover` (planning ID 1.3) on each of the two input sets. Adding that dependency would make the table reflect the finite-selection step. For the manuscript route, I would have the layer 1 overview foreground the two uses of compactness in 1.11 and 1.12 and leave the filter derivation as Lean documentation. The detailed filter route remains useful for a reader of the repository.

## Verification

| Part | Likely failure and what I checked |
| --- | --- |
| Numbered statements | Checked each entry against the local sources, including the universe distinction for compactness, the arbitrary-neighborhood quantifier for local compactness, ambient closedness in 1.7, and the two space hypotheses in 1.12. |
| Declaration coverage | Matched the source declarations against the numbered items and the second table. The filter proof and bundled compact-set representation stay within their respective roles. |
| Proofs | Checked the empty-family conventions, the addition and removal of the complement in 1.7, the union and intersection in 1.8, the interior containment in 1.11, both inclusions and the merging by original index in 1.12, the direction of inverse images in 1.13, and minimality of the constructed topology in 1.14. No proof gap found in this pass. |
| Later uses | Read the Uses entries and checked the relevant Lean call sites. The chapter supplies closedness for Borel measurability, finite covers and rectangles for the group arguments, the compact pieces and enlargement for extension, and compact neighborhoods for the finite-mass comparisons and final reference compact. |
| Japanese and glossary | Checked the newly introduced topology vocabulary against the glossary, the distinction between near-identical terms used in the proofs, and the Japanese labels used in numbered references. The reader concerns above are judgments from drafting and self-review. |
| Format and length | `python3 checks/check_manuscript.py` returned `1 chapter file(s), 14 numbered item(s), 0 error(s)`. `wc -l manuscript/01-compactness.md` returned 201 lines including blank lines. The Lean correspondence was checked against source text, without a Lean build. |
