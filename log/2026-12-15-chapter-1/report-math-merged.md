# Chapter 1 mathematical review

All 14 numbered items agree mathematically with their Lean declarations, and all 12 numbered proofs are complete for the reader specified in `CONCEPT.md` §3. Every layer 1 result named in the later Uses columns is available in the chapter. I found one imprecision in the explanation of the correspondence with Lean.

The review uses the Lean source in this copy and my knowledge of Mathlib for its imported definitions and instances. In particular, the checks use Mathlib's open-set axioms for `TopologicalSpace`, its complement definition of `IsClosed`, its open-preimage definition of `Continuous`, the open-neighborhood characterization of `T2Space`, the filter definition of `IsCompact`, the neighborhood basis of compact sets in `LocallyCompactSpace`, and the product topology instance. The local code exposes the relevant fields and bridges. This was a source review.

## Finding

**Imprecise — the Lean representation of the product topology is left implicit** (`manuscript/01-compactness.md`, lines 217 and 220).

> この条件を満たす位相を、開集合の族の包含関係で比べる。そうしたどの位相にも含まれるものを **直積位相** という。

> $W\subseteq X\times Y$ が直積位相の開集合であるための必要十分条件は、$W$ の各点が $W$ に含まれる開長方形に属することである。

The manuscript specifies the product topology by a minimum among topologies making the two projections continuous. The proof of `Haar.open_prod_basis` unfolds Mathlib's product instance as the infimum of the two topologies induced by the projections (`Haar/Topology/Compact.lean`, lines 379–381). The two specifications give the same topology. The chapter proves which sets are open in its topology, and the Lean declaration proves the same open-rectangle criterion for Mathlib's instance. The text leaves this identification to the reader. Add a short remark naming `Haar.open_prod_basis` as the bridge and explaining that the two topologies have the same open sets by the criterion. When stating the minimum, say explicitly that it is taken among the topologies making both projections continuous.

## Numbered items and proofs

| Item and declaration | Statement check | Proof check |
| --- | --- | --- |
| 1.1 `Haar.open_finset_inter` | Pass. Openness is required only at the indices in the finite set, as in Lean. | Pass. The zero-index intersection is the open set $X$. The induction uses only the binary intersection axiom. |
| 1.2 `Haar.isOpen_of_open_subsets` | Pass. The existential open neighborhood may depend on the point, and it must lie inside $A$. | Pass. The union gives both inclusions and is open even when $A$ is empty. |
| 1.3 `IsCompact` | Pass. The open-cover definition allows repeated members and finite selections of size zero. The remark correctly distinguishes the sources of the two implications. | Definition. `Haar.compact_iff_openCover` gives both directions for index types in the universe of $X$. The reverse direction uses a cover indexed by the subtype $K$, so that universe suffices. `Haar.compact_subcover` gives the forward direction with an independent index universe. |
| 1.4 `Haar.compact_empty` | Pass. Compactness of the empty set is unconditional in an arbitrary topological space. | Pass. The empty selection covers the empty set even when the original index set is empty. |
| 1.5 `Haar.compact_union` | Pass. Two compact subsets of the same space suffice. | Pass. Apply compactness twice to the same cover and unite the finite index sets. Overlapping selections and empty sets cause no issue. |
| 1.6 `Haar.compact_finset_union` | Pass. Only the selected members have to be compact. | Pass. Lemma 1.4 handles the empty selection and Lemma 1.5 handles the induction step. Distinct indices can represent the same set. |
| 1.7 `Haar.compact_inter_closed` | Pass. Closedness is in the ambient space, with no separation assumption. | Pass. The extra index is fresh even if its open set already occurs. Removing it preserves coverage of $K\cap A$, including when the original cover is empty. |
| 1.8 `Haar.compact_image` | Pass. The map is continuous on its stated domain and is otherwise arbitrary. | Pass. The pullbacks form an ambient open cover of $K$. The same selected indices cover the image, including for empty $K$ or coinciding pullbacks. |
| 1.9 `Haar.compact_isClosed` | Pass. The text's Hausdorff axiom is Mathlib's `T2Space` condition. | Pass. The cover is indexed by pairs so the selected opens keep their partners. For an empty selection $V_*=X$, and when $K=X$ there is no exterior point to check. |
| 1.10 `LocallyCompactSpace` | Pass. Every neighborhood $N$ of every point admits a compact neighborhood $C\subseteq N$. The definition imposes no separation condition. | Definition. The cited `Haar.mem_nhds_iff_open_subset` applies to both $N$ and $C$ in the class field. The compactness condition uses the bridge in 1.3. |
| 1.11 `Haar.compact_nhds_inside_open` | Pass. The two hypotheses on $x,U$ and the two conditions on the witness agree. The remark explains the bundled witness. | Pass. The open set $U$ is itself a neighborhood. The previously proved neighborhood–interior equivalence yields $x\in\operatorname{int} C$. |
| 1.12 `Haar.compact_inside_open` | Pass. Local compactness suffices, and the remark correctly accounts for the bundled witness and the extra inclusion via `Haar.interior_subset`. | Pass. Each selected interior is open and contained in the finite union $L$. The definition of interior gives its inclusion in $\operatorname{int} L$. When $K$ is empty one can take $L=\varnothing$. |
| 1.13 `Haar.finite_compact_cover` | Pass. Both space assumptions are present. The witness family is defined on all of $I$, and the statement imposes compactness and containment only on the selected indices. | Pass. Closedness of $K$ makes every $C_j\cap K$ compact. Grouping by the original index preserves the two inclusions proving equality. Repeated indices, equal covering opens, and $I$ or $K$ empty are all allowed. |
| 1.14 `Haar.open_prod_basis` | Pass mathematically. Both directions give the same pointwise test with open factors, with the representation issue above. | Pass. The rectangle identity gives binary intersection closure, arbitrary unions include the empty union, and the projection strips give continuity. Minimality and the equivalence follow, including for empty factors. |

## Definitions, examples, and unnumbered steps

- **Set operations and topology.** The indexed union and intersection use existential and universal membership, respectively. Their empty cases are $\varnothing$ and the ambient $X$. The three topology axioms give the empty open by the empty union and agree with the Mathlib fields visible in the local source. A closed set is defined relative to its ambient complement.
- **Neighborhoods, interior, and continuity.** The neighborhood definition permits a nonopen superset of an open neighborhood. The union definition makes the interior open and contained in the original set, gives equality for an open set, and proves the pointwise equivalence with being a neighborhood. The metric continuity argument uses the reader's open-ball criterion in both directions. The use of $V$ there refers to the open sets quantified over in the preceding definition.
- **Open covers and intervals.** A cover need only contain $K$ in its union. The metric sequential-compactness equivalence is correct and is unused by the proofs. In the bisection argument, nesting guarantees every left endpoint is at most every right endpoint. The supremum is in every interval, and an interval of sufficiently small length containing it lies in the chosen open neighborhood. A degenerate interval is covered by a single member. If reversed endpoints are allowed in the interval notation, the resulting empty set has the empty subcover directly.
- **Hausdorff separation and the two-point example.** The metric balls use strict inequalities and the triangle inequality. The listed opens in the example satisfy the axioms, including the empty union. Every singleton is compact by selecting one covering set, and the complement of $\{1\}$ in the example is indeed nonopen.
- **Compact neighborhoods and the real-line example.** A compact neighborhood is allowed to contain an open neighborhood without itself being open. Taking $0<s<r$ puts the whole closed interval inside the original neighborhood and the point in that interval's interior.
- **Product vocabulary.** The two projection preimages are precisely the two kinds of strips, and the intersection of such strips is an open rectangle in any topology making both projections continuous. The rectangle argument uses only the topology axioms and coordinatewise set membership.

## Coverage of the later Uses columns

The first two columns use planning IDs from `DECOMPOSITION.md`. The last column gives the chapter's item numbers or passages.

| Layer 1 planning ID and input | Later Uses rows | Where supplied in chapter 1 |
| --- | --- | --- |
| 1.3 `compact_subcover` | 5.7, 5.7a, 5.9b | Definition 1.3 gives finite subcovers directly. |
| 1.4 `compact_empty` | 6.1, 6.8a | Lemma 1.4. |
| 1.5 `compact_union` | 6.1, 6.8b, 7.3c, 7.3e | Lemma 1.5. |
| 1.5a `compact_finset_union` | 6.3a | Lemma 1.6. |
| 1.7 `compact_image` | 5.5 | Lemma 1.8. |
| 1.7a `isOpen_of_open_subsets` | 5.4a | Lemma 1.2. |
| 1.7b `open_finset_inter` | 5.9b, 7.7 | Lemma 1.1 includes the empty intersection case. |
| 1.8 `compact_isClosed` | 2.6, 5.11, 6.8 | Theorem 1.9. |
| 1.9 `CompactSet` | 5.6, 6.1, 9.1a, 9.2, 9.3 | Definition 1.3 supplies the ordinary compact subsets used on paper. The remark after Lemma 1.11 explains the Lean bundle. |
| 1.9a `isOpen_interior` | 5.7, 6.9b, 8.5a, 8.5b, 8.5d, 9.4 | Interior paragraph before the continuity definition. |
| 1.9b `interior_subset` | 5.7, 6.9b, 7.6b, 8.5a, 8.5b, 8.5d, 9.4 | Same interior paragraph. |
| 1.9c `subset_interior_of_isOpen` | 7.6a, 8.2 | Same paragraph gives equality for open sets. |
| 1.10 `compact_nhds_inside_open` | 8.5a, 9.2, 9.4 | Lemma 1.11, also applicable with the whole space as the open set. |
| 1.11 `compact_inside_open` | 6.9b, 8.5b, 8.5c | Theorem 1.12 gives the needed interiors inside arbitrary open supersets. |
| 1.12 `finite_compact_cover` | 6.3 | Theorem 1.13 supplies one compact piece per selected original index, as required to bound the content by a finite subsum. |
| 1.14 `open_prod_basis` | 5.4d | Lemma 1.14 gives the open rectangles required for the multiplication preimage. |

Layers 3 and 4 have no direct layer 1 entries in their Uses columns. Layer 4 uses the chapter's convention that the empty intersection is the whole ambient set.
