# Chapter 4 report

## Numbered items

| Item | Lean declaration | Correspondence |
|---|---|---|
| Definition 4.1 | `Haar.HasFiniteIntersections` | Every finite subfamily has an index in all its members, including the empty subfamily, which requires an index in the ambient set. |
| Definition 4.2 | `Haar.IsPointwiseCluster` | For every prescribed set of indices, finite set of coordinates, and positive tolerance, one index from that set satisfies all the strict error bounds. |
| Fact 4.3 | `zorn_subset_nonempty` | The set-inclusion form takes a starting member and an upper bound within the family for each nonempty chain, and returns a maximal member containing the starting one. |
| Lemma 4.4 | `Haar.exists_maximal_fip` | A family with the finite-intersection property is contained in a family maximal among all families with that property on the same ambient set. |
| Lemma 4.5 | `Haar.maximal_fip_rules` | The three clauses give upward closure, closure under finite intersections including the empty one, and membership of a set or its complement. |
| Theorem 4.6 | `Haar.exists_pointwise_cluster` | The same coordinate bounds `[0, b_j]` on the input and output accompany the existence of a cluster value along the given family. |

Definition 4.2 comes before the maximal-family construction so the alternating-pair example can show what the chapter will prove. Lemmas 4.4 and 4.5 are numbered because the final proof cites both. The statement of Zorn's lemma uses the same set-inclusion formulation as its named declaration. Function application, finite intersections, and closed-interval membership use ordinary mathematical notation for the same conditions, so the items need no Lean remarks.

## Unnumbered declarations in `Haar/Topology/Pointwise.lean`

| Declaration | Where its argument appears |
|---|---|
| `Haar.chain_union_fip` | The proof of Lemma 4.4 shows that a nonempty chain's union has the finite-intersection property, by induction placing the selected finite subfamily in one chain member. |
| `mem_of_meets_finite_intersections` (private, namespace `Haar`) | The first paragraph of the proof of Lemma 4.5 adjoins a set meeting every old finite intersection and applies maximality. |
| `exists_real_cluster` (private, namespace `Haar`) | The proof of Theorem 4.6 fixes a coordinate, takes a supremum of qualifying thresholds, and puts each strict error set in the maximal family. The last paragraph then uses those sets simultaneously. |

## Earlier results cited

None. The chapter repeats the empty-intersection convention from Chapter 1 and uses elementary set operations, induction, and real completeness. The Chapter 7 reference in the opening identifies the application. The interface preserves all three facts that application needs: finite intersection for the allowed sets of indices, a single witness for a finite simultaneous test, and the existence of a bounded cluster value.

## Reader passages to check

- The proof of Lemma 4.4 moves from indices to subsets of indices, families of those subsets, and a chain of families. The application of Zorn's lemma identifies its ambient set explicitly, and the induction spells out which family contains the selected sets. Tracking the levels through the union remains the most abstract step.
- The proof of Lemma 4.5 uses the contrapositive of the adjoining argument to find an intersection disjoint from a set. The reader has to connect that disjointness to the inclusion needed by upward closure.
- In Theorem 4.6, the supremum is taken over thresholds selected by membership of their index sets. The lower cutoff comes from belonging to the threshold set, while the upper cutoff comes from a complement. The displayed inequality makes the common effect of the two cutoffs explicit.

These are judgments from the author's read-through. Independent reader feedback remains unverified.

## Guidance and plan

- `DECOMPOSITION.md` describes the threshold supremum in the statement column for `exists_real_cluster`. The declaration actually asserts the existence of a value in the interval whose strict error sets belong to the maximal family. The supremum is the witness constructed by its proof. I would move that detail to the proof notes so the statement column reflects the declaration.
- I found no chapter-specific correction needed in `manuscript/GUIDE.md` or in the existing glossary rows. The new glossary entries are appended. The running text describes each admissible set of indices directly, since Definition 4.2 applies to arbitrary families of subsets.

## Verification

- `python3 checks/check_manuscript.py` exited with status 0 and printed `2 chapter file(s), 20 numbered item(s), 0 error(s)`.
- `wc -l manuscript/04-cluster-values.md` reported `97` lines, counting blank lines, display delimiters, and fenced divs.
- Lean correspondence was checked against the source text. The checker's output covers manuscript format and references.

| Part | Likely failure and check |
|---|---|
| Definitions and examples | The two index sets could be confused or the approximation could use a different index for each coordinate. I checked the quantifier order and verified that both one-coordinate tests of `(0,0)` succeed in the alternating example, while the combined test fails. I also checked that the empty finite subfamily forces the ambient index set to be nonempty. |
| Zorn's lemma and the extension | The upper bound might omit a chosen set or require proving the condition for an empty chain. I checked the nonempty-chain premise against the Lean application, the base case for an empty finite subfamily, both directions of comparability in the induction, and the starting member supplied by the given family. |
| Maximal-family rules | Joining a set could silently introduce an empty intersection. I checked the argument after removing the joined set, the empty intersection giving the full index set, and the order of the closure rules in the complement argument. |
| The real coordinate construction | A cutoff might give only a weak error bound, or the threshold set might lack a supremum. I checked that zero qualifies, that each qualifying threshold is at most the coordinate bound, and that the lower threshold and the upper complement give strict inequalities on both sides. The argument also covers a zero coordinate bound. |
| Final simultaneous test | Using different maximal families or forgetting the prescribed set of indices would lose the common witness. I checked that every error set lies in the same family and that the prescribed set is included even when the finite set of coordinates is empty. The construction also gives the empty function if the coordinate set is empty. |
| Numbering, earlier references, and glossary | Planning labels could be mistaken for chapter numbers, a private declaration could be exposed as a numbered item, or an existing term could be changed. I checked the six numbered statements against their declaration forms, accounted for the three remaining source declarations, verified reference kinds with the manuscript checker, and checked the glossary additions against the terminology used in the chapter. |

The checks found no outstanding mathematical or format issue.
