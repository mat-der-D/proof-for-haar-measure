# Chapter 6 revision

Chapter 6 has 226 lines, up from 222. The glossary has 93 lines. `python3 checks/check_manuscript.py` exited with status 0 and printed `6 chapter file(s), 70 numbered item(s), 0 error(s)`. The correspondence review used the local Lean source.

## Numbered items

All nine items retain their numbers, kinds, and Lean names. Definition 6.6 now states the three conditions its proof verifies and uses $m^*$ for the resulting outer measure. The same notation carries through Lemma 6.7, Proposition 6.8, and the proof of Theorem 6.9. The sentence added to 6.9 names the regularity already implied by conditions 2–4. The four conditions themselves stay as stated. The draft's order of 6.3 and 6.4 relative to the decomposition plan predates this revision.

## Reader 1

| Finding | Judgment and edit |
|---|---|
| “難所は「内容」という新語” and “「内容」は日本語では普通名詞” | Partly holds. Moving from finite real values to extended values merits a reminder at 6.2. The bold term and the four laws already define 内容, and the guide reserves English glosses for terms that lack established Japanese wording. Kept the Japanese term and added the reminder. |
| “「空集合と二つのコンパクト集合の和集合は” | Pass confirmed. Lemmas 1.4 and 1.5 give the compact sets needed for the four laws. |
| “「同じ式を任意の部分集合について定めておく」と” | Holds as a motivation and placement finding. The lead-in now names the later use of arbitrary subsets in the translation calculation. Removed the detached paragraph about the two indexing families. The uses of the empty compact remain at the two suprema in 6.8. |
| “例の「$b(U)=1$」は” | Holds. Added the upper bound from $h(K)\le1$ for every compact $K$. |
| “例の最後の文「外側から開集合で近似すると” | Holds. Wrote the explicit comparison at $\{0\}$ and connected it to the compact lower bound in 6.9. The later existence proof uses that lower bound. |
| “冒頭の説明「もとの開集合一つにつき” | Holds. The introduction now names Theorem 1.13 and the inequality $h(L_i)\le b(U_i)$ at each selected index. |
| “証明内の「$\sum_{i\in J}h(L_i)\le” | Holds as a small reading aid. Named monotonicity of addition from Chapter 2, where it is given in prose. |
| “$U_i$ を各 $i$ について選ぶ操作は” | The diagnosis holds. The judgment that this can stay implicit does not hold for this manuscript. A whole family is needed in the next paragraph, and Chapter 4 supplies the choice principle explicitly. Added its application in 6.5. |
| “最後の段落（$t$ を取って矛盾を導く）” and “命題 6.5 の最後の段落は” | Holds as a length and clarity finding. The bound with $\varepsilon=1$ proves finiteness, after which the ordinary real limit gives the result. |
| “定義の形をしたブロックに「証明」が” and “定義 6.6 の「$m(A)=m^*(A)$” | The ambiguity and second-symbol findings hold. The suggestion to turn the whole item into a proposition is declined because `Haar.CompactContent.outerMeasure` defines an outer measure. The definition now states the property being verified and uses $m^*$ throughout. |
| “最終段落の「先ほどの不等式を合わせると」” | Holds. Identified the previous inequality by writing it out. |
| “節の見出し「開集合で分ける」は” and “節冒頭の「外側の開集合で” | Hold as clarity findings. The heading now names measurability, and the introduction names $W\supseteq A$, $K\subseteq W\cap U$, and the part $A\setminus U$ that $W\setminus K$ covers. |
| “節冒頭で「正則 Borel 測度」と名づけます” and “節 6.5 冒頭の「正則 Borel 測度」の命名” | The missing application holds. Kept the term used in the chapter title and explicitly used it in 6.9, where the finiteness and regularity conditions already appear. |
| “定理 6.9 の証明は、局所コンパクト性を” | Pass confirmed for the compact-finiteness paragraph. Theorem 1.12 is where that paragraph uses local compactness. The full proof also relies on local compactness through its Chapter 6 lemmas and propositions. |
| “定義 6.3 の導入文「どの開集合の値も” | Holds as a phrasing finding. The inequality was correct. The introduction now says directly that the values of the open supersets have infimum $m^*(A)$. |
| “定義 6.2 の導入文「それらの値を” | Holds. Removed the duplicate description of a supremum. The first sentence says which values to take the supremum of. |
| “命題 6.4 の導入文は、上記のとおり” | Holds. Addressed by the indexed formulation above. |
| “命題 6.5 の「最後の不等式は” | Holds for the quoted sentence, which occurs in 6.4. Replaced the wording with the finite-subsum bound from Theorem 2.1. |
| “命題 6.8 の例の結び” | Holds for the example after 6.3. Addressed by the displayed comparison in the prose and its connection to 6.9. |

“数学的な誤り” and “節ごとの通過記録” are confirmed for the content laws, the refinement and finite sum in 6.4, the error sum and supremum in 6.5, the equality in 6.7, the two nonempty compact families in 6.8, and all four conclusions in 6.9. The reader's broad pass misses the simultaneous selection in 6.5. The example computes the right values, with the upper bound now explicit.

## Reader 2

| Finding | Judgment and edit |
|---|---|
| “Intro to 定義 6.3” and “The direction is stated backwards” | The readability concern holds. The reversal claim does not hold, since each $b(U)$ being an upper bound of $m^*(A)$ is equivalent to $m^*(A)\le b(U)$. The revised sentence gives the infimum directly. |
| “Example after 定義 6.3, no lead-in” | Holds. The first sentence gives the purpose, and the last gives the comparison at $\{0\}$ and its consequence for 6.9. |
| “空集合の値は $0$ で、包含関係に関して単調である” | Holds for the unexplained monotonicity. The example now observes that a superset still contains infinitely many of the specified points. The empty-set value is immediate from the definition. |
| “$b(U)=1$” and “外側から開集合で近似すると、こうして” | Hold. Added $b(U)\le1$, the strict comparison, and the link to 6.9. |
| “Proof of 命題 6.4, first paragraph” and “$J$ is used” | Holds. Specified finite $J$ for the general finite-union claim. The particular $J\subseteq\mathbb N$ still comes from Theorem 1.13. |
| “もしそのような $U_i$ がなければ” and “Finiteness of $m^*(A_i)$” | Holds. The new wording identifies both the proposed lower bound on the open-superset values and the greatest lower bound it would exceed. The singleton-sum argument supplies finiteness. |
| “Final paragraph of 命題 6.5” and “得られた上界 $S+\varepsilon=t$ に反する” | Hold as clarity findings. Used the finite bound at $\varepsilon=1$ and the real limit. |
| “定義 6.6” and “The symbol $m$ is introduced” | Hold. The block states the outer-measure conditions as its assertion, and one symbol suffices. The Lean note describes the structure behind the definition. |
| “6.3 intro” and “The term is defined inside a running paragraph” | The missing application holds. The term now appears in the conclusion of 6.9. Running prose is suitable here under the guide because there is no separate numbered regular Borel measure declaration in the layer. |
| “そこで定理 3.7 を Borel σ-加法族に適用すると” | Holds as a signposting suggestion. The proof now explicitly invokes measurability of every Borel set to license the application. |
| “候補” | Holds in these passages. Removed the detached paragraph and named the admissible set or bound directly in 6.7 and 6.9. |
| “上から押さえる最小の数” | Holds as an economy finding. The earlier definition of supremum suffices. |
| “The remark ‘下限を取るときには” | Holds in scope. Removed the $X$ remark. The earlier chapter defines even an empty infimum, and the application with $X$ in 6.9 explicitly calls it open. |
| “定義 6.2 defines $b(B)$ for arbitrary $B$” | Holds for the evaluations in Chapter 6. Layer 9.1a uses arbitrary subsets, and the Lean definition takes any subset. Kept the domain and explained the later use. |
| “The restatement ‘Borel 集合 $A$ を取ると” | Holds. Merged the appeal to Borel agreement into the substitution that proves outer regularity. |
| “I found no instances of the flagged words” | Pass confirmed for the cited style concerns. |

“Mathematical errors” and “Section by section” correctly pass the example, the refinement and error sum, the two supremum steps, and the compact and regularity estimates. The upper bound in the example needed to be written, and the whole sequence of open supersets needed the additional argument.

## Reader 3

| Finding | Judgment and edit |
|---|---|
| “Real values versus extended values” | Holds as a local reading difficulty. Chapter 2 already defines the inclusion of nonnegative reals in $[0,\infty]$. The lead-in to 6.2 now applies that convention to $h(K)$. |
| “最後の不等式では、$m^*(A_i)$ の最初の” | Holds. Added Theorem 2.1 to the bound by $S$ in 6.5. |
| “「正則 Borel 測度」 is defined but never used” | Holds for the original theorem wording. Named the property explicitly in 6.9 and kept the prose introduction. |
| “「こうして」 in the example” | Holds. Wrote the strict inequality and its consequence for $\mu$ in 6.9. |
| “The end of 命題 6.5 is clumsy” | Holds. Used $\varepsilon=1$ for finiteness and then the usual limit. |
| “「候補」” and “The lead-in to 定義 6.3” | Hold as readability findings. The edited proofs identify the open or compact set directly, and the introduction defines the infimum in one sentence. |
| “The lead-in to 命題 6.8” | Holds. Naming $W$ makes it distinct from the region outside $U$. |
| “開集合の値は選んだ添字ごとに一度だけ” | Holds. The introduction now gives the inequality for the one compact set at each selected index. |
| “Proof environment after a definition” and “定義 6.6 renames $m^*$ as $m$” | The unclear proof target and duplicated notation hold. Kept one numbered definition to match the Lean construction and stated the property being verified within it. |
| “The sentence after 定義 6.3 about the empty set” | Holds. Dropped the detached sentence about $X$. Both checks using $\varnothing$ stay where Lemma 2.5 is applied. |
| “The explanation 「その上限を取れば” | Holds. Removed the repeated description. |

“Mathematical errors” and “Section by section” correctly pass 6.1, the example, the finite refinement, the summation and strict-infimum estimates, 6.7, both inclusions and supremum steps for 6.8, and the four conclusions of 6.9. The overall pass on 6.5 overlooks simultaneous choice.

## Mathematics review

| Finding | Judgment and edit |
|---|---|
| “任意の実数 $\varepsilon>0$ を取る” under “6.5 proof, lines 100–106” | Holds. One witness at each index gives no sequence by itself under the stated prerequisites. Applied Fact 4.3 to subsets of the set of admissible pairs $(i,U)$ that assign at most one open set to each index. The empty subset starts the application, chain unions preserve single-valuedness, and a missing index lets a maximal subset be extended. |
| “局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ から” under “6.6, lines 123–127” | Holds as a correspondence clarification. Added the Lean note for `OuterMeasure.measureOf`, which is assigned `CompactContent.outerValue`. |
| “定義 5.15 では、コンパクト集合上で有限であること” | Holds. An arbitrary topological space can have compact sets outside the Borel domain, as in the indiscrete two-point example. Stated this terminology for Hausdorff spaces and cited 2.13 and 2.14. |
| “Lean では、`BorelSpace.measurable_eq` により” | Holds. Referred to the note to 2.16, named the construction and extensionality lemmas, and spelled out the compact bundle in condition 2 and the set and proof indices in conditions 3–4. |

“All nine numbered statements match” holds. I checked the four content laws and arbitrary topological space in 6.1, the full subset domains and bound directions in 6.2 and 6.3, openness only in 6.4, arbitrary sequences in 6.5, the three structure fields in 6.6, open-set agreement in 6.7, arbitrary test sets in 6.8, and the four simultaneous Borel conclusions in 6.9. The proof and unnumbered-claim passes (“Opening and setup”, “Real-line example”, “6.4 proof and finite-union claim”, “6.5 proof apart from the choice step”, “6.6 proof”, “6.7 proof”, “Lead-in to 6.8 and proof”, and “6.9 proof”) also hold, with the wording edits recorded above. The observation “For a finite or empty indexed family” holds by padding with empty sets and using 2.4. That case needs no added proof in the chapter.

“Every result of Chapter 6 used in the later layers is available” holds. I checked the content laws for 7.8 and 7.9, the absence of a direct Chapter 6 use in Layer 8, and the two arbitrary-set definitions for 9.1a and 9.1. For 9.2, 6.9 still provides agreement on Borel sets, the compact lower bound and finiteness, and both regularity formulas. The plan-number discrepancy in 9.1 reflects the draft's existing order. “All explicit references to earlier results” holds, and the revised references pass the checker too.

## Writer report

- “I put the two formulas” and “Lemma 6.7 is the sole numbered supporting result” hold. The example uses both formulas and the regularity proof cites 6.7. Kept the order and the numbered support lemma. The correspondence table beginning “The `mass` field assigns” agrees with the statement checks above.
- “Proposition 6.4 uses $h(L_i)\le b(U_i)$ directly”, “The proof of Lemma 6.7 compares”, and “The first paragraph of the proof of Proposition 6.4 proves” hold. Made the index and addition steps visible. The underlying compact-supremum and finite-union arguments pass.
- “The comparison with any one open superset”, “The proofs use the lower-bound property”, “The first paragraph of the proof of Definition 6.6”, and “The second paragraph of that proof” hold. Checked the direction of each bound and used $m^*$ consistently.
- “Proposition 6.5 chooses each $U_i$ by showing” holds for existence at one index. It misses the passage to a sequence, which now follows by Fact 4.3. “The recursive remainder is Lean support”, “The strict positivity”, “The finite budget calculation”, and “The opening paragraphs of the proof of Proposition 6.5” hold. Kept the geometric errors, added the 2.1 reference, and shortened the final passage to zero error.
- “The two supremum steps”, “In Proposition 6.8, disjoint additivity”, “The first paragraph of the proof of Theorem 6.9”, “The second and third paragraphs”, “The fourth paragraph substitutes”, and “The last paragraph sandwiches” hold. Clarified which earlier bound is combined in 6.8, which hypothesis permits restriction in 6.9, and which infimum gives outer regularity.
- “The structure fields” and “Earlier results cited” hold. The four laws belong together with `mass` in 6.1. I checked the compact-interval and interior facts cited in the writer's report and the new reference to Fact 4.3.
- “Proposition 6.8 has two successive supremum steps” holds as a potential reading difficulty. The proof already states which variable varies at each step. Kept that structure and clarified the opening and the combined bound.
- “Proposition 6.5 passes from one error per set” holds as a potential difficulty. The displayed $\delta_i$ and the partial-sum calculation already make the allocation explicit. The revision supplies the sequence and the reference for its comparison sum.
- “The example uses two facts about compact sets” holds. Kept the closedness and compact-interval arguments and exposed the example's purpose and upper bound.
- “In `DECOMPOSITION.md`, the description of `CompactContent` could say” and “In `manuscript/GUIDE.md` §3” hold as editorial observations. Chapter 6 already distinguishes binary subadditivity and places the two definitions together. The new note to 6.6 puts the proof immediately after the item, followed by the Lean note, as in the finished chapters. Both guidance files are outside the edit scope.
- “I found no existing glossary row that needed correction” holds for rows from Chapters 1–5. Updated the Chapter 6 rows for the outer-measure symbol and the Hausdorff scope of regular Borel measure.
- “Statements and Lean correspondence”, “Finite cover and the series estimate”, “Splitting”, “Regularity and later use”, “Terminology and references”, and “Formatting and scope” identify valid checks. The results below record their application to the revision. The original checker result still holds, and 222 lines was the draft length.

## What was most likely to go wrong in each change

| Change | Check |
|---|---|
| Lead-ins to 6.2 and 6.3 | The revised language could narrow either domain or reverse a bound. I checked that both definitions still take arbitrary subsets, $h(K)$ is finite in $[0,\infty]$, and $m^*(A)\le b(U)$ for every open superset. Chapter 9 needs the wider domain of $b$. |
| Removal of the detached indexing paragraph | Lemma 2.5 needs nonempty families even for empty differences or intersections. Both applications still admit the empty compact explicitly, and Chapter 1 gives $X$ as an open superset of any $A$. |
| Example | The upper bound could be missed again, or the comparison with $\mu$ could use a set outside its domain. Every content value is $0$ or $1$, the interval $[0,r]$ lies in each relevant $U$ for small $r>0$, and the compact singleton is Borel by 2.14. The reference to 6.9 explains the example's consequence after the computation. |
| Finite-cover estimate in 6.4 | Counting one open value twice at the same index would invalidate the bound. Theorem 1.13 gives a single $L_i$ for each $i\in J$. The pointwise bounds pass to the finite sum by monotonicity, and Theorem 2.1 covers that finite subsum. The induction still includes empty $J$. |
| Strict approximation and choice in 6.5 | At an infinite term the strict inequality fails, and arbitrary unions of partial selections may conflict. Singleton subsums bound each term by the finite $S$. In a chain any two assignments come from comparable members, the union uses admissible pairs, and adding a single admissible pair at an omitted index yields a proper extension. These are the hypotheses and maximality argument for Fact 4.3 as stated. |
| Removing the error in 6.5 | Letting the error go to zero could implicitly assume a finite left side. The bound for $\varepsilon=1$ establishes it. The finite comparison bound follows from 2.1 and the geometric sum, including $n=0$. Lemma 2.3 gives the bound for the whole sum before the real limit. |
| Definition 6.6 and the use of $m^*$ through 6.9 | A symbol substitution could obscure when the axioms become available. The proof verifies zero, monotonicity, and the disjoint-sequence inequality before 6.7 and 6.8 use the outer measure. The note matches the assignment to `measureOf` in Lean. |
| Open measurability in 6.8 | The new wording could confuse the two complements or the order of suprema. $W\setminus K$ is open because $K$ is closed, and it contains $A\setminus U$ because $K\subseteq U$ and $A\subseteq W$. The first supremum varies $J$ with $K$ fixed, and the second varies $K$ with $W$ fixed. Their common upper bound is $b(W)$ before taking the infimum over $W$. |
| Regularity terminology and proof in 6.9 | The term could imply compact equality or permit undefined evaluations. Hausdorffness makes compact sets Borel, and opens are Borel by 2.13. The measure construction uses the inclusion required by 3.7. The compact bound still follows from all open supersets and then one finite compact neighborhood. Open value agreement and measure monotonicity still give the two regularity formulas. |
| Lean note to 6.9 and glossary | The note could confuse the compact subtype with the set indexed in inner regularity or confuse construction and uniqueness. I checked each index against the Lean signature and both bridge names against `Haar/Measure/Basic.lean`. The glossary edits are confined to the two Chapter 6 rows whose notation or scope changed. |

The recheck found no additional proof problems.
