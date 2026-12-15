# Mathematics review of chapter 4

**No findings.** All six numbered items match their Lean declarations, and all three proofs are correct and complete for the stated reader. The chapter supplies all the layer 4 results used later.

This is a source review. I used the standard Mathlib meanings of `Finset`, `IsChain`, `Maximal` and `Set.Icc`. For `zorn_subset_nonempty`, I used my knowledge of its Mathlib statement and cross-checked its argument and result shapes against the application in `Haar/Topology/Pointwise.lean:49–56`. Mathlib source was unavailable in this copy.

## Numbered items

| Item | Check |
| --- | --- |
| 4.1 `Haar.HasFiniteIntersections` | Pass. The finite subfamily is a `Finset` of subsets whose members all belong to the given family. 「空の部分族も許し、その共通部分は $I$ とする。」 agrees with the Lean requirement for the empty `Finset`, which still requires an index in $I$. |
| 4.2 `Haar.IsPointwiseCluster` | Pass. The tail, finite coordinate set and positive tolerance are all quantified before the witness. One index in that tail must pass every strict error test. With no tails the predicate is vacuous. With an empty coordinate set, a prescribed tail still needs an index. |
| 4.3 `zorn_subset_nonempty` | Pass. The nonempty-chain hypothesis, upper bound inside the given family, starting member and maximal extension all match. Mathlib’s `IsChain` tests distinct members, and an equal pair is comparable by reflexivity of inclusion. The starting member is itself an upper bound for the empty chain. |
| 4.4 `Haar.exists_maximal_fip` | Pass. The conclusion gives an extension that has the finite-intersection property and is maximal among all families with that property. Lean’s reverse inclusion for a qualifying larger family gives the stated equality by antisymmetry. |
| 4.5 `Haar.maximal_fip_rules` | Pass. All three conclusions match. Finite-intersection closure includes the empty subfamily, and the complement is relative to $I$. 「少なくとも一方」 matches Lean’s disjunction. |
| 4.6 `Haar.exists_pointwise_cluster` | Pass. The bounds are uniform in the index and may vary with the coordinate. `Set.Icc 0 (bound j)` gives both inclusive inequalities for the input and for the output. The same output map satisfies 4.2. |

The Lean notation in these items expresses the same mathematical conditions as the text. No item relies on a separate bridge declaration.

## Proofs and supporting claims

- **4.4 proof.** Pass. The union bounds the nonempty chain. The induction puts each finite subfamily of the union inside one chain member, including the empty subfamily by choosing any chain member. The original family belongs to the poset even when it is empty, provided it satisfies 4.1.
- **4.5 proof.** Pass. The adjoining argument works whether or not the tested finite subfamily contains the adjoined set. For closure under intersection it tests the union of two finite subfamilies, with overlaps allowed. The contrapositive gives a finite intersection disjoint from the rejected set, and upward closure then supplies its complement. Taking the empty intersection gives $I$.
- **4.6 proof.** Pass. The threshold set contains zero, and each qualifying threshold is bounded above using a singleton test. The strict error bound comes from a threshold above $h(j)-\varepsilon$ and the complement of the test at $h(j)+\varepsilon$. Each supremum determines its coordinate in the same maximal family. The final finite intersection retains the tail even for an empty coordinate set. Repeated tests, including a test equal to the tail, leave the intersection unchanged. If $J$ is empty, the construction gives the empty map.

The definitions of chain, upper bound and maximality in line 35 are correct for inclusion. The unnumbered claims about the empty subfamily and the natural-number tails follow directly from 4.1. An empty member would fail the singleton test. The even–odd example correctly distinguishes passing one coordinate test at a time from passing both at one index. The proofs require only elementary set operations, ordinary classical logic, induction, real least upper bounds and the stated Zorn fact. Chapter 1 already gives the empty-intersection convention, and 4.1 restates it.

## Later uses and citations

| Later use in `DECOMPOSITION.md` | Manuscript result to cite |
| --- | --- |
| 7.7 `neighborhood_tails_fip` | Definition 4.1. Its empty-subfamily case is covered in the later construction by taking the whole group as the intersection of no neighborhoods. |
| 7.8e `cluster_comparisons` and 7.8 `normalized_cluster_laws` | Definition 4.2. It supplies one index from the prescribed tail for the finite set of coordinates needed on both sides of a comparison. The planning ID 4.5 denotes manuscript definition 4.2. |
| 7.10 `exists_normalizedContent` | Theorem 4.6. The coordinate bound is $N(K,K_0)$, and the conclusion provides nonnegative coordinates and the cluster predicate used by 7.8. |

These are all the direct layer 4 dependencies in the later Uses columns. Within chapter 4, 「事実 4.3」, 「補題 4.4」, 「補題 4.5」 and 「定義 4.2」 each identify the correct item and kind. The references to parts 1, 2 and 3 of 4.5 also match the rules being used. Chapter 4 contains no numbered citations to an earlier chapter.
