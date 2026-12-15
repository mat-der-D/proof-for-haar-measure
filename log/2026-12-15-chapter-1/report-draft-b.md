# Chapter 1 report

## Numbered items

The plan IDs are the labels in `DECOMPOSITION.md`. Use the manuscript numbers when citing results in later chapters.

| Item | Lean declaration | Plan ID | Statement check |
|---|---|---|---|
| Lemma 1.1 | `Haar.open_finset_inter` | 1.7b | Both require openness only at the selected indices and give openness of their intersection, including the empty intersection. |
| Lemma 1.2 | `Haar.isOpen_of_open_subsets` | 1.7a | For each point of the set, an open neighborhood contained in the set is precisely the open subset witness in the hypothesis. |
| Definition 1.3 | `IsCompact` | 1.2, 1.3 | The following remark gives the filter-to-open-cover equivalence by `Haar.compact_iff_openCover` for a same-universe index type and the independent-universe forward direction by `Haar.compact_subcover`. |
| Lemma 1.4 | `Haar.compact_empty` | 1.4 | Both assert compactness of the empty subset of any topological space. |
| Lemma 1.5 | `Haar.compact_union` | 1.5 | Both give compactness of the union of two compact subsets of one space. |
| Lemma 1.6 | `Haar.compact_finset_union` | 1.5a | Both give compactness of a union indexed by a finite subset and require compactness at those indices. |
| Lemma 1.7 | `Haar.compact_inter_closed` | 1.6a | Both intersect a compact set with a set closed in the ambient space, with no separation hypothesis. |
| Lemma 1.8 | `Haar.compact_image` | 1.7 | Both give compactness of the image of a compact set under a continuous map between topological spaces. |
| Theorem 1.9 | `Haar.compact_isClosed` | 1.8 | The stated Hausdorff condition is `T2Space`, and the conclusion is ambient closedness of the compact set. |
| Definition 1.10 | `LocallyCompactSpace` | Before 1.10 | The quantifier ranges over every neighborhood of each point, as in `LocallyCompactSpace.local_compact_nhds`. The following remark gives the equivalence of the neighborhood formulations by `Haar.mem_nhds_iff_open_subset`. |
| Lemma 1.11 | `Haar.compact_nhds_inside_open` | 1.10 | Both give a compact subset of an open set with the specified point in its interior, under local compactness alone. |
| Proposition 1.12 | `Haar.compact_inside_open` | 1.11 | Both give a compact $L$ with $K\subseteq\operatorname{int}L$ and $L\subseteq U$ under local compactness. The displayed chain includes the defining inclusion $\operatorname{int}L\subseteq L$. |
| Proposition 1.13 | `Haar.finite_compact_cover` | 1.12 | Both give a finite subset of the original indices and a family on the whole index set, with the selected terms compact, contained in $K\cap U_i$, and having union $K$. Both assume local compactness and Hausdorff separation. |
| Lemma 1.14 | `Haar.open_prod_basis` | 1.14 | Both characterize openness in the product by an open rectangle contained in the set at each of its points. The coarsest topology making the projections continuous is the topology expressed by the infimum of the two induced topologies in Lean's order. |

## Other declarations in `Haar/Topology/Compact.lean`

| Declaration | Treatment in the chapter |
|---|---|
| `mem_nhds_iff_open_subset` | The open-subset condition defines 近傍 in the opening section. The remark after Definition 1.10 identifies the bridge to Lean's neighborhood membership. |
| `filter_empty_mem_iff_bot` | Omitted. It describes the bottom filter in the representation proof. |
| `filterOfFip` | Omitted. The construction of a filter from a family of sets belongs to Lean support. |
| `filterOfFip_neBot` | Omitted. It supplies properness of the constructed filter in the representation proof. |
| `clusterPt_iff_open_inter` | Omitted. It gives the filter cluster-point test used in that proof. |
| `compact_subcover_of_filter` | Omitted. Its public consequence is named in the compactness remark, and the finite-subcover property is the definition on paper. |
| `compact_iff_openCover` | Named with its universe condition in the remark after Definition 1.3. Its proof belongs to the representation bridge. |
| `compact_subcover` | Named in the same remark for independent universes. Taking a finite subcover throughout the chapter directly applies Definition 1.3. |
| `compact_closedSubset` | The sentence immediately after Lemma 1.7 uses $A=K\cap A$ when $A\subseteq K$ and $A$ is closed in $X$. |
| `CompactSet` | Omitted. Its mathematical data are expressed by quantifying over compact subsets. |
| `isOpen_interior` | The opening section derives openness from the union of all open subsets. |
| `interior_subset` | The opening section states the inclusion, which follows because each set in that union is contained in the original set. The finite compact cover proof uses it when replacing interiors by the compact intersections. |
| `subset_interior_of_isOpen` | The opening section treats the open case by including the set itself in the union, yielding equality with its interior. |
| `compact_singleton` | The two-point example shows the general argument of selecting one covering member containing the point. No later layer uses this declaration. |

## Editorial decisions for later chapters

- Present indexed covers using a family $(U_i)_{i\in I}$ and a finite subset $F\subseteq I$. A cover requires containment, while a decomposition such as Proposition 1.13 requires equality. Use $X\setminus A$ for a complement when the ambient space matters and $\operatorname{int} A$ for interior. The empty union and intersection conventions make the induction steps and the empty compact case uniform.
- Use 近傍 for a set containing an open neighborhood and 開近傍 for a neighborhood that is open. Use コンパクト近傍 for a neighborhood that is compact. This makes the quantifier over neighborhoods in `LocallyCompactSpace` and the open-neighborhood arguments in Chapter 5 read naturally. Use 局所コンパクト without an implicit Hausdorff hypothesis.
- Keep `Hausdorff` in Latin letters. Use 有限部分被覆 for a finite subcover selected from a given cover, and use 直積 for the set of pairs, 積位相 for its topology, and 開長方形 for the product of two open sets. Reserve juxtaposition of sets for the group operation when Chapter 5 introduces it. Use $f(K)$ and $f^{-1}(V)$ for image and inverse image.
- State the finite-subcover property once, in the definition. Later chapters can invoke it directly as compactness. The three elementary interior facts can be read directly from the definition in their later uses. Keep the closed-subset specialization and the singleton argument where they take one sentence to prove. Number the reusable steps that proofs can cite, including the finite union and ambient closed-intersection lemmas.
- Give each proof's main move in terms of the sets being constructed. The Hausdorff proof fixes the outside point before choosing neighborhoods. The shrinking proofs use the open interiors to select a finite family and the compact sets to form its union. The two-point example isolates the separation hypothesis using the singleton fact.
- Keep Lean names and representation details inside remarks. The product proof introduces the coarsest topology making the projections continuous and derives the rectangle criterion from it. This leaves a short, citable equivalence for Chapter 5 while keeping lattice notation out of that argument.

## Readability uncertainties

- In Proposition 1.13, $F$ consists of points of $K$, while $J$ consists of indices of the given cover. This is the passage with the heaviest notation. The proof explains the covering by $C_x\cap K$ before introducing $J$, then gives the grouping formula and traces each piece to $L_{i(x)}$. A reader review should check whether the reason for keeping the original indices is clear before Chapter 6.
- The last section asks the reader to think of a topology as a collection of sets and to compare such collections by inclusion. The existence paragraph checks the common collection against the three axioms, and the proof checks the same axioms for the rectangle condition. This is the other passage where a reader review would be most informative.
- In Theorem 1.9, the fixed point $x$ and the varying point $y$ play different roles. The proof first covers $K$ with the $U_y$, then intersects the corresponding $V_y$ on the side of $x$. A first-time reader may need to pause at the switch from union to intersection. The last paragraph checks disjointness point by point.

## Guide and plan notes

- The guide's example uses Theorem 1.8 for compact closedness. That is plan ID 1.8 and manuscript Theorem 1.9. The guide could label its numbers as illustrative and remind writers to resolve planning references by Lean name. In this chapter the local compactness definition counts as an item, and the plan's standalone extraction of a finite subcover is absorbed into the definition of compactness. The table above gives the resulting numbers, including Proposition 1.12 for plan 1.11 and Proposition 1.13 for plan 1.12.
- The plan's 1.6 could say explicitly that the smaller set is closed in the ambient space. The Lean hypothesis is `IsClosed L` in `X`, and that is the form used in the prose. The paragraph for plan 1.11 could also say why $\operatorname{int} C_x\subseteq\operatorname{int}L$ after taking the finite union. Any open subset of $C_x$ is then an open subset of $L$.
- The plan gives the product criterion using product and induced topologies as inputs. For this reader, start with the two projections and explain the least-open-sets condition before proving the criterion, as in the draft. No additional numbered definition is needed for this passage.

## Verification

- **Source alignment and dependencies.** The main risks were mistaking the plan IDs for manuscript numbers, replacing the Mathlib local compactness axiom by a weaker formulation, and losing the original index type in the finite compact cover. I compared each numbered item against its source statement or the locally used Mathlib field, accounted for every layer 1 declaration, and checked the later Uses columns and call sites. In particular, Chapter 5 can cite 1.14 for multiplication and 1.8 for translates, Chapter 6 can cite 1.13 for finite subsums, Chapter 8 can cite 1.12 for compact neighborhoods inside open supersets, and Chapter 9 can cite 1.11 with the whole group as the open set. No statement mismatch remained in the textual comparison.
- **Proofs.** The delicate points are the matching indices in the Hausdorff proof, the passage from $K$ to the interior of the finite union, and grouping before applying any later bound. I checked that a selected $U_y$ has the corresponding $V_y$ in the intersection, that each selected interior is an open subset of $L$, and that each compact intersection lands in the term indexed by its original $i(x)$. I checked the empty family cases with the union and intersection conventions, and checked that both directions of the product criterion use only the factor axioms and the specified projection inverse images. No mathematical issue remained in that review.
- **Japanese and terminology.** The likely slips were treating neighborhoods as necessarily open, changing the meaning of the finite subcover through notation, and using undefined product vocabulary. I checked the terms where they are introduced, the TeX and reference conventions, and the correspondence between the glossary and the chapter. The readability uncertainties above are from author review.
- **Format.** `python3 checks/check_manuscript.py` exited with status 0 and printed `1 chapter file(s), 14 numbered item(s), 0 error(s)`. This checks formatting and numbered references. The Lean cross-check used the source text because no Lean build was available.
- **Length.** `wc -l manuscript/01-compactness.md` returned 196 Markdown source lines, including blank lines and div fences. This measure does not give the typeset page count.
