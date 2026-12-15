# Chapter 7 mathematics review

All five proofs are mathematically sound and use results available at the point of use. The chapter supplies both layer 7 results needed later. I found three imprecisions, two in the Lean correspondence notes and one in the description of repeated test coordinates.

I compared the draft with the local Lean source by inspection. Mathlib is absent from this copy. I used the standard Mathlib meanings of `Finset`, `IsTopologicalGroup`, `T2Space`, the natural-number infimum, the real coercions and division, and `Set.Icc`. The local proof of `coverNumber_attained` also shows how `Nat.sInf_def` is used. I checked compactness against the local bridge cited in Definition 1.3. Lean was not run. [Chapter draft](manuscript/07-covering-numbers.md) · [Lean source](Haar/Construction/Covering.lean)

## Findings

### 7.1, Lean note (line 14) — imprecise

> Lean では、可能な個数の集合に自然数の下限 `sInf` を取る。有限被覆がある場合にこの下限が最小値になることを `Nat.sInf_def` が示す。

The bridge works when a finite cover exists. `Nat.sInf_def` rewrites the infimum of the nonempty set of sizes to `Nat.find`, and `Nat.find_spec` and `Nat.find_min'` give attainment and minimality. The note omits the other case. The manuscript leaves $N(K,U)$ undefined if there is no finite cover, while Lean assigns `sInf ∅ = 0` in ℕ. For example, a nonempty $K$ with $U=\varnothing$ has Lean count zero. The zero characterization in 7.2 is valid because its hypotheses guarantee a finite cover.

**Fix.** Add to the Lean note that if no finite cover exists, the set of sizes is empty and Lean returns zero. The note can also identify the finite sets of centers as `Finset G` and their sizes as `Finset.card`.

### 7.5, Lean note (line 95) — imprecise

> Lean では、$K_0,K$ を `Haar.CompactSet G` の要素として取り、`Subtype.val` で集合を取り出し、被覆数を `Nat.cast` で実数に移して割る。分母が $0$ の場合にも定義され、そのときの値は `div_zero` により $0$ である。

The projection, casts and `div_zero` all describe the code correctly. The manuscript fixes a reference compact with nonempty interior. Lean takes any `CompactSet G` as the reference, even when the denominator is positive despite empty interior. For example, in the additive real group the reference $\{0\}$ has count one for every symmetric open identity neighborhood. The note also omits the packaging of $U$ with its `Haar.SymmetricOpenOne` proof. That predicate matches Definition 5.10.

**Fix.** State that Lean takes $U$ with its `Haar.SymmetricOpenOne` proof and accepts every compact reference $K_0$, with the stated zero-denominator convention. `Subtype.val` is the projection for $U$ as well as for the compact sets. The manuscript can keep its stronger standing assumption, which supplies the uniform bound in 7.6.

### 7.8, disjoint-additivity proof (line 178) — imprecise

> ここで近似に使う座標は $K\cup L,K,L$ の三つである。

These are the three coordinate occurrences in the equality. There can be fewer than three distinct coordinates. If $K$ is empty then $K\cup L=L$, and if both sets are empty there is only one distinct coordinate. The proof works because Definition 4.2 tests a finite set and the error estimate can use the same coordinate more than once.

**Fix.** Say that the finite test set is $E=\{K\cup L,K,L\}$, with at most three elements.

## Numbered statements and proofs

| Item | Risk checked and result |
| --- | --- |
| **7.1 definition** · `Haar.coverNumber` | The admissible sizes count distinct centers of left translates. On the domain used in the manuscript, the Lean infimum is the specified minimum. See the empty-domain finding above. |
| **7.2 statement** · `Haar.coverNumber_attained` | Pass. Compactness of $K$ and nonempty interior of $U$ are the exact hypotheses for all three clauses, including the universal bound over finite covers and both directions of the zero criterion. |
| **7.2 proof** | Pass. Theorem 5.8 makes the set of sizes nonempty, induction gives the least-element principle for natural numbers, and the empty union covers exactly the empty set. |
| **7.3 statement** · `Haar.coverNumber_laws` | Pass. All four clauses have the Lean hypotheses and quantifiers. The fourth premise says, for each $g$, that the two intersections are never both nonempty. |
| **7.3 proof** | Pass. Translation uses left multiplication and its inverse. The union count allows shared centers, and the separated lower bound counts two disjoint subsets of the original centers, including empty subsets. |
| **7.4 statement** · `Haar.coverNumber_refinement` | Pass. Both $K,L$ are compact, precisely $L,U$ require nonempty interior, and the product uses $N(K,L)$ and $N(L,U)$. |
| **7.4 proof** | Pass. The centers are the ordered products $ab$. Duplicate products can only lower the count. If $K$ is empty, the first minimizing center set and the product of center sets are empty. |
| **7.5 definition** · `Haar.normalizedCover` | The numerator, reference denominator and real quotient agree on the manuscript's domain. See the finding on the wider Lean domain. |
| **7.6 statement** · `Haar.normalizedCover_bounds` | Pass. For each allowed $U$, the two inequalities are universal in $K$, and the reference value is one. `Set.mem_Icc` gives the two endpoint inequalities, with `Nat.cast` at the upper endpoint. The compact and neighborhood types are those of 7.5. |
| **7.6 proof** | Pass. The refinement bound uses $L=K_0$. The positive denominator has already been established, so division preserves the inequality and the reference quotient equals one. |
| **7.7 definition** · `Haar.CompactContent.LeftInvariant` | Pass. The equation is universal over group elements and compact sets. `Haar.translateCompact` packages the left translate, and `Haar.CompactContent.mass` evaluates the content as in 6.1. |
| **7.8 statement** · `Haar.exists_normalizedContent` | Pass. The hypotheses are a Hausdorff topological group and a compact reference with nonempty interior. The same content is left invariant and has reference value one. `Haar.normalized_cluster_laws` really supplies a content whose nonnegative-real values coerce back to the given real cluster coordinates. |
| **7.8 proof** | Pass. The whole group handles the empty intersection, 4.6 yields one bounded nonnegative cluster function, and each comparison uses one index in the required tail. The strict error bounds give a contradiction even when some test coordinates coincide. |

## Unnumbered steps and dependencies

- The real-line examples are correct. The two displayed translates cover $[0,2]$, and one open interval of length two cannot cover both endpoints. A single translate covers $[0,1]$, and a single translate of the whole line covers either nonempty interval. This gives the two normalized values $1/2$ and $1$. Chapters 5 and 1 supply the additive group and interval compactness.
- For normalization, an open set containing the identity is its own nonempty interior. The reference compact is nonempty, so 7.2 gives a positive natural-number count, also positive as a real. The refinement bound is independent of $U$.
- The tails are subsets of the stated index set. A finite intersection of their defining neighborhoods is open, contains the identity and is closed under inversion. It belongs to every specified tail. The empty intersection gives $G\in I$, and $T_G=I$. Repeated tails need no distinct witnesses. The smaller interval in the tail example is contained in $V$ and the larger one fails the inclusion test.
- The unnumbered comparison principle works for constants, one coordinate and sums of two coordinates. Definition 4.2 allows an empty test set if both expressions are constants. With $\varepsilon$ half the strict gap, testing at $\varepsilon/2$ bounds each expression's error strictly by $\varepsilon$. Two applications give equality. The inclusion premise in monotonicity is held fixed. Theorem 5.14 supplies a single tail for all $U$ used in disjoint additivity, with Hausdorffness as required. These steps establish all four laws of 6.1.
- Every explicit reference to an earlier chapter has the correct kind and number. These are Lemmas 1.1 (finite intersections of opens), 1.4 (empty compact) and 1.5 (compact union), Definitions 4.1 (finite intersection property) and 4.2 (cluster value), Theorem 4.6 (bounded cluster existence), Definition 5.1 (left translate), Lemma 5.7 (compact translate), Theorem 5.8 (finite translate cover), Definition 5.10 (symmetric open identity neighborhood), Theorem 5.14 (separation), Definition 6.1 (content) and Theorem 6.9 (regular extension). The opening use of 6.9 is a preview of Chapter 9, where local compactness is available and the extension dominates the content on the reference compact.
- Layer 8 has no layer 7 entry in its Uses column. In layer 9, rows 9.1a and 9.1 use plan ID **7.9**, `CompactContent.LeftInvariant`, which is manuscript **Definition 7.7**. The equation there can be applied to either $g$ or $g^{-1}$ in the reindexing. Row 9.2 uses plan ID **7.10**, `exists_normalizedContent`, which is manuscript **Theorem 7.8**. A compact neighborhood of the identity from Lemma 1.11 has nonempty interior and gives the required input. Its content is one, so 6.9 gives a positive measure value there. Both results are available in the form needed. [Later Uses columns](DECOMPOSITION.md#9-assemble-the-two-haar-theorems) · [Lean assembly](Haar/Basic.lean)
