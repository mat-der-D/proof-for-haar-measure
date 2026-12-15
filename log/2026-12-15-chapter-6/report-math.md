# Chapter 6 mathematics review

All nine numbered statements match their Lean declarations in mathematical content. The proof of 6.5 has one gap under the stated prerequisites. It passes from a separate existence claim at each index to a simultaneous choice of open supersets. Zorn’s lemma, already stated in Chapter 4, supplies the missing step. The other proofs pass. Three points of precision concern the scope of the unnumbered regularity definition and the Lean notes for 6.6 and 6.9. Every result of Chapter 6 used in the later layers is available.

I compared the draft with the local Lean sources and the finished chapters. For Mathlib, I relied on the usual meanings of `T2Space`, `LocallyCompactSpace`, `IsOpen`, `Disjoint`, `ℝ≥0`, `ℝ≥0∞`, `iSup`, `iInf`, `∑'`, `OuterMeasure`, `Measure`, and `BorelSpace`, and on how their fields and lemmas are used in the local proofs. The Mathlib declaration sources are absent from this copy. This is a source comparison without a Lean build.

## Findings

### 6.5 proof, lines 100–106 — gap

> 任意の実数 $\varepsilon>0$ を取る。各 $i\in\mathbb N$ について $\delta_i=\varepsilon 2^{-i-1}$ とおく。$\delta_i>0$ なので、$m^*(A_i)<m^*(A_i)+\delta_i$ である。よって $A_i$ を含む開集合 $U_i$ で
> $$
> b(U_i)<m^*(A_i)+\delta_i
> $$
> を満たすものが取れる。もしそのような $U_i$ がなければ、$m^*(A_i)+\delta_i$ が定義 6.3 の下限を取る族の下界となり、下限より大きいことに反する。
>
> $\bigcup_i U_i$ は $\bigcup_i A_i$ を含む開集合である。定義 6.3 と命題 6.4 により、

The infimum argument proves that each index has an admissible open superset. The next paragraph needs one sequence of such supersets, which requires a choice step. Lean makes it at `CompactContent.lean:177` with `choose` in a classical proof. The manuscript needs to derive that step from Chapter 4’s statement of Zorn’s lemma for the reader’s stated prerequisites.

**Fix.** After the infimum argument, apply Fact 4.3 to the graphs of partial selections of admissible open supersets, ordered by inclusion. The empty graph is a starting element. The union of a nonempty chain is a partial selection because any two graphs in the chain agree wherever both assign a value. If a maximal graph omits an index, the existence claim just proved supplies one pair to add at that index. The maximal graph therefore gives the required sequence.

### 6.6, lines 123–127 — imprecise Lean correspondence

> 局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ から、外測度 $m$ を
> $$
> m(A)=m^*(A)\qquad(A\subseteq X)
> $$
> で定める。

The defining equation is correct. The item needs a Lean note identifying this equation with the evaluation of the bundled `OuterMeasure`. The declaration assigns `outerValue` to `measureOf` and supplies the three fields matching Definition 3.1. The `change` in the proof of `outerMeasure_apply_open` uses this definitional equality.

**Fix.** Add a short Lean note after the proof naming `OuterMeasure.measureOf` and explaining that evaluation at $A$ uses that field, so the displayed equation holds by definition.

### Regular Borel measure, line 178 — imprecise scope

> 定義 5.15 では、コンパクト集合上で有限であることと、二つの正則性を条件に挙げた。本章では、コンパクト集合上で有限であり、Borel 集合上で外正則かつ開集合上で内正則である Borel 測度を **正則 Borel 測度** という。

Definition 5.15 places these conditions on a Hausdorff topological group. The new definition leaves its ambient separation hypothesis implicit, although the chapter begins with content on arbitrary spaces. On an indiscrete two-point space a singleton is compact and the only Borel sets are the empty set and the whole space. Definition 2.16 then leaves the singleton’s measure undefined. Theorem 6.9 supplies Hausdorffness explicitly, so its uses of compact-set values are valid.

**Fix.** State the unnumbered definition for a Hausdorff space and point to Lemmas 2.13 and 2.14 for the domains of the open- and compact-set evaluations.

### 6.9 Lean note, line 221 — imprecise bridge

> Lean では、`BorelSpace.measurable_eq` により可測集合と Borel 集合が一致し、測度が可測集合上の値で決まることは `Haar.measure_ext_on_measurable` が示す。コンパクト集合と内容の値は定義 6.1 の注の形で扱い、二つの正則性の式では定義 6.2 と定義 6.3 の注と同じく、条件の証明も添字に取る。

`BorelSpace.measurable_eq` supplies the stated identification, and `Haar.measure_ext_on_measurable` supplies uniqueness from the measurable values. Packaging a manuscript Borel measure as a Lean measure that evaluates on all sets uses the separate construction bridge in Definition 2.16’s note. The remark also leaves the two ways compact sets occur implicit. Condition 2 uses a bundled `CompactSet`. Condition 4 starts with an ordinary set and takes compactness as a separate proof index, along with the inclusion proof.

**Fix.** Refer to Definition 2.16’s Lean note, naming `Haar.exists_measure_of_measurable_values` for packaging and retaining the extensionality reference. Specify the bundled index for condition 2 and the set and proof indices for conditions 3 and 4. The `iInf_le`/`le_iInf` and `le_iSup`/`iSup_le` arguments in the earlier notes give exactly the required bounds when applied at every index.

## Numbered statements

| Item and declaration | Result and main check |
| --- | --- |
| 6.1 `Haar.CompactContent` | Pass. An arbitrary topological space suffices. The domain is all compact sets and the four fields are zero, monotonicity, binary subadditivity and disjoint binary additivity. `Haar.CompactSet` is the subtype in the note to 1.11. The `ENNReal.coe_add`, `ENNReal.coe_le_coe` and `ENNReal.coe_lt_top` references supply the stated arithmetic, order and finiteness bridges. |
| 6.2 `Haar.CompactContent.openValue` | Pass. The argument may be any subset. An admissible compact test contributes its coerced content. An inadmissible test contributes $0$, the least extended value, from the empty proof index. The named bound lemmas bridge both directions. |
| 6.3 `Haar.CompactContent.outerValue` | Pass. The input may be any subset. An open superset contributes its cost, and a failed proof condition gives $\infty$, the greatest extended value. The named bound lemmas bridge both directions. |
| 6.4 `Haar.CompactContent.openValue_subadditive` | Pass. Both require local compactness, Hausdorffness and openness at every natural-number index. Both give the same inequality with no disjointness condition, using the sum of 2.1. |
| 6.5 `Haar.CompactContent.outerValue_subadditive` | Statement passes. Both use the same space hypotheses and arbitrary natural-number sequences of subsets, with no openness or disjointness condition. |
| 6.6 `Haar.CompactContent.outerMeasure` | Definition passes mathematically. With the same space hypotheses, Lean assigns precisely $m^*$ to the value field, and `iUnion_nat` uses the disjoint-sequence condition verified in the manuscript. See the correspondence finding above. |
| 6.7 `Haar.CompactContent.outerMeasure_apply_open` | Pass. Both assert agreement on every open set under the same space hypotheses, including when the common value is infinite. |
| 6.8 `Haar.CompactContent.opens_split` | Pass. `Haar.SplitsOuter` is exactly Definition 3.3, with equality for every test subset. The openness hypothesis is on the cutting set, and the test set is arbitrary. |
| 6.9 `Haar.CompactContent.exists_regular_extension` | Statement passes. The Borel structure is the manuscript’s given domain. One measure satisfies all four conditions simultaneously. In particular the compact comparison is a lower bound and a finite upper bound, and the last formula is quantified over opens. See the bridge finding above. |

## Proofs and unnumbered claims

| Passage | Result and main check |
| --- | --- |
| Opening and setup, lines 3–50 | Pass. The compact values used in the four laws are defined by 1.4 and 1.5. The empty compact is a candidate for every $b(B)$, and $X$ is an open candidate for every $m^*(A)$, even if $X$ is empty. Chapter 2 supplies the extended-real bounds. |
| Real-line example, lines 53–57 | Pass. An infinite subset of the distinct $1/n$ has points arbitrarily close to $0$, so closedness from 1.9 forces $0$ into any compact with content $1$. This gives disjoint additivity, including when one compact is empty. The compact intervals come from Chapter 1. For each open neighborhood of $0$, one such interval gives $b(U)=1$, whereas $[0,0]$ has content $0$. |
| 6.4 proof and finite-union claim | Pass. Induction uses 6.1 and compactness of the residual finite union from 1.6, with both sides zero for the empty index set. Theorem 1.13 merges repeated occurrences of an original cover index into one compact piece, so summing over $J$ charges each index once. Distinct indices carrying equal open sets cause no problem. Theorem 2.1 bounds the selected finite sum, and taking the supremum gives the result. |
| 6.5 proof apart from the choice step | Pass. The infinite-$S$ case is immediate and singleton subsums make each term finite in the remaining case. The strict-infimum approximation, the union inclusion and openness, the telescoping error budget including $n=0$, and the passage to the supremum by 2.3 are valid. The final strict intermediate value works with both a finite union value and an infinite one. Repeated $A_i$ are allowed. |
| 6.6 proof | Pass. The only compact subset of the empty set is the empty compact. Using the empty open superset gives zero, and inclusion reverses the inclusion of open-superset families, giving the claimed monotonicity of the infima. The general subadditivity statement of 6.5 implies the disjoint version in 3.1. |
| 6.7 proof | Pass. The comparison open set may be $U$ itself, and inclusion of compact test families gives $b(U)\le b(V)$ for every open superset $V$. The two bounds work for $U=\varnothing$, for $U=X$ and for infinite values. |
| Lead-in to 6.8 and proof | Pass. The potentially difficult direction is the lower bound on $m(A)$ for the split sum. Theorem 1.9 makes $W\setminus K$ open, and $K\subseteq W\cap U$ gives the needed containment of $A\setminus U$. Each $K\cup J$ is a compact subset of $W$ by 1.5 and has additive content by 6.1. Both compact suprema satisfy 2.5’s nonempty-index hypothesis even for $W\cap U=\varnothing$ or $W\setminus K=\varnothing$. The proof uses addition of extended values and infimum bounds, with no subtraction of infinities. Lemma 3.4 completes the argument. |
| 6.9 proof | Pass. Theorems 3.6, 2.12 and 3.7 give the Borel restriction in order. Each compact is Borel by 2.14. It tests every open superset itself, and 1.12 gives a finite bound using one compact neighborhood, including for the empty compact. Open sets are Borel by 2.13. Replacing $b(U)$ by $\mu(U)$ gives outer regularity, and the two inequalities from the compact lower bound and 2.18 give inner regularity, including for empty opens or opens of infinite mass. |

The countable subadditivity propositions are about sequences, as in Lean. For a finite or empty indexed family, extension by empty sets gives the corresponding inequality, using the empty values proved in 6.6 and the finite-support identity in 2.4. Intersections in Chapter 6 are binary. The empty finite intersection in the compact-closedness argument inherited from Chapter 1 is $X$, as specified there.

## Later uses and references

| Later layer | Chapter 6 result available in the draft |
| --- | --- |
| 7.8 and 7.9 | Definition 6.1 gives the finite nonnegative codomain and every content law needed to construct the normalized content and define its left invariance. |
| Layer 8 | No direct Chapter 6 entry in the Uses column. The regular Haar hypotheses come from Chapter 5. |
| 9.1a | Definition 6.2 gives $b(B)$ for every subset, so the translation reindexing is available on arbitrary sets. |
| 9.1 | Definition 6.3 gives $m^*(A)$ for every subset. The plan calls this definition 6.4 and calls the subadditivity result 6.3. The manuscript numbers are 6.3 for the definition and 6.4 for subadditivity. |
| 9.2 | Theorem 6.9 gives agreement on both Borel sets in the invariance calculation, the compact lower bound needed for nonzero mass, and the compact finiteness and two regularity formulas of Definition 5.15. |

All explicit references to earlier results point to the right numbers and kinds. The Chapter 1 references are to 1.4, 1.5, 1.6, 1.9, the Lean note to 1.11, 1.12 and 1.13. Those to Chapter 2 are to 2.1, 2.3, 2.5, 2.12, 2.13, 2.14 and 2.18. Chapter 3 supplies 3.1, 3.4, 3.6 and 3.7, and Chapter 5 supplies 5.15. The internal numbered references also agree with their uses. The local manuscript checker reported 70 numbered items across six chapters and zero format or reference errors.
