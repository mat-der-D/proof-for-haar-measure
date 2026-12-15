# Consistency review of the nine Haar measure chapters

I checked 275 explicit numbered citations across the nine chapters, including citations in examples, introductions, and Lean notes. The Chapter 6 example uses Theorem 6.9 before the reader has it. The cited theorem does supply the claimed strict inequality once it has been proved. The other 274 citations pass, including the forward pointer in Chapter 3, which only announces a later result. I found no false mathematical claim in the proofs of existence or uniqueness.

Line numbers refer to the current Markdown sources. Chapter numbers in the citation tables identify the citing file. The numbers in the middle column are the cited items, in the order they occur on that line.

## Findings

### F1. The strict-inequality example uses a later theorem — gap

Chapter 6, line 55.

> 補題 2.14 により $\{0\}$ は Borel 集合なので、定理 6.9 の測度 $\mu$ についても $h(\{0\})<\mu(\{0\})$ となる。

Lemma 2.14 has already established that the compact singleton is Borel. The sentence then uses clause 1 of Theorem 6.9 to replace $m^*(\{0\})$ by $\mu(\{0\})$. That theorem is stated at lines 180–197 and proved at lines 199–220. The example has computed $h(\{0\})=0$ and $m^*(\{0\})=1$ at this point. Its conclusion about the measure depends on a later result, contrary to GUIDE §3's rule for forward references. The application is mathematically correct on $\mathbb R$, which Chapter 1 has already shown to be locally compact and Hausdorff.

Fix. End the example at the strict inequality for $m^*$, then place the sentence about $\mu$ after the proof of Theorem 6.9.

### F2. Set difference appears before its notation is explained — minor

Chapter 1, lines 19 and 26, and Chapter 2, line 169.

> $X$ における **補集合** $X\setminus A$ が開集合であるとき、$A$ を **閉集合** という。

> 帰納法の仮定により、残りの添字 $J\setminus\{j\}$ にわたる共通部分は開集合である。

> $A,B$ が可測ならば、**差集合** $A\setminus B=\{x\in A\mid x\notin B\}$ は可測である。

Chapter 1 attaches $\setminus$ to the complement in the whole space, then uses it between arbitrary sets in the induction. The phrase 「残りの添字」 makes the first general use inferable. The explicit general notation arrives in Lemma 2.9. Fix. Define general set difference alongside complement in Chapter 1, use that notation in Lemma 2.9, and update the first-use entry in `terms.md`.

### F3. The Chapter 5 opening omits the separation result's role in existence — minor

Chapter 5, line 3.

> 開集合に含まれるコンパクト集合の各点に単位元の近傍の元を掛ける。その近傍を十分小さく取れば、すべての積が開集合に収まる。この事実は第8章で使う。

The Chapter 8 destination is correct. The opening mentions Chapter 7 only for finite translate covers. The same compact thickening also produces Theorem 5.14, the input that makes additivity on disjoint compacts survive the passage to the cluster value in Chapter 7, lines 143 and 180. Chapter 5 already gives that signpost in the body at line 183. Fix. Add one sentence in the opening connecting separation of disjoint compacts to additivity in Chapter 7.

### F4. The summation note makes the public Lean bridge hard to find — minor

Chapter 2, line 52.

> Lean では、`ennreal_hasSum_iff_rays` が `HasSum` と本文の二つの収束条件との同値を示し、`ennreal_hasSum_finset_sup` がどの族にも極限を与える。非零の項が有限個ならば `tsum_def` が使う有限和は `ennreal_finset_sup_eq_sum_of_support` により本文の上限に等しく、それ以外ならば `tsum_def` が使う極限が `ennreal_eq_finset_sup_of_hasSum` によりその上限に等しい。

The note accurately describes the construction and fits the two-sentence limit. All four local helper names it gives are private in `Haar/Measure/Basic.lean`. The guide intends the note to explain how to trace the printed sum to Lean, and the public equality to follow is `Haar.ennreal_tsum_eq_finset_sup`, already present in the item's metadata. Fix. Say that Lean writes the sum with `tsum` and identify the public equality in the note. If retaining the convergence bridge, identify `ennreal_hasSum_iff_rays` as a private lemma in that file.

### F5. The Lean note leaves the hypotheses of the Haar predicate implicit — minor

Chapter 5, line 226.

> Lean では、位相を備えた群に `BorelSpace` を仮定し、`BorelSpace.measurable_eq` により可測集合と Borel 集合を同定し、二つの正則性の式では条件を満たす集合に添字を限るために条件の証明も添字に取る。本文の Hausdorff 位相群では五条件に現れる値はすべて Borel 集合上の値なので、定義 2.16 の Lean 注の対応が使え、零測度も `Haar.measure_zero_apply` と同注の一意性により対応する。

The note gives the Borel and measure bridges. It leaves the scope difference implicit. Definition 5.15 is on a Hausdorff **topological group** and evaluates measures only on Borel sets. The signature of `Haar.IsRegularHaarMeasure` in `Haar/Measure/Regularity.lean`, lines 15–31, takes a group with a topology and Borel structure, with the compact and preimage values available from the all-set representation. Neither Hausdorffness nor continuity of the operations is an assumption of the predicate itself. Fix. State that difference explicitly in the note and point to Lemmas 2.14, 2.15 and 5.4 for why the relevant arguments of the measure are Borel in the book's setting. The final Lean theorems and the printed theorems use the same locally compact Hausdorff topological-group setting.

## Numbered citation audit

A row covers every numbered occurrence on its source line. Repeated numbers are shown twice when they occur twice. Where the passage applies the same result again by wording such as 「同じ補題」, the verdict covers that application as well. A pointer to a Lean note is assessed as a pointer. A preview passes when the destination proves what it promises and the preview carries no inference.

### Chapter 1 — 13 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 92 | 1.4, 1.5 | Pass. Empty union, then union of the compact induction result with the compact last term. |
| 126 | 1.2 | Pass. Announces the criterion for openness of the complement, verified at line 132. |
| 130 | 1.1 | Pass. All the selected neighborhoods are open, including the empty-family case. |
| 132 | 1.2 | Pass. The constructed neighborhood of each outside point lies in the complement. |
| 162 | 1.10 | Pass. The open set is a neighborhood, so a compact neighborhood lies inside it. |
| 178 | 1.11 | Pass. Every point of the compact set lies in the given open set. |
| 180 | 1.6 | Pass. The union uses the selected finite family of compact sets. |
| 198 | 1.11 | Pass. At each covered point one original open set supplies the open neighborhood. |
| 200 | 1.9, 1.7 | Pass. Hausdorffness closes $K$. Each $C_j$ is compact, so its intersection with $K$ is compact. |
| 206 | 1.6 | Pass. The parts merged under one cover index form a finite family of compact sets. |
| 245 | 1.14 | Pass. The multiplication preimage is open in the product and contains the point at which the rectangle is requested. |

### Chapter 2 — 32 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 55 | 2.1 | Pass. For finite $I$, $I$ itself gives the largest finite subsum. |
| 66 | 2.1, 2.1 | Pass. Bounds each right subsum by its full sum, then identifies the supremum on the left. |
| 80 | 2.1, 2.1 | Pass. First bounds initial sums, then uses a containing initial segment for every finite subset. |
| 84 | 2.3 | Pass. The geometric terms are nonnegative and indexed by the naturals. |
| 96 | 2.1 | Pass. The $J$ sum bounds and belongs to the finite subsums. |
| 165 | 2.7 | Pass. Padding the finite family with measurable empty sets gives a measurable sequence. |
| 173 | 2.8 | Pass. Applies finite-union closure to $A^c$ and $B$, both measurable. |
| 181 | 2.9 | Pass. $B^c$ is measurable and $A\setminus B^c=A\cap B$. |
| 203 | 2.11 | Pass. Minimality gives inclusion in any σ-algebra containing the opens. |
| 211 | 2.11 | Pass. Containment of the opens is part of the definition. |
| 223 | 1.9, 2.13 | Pass. Compactness and Hausdorffness give closedness, then the open complement is Borel. |
| 227 | 2.10 | Pass. Both intervals being intersected are Borel by openness or complementation. |
| 244 | 2.13, 2.12 | Pass. Continuity gives Borel preimages for opens, and the preimage class has been shown to be a σ-algebra. |
| 275 | 2.4 | Pass. The possible nonzero index lies in a singleton, or every term vanishes and the support can be empty. |
| 278 | 2.1 | Pass. The supremum of the finite subsums of zeros is zero. |
| 282 | 2.1, 2.6 | Pass. The sum is a finite-subsum supremum and the scalar is positive and finite in this branch. |
| 288 | 2.1 | Pass. After finite distributivity, the supremum is the sum of the scaled nonnegative terms. |
| 303 | 2.16, 2.4 | Pass. The padded sequence is pairwise disjoint and measurable, with zero values beyond the prefix. |
| 311 | 2.9, 2.17 | Pass. The difference is measurable, and it and $A$ form a disjoint two-term family. |
| 327 | 2.9, 2.17, 2.18 | Pass. The difference is measurable, the two summands are disjoint, and the difference is contained in measurable $D$. |
| 333 | 2.8 | Pass. The remaining index set is finite and all its sets are measurable. |
| 335 | 2.8, 2.18 | Pass. The finite union is measurable and contains measurable $B$. |

### Chapter 3 — 27 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 36 | 3.1, 2.2 | Pass. Successive differences are pairwise disjoint, and monotonicity bounds their terms by the original ones. |
| 56 | 2.7, 3.3, 3.6 | Pass. Distinguishes the two uses of measurability. Theorem 3.6 is a preview of σ-algebra closure. |
| 59 | 2.1, 3.1 | Pass. One nonzero term bounds the full sum below, and the all-sequence inequality includes the disjoint case. |
| 75 | 3.2, 2.4 | Pass. The two pieces plus empty padding have union $E$ and all values beyond the first two are zero. |
| 79 | 3.3 | Pass. Both directions of the required equality have been shown for arbitrary $E$. |
| 84 | 3.3 | Pass. Each splitting equality can be applied to the current remainder, an arbitrary test set. |
| 103 | 2.5, 2.3 | Pass. The initial sums have nonempty index set $\mathbb N$, the remainder bound is fixed, and the series has nonnegative terms. |
| 110 | 3.2 | Pass. The sets $E\cap A_i$ form a sequence covering exactly $E\cap S$. |
| 115 | 3.4 | Pass. The preceding inequalities yield the one-sided criterion for every $E$. |
| 127 | 2.7 | Pass. Uses precisely the three σ-algebra conditions. |
| 131 | 3.3 | Pass. Splits $E$ by $A$ and then $E\cap A$ by $B$. |
| 142 | 3.2, 2.4 | Pass. Two sets give the stated difference, with zero terms after the first two. |
| 146 | 3.4 | Pass. The required inequality has been proved for $A\cap B$ and arbitrary $E$. |
| 150 | 3.5 | Pass. The successive differences are splitting, pairwise disjoint, and have the original union. |
| 158 | 3.5 | Pass. The sequence is disjoint and splitting, and taking $E=S$ gives the needed additivity of its whole mass. |
| 162 | 2.16 | Pass. The domain is the prescribed σ-algebra and both measure laws have been proved. |
| 166 | 2.16 | Pass. Points to the measure representation note and uses the same two laws. |
| 169 | 3.6, 2.12, 3.7 | Pass. The splitting σ-algebra contains the opens by hypothesis. Its inclusion of the Borel sets supplies the premise of the restriction theorem. |

### Chapter 4 — 8 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 48 | 4.3 | Pass. The ambient set is the power set of $I$; its subsets are the families to be ordered by inclusion. |
| 52 | 4.3 | Pass. The union supplies an upper bound for each nonempty chain, and the given family supplies the starting member. |
| 88 | 4.4 | Pass. The tail family has the finite-intersection property, giving a maximal extension. |
| 90 | 4.5 | Pass. Clause 2 applied to the empty subfamily puts $I$ in the maximal family. |
| 92 | 4.5 | Pass. Clause 3 gives the complement once the upper-threshold set is excluded. |
| 94 | 4.5 | Pass. Clause 2 applies to the two sets already in the family. |
| 98 | 4.5 | Pass. Clause 1 applies to the error-test superset of the intersection. |
| 100 | 4.2 | Pass. One index is in the designated tail and meets every error test in the finite coordinate set. |

### Chapter 5 — 33 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 24 | 1.14 | Pass. The ε estimate gives an open rectangle at every point of the addition preimage. |
| 64 | 1.14 | Pass. Continuity of multiplication gives an open preimage containing $(g,x)$. |
| 66 | 1.2 | Pass. The second rectangle factor supplies an open neighborhood in the left-multiplication preimage. |
| 69 | 5.4 | Pass. Applies to both $g$ and $g^{-1}$ after their maps have been shown inverse. |
| 84 | 5.3, 5.4 | Pass. Uses the preimage under the inverse translation, which is continuous. |
| 87 | 2.14 | Pass. Chapter 8 uses compactness of the translate and Hausdorffness to get Borel measurability. |
| 94 | 1.8 | Pass. $L_g$ is continuous and its domain test set $K$ is compact. |
| 110 | 5.6 | Pass. The interior is open, so each translate of it is open. |
| 112 | 1.3 | Pass. The translates of the interior give an open cover of compact $K$. |
| 126 | 5.6, 1.3 | Pass. $W$ is open, and the cover indexed by centers in $K$ is an open cover because $1\in W$. |
| 148 | 1.14 | Pass. The multiplication preimage is open and contains $(1,1)$. |
| 160 | 1.14 | Pass. The multiplication preimage is open and contains $(x,1)$ for each $x\in K$. |
| 162 | 1.3, 1.1 | Pass. The point neighborhoods cover $K$, and the corresponding finite intersection is open. |
| 164 | 5.11 | Pass. The intersection is open and contains $1$, including when it equals $G$. |
| 176 | 1.8, 5.12 | Pass. Inversion continuously maps $K$ to compact $K'$. The open $O'$ contains $K'$, allowing right thickening before inversion. |
| 190 | 1.9, 5.12, 5.11 | Pass. The closed compact $L$ is disjoint from $K$, so its open complement admits the right thickening. The resulting open identity neighborhood admits a symmetric square inside it. |
| 205 | 2.13, 2.14, 5.4, 2.15, 2.16 | Pass. Opens and Hausdorff compacts are Borel. Continuity of $L_g$ gives Borel preimages. The Borel σ-algebra is the measure's domain. |
| 226 | 2.16 | Pass. Points to the bridge between the measure representations. See F5 for the scope of the enclosing note. |
| 229 | 5.3, 5.3 | Pass. The first identifies $gA$ with the preimage under $L_{g^{-1}}$, Borel by line 205. The second substitutes $g^{-1}$ for $g$ to give the converse. |
| 232 | 2.13 | Pass. In the example all subsets of $G$ are open. |
| 234 | 2.4 | Pass. Only finitely many pairwise disjoint terms are nonempty in a finite group. |
| 238 | 2.18 | Pass. All subsets are Borel, and the inclusions give the stated bounds in both regularity formulas. |

### Chapter 6 — 44 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 7 | 1.4, 1.5 | Pass. The empty set and the union of two compacts are in the domain of the content. |
| 19 | 1.11 | Pass. Points to the note introducing Lean's representation of a compact together with its proof. |
| 53 | 1.9 | Pass. The example is on the Hausdorff real line. |
| 55 | 2.14, 6.9 | **Pass for 2.14. Gap for 6.9 (F1).** The singleton is compact and Borel. Clause 1 of 6.9 would give the equality used, but the theorem is still ahead. |
| 60 | 1.13 | Pass. Previews its application under local compactness and Hausdorffness in 6.4. |
| 75 | 1.6, 6.1 | Pass. The union of the remaining pieces is compact, so binary subadditivity applies. |
| 77 | 1.13 | Pass. The sequence is an open cover of the test compact in a locally compact Hausdorff space. The conclusion gives one compact piece per chosen index and their union is $K$. |
| 82 | 2.1 | Pass. The chosen open values are a finite subsum of the full sequence of nonnegative values. |
| 85 | 6.4 | Pass. Previews use on the open supersets, with the ambient hypotheses of 6.4 present in 6.5. |
| 96 | 2.1 | Pass. Singleton subsums show each term is bounded by finite $S$. |
| 106 | 6.3, 6.4 | Pass. The union of the selected opens is an open superset, and the countable open-set inequality applies to those opens. |
| 117 | 2.1, 2.3 | Pass. The original initial subsums are bounded by $S$, and the selected open values sum to their initial-sum supremum. |
| 123 | 6.3, 3.1 | Pass. The former supplies the function, and the proof that follows checks exactly the three outer-measure conditions. |
| 127 | 3.1 | Pass. Identifies the conditions being checked, beginning with the zero value. |
| 131 | 6.5 | Pass. Its inequality for all sequences includes the disjoint sequences required in 3.1. |
| 135 | 6.3 | Pass. The Lean outer measure's evaluation field contains that same outer-value function. |
| 143 | 6.3 | Pass. The open set $U$ itself is an admissible open superset. |
| 155 | 3.4 | Pass. $m^*$ is an outer measure by 6.6, and the proof starts with arbitrary test set $A$. |
| 157 | 1.9, 6.3 | Pass. The compact $K$ is closed, making $W\setminus K$ an admissible open superset of $A\setminus U$. |
| 163 | 2.5 | Pass. The family of compact tests $J$ contains $\varnothing$, so adding the fixed $h(K)$ commutes with the supremum. |
| 169 | 2.5 | Pass. The compact tests $K$ again include $\varnothing$, and $m^*(A\setminus U)$ is fixed when taking the supremum. |
| 173 | 3.4 | Pass. Taking the infimum over $W$ has established the required inequality for arbitrary $A$. |
| 178 | 2.13, 2.14, 5.15 | Pass. Opens and Hausdorff compacts are Borel. The three quoted regularity and finiteness conditions are the same formulas, with no group operation needed for them. |
| 200 | 3.6, 6.8, 2.12, 3.7 | Pass. Splitting gives a σ-algebra, it contains the opens, it therefore contains the Borel sets, and restriction to that prescribed σ-algebra is available. |
| 202 | 2.14 | Pass. $K$ is compact in a Hausdorff space, so the agreement on Borel sets applies. |
| 204 | 1.12 | Pass. The whole space is open and contains $K$, and the space is locally compact. |
| 210 | 2.13, 6.7, 6.3 | Pass. $U$ is Borel because it is open, then $m^*(U)=b(U)$, and the outer value is the indicated infimum. |
| 212 | 2.18 | Pass. Both $K$ and $U$ are Borel, with $K\subseteq U$. |
| 223 | 2.16, 6.1 | Pass. The notes give the measure representation and the Lean domain of the content. |

### Chapter 7 — 32 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 3 | 6.9 | Pass. Chapter 9 applies the extension in a locally compact Hausdorff group; clause 2 gives the lower bound at the normalized compact. |
| 7 | 5.1, 5.8 | Pass. The translates are left translates, and the compact target and nonempty interior give a finite cover. |
| 24 | 5.8 | Pass. Both the compactness and interior hypotheses are stated in 7.2. |
| 45 | 5.7, 1.5, 7.2 | Pass. The translate and the union are compact, so minimum covers exist for them with the same $U$. |
| 55 | 7.2 | Pass. The extracted finite covers use $U$ with nonempty interior and each bounds its own minimum from above. |
| 73 | 7.2 | Pass. Both applications have a compact target: $K$ with covering set $L$, then $L$ with covering set $U$. Both covering sets have nonempty interiors. |
| 77 | 7.2 | Pass. The ordered product of centers gives a finite cover of $K$ by translates of $U$ and hence bounds the minimum. |
| 84 | 5.10, 7.2 | Pass. A symmetric open identity neighborhood has nonempty interior, and $K_0$ is compact and nonempty. |
| 102 | 7.4 | Pass. Announces the estimate from the reference compact, whose interior is nonempty. |
| 113 | 7.4 | Pass. $L=K_0$ is compact with nonempty interior, $K$ is compact, and $U$ is an open identity neighborhood. |
| 126 | 6.1, 5.7 | Pass. The desired function has the earlier content laws, and its domain includes translated compacts. |
| 141 | 7.5 | Pass. One fixed compact $K_0$ gives a real-valued function on all compact coordinates for each admissible $U$. |
| 143 | 5.14, 7.3 | Pass. Disjoint compacts in a Hausdorff topological group give the separation tail. The sets $U$ used in that tail have nonempty interiors, so clause 4 applies. |
| 149 | 4.1, 1.1 | Pass. The finite-intersection test includes the empty selection, and the symmetric neighborhoods have open finite intersection. |
| 151 | 7.6, 4.6 | Pass. The same real bound works for each neighborhood index at a given coordinate, and the tails have the finite-intersection property. |
| 157 | 4.2 | Pass. The specified tail belongs to $\mathcal T$, the coordinate set is finite, and the error is positive. One index supplies all the tests. |
| 168 | 1.4, 7.2, 7.6 | Pass. The empty compact's count vanishes, and normalization at $K_0$ gives one for every admissible $U$. |
| 170 | 7.3 | Pass. Clauses 1–3 concern the compact coordinates and any admissible $U$. Division uses their common positive count. |
| 180 | 5.14, 7.3 | Pass. Separation holds for every $U$ in the chosen tail, giving exactly clause 4 of the count laws. |
| 182 | 6.1, 7.7 | Pass. Nonnegativity, zero, monotonicity, the two union laws, and invariance under all left translations have been proved. |

### Chapter 8 — 55 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 32 | 2.8 | Pass. A section is a finite union of the measurable left sides. |
| 44 | 2.7, 2.8, 2.9 | Pass. Measurable complements and finite unions give a measurable set to subtract from measurable $O$. |
| 48 | 2.17 | Pass. Both families of selected pieces are disjoint and measurable, and the proof reindexes the finite selections. |
| 64 | 2.17 | Pass. The pattern cells partition measurable $O$ into finitely many disjoint measurable pieces. |
| 68 | 2.16 | Pass. Points to the measurable-value representation; all mass evaluations use measurable sets. |
| 80 | 2.18, 5.15 | Pass. The Borel set of positive mass is contained in the Borel whole group, and inner regularity applies to that open group. |
| 82 | 5.8, 5.6, 2.13, 2.14, 2.19 | Pass. Nonempty open $U$ gives a finite cover by open translates. Both they and the Hausdorff compact target are Borel, as required by the finite-cover bound. |
| 84 | 5.3, 5.15 | Pass. The inverse left translation gives the preimage expression and the invariance field applies to Borel $U$. |
| 88 | 5.15 | Pass. Points to the Borel representation note. |
| 104 | 5.13, 5.9 | Pass. Compact $Q$ lies in open $V$, so left thickening gives $WQ\subseteq V$. A cover of $K$ can then use centers in $K$. |
| 110 | 5.6, 2.13, 2.14, 2.8, 2.9, 2.10 | Pass. Open translates and compact $K$ are Borel. The partition formula only takes finite Borel unions, intersection, and difference. |
| 112 | 5.7, 2.14 | Pass. $Q$ is compact and its translate is compact in a Hausdorff group. |
| 120 | 2.8, 5.6, 2.13, 2.18, 5.3, 5.15 | Pass. The section is a finite Borel union; $yV$ is open and Borel and contains it. Invariance under the inverse left translation identifies $\mu(yV)$ with $\mu(V)$. |
| 122 | 5.3, 5.15, 2.17, 8.1 | Pass. $Q$ is Borel, the $E_i$ are disjoint Borel cells covering $K$, the $F_i$ are Borel subsets of Borel $O$, and the section bound is $\mu(V)$. |
| 133 | 2.6 | Pass. The zero case has already been handled. The remaining multiplier is positive and finite by compact finiteness. |
| 137 | 1.3, 5.15 | Pass. The referenced notes cover compactness and the measure representation. |
| 142 | 8.3 | Pass. Previews swapping the two measures and using one neighborhood. The proof below attains the two required inclusions. |
| 153 | 5.12, 1.11, 5.11 | Pass. Right thickening applies to both compact/open pairs. Local compactness gives a compact neighborhood of $1$, and its open interior admits the symmetric square. |
| 155 | 8.2, 2.13, 2.14, 2.18 | Pass. The common $V$ is nonempty and open, and is a Borel subset of Borel compact $C_0$. Positivity and finiteness hold for both measures. |
| 157 | 8.3 | Pass. In both measure orders the same symmetric open $V$ satisfies the corresponding right-thickening inclusion. |
| 174 | 1.12 | Pass. The compact test set lies in the open whole group, so the compact interior-neighborhood family is nonempty. |
| 176 | 2.18 | Pass. Compact $A$ is Borel in the Hausdorff group and is contained in the Borel open interior. |
| 178 | 1.12 | Pass. Each open $B$ containing $A$ contains a compact $C$ whose interior contains $A$, as needed for the infimum comparison. |
| 188 | 2.6 | Pass. Used for the positive finite coefficient. The zero case is separately justified using nonemptiness of the family. |
| 198 | 1.3, 5.15 | Pass. The notes cited describe the compactness and Borel measure representations. |

### Chapter 9 — 31 citations

| Line | Cited items | Verdict and check |
| --- | --- | --- |
| 3 | 7.8, 8.4 | Pass. Previews the normalized invariant content for existence and the compact cross-mass identity for uniqueness. |
| 12 | 1.11, 7.8 | Pass. The open whole group contains $1$, yielding a compact with nonempty interior. Hausdorffness then gives the normalized invariant content. |
| 14 | 6.9, 6.9, 5.15 | Pass. The space is locally compact and Hausdorff and the input is a content. Clause 2 gives both the positive lower bound and compact finiteness. Clauses 3 and 4 give the required regularities. |
| 16 | 6.2, 5.1, 5.7 | Pass. $b$ takes all subsets, left translation preserves inclusion, and compactness is preserved in both directions. |
| 18 | 7.7 | Pass. The content is left invariant and $K$ is compact. |
| 20 | 6.3, 5.3, 5.6 | Pass. The outer value uses open supersets, the inverse-element substitution gives $L_g^{-1}(A)=g^{-1}A$, and translation in either direction preserves openness. |
| 28 | 5.4, 2.15, 6.9, 5.15 | Pass. The continuous preimage is Borel, so agreement with $m^*$ holds at both Borel arguments, supplying exactly the left-invariance field. |
| 32 | 2.16 | Pass. Points to the measure adapter and extensionality bridge on the measurable domain. |
| 42 | 1.11, 2.13, 2.14, 8.2, 2.18, 5.15 | Pass. A compact neighborhood of $1$ has nonempty open interior. Both sets are Borel, the interior has positive mass, and the compact mass bounds it above and is finite. |
| 48 | 8.4 | Pass. The measures meet the regularity and ambient hypotheses, and $K,L$ are compact. Commuting scalar factors puts the cross equality in the order used. |
| 57 | 5.15 | Pass. Inner regularity is applied to open $U$ for both measures. |
| 67 | 2.6 | Pass. The positive finite ratio commutes with the supremum, even for infinite open mass. |
| 69 | 5.15 | Pass. Outer regularity applies to the Borel set $A$, using open supersets. |
| 79 | 2.6 | Pass. The same positive finite ratio commutes with the infimum. Chapter 2's scaling definition and extensionality then give equality of the two measures. |
| 83 | 9.1 | Pass. Points to the Borel-structure explanation in its note. |

The numbered pointers in `terms.md` also identify the intended items. Lines 23–27 and 31–38 point to the stated topology definitions, lemmas, or their notes. Lines 48–55 point to the measurable-space, Borel, and measure entries, and to the Dirac example. Lines 58–70 point to the finite-intersection, cluster, Zorn, and outer-measure items. Lines 78–93 point to the translate, set product, neighborhood, Haar conditions, content, and envelope items. Lines 97–102 point to the covering, normalization, left-invariance, and final theorem items. The general difference notation on line 50 is indexed to where it is explained. Its earlier use is F2.

## Terms, notation, and order of introduction

I compared the glossary rows with their definitions and subsequent uses. The potential collisions below preserve their meaning across the chapters. F2 is the one place I found where the book uses a general notation before explaining it. Chapter openings sometimes name a concept before its local definition, as with Borel sets in Chapter 2 and outer measure in Chapter 3. I found no duplicate mathematical definition. Chapter 3 relates two senses of measurability, and Chapter 6 gives the function already written as $m^*$ an outer-measure structure.

| Check | Most likely slip and what was checked |
| --- | --- |
| Sets and topology | Pass. The opening glossary entries for indices, families, unions, intersections, complements, openness, neighborhoods, continuity and images retain their Chapter 1 meanings. An open neighborhood is open and contains the point. A general neighborhood contains such an open set. Empty unions and intersections keep their stated conventions. $A^c$ is introduced in 2.7 for the complement in the ambient space. |
| Compactness, local compactness, and products | Pass. The cover, subcover, singleton, Hausdorff, and compact-neighborhood vocabulary remains consistent. The text uses the compact-neighborhood basis definition of local compactness, and $\operatorname{int}A$ always denotes the same interior. The first-coordinate and second-coordinate projections and open rectangles keep their order. The topological glossary terms specific to Lean stay in its notes. |
| Order and sums | Pass. $[0,\infty]$ has the same finite values, infinity, and order throughout. The empty supremum is $0$, the empty infimum is $\infty$, and $0\cdot\infty=0$ in Chapters 8 and 9 as in Chapter 2. General finite-subsum limits specialize to countable series over $\mathbb N$ starting at $0$. The topology-order and inclusion-order uses of 「下限」 and 「上界」 give the same order notions on their indicated objects. |
| Measures and outer measures | Pass. A Borel measure is evaluated on Borel sets. The outer measure is evaluated on all subsets. Chapter 3 explains the connection between 「可測集合」 relative to a σ-algebra and 「外測度 $m$ に関して可測」 by the Carathéodory condition. The glossary's additivity, subadditivity, disjointness, zero measure, Dirac measure and scaling terminology follows these domains. |
| Finite intersections and cluster values | Pass. 「有限交叉性」 includes the empty finite subfamily, and 「集積値」 uses one index for all selected coordinates in one specified tail. Chapter 7 uses the same $\mathcal T$, $T_V$, and finite-coordinate test. The chain, upper-bound and maximality vocabulary retains the inclusion order used in the Zorn application. |
| Group notation | Pass. $L_g(x)=gx$ throughout, with $gA=L_{g^{-1}}^{-1}(A)$. The order in $AB=\{ab\mid a\in A,b\in B\}$ is preserved. In particular, $KT$ is the right thickening in 5.14, $WQ$ is the left thickening in 8.3, and the resulting section lies in $yV$. The additive real-line examples translate this convention to addition. The group, inversion, bijection, homeomorphism, and symmetric-neighborhood terminology matches Chapter 5. |
| Content and regularity | Pass. Chapters 6, 7 and 9 use $h$ for the content, with $b(B)$ the compact-subset supremum for an arbitrary subset and $m^*(A)$ the open-superset infimum. Definition 6.6 gives the same $m^*$ the status of an outer measure. Chapter 7 uses $h$ for the very cluster function it proves to be a content. Left invariance of a content uses compact translates. Left invariance of a measure uses Borel preimages and the equivalent translate rule proved in Chapter 5. Regularity in both branches means outer on Borel sets, inner on opens, with finite compact masses. Only the Haar predicate adds nonzero mass and left invariance. |
| Covering, rectangles, and final scalar | Pass. $N(K,U)$ has the same covered set first and translating set second. $f_U$ keeps the chosen reference compact fixed. Chapter 8's rectangles have measurable sides, with the section taken at fixed second coordinate and with disjoint measurable partition cells, empty cells allowed. Chapter 8 and Chapter 9 use $\nu(L)/\mu(L)$ for the factor in $\nu=c\mu$. The bound $b$ in the rectangle lemma and the bounds $b_j$ or $b_K$ in the cluster argument are local variables, with no change to the Chapter 6 envelope. |

## The book's line and chapter references

All nine openings make true claims about what the chapter provides and how it is used. F3 identifies an omitted dependency that would improve the opening of Chapter 5. The following checks include chapter-number references in the body as well as in the openings.

| Chapter and source lines | Most likely slip and what was checked |
| --- | --- |
| 1, lines 3, 105, 187, 245 | Pass. The finite compact pieces go to 6.4, compact neighborhoods inside open sets go to 6.9 and 8.4, and the continuous-image and open-rectangle lemmas go to Chapter 5. |
| 2, lines 3, 101 | Pass. Chapter 3 uses nonnegative sums and addition before a supremum, Chapter 6 uses the two order bounds, Chapter 8 uses finite partition arithmetic and scaling through order bounds, and Chapter 9 uses scaling through both regularity formulas. |
| 3, lines 3, 169 | Pass. Chapter 6 first constructs an outer measure with splitting open sets and then applies this chapter's restriction method to the Borel σ-algebra. |
| 4, line 3 | Pass. Chapter 7 obtains the cluster value from 4.6 and proves the transfer of the count comparisons using the approximation property of 4.2. |
| 5, lines 3, 87, 115, 169, 183, 203 | Pass for the stated destinations. Chapter 7 uses finite translate covers and the separation theorem. Chapter 8 uses open and compact translates, a cover centered within the compact, and left and right thickenings. It compares measures in the class defined in 5.15, which Chapter 9 uses for its conclusions. See F3 for the opening's coverage of the separation theorem. |
| 6, lines 3, 22 | Pass. The Carathéodory/Borel argument is borrowed from Chapter 3. Chapter 9 uses agreement on Borel sets and domination on compacts, and proves invariance of $b$ on all subsets. |
| 7, lines 3, 141 | Pass. Compact subsets are the coordinates in Chapter 4's construction. Chapter 9 extends the normalized invariant content by 6.9 and uses the mass lower bound at the same compact. |
| 8, lines 3, 114 | Pass. The group inversion identity used in the section computation is proved in Chapter 5, line 17. Chapter 9 uses both the cross-mass identity and positive mass of nonempty opens. |
| 9, lines 3, 79 | Pass. The opening announces the two proofs actually given. The last step uses functional equality of measures on their common Borel domain and the Chapter 2 definition of a scalar multiple. |

## Guide and reader prerequisites

| Check | Most likely slip and what was checked |
| --- | --- |
| §2, Markdown and TeX | Pass. The nine chapters have one chapter heading each, section headings beneath, TeX math, and proof-local equation tags. In particular the repeated tags in Chapters 3 and 8 refer within their own proofs. |
| §3, numbering and correspondence | The repository's format checker reported nine chapters, 84 items, and zero errors. All 23 declarations marked M in the decomposition appear in numbered items. I compared the manuscript with the checked-in Lean source at the layer boundaries and for the representation notes. Numbering in the decomposition is planning numbering. The book cites manuscript numbering. See F1 for the proof-order exception and F5 for a difference in the predicate's scope. |
| §3, optional Lean remarks | All 31 Lean remarks have the indicated div class, start with 「Lean では」, and have one or two sentences. They follow the relevant item or passage. Checking the proofs with those remarks skipped leaves the mathematical dependencies present in the ordinary text. Chapter 1, line 5 already tells readers they can be skipped. F4 and F5 concern traceability within the remarks. The guide schedules the separate introduction after the chapters, so its eventual wording was outside this review. |
| §4, selection and Zorn | Pass. Choosing a rectangle for each $x$ in 5.12, choosing elements of the nonempty terms in the finite-group example, and choosing an open superset for each $i$ in 6.5 are ordinary selection as expressly allowed by §4. Fact 4.3 is cited only in the maximal-family argument of 4.4. The proof supplies both the original family and upper bounds for the nonempty chains. |
| §4, mathematical background | Pass. General topology comes before topological groups, the latter are defined before the construction and uniqueness arguments, and all needed product-topology facts come from 1.14. Chapter 4 proves the finite-coordinate result directly without filters, nets, or product compactness in the reading path. The proof of 8.1 uses only finite partitions and sums; the book never calls on Lebesgue integration or a product measure. The metric-space compactness equivalence mentioned at 1:63 is an orientation for readers with the stated metric-space background and serves no later proof step. |
| §5, Japanese and exposition | The terms and name forms follow the glossary in the text checked; the chapters use である調 and the stipulated punctuation conventions. The chapter openings and their uses are checked above. See F2 for an introduction of notation and F3 for the opening of Chapter 5. |

The local source inspection covers the Lean declarations available in this copy. The format check ran offline. This copy has no Lean project configuration or Mathlib checkout, so it did not support the guide's Lean name check or a fresh build.

## Mathematical checks beyond the citations

| Part | Most likely failure and what was checked |
| --- | --- |
| Compact covers to outer measure | Pass. The refinement merges the compact pieces of a common index before adding values, so a cover cost is counted once per selected original index. The geometric error budget is used only after the comparison sum is finite, and the bound for all positive errors gives the claimed inequality. |
| Splitting and extension | Pass. Chapter 3 gets countable additivity by retesting on the intersection with the union, with empty remainder. Chapter 6 moves through two nonempty compact suprema and an open infimum without subtracting an infinite value. On compacts, the proof uses $h(K)\le\mu(K)$ and a separate finite upper bound, which are exactly what Chapter 9 needs. |
| Invariant content | Pass. The covering refinement composes the centers in order. The denominator for every ratio is the positive count of the same reference compact for that neighborhood index. The test in Chapter 7 uses one neighborhood for all relevant compacts, and the equality on disjoint compacts uses the tail where separation holds. |
| Haar existence | Pass. The reindexing of compact subsets and open supersets is invertible. Invariance is proved for the outer value on all subsets, then transferred to the measure at the two Borel arguments. The reference compact ensures nonzero mass. |
| Compact comparison and uniqueness | Pass. The finite rectangle calculation handles empty cells and possible infinite ambient masses using the Chapter 2 convention. In the comparison, $w^{-1}q\in WQ$ gives $x\in yV$ by symmetry. Both inequalities use the same $V$ and cancel only its finite positive masses. The later infima run over compact interiors; zero factors are treated before using the positive-scalar rule. Chapter 9 chooses a compact whose interior has positive mass for both measures and whose masses are finite, so the final ratio and both regularity transfers are valid. |
