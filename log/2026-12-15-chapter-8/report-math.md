# Chapter 8 mathematics review

All four numbered statements agree with their Lean declarations under the manuscript’s established representations. All four proofs are correct and complete for the stated reader. I found two imprecisions, one in the preview of the section bound and one in the Lean correspondence notes. Both results needed by chapter 9 are available in usable form.

This is a source comparison. Where the comparison depends on Mathlib, I used my knowledge of its representations of \(\mathbb R_{\ge 0}\cup\{\infty\}\), Borel spaces, measures, and topological groups, including \(0\cdot\infty=0\), as corroborated by their use in the repository. For the two named Mathlib bridges specifically, `Set.mem_iUnion` turns membership in an indexed union into an existential, and `BorelSpace.measurable_eq` identifies the given measurable structure with `borel G`. Both uses can also be seen in the local sources. The manuscript checker reported 65 numbered items and zero errors. I did not compile Lean in this copy.

## Findings

### 1. Imprecise — the preview omits the smallness condition on \(W\)

Chapter 8, line 93.

> コンパクト集合 $K$ を分割して、各部分を開近傍 $W$ の左移動 $c_iW$ に収める。その部分と、近傍 $V$ に含まれるコンパクト集合 $Q$ の左移動 $c_iQ$ で長方形を作る。同じ $c_i$ を使うと、$y$ における断面を一つの左移動 $yV$ の中に収められる。

The last sentence can be read as saying that a common center and \(Q\subseteq V\) suffice. In the additive group \(\mathbb R\), take one cell \(K=\{0,2\}\) with center \(0\), \(W=(-3,3)\), \(Q=\{0\}\), and \(V=(-1,1)\). Then \(S_0=K\) lies outside \(0+V\) at \(2\). State in the preview that \(W\) is chosen symmetric with \(WQ\subseteq V\), and that \(V\) is symmetric. With these conditions the displayed proof of 8.3 already supplies the section bound.

### 2. Imprecise — the Lean notes leave part of the measure correspondence implicit

Chapter 8, lines 68, 88, 137 and 196, respectively.

> Lean では、番号を `Fin n` で表し、断面を番号 $i$ と $y\in F_i$ の証明にわたる二重の和集合で書く。`Set.mem_iUnion` を二度使うと、$x$ がこの和集合に属する条件は本文の断面に属する条件と一致する。

> Lean では、`BorelSpace.measurable_eq` により、正則左 Haar 測度の条件に現れる可測集合を本文の Borel 集合と同定する。

> Lean では、$K$ を `Haar.CompactSet G` の要素として受け取り、`Subtype.val` で取り出した集合について包含関係と測度の値を述べる。

> Lean では、$K,L$ を `Haar.CompactSet G` の要素として受け取り、`Subtype.val` で取り出した二つの集合について等式を述べる。

The named bridges do what the notes say. For 8.1, applying `Set.mem_iUnion` twice gives \(\exists i:\mathrm{Fin}(n),\,\exists h:y\in F_i,\ x\in E_i\), which is exactly the manuscript’s section membership. For 8.2, the Borel equality identifies the domains of measurable values. For 8.3 and 8.4, `Subtype.val` extracts the set from its compactness proof as claimed.

The notes leave an additional representation difference for the reader to reconstruct. Lean measures have values on all subsets, while Definition 2.16 gives values only on measurable sets. Definition 2.16’s Lean note supplies the two-way correspondence by restriction, existence via `Haar.exists_measure_of_measurable_values`, and extensionality via `Haar.measure_ext_on_measurable`. Every value in the statements of 8.1–8.4 is measurable in the relevant structure. In 8.2–8.4 the identification also goes through Definition 5.15’s Borel correspondence for the regular Haar hypotheses. To make the notes complete under GUIDE §3, add a short reference to the note at 2.16 in 8.1, and to the note at 5.15 in 8.2–8.4. For the compactness predicate, the existing bridge at Definition 1.3 applies to the set and proof packaged in `Haar.CompactSet G`.

## Numbered items and proofs

| Check | Main risk and what I checked |
| --- | --- |
| **8.1 statement** — `Haar.finite_rectangle_bound` | Checked that the disjointness is only on the left, that both side families and \(O\) are measurable, that each \(F_i\subseteq O\), and that the section bound is required for every \(y\in O\). The index set and extended-real conclusion match. |
| **8.1 proof** | Checked that finite additivity applies to the selected cells and left sides, that reindexing counts each \((i,P)\) once, and that empty cells contribute zero even when the inner sum is infinite. If \(n=0\), the sole pattern is \(\varnothing\), its cell is \(O\), and the section and rectangle sum are empty. If \(O=\varnothing\), all right sides and cells are empty. |
| **8.2 statement** — `Haar.regular_positive_open` | Checked that the regular measure is on the Borel structure of a Hausdorff topological group and that the open set is nonempty. The conclusion is strict positivity and can include infinite mass. |
| **8.2 proof** | Checked that nonzero mass yields positive mass of \(G\) and then a compact of positive finite mass. The finite cover estimate permits overlap, and the preimage formula uses the inverse left translation. The cover of this compact cannot be empty. |
| **8.3 statement** — `Haar.compact_open_mass_bound` | Checked the order of \(KV\), the openness of \(O\), all three conditions in `SymmetricOpenOne V`, and the placement of \(\mu,\nu\) in the inequality. Local compactness is unnecessary here and is absent from both statements. |
| **8.3 proof** | Checked that the first-index partition works with repeated centers, that the noncommutative computation gives \(x^{-1}y=w^{-1}q\) and then \(x\in yV\), and that the inner supremum uses a finite factor and handles the zero factor directly. For \(K=\varnothing\) the centered cover can have zero indices. For \(Q=\varnothing\) all right sides and sections are empty. |
| **8.4 statement** — `Haar.compact_cross_mass` | Checked local compactness, Hausdorffness, the two regular measures, and universal quantification over both compact sets. The product equality has the same measure order and factors as the declaration. |
| **8.4 proof** | Checked that the same neighborhood works in both inequalities and has finite positive mass for both measures. The two compact-interior families are nonempty and cofinal among open supersets, with finite interior masses. The proof handles zero coefficients before taking both infima and also applies to empty compacts. |

## Unnumbered mathematics

- The rectangle and section definitions use the set-theoretic product and union. The section identity follows by testing membership of \((x,y)\). Equal right-side membership patterns give equal sections. The counting example has eight pairs by either calculation. The counting measure on a finite set is justified by the finite counting argument already given in chapter 5.
- The partition convention is pairwise disjointness for distinct indices with union equal to the indicated set. Repeated empty pieces are allowed. Repeated nonempty left sides in 8.1 are excluded by disjointness. Repeated right sides are allowed and can only make additional patterns unrealized. \(D_P\) agrees with the local `rectanglePatternCell` definition and its complement-of-the-bad-union formula. Empty unions use the convention from chapter 1. Equivalently, an empty intersection of constraints in a pattern imposes no restriction on \(O\).
- The unnumbered positive-compact assertion, image invariance, first-index cells, and fixed-\(Q\) bound agree with the corresponding supporting steps in Lean. In particular, when translates repeat, the earlier index wins and the later cell is empty. The section inclusion in the proof uses exactly the two symmetry conditions and the product containment discussed in finding 1.
- For the cross bound (1), the product rearrangement is in the nonnegative extended reals, where a zero factor annihilates even an infinite factor. Only the finite positive neighborhood product is cancelled, using the reciprocal argument in the proof of 2.6. The general empty-intersection convention needed by the prior thickening result is explicit in chapter 1 and handled in the proof of 5.12. The intersection used in chapter 8 itself has three factors and contains \(1\).
- For \(\mathcal C(A)\), every \(\operatorname{int} C\) is open and Borel, and \(A,C\) are Borel by compactness and Hausdorffness. Theorem 1.12 gives an interior inside every open superset of \(A\), including when \(A=\varnothing\). The two comparisons establish the infimum formula. In (2), the zero coefficient is valid because at least one index exists. Swapping the measures gives the reverse inequality in 8.4.

## Earlier citations and later use

I checked the references against the finished manuscript numbers and the steps where they are applied.

| Proof | Earlier citations checked |
| --- | --- |
| **8.1** | Definition 2.7 for complements and the empty set, 2.8 for finite unions, 2.9 for differences, 2.17 for finite additivity. |
| **8.2** | 2.13–2.14 for Borel sets, 2.18–2.19 for monotonicity and the finite cover bound, 5.3 and 5.6 for translates, 5.8 for an uncentered finite cover, Definition 5.15 for the measure conditions. |
| **8.3** | 2.6 for scaling a supremum, 2.8–2.10 for the cells, 2.13–2.14 for Borel sets, 2.17–2.18 for finite additivity and monotonicity, 5.3 and 5.6–5.7 for translates, 5.9 for centers in \(K\), 5.13 for left thickening, Definition 5.15 for left invariance and regularity, and 8.1 for the rectangle estimate. |
| **8.4** | 1.11 for a compact neighborhood of \(1\), 1.12 for the compact-interior families, 2.6 for scaling and the reciprocal argument, 2.13–2.14 and 2.18 for the Borel comparisons, 5.11 for the small square, 5.12 for right thickening, 8.2 for positivity, and 8.3 for the two comparisons. The regularity formulas and compact finiteness are the conditions in Definition 5.15. |

The layer 9 “Uses” column names two layer 8 results, both for plan item 9.4. Plan 8.2 remains manuscript Lemma 8.2 and gives positive mass to the nonempty interior of a compact neighborhood \(L\) of \(1\) for each measure. By monotonicity and compact finiteness, \(0<\mu(L),\nu(L)<\infty\). Plan 8.5 is manuscript Theorem 8.4 and gives the cross equality for any compact \(K\) with this fixed \(L\), yielding \(\nu(K)=(\nu(L)/\mu(L))\mu(K)\). This is the hypothesis needed by plan 9.3 to propagate proportionality to the Borel measures. The same two layer 8 calls appear in `Haar/Basic.lean`.
