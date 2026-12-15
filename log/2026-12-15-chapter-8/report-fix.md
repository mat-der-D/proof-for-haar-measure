# Chapter 8 revision report

## Numbered items and chapter 9

All four numbered statements, kinds, numbers and Lean names were kept.

| Item | Lean declaration | Source check |
|---|---|---|
| Lemma 8.1 | `Haar.finite_rectangle_bound` | The left sides are pairwise disjoint and measurable. The right sides are measurable subsets of measurable $O$, with a section bound for every $y\in O$. The bound has the same factors in the same roles. |
| Lemma 8.2 | `Haar.regular_positive_open` | The group is Hausdorff, the measure is regular on the Borel structure, and $U$ is open and nonempty. The conclusion is strict positivity, including the possibility of infinite mass. |
| Proposition 8.3 | `Haar.compact_open_mass_bound` | $V$ is open, contains $1$, and is symmetric. The containment is $KV\subseteq O$ and the measures appear in the same order on each side. |
| Theorem 8.4 | `Haar.compact_cross_mass` | Local compactness is required here. The cross products agree for every pair of compact sets. |

The layer 9 Uses column cites plan items 8.2 and 8.5 for plan item 9.4. These are manuscript Lemma 8.2 and Theorem 8.4, respectively. I checked both calls in `Haar/Basic.lean`. Positivity on the interior of a compact neighborhood $L$ gives positive mass to $L$ for both measures. Compact finiteness then makes $\nu(L)/\mu(L)$ a positive finite scalar, and the cross equality yields the compact proportionality used in plan item 9.3.

## Reader 1

| Finding opening in `review/reader-1.md` | Decision and revision |
|---|---|
| “μ, ν have not yet been said” | **Holds.** The introduction used the symbols before naming their spaces. It now gives the two spaces and their respective measures before defining a rectangle. |
| “「長方形」 and 「直積」 here are just sets” and “the rectangles $R$ and 「断面」 are only motivation” | **Holds as a concern about the introduction.** The proposed assignment of a weight to each rectangle could suggest a measure on the product. I removed that assignment and the named union $R$, defined the section by membership in the rectangles, and gave the actual sum to be estimated. The set picture serves the example and returns explicitly in the proof of Proposition 8.3. The glossary now specifies measurable sides, which distinguishes the chapter’s usage from Chapter 1’s open rectangles. |
| “this equals the number of points of $R$ only because” and “「どの断面にも高々三つの点しかないので” | **Hold.** The example now gives the reason each pair is counted once and identifies $O=Y$, $b=3$ as the parameters of Lemma 8.1. The revised bound is strictly smaller than the number of pairs in the ambient product. |
| “補題 2.17 is stated for” and “the reader must re-index” | **Hold as a clarity issue.** The old sentence suggested enumeration. The new sentence says to number the selected sets consecutively from zero for each union. |
| “the proof does not say that the $D_P$ are pairwise disjoint” | **Partly holds.** The proof already establishes unique membership and calls the cells a partition, which it defined as disjoint. The place to make both uses of disjointness explicit is the application of Lemma 2.17. I added that the cells are disjoint by the partition and the left sides by hypothesis. |
| “$P$ の選び方は … 全部で $2^n$ 通りである” and “全部で $2^n$ 通りである” | **Holds.** Finiteness suffices. The revision preserves the reason for finiteness and drops the exact count. |
| “$x^{-1}y=w^{-1}c_i^{-1}c_iq=w^{-1}q$” | **Holds as a clarity issue.** Group operations were introduced in Chapter 5, so the citation is worth giving here. The proof now invokes the inverse-of-a-product formula just before the calculation. |
| “$\mu(K)$ が有限なので、補題 2.6 により” | **Partly holds.** The original sentence already began with the $\mu(K)>0$ case, as Reader 2 observed. I put “positive and finite” together at the application so the reader can see both requirements at once. |
| “$\mu(V)\nu(V)$ は正で有限だから” | **Holds as a readability issue.** The product’s positivity and finiteness already appeared, but the reader had to find the order argument in a different proof. I named the common factor $c$, linked its two properties to its factors, and showed directly that multiplying by $1/c$ preserves the inequality and cancels $c$. |
| “積の単調性により二つの不等式を掛け合わせられる” | **Holds as a clarity issue.** The original step follows by two applications of the one-factor rule. I supplied the multiplier for each application and said to join the resulting inequalities. |
| “次に、この不等式の右辺で二つの下限を取る” | **Holds.** I identified the fixed first factor $\nu(O)$, put the $P$ infimum first, and linked the finite factor to the use of compact interiors. |
| “The argument is correct. The order is a little roundabout” | **Holds as a clarity issue.** The compact-interior infimum is now explicitly bounded below by $\rho(A)$ and above by the open-superset infimum, which equals $\rho(A)$. |
| “次の計算では、初めは $i$ を固定して” | **Holds as a style issue.** I shortened the explanation to the fact that each sum counts the same pairs $(i,P)$ once. That fact explains the switch of indices. |
| “同じ $c_i$ を使うと” | **Holds.** The preview now names each $E_i$, writes the rectangle $E_i\times c_iQ$, and identifies the section as belonging to the union of those rectangles. It also gives the conditions on $W,V$ identified by the mathematics review. |
| “有限な係数 $\nu(\operatorname{int} C)$ について式（2）を使うと” and “The symbols $P$” | **No problem.** GUIDE §2 allows local equation tags. Each reused symbol is introduced in its own proof with its own meaning. The tags and symbols were kept. |
| “The remarks 「Lean では…」” | **Holds for a reader following the proof.** Chapter 1 explicitly makes the notes skippable. They also serve the traceability required by GUIDE §3. I kept them and added the bridge references the mathematics reviewer identified. |
| “The rectangle language in the section intro” | **Holds in part.** I shortened the passage and kept the geometry of the section, which illustrates the count and describes the bound in Proposition 8.3. |

I confirmed the positive checks under “None found. Specific checks that passed” and “Section by section.” In particular, $F_i\subseteq O$ is used to locate its points in cells, the empty-cell contribution is zero, and Lemma 8.2 uses Hausdorffness to obtain Borel measurability of compact sets. The simultaneous choice of $V$ and the order of the infima work. These checks required no additional edits.

## Reader 2

| Finding opening in `review/reader-2.md` | Decision and revision |
|---|---|
| “二つの測度 $\mu,\nu$ による値の積” | **Holds.** The spaces of the measures were implicit and “assign” suggested an unused construction. I introduced the two measures on their respective spaces and moved straight from set-theoretic sections to the explicit sum. |
| “特に、どの断面にも高々三つの点しかないので” | **Holds.** The old bound equaled $\lvert X\rvert\lvert Y\rvert$ and its role in Lemma 8.1 was implicit. I added a third rectangle, used all four points on the left, and kept the eight-pair count. With $O=Y$ and $b=3$, the bound is $12<16=\lvert X\rvert\lvert Y\rvert$. |
| “いずれの和集合も、選んだ添字を一つずつ並べて” | **Holds as a clarity issue.** The needed enumeration was already suggested. The revision states the consecutive numbering and the two sources of disjointness. |
| “$\mu(K)$ が有限なので、補題 2.6 により” | **No logical gap.** The preceding case was positive and the compact mass finite. The small wording change responding to Reader 1 puts both conditions next to the application. |
| “$\mu(V)\nu(V)$ は正で有限だから” | **Holds as a clarity issue.** The cancellation now states the order-preserving multiplication and the reciprocal identity in place. |
| “定義 5.15 により $\mu(K)$ は有限でもある” | **Holds.** The cover argument needs $\mu(K)>0$. I removed the extra finiteness observation. |
| “「断面」「分割」「長方形」” | **No terminology problem.** The established names read naturally. I kept 「長方形」 and specified in the definition and the glossary that its sides are measurable. |
| “$D_P$ は、$i\in P$ なのに” | **No problem.** The display directly following this sentence lets the reader check the two kinds of excluded points. The sentence and display were kept. |
| “その部分と、近傍 $V$ に含まれる” | **Holds.** The revised preview names the part $E_i$ and writes its product with $c_iQ$. |
| “「読み」「版」などの禁止語” | **Agreed.** There was no issue to fix. |
| “8.1 証明中の「$P$ の選び方は” | **Holds.** I retained the finiteness argument and removed $2^n$. |
| “8.2 証明中の「$U$ は空でない開集合なので” | **The observation holds, and the sentence serves a proof step.** Theorem 5.8 assumes nonempty interior. The original sentence supplies it, so I kept it. |
| “Lean の注は、第1章に” | **Agreed.** The notes can be skipped. The added references are confined to those notes. |

I also confirmed “上記以外では、読者が使う道具はすべて前の章で与えられていた,” the checks under “見つからなかった。以下を確認した,” and the section comments beginning “難所は.” The two symmetry operations, left invariance, inner regularity, and the treatment of zero in the scaled infimum all work. The example and the cancellation sentence were the two additional issues repeated in the section comments and are addressed above.

## Reader 3

| Finding opening in `review/reader-3.md` | Decision and revision |
|---|---|
| “長方形 is a new notion and never used in the statements” | **Holds in part.** The statement uses sections and the sum, and the proof of Proposition 8.3 uses the rectangles to describe its sections. I kept the terminology, shortened the setup to a set-theoretic description, and removed the named $R$ and the unused assignment of weights. |
| “The purpose of sections is not stated” and “積の和を見積もるため” | **Hold.** The introduction now names both $\mu(S_y)$ as the quantity to bound and $\sum_i\mu(E_i)\nu(F_i)$ as the quantity to estimate from those bounds. |
| “Lemma 2.17 is stated for A_0,…,A_{n−1}” | **Holds as a clarity issue.** The finite families are now explicitly numbered from zero and their disjointness is stated at the point of use. |
| “Distributivity over finite sums and exchange of double sums” | **Holds as a clarity issue.** Chapter 2 establishes binary distributivity and already uses induction to extend it to finite sums. I named induction here and retained the reason that changing the order counts each admissible pair once. |
| “Cancellation by a positive finite number is justified by pointing at a proof” and “補題 2.6 の証明と同じく” | **Hold.** I gave the cancellation argument in place. |
| “The conclusion ‘ρ(A) = inf’ is not spelled out” | **Holds as a clarity issue.** The equality was displayed, but the two directions were partly implicit. I stated the two bounds on the compact-interior infimum and used them to conclude equality. |
| “The reason for using int C is cryptic” and “そのときの係数を有限にするため” | **Hold.** The revised preview identifies $\nu(O)$ and the order of the infima. The proof derives finiteness from compact finiteness and handles a zero coefficient in (2). |
| “The sentence in Proposition 8.3” | **Holds as a placement issue.** I moved the check that $O$ is Borel and put the choice $b=\mu(V)$ next to the application of Lemma 8.1. |
| “命題 (Proposition 8.3) is a label” | **No problem.** GUIDE §3 defines the proposition kind, and the label is harmless as the review says. I kept the numbered proposition. |
| “$P$ の選び方は、$I$ の各番号を入れるかどうかで” | **Holds.** Only finiteness matters here. I kept its justification. |
| “定義 5.15 により $\mu(K)$ は有限でもある” | **Holds.** I removed the observation. Positivity alone drives the contradiction in Lemma 8.2. |
| “二つの測度 $\mu,\nu$ による値の積 $\mu(E)\nu(F)$ を対応させる” | **Holds.** I removed the unused assignment while keeping the exact sum to be bounded. |
| “The Lean remarks are skippable” | **Agreed.** The Chapter 1 convention applies, and the bridge additions are within the skippable notes. |

The positive checks in “Section by section” and “I found no mathematical errors” hold, with three corrections to the review’s descriptions. In “Zero measure means a Borel set of positive value exists,” it is a **nonzero** measure that supplies a Borel set of positive value. In “The sup over compact sets is positive because ∅ is compact,” the empty compact shows the family is nonempty, while positivity comes from the inner-regular value $\mu(G)>0$. In “The order of the two infima (C first, then D, and the reverse),” the proof fixes $C$, takes the infimum over $D$, and then takes the infimum over $C$. The reverse inequality exchanges the measures. The chapter already used all three arguments correctly.

## Mathematics review

| Finding opening in `review/math.md` | Decision and revision |
|---|---|
| “Imprecise — the preview omits the smallness condition” | **Holds.** The cited example gives $S_0=\{0,2\}$ in the additive group $\mathbb R$, with $2\notin 0+V$. A common center alone leaves this possibility. The preview now states that $W,V$ are symmetric and that $WQ\subseteq V$. The proof already had those hypotheses. |
| “Imprecise — the Lean notes leave part of the measure correspondence implicit” | **Holds.** The existing section, Borel and subtype bridges are correct. I added the reference to Definition 2.16 for 8.1 and to Definition 5.15 for 8.2–8.4. The notes for 8.3–8.4 also point to the compactness bridge in Definition 1.3. |

I confirmed the positive findings beginning “All four numbered statements agree,” “The rectangle and section definitions,” “The partition convention,” “The unnumbered positive-compact assertion,” “For the cross bound (1),” and “For $\mathcal C(A)$.” The zero and empty cases work, and the measure-order swap uses the same proven inequality. The cited earlier results match their uses. The statement checks and the later Uses check are given above. The count of 65 numbered items was reproduced locally.

## Writer report

| Finding opening in `review/writer-report.md` | Decision and revision |
|---|---|
| “All three M results have their own items” | **Holds.** All three M results have distinct items, and the positivity lemma merits its own number because it is cited in both chapters 8 and 9. All four statements and mappings were kept. |
| “Private declarations are listed” and “Where its argument appears” | **The helper mapping holds.** I checked the membership condition and the two finite selections against `rectanglePatternCell`, `rectanglePatternCell_partition`, and `rectangle_selected_mass`. The existing passages for translate invariance, the positive compact, the first-index partition, the section inclusion, and the fixed-$Q$ bound still match the corresponding arguments. The four final helpers are still reflected by (1), the compact-interior infimum, (2), and the two successive infima. The positive compact’s finite mass is unnecessary for the text’s use of that helper. |
| “Earlier numbered citations” | **The cited items match their Lean names and uses.** The cancellation uses Chapter 2’s order rule directly now. The inverse-product calculation points to Chapter 5’s unnumbered formula. The added numbered references in the Lean notes were checked against their definitions. |
| “In 補題 8.1, the index of a cell” | **Holds as a likely reading difficulty.** The revision gives the two enumerations explicitly and keeps the pair $(i,P)$ explanation and the two-point cell in the example. |
| “In 命題 8.3, $W$, $Q$, and $V$” | **Holds for the preview.** I made the smallness and symmetry conditions and the common center explicit there. The proof already fixed $y$ before choosing $x$ and $i$. |
| “In 定理 8.4, the reader must keep one compact interior fixed” | **Holds as a likely reading difficulty.** I named the first fixed factor and the order of the infima before the construction. The intermediate inequality still shows the dependence on $C$. |
| “GUIDE §3 could explicitly exempt” | **No missing item.** GUIDE §3 already says D items are normally numbered, leaving room for this proof-local definition. The source name is private, and $D_P$ is used only within one proof. I kept it there. |
| “I found no mathematical correction needed in the layer 8 plan” | **Agreed.** The plan and downstream Uses agree with the Lean source and the manuscript items when traced by declaration name. |
| “I found no correction needed in the existing glossary rows” | **Agreed on mathematical accuracy.** To address the readers’ terminology concern, I clarified the chapter 8 rectangle row by giving its measurable sides. The section and partition rows already describe their use precisely. |
| “Statement alignment and numbering,” “Finite rectangle proof,” “Positivity on open sets,” “Compact-to-open comparison,” “Common neighborhood and outer regularity,” “Manuscript and glossary,” and “Report” | **The listed risks are real and the positive checks hold.** I repeated the alignment and proof checks relevant to this revision, checked the in-text references and the glossary, and accounted for the helper mapping above. |
| “`python3 checks/check_manuscript.py` exited successfully,” “`wc -l manuscript/08-uniqueness-on-compacts.md` returned,” and “The Lean correspondence was checked against source text” | **Confirmed as the writer’s baseline.** The new check and line counts are below. Lean correspondence was again checked against source. |

## Verification of the edits

| Change | Most likely failure and what I checked |
|---|---|
| Opening, section explanation and glossary | A shorter explanation could blur the measure domains or lose the link between pair membership and the union of the selected $E_i$. I checked that $\mu$ is on $X$ and $\nu$ is on $Y$, and that the fixed-$y$ membership test gives exactly the unchanged formula in Lemma 8.1. I checked the revised rectangle row against the definition and Chapter 1’s open-rectangle row. |
| Counting example | A third rectangle could introduce double counting, change the cell pattern, or leave the same trivial bound. I enumerated the finite products and sections with Python. The left sides are pairwise disjoint, each right side lies in $O=Y$, and the four sections are $\{a,b\},\{a,b,c\},\{d\},\{a,b\}$ in $u,v,w,z$ order. Both counts give 8, with maximum section size 3 and bound $12<16$. |
| Lemma 8.1 finite reindexing | Renumbering could select the wrong family or accidentally add an assumption that every cell contains a point. I checked that for fixed $i$ only cells with $i\in P$ contribute, and for fixed $y\in D_P$ only sides with $i\in P$ contribute. Enumerating a family by its indices preserves repeated empty sets, and Lemma 2.17 covers zero indices. Both sums count the same pairs. Empty cells still contribute zero even for infinite weights. For $n=0$ the single cell is $O$, and for $O=\varnothing$ every right side and cell is empty. |
| Lemma 8.2 finiteness deletion | The finite-cover contradiction could depend on a finite compact mass. I followed the inequalities through the proof. The argument compares the positive compact mass with a sum equal to zero if $\mu(U)=0$. Strict positivity suffices. |
| Proposition 8.3 preview and application | The group calculation could reverse the multiplication order or depend on the same index for every point of the section. I checked the order $w^{-1}q$ and the two separate uses of symmetry. Each $x$ in a fixed section can use its own index, and the containing set $yV$ is independent of it. The application still has measurable $O$, $F_i\subseteq O$, disjoint Borel $E_i$, and $b=\mu(V)$. The zero case precedes the positive-finite scaling, so the supremum step covers both. |
| Theorem 8.4 product and reciprocal | A multiplier could come from the wrong inequality, or cancellation could fail for $0$ or $\infty$ on one side. I checked the intermediate product $(\nu(O)\mu(V))(\nu(L)\mu(V))$ and the common factor $c=\mu(V)\nu(V)$ with $0<c<\infty$. The two monotonicity steps allow any nonnegative extended factors. Associativity and $c(1/c)=1$ recover the two remaining products, including when they are zero or infinite. I also sampled both steps in Python with zero, finite and infinite inputs. |
| Theorem 8.4 infima | A coefficient could vary during an infimum or the cofinal comparison could point the wrong way. I checked that each interior contains $A$, and that Theorem 1.12 supplies an interior inside every open superset $B$ of $A$. This proves both directions of the formula. With $C$ fixed, $\nu(\operatorname{int} C)$ is finite by compact finiteness. In the second infimum $\mu(L)$ is fixed and finite. Formula (2) covers a zero factor because each family is nonempty, including when $A=\varnothing$. |
| Lean notes | A bridge might be missing or the exposition might start relying on Lean. I checked `Set.mem_iUnion` against the two binders and checked the links to Definitions 1.3, 2.16 and 5.15. The hypotheses and the values used in each numbered statement are covered by the corresponding set or measure representation. The proofs read independently of all four notes. |

`python3 checks/check_manuscript.py` exited with status 0 and printed `6 chapter file(s), 65 numbered item(s), 0 error(s)`. The revised chapter is 199 Markdown source lines, up from 197. The glossary is 91 lines. Lean correspondence was checked against the source in this checkout. There is no Lean build here.
