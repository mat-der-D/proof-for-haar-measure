# Chapter 3 revision report

## Reader 1

| Finding, quoted by its opening words | Verdict and action |
| --- | --- |
| (a) “第6章では、開集合を使って” and “Borel 集合を含むすべての部分集合” | Holds. The modifier can mean supersets of Borel sets. The opening now says that chapter 6 builds an outer measure on every subset of $X$. |
| (b) “章題に「Carathéodory の判定法」とあります” | Holds. The title used a name that the text left unattached. I named the one-sided test immediately before Lemma 3.4 and gave it its own glossary row. |
| (c) “第2章の「可測集合」は σ-加法族の元です” | Holds as a reading issue. The qualifier was present, but the relation between the two definitions was implicit. The note after Definition 3.3 distinguishes the starting data and points to Theorem 3.6. |
| (d) “任意の $E\subseteq X$ を取る” | Holds. The choice was arbitrary, but the proof did not say so again when reusing (1). It now states that (1) holds for every test set before making the substitution. |
| (e) “$n$ にわたる上限を取り” | Holds. The proof now writes the fixed summand first, checks that $\mathbb N$ is nonempty, takes the supremum as in Lemma 2.5, and cites commutativity to put the summands in the final order. |
| (f) “よって $R_n\cap A_n=E\cap A_n$ である” | Holds as an omitted justification for one inclusion. I added the inclusion from $R_n\subseteq E$. |
| (g) “補題 2.4 により、$m(E\setminus(A\cap B))$” | Holds. In Theorem 3.6 the old wording credited the whole bound to finite support. The revised proof states the countable bound from Lemma 3.2 and then evaluates the series via Lemma 2.4. Both this proof and the proof of Lemma 3.4 specify $J=\{0,1\}$. |
| (h) “各点を、その点を含む最初の集合に割り当てれば” | Holds for the preview. Preserving the union supplies only part of the argument. I removed the preview and made the termwise comparison by monotonicity explicit in the proof. |
| “一つの集合を境にして” | Holds. The opening names the two pieces $E\cap A$ and $E\setminus A$. |
| “切り分ける” / “切り分け” | Holds where the wording leaves the equality unclear. The lead-in to Lemma 3.5 now refers to Definition 3.3 and says which set the equality is applied to. |
| “$A\in\mathcal S$ であることと” | Holds. Theorem 3.6 now puts the family of all splitting sets first and states its closure as the conclusion. |
| “残った部分の値を含む等式を作ってから” | Holds. The revised lead-in describes repeated use of the defining equality and the passage from partial sums to the series. |
| “文の長さは概ね適切でした” | Holds. I retained the surrounding prose and kept the new logical steps in separate sentences. |
| “三つ目の不等式は、集合が重なっていても成り立つ” | Holds as a duplication finding. Lemma 3.2 already states and proves the general inequality, so the preview was removed. |
| “Lean の注はユーザーの指示どおり” | Holds. Chapter 1 says that the Lean notes can be skipped, and the measure proof works without its note. I kept the note for traceability. |

The positive checks beginning “補題 3.5 の帰納法で、減算を使っておらず”, “定理 3.6 の共通部分の不等式の導出”, “定理 3.7 で $E=S$”, and “章末の定理 2.12 と 3.7 の接続” hold. The induction uses addition, the intersection estimate bounds exactly the two complementary pieces, the test $S$ contains every $A_i$, and Borel minimality gives the required inclusion. The first two received the explanations above. The other two passages were kept. The section checks beginning “外測度”, “集合を二つに分ける条件”, “互いに素な集合の和集合”, and “σ-加法族と測度” report the same sound arguments and qualify the positive verdict by the findings above. I found no additional problem in them.

## Reader 2

| Finding, quoted by its opening words | Verdict and action |
| --- | --- |
| 1a “三つ目の不等式は、集合が重なっていても成り立つ” | Holds. Disjointification by itself leaves the comparison with the original series to be proved. I removed the redundant preview. |
| 1b “また、各 $i$ について $m(B_i)\le m(A_i)$ なので” | Holds as a clarity issue. The proof now names the containment and monotonicity before applying Lemma 2.2. |
| 1c “$B_i=A_i\setminus\bigcup_{0\le j<i}A_j$ とおく” | Holds as a momentary notation ambiguity. The bound index is now $k$. The free indices in the disjointness argument remain $i,j$. |
| 1d “和集合が空でなければ、ある項の値が $1$ であり” | Holds as a clarity issue. The example states that the nonempty union has value $1$, and that the subadditivity proved for arbitrary sequences supplies the defining condition for disjoint sequences. |
| 1e “（1）で残りの部分の値が $0$ になるよう” | Holds. The text now recalls the universal quantifier on (1) before substituting $E\cap S$. |
| 1f “$n$ にわたる上限を取り” | Holds. The revised proof identifies the fixed summand and the partial sums, verifies the nonempty index set, and names the commutative step. |
| 1g “次の性質をもつ $X$ 上の σ-加法族 $\mathcal S$ がある” | Holds as a matter of emphasis. The statement now says directly that the family of all $m$-measurable sets is a σ-algebra. The exact-membership requirement is preserved. |
| 1h “$A\cup B=(A^c\cap B^c)^c$ なので” | The omission is real, but an explanation is unnecessary at this prerequisite level. Sets and their membership rules are assumed, and chapter 2 uses the analogous complement identity in its proof of Lemma 2.9. I kept the line. |
| 1i “各点の割り当て先は一つなので” | Holds. I used the direct $i<j$ argument for disjointness and reserved the least-index argument for the union equality. |
| “第6章では、開集合を使って、Borel 集合を含む” | Holds. The new opening says that the outer measure takes values on every subset of $X$. |
| “一つの集合 $A$ を取り、任意の集合 $E$ を” | Holds. The two parts are now described in parallel as the parts in and outside $A$. |
| “一つの集合で切り分ける等式を繰り返し使う” | Holds. The new lead-in identifies the equality by number and says it is used on successive remainders. |
| “$A$ を $A^c$ に替えると” | Holds as a wording improvement. I used 「置き換えると」 for substitution. |
| “凝った語や翻訳調” | Holds as a positive check. The revisions keep the terminology of chapters 1 and 2 and the qualifier on $m$-measurability. |
| “$\bigcup_i A_i$ の各点を、その点を含む最初の $A_n$ に割り当てる” | Holds that the assignment narrative repeats earlier material. I removed it and kept a short local proof of both properties of the pieces, so the conclusion does not rely on a separately cited supporting result. |
| “定義 3.1 直後の注（1a）は” | Holds. The preview was removed. |

The checks beginning “補題 3.5 の帰納法”, “(1)(2) の組み合わせと”, “定理 3.6 の共通部分の議論も”, “定理 3.7 は”, and “最終段落は” hold. I checked the two remainder identities, the directions of (1) and (2), the intersection estimate, the test set $S$, and the Borel restriction. The section checks beginning “3.1 外測度”, “3.2 集合を二つに分ける条件”, “3.3 互いに素な集合の和集合”, and “3.4 σ-加法族と測度” hold as qualified by the findings above. There were no further changes from these positive checks.

## Reader 3

| Finding, quoted by its opening words | Verdict and action |
| --- | --- |
| “第6章では、開集合を使って、Borel 集合を含む” | Holds on both points. The opening names the construction as an outer measure and specifies its domain as every subset of $X$. |
| “一つの集合を境にして任意の集合を二つに分けたとき” | Holds. I replaced the figurative phrase with the two set expressions. |
| “The intro says Borel measure requires” | Holds as a signposting issue. That sentence could prime the reader for a direct calculation on Borel sets. The opening now gives the general splitting argument as the route to the Borel measure in chapter 6. |
| “Def. 3.1 and Lemma 3.2 are correct” | Holds. The third axiom applies to disjoint sequences, and the lemma extends it to all sequences. I kept both statements. |
| “The paragraph ‘三つ目の不等式は’” | Holds. The preview duplicates the following proof and was removed. |
| “The disjointness of the $B_i$” and “The reader must supply $m(B_i)\le m(A_i)$” | The positive proof check holds. This reader found the comparison easy to supply. Reader 2 identified the omitted reason, and naming monotonicity costs only a short clause. |
| “In chapter 2, ‘可測集合’ means” | Holds as a reading issue. I added the distinction immediately after Definition 3.3 and pointed to Theorem 3.6 for the connection. |
| “I checked monotonicity, countable subadditivity” | Holds. The two-point function and the evaluations at $\{p\}$ and $X$ are correct. I clarified the check of the axioms before those evaluations. |
| “The text proves subadditivity for arbitrary sequences” | Holds. This is stronger than the disjoint-sequence axiom. The text now makes the implication explicit. |
| “これは単調である” | Holds that the justification was implicit. The revised example gives it in one clause. |
| “Lemma 3.4 proof: correct” | Holds on correctness and the implicit choice of support. The proof now states $J=\{0,1\}$. |
| “The induction: $R_n\cap A_n=E\cap A_n$” | Holds on correctness. I added the reverse inclusion identified by reader 1. The recurrence still uses only addition. |
| “The step to (1): the use of Lemma 2.5” | Holds. The revised text explicitly checks nonemptiness of $\mathbb N$. |
| “Reuse of (1) with $E\cap S$” | Holds. I added the reminder that (1) holds for every $E\subseteq X$. |
| “最初の $n$ 個の集合で切り分け” | Holds. I revised the lead-in to name Definition 3.3, the successive remainders, and the partial sums. |
| “The symbol $S$ here means” | I kept the notation. The union $S$ is local to the lemma, $\mathcal S$ is the family in the next theorem, and that theorem's proof refers to its own union directly. Its use of Lemma 3.5 introduces no new symbol $S$. |
| “任意の $A\subseteq X$ について、$A\in\mathcal S$ であることと” | Holds. Theorem 3.6 now states directly what the family of all $m$-measurable sets satisfies. |
| “The complement case, the intersection case” and “The union step” | Hold. The identities and order of closure steps are correct. I clarified the two-set estimate and used 「置き換えると」 in the complement argument. |
| “各点の割り当て先は一つなので、列” | Holds. The proof now uses $B_i\subseteq A_i$ and $B_j\cap A_i=\varnothing$ for $i<j$. |
| “The use of Lemma 3.5 with $E=S$” | Holds. Both intersection identities are visible in the proof, so I kept it. |
| “The symbol $\mathcal T$ was used for a topology” | The reuse across chapters is real. It does not warrant a change here because Theorem 3.7 explicitly declares $\mathcal T$ as its σ-algebra and has no topology in scope. |
| “Final paragraph: correct” | Holds on correctness and on keeping the application. The closing paragraph gives the full Borel argument, and the opening now also signals the route. |
| “切り分ける” / “切り分け” | Holds for the vague proof preview. I replaced it with a description of removing sets and applying the defining equality. |
| “仮定より” and “仮定により” | The variation is real. Both are ordinary mathematical Japanese and carry the same meaning. The guide allows connective variation, so I kept the existing sentence. |
| “The sentences are otherwise short and parseable” | Holds as a positive check. I preserved the vocabulary and targeted the reported transitions. |
| “The paragraph before Lemma 3.2 duplicates” | Holds. I removed the paragraph. |
| “The Lean remark for Thm 3.7 is skippable” | Holds. It stays as the traceability note for the representation in Definition 2.16. |
| “None are missing” | Holds for earlier mathematical results. I checked the cited results against chapter 2. Ordinary set membership and induction are available prerequisites. The fixes explain applications of results already present. |

The three priorities under “Overall” hold for the reasons above. The opening, the note on measurability, and the statement of Theorem 3.6 all changed.

## Mathematics audit

The verdict beginning “No wrong statements, proof gaps, or mathematical imprecision found” holds as a mathematics judgment. The reader reports identify places where the reader was left to supply a step. I checked the local Lean source and the chapter 2 adapter. The checks below use the field applications and constructor visible in the copy for the Mathlib types.

| Numbered item and finding opener | Verdict and action |
| --- | --- |
| 3.1, “The disjointness qualification could differ” | Holds that Definition 3.1 matches `MeasureTheory.OuterMeasure`. I checked the fields for zero, monotonicity, and the disjoint natural-number sequence bound in the local uses of `iUnion_nat`. The definition stays as written. |
| 3.2, “A pairwise-disjointness premise could have survived” and “The first-occurrence construction could lose points” | The audit passes hold. `Haar.outer_subadditive` has no disjointness premise. I checked the least-index construction, $B_i\subseteq A_i$, and Lemma 2.2. Only the explanation of the construction and comparison changed. |
| 3.3, “Restricting the test sets would weaken” | Holds. `Haar.SplitsOuter` and the definition both test every $E\subseteq X$. I kept the defining equality and added the vocabulary note after it. |
| 3.4, “The direction and scope of the hypothesis matter” and “Padding must preserve both” | The audit passes hold. `Haar.splitsOuter_of_le` uses the sum-of-parts upper bound for every test set. The padded union is $E$, masses past index $1$ vanish, and both inequalities yield equality at infinity too. I named the test and made the support explicit. |
| 3.5, “The second conclusion could be weaker” and “The passage to the full sum and recovery of equality” | The audit passes hold. `Haar.splitsOuter_disjointUnion` requires splitting and pairwise disjointness and gives both conclusions for the same union. I checked the induction, the fixed remainder, the nonempty supremum, and the zero remainder after substitution. The clarifications leave both conclusions intact. |
| 3.6, “Containment would be weaker than exact membership” and “Closure under general unions could be assumed circularly” | The audit passes hold. The revised statement that the entire family is a σ-algebra is equivalent to `Haar.exists_split_sigmaAlgebra`. The family of all sets satisfying the condition is the witness, and the biconditional specifies precisely its members. The proof establishes finite closure before applying Lemma 3.5 to disjoint differences. |
| 3.7, “The given σ-algebra and the domain of agreement” and “The measure law must apply on the prescribed σ-algebra” | The audit passes hold. `Haar.measure_of_outer` fixes the σ-algebra and gives agreement on its members. In the proof the union is in that σ-algebra and each input set splits. I checked that `Haar.exists_measure_of_measurable_values` packages the two laws via `Measure.ofMeasurable` and gives agreement there. The statement, proof, and note stay as written. |

- “The assertion 「三つ目の不等式は” holds mathematically, and the two-set bounds do follow by padding. I removed the preview for duplication and made the two stages of padding and summation explicit.
- “In the two-point example” holds. I checked the singleton subsum in Theorem 2.1, the zero value in the empty-union case, and the two splitting tests. I made the value of the nonempty union explicit.
- “The union of zero terms” and “Empty tests and empty pieces” hold. Zero terms give zero mass, repeated empty sets are pairwise disjoint, repeated nonempty terms contribute an empty later piece in the successive differences, and the arguments allow $X=\varnothing$. Chapter 1 supplies the empty-intersection convention, and $X$ has the splitting identity in the example. No edge-case addition was needed.
- “I checked the Uses columns for layers 4–9” holds. The direct uses are in layer 6. I checked the one-sided test at plan 6.8, the outer-measure fields at 6.6, and the exact splitting family and Borel restriction at 6.9a. In particular, the closing paragraph uses Theorem 2.12 to get inclusion of Borel sets before it applies Theorem 3.7. These dependencies still have the same numbered inputs.
- “All references to earlier numbered items” holds. I checked the finite-subsum formula (2.1), termwise comparison (2.2), partial-sum supremum (2.3), finite support (2.4), addition through a nonempty supremum (2.5), σ-algebra and measure laws (2.7 and 2.16), and Borel minimality (2.12). Chapter 1 supplies indexed unions, and chapter 2 supplies pairwise disjointness and extended nonnegative arithmetic. The newly explicit references use those same results.

## Writer report

| Finding or check, quoted by its opening words | Verdict and action |
| --- | --- |
| “The function takes extended nonnegative values” through “With a fixed σ-algebra of splitting sets” | The seven correspondence claims hold. The source checks are given item by item above. Only Theorem 3.6 was reworded within a numbered statement. |
| “Definition 3.1 adds a numbered entry” | Holds. The disjoint-sequence axiom plus Lemma 3.2 gives the plan's arbitrary-sequence formulation. The chapter keeps the definition, the three supporting lemmas, the two conclusions of Lemma 3.5, and finite closure within Theorem 3.6. |
| “The Lean helper is omitted” and the entries from `initialUnion_zero` to `splitsOuter_iUnion` | The mapping of the helpers holds. I checked the zero and successor prefixes, the successive differences, the induction, the two-set bound and the three closure operations against the source. The proof of Theorem 3.6 now shows disjointness directly and still obtains the same union by the least index. The prefix and helper declarations remain represented by ordinary set expressions. |
| “A term of value $1$ bounds the series” and the remaining earlier-reference entries | Hold. The source checks above cover all eight entries. The text makes the applications of Lemmas 2.4 and 2.5 more explicit. |
| “In Lemma 3.5 the remainder changes” | Holds, as confirmed by all three reader reports about the supremum step. The revised proof writes the constant first and identifies both inputs to the supremum calculation. |
| “The second application of (1)” | Holds. The identities were already written out. I added the quantifier reminder all three readers requested. |
| “The proof of Theorem 3.6 uses the intersection and complement arguments” | Holds. The reader reports identify compression in the bound and disjointness justification. I separated the two uses of subadditivity and finite support and gave the local $i<j$ argument. |
| “`GUIDE.md` §3 could state the order” | The potential ambiguity holds, and the writer followed the precedent of the finished chapters. I kept the proof followed by the Lean note. No guide edit was needed for this revision. |
| “The existing entries of `terms.md` worked” | Holds for the four original chapter rows. The review exposed a missing link between the title and the body, so I split the last row into the equality and the one-sided test, each with its own first use and Lean mapping. |
| “`DECOMPOSITION.md` could add a row” | Holds as a plan documentation observation. Lemma 3.2 already reconciles the formulations in the chapter. No plan edit was needed for this revision. |
| “Outer-measure definition and subadditivity”, “Criterion and example”, “Disjoint-union proof”, “σ-algebra and restriction”, “Terminology and presentation”, and “Numbering and traceability” | These verification findings hold for their stated checks. The review uncovered presentation issues within several of the same passages. The accepted changes and rechecks are listed here and below. |
| “`python3 checks/check_manuscript.py` passed”, “`wc -l manuscript/03-outer-measures.md` reported”, and “I checked the declaration correspondence” | The original results and source-review scope are consistent with this copy. I reran the format check, recounted both files, and checked the revised wording against Lean source. |

## Risks and checks for the edits

| Edited passage | Most likely failure and what I checked |
| --- | --- |
| Opening and the lead-in to Definition 3.3 | The opening could conflate the domains of the outer measure and the resulting Borel measure. I checked that it assigns values to every subset at the outer-measure stage, describes the two pieces from Definition 3.3, and agrees with the final restriction argument and plan 6.8–6.9a. |
| Removal of the preview and proof of Lemma 3.2 | The proof could lose either half of the original argument. I checked that the pieces are disjoint, that every point in the original union occurs in its first piece, and that termwise monotonicity followed by Lemma 2.2 compares their series to the original one. Renaming the bound index leaves the first term and repeated terms covered. |
| Measurability note | The wording could imply that an arbitrary σ-algebra was assumed for Definition 3.3. I checked that Definition 2.7 starts with a specified family, Definition 3.3 starts with a splitting equality, and the forward reference only announces their connection. |
| Two-point example | Giving the union value alone might leave the axiom unproved in one case. I checked the zero value and nonnegative series for the empty union and the value $1$ and singleton lower bound for the nonempty union. I also checked monotonicity when the smaller set is empty or nonempty. |
| Criterion lead-in, proof of Lemma 3.4, and glossary | Naming the test could reverse the inequality or identify the test with a different Lean statement. I checked the displayed direction and its universal scope, the converse from the defining equality, and the source of the reverse bound. The support set includes both indices even if one term has mass zero. The glossary points separately to `Haar.SplitsOuter` and `Haar.splitsOuter_of_le`, where each name is introduced. |
| Lemma 3.5 lead-in and induction | Removing one set at a time could hide why the new term is the whole $E\cap A_n$. I checked both inclusions using disjointness and $R_n\subseteq E$, and checked the zero prefix and the update to $R_{n+1}$. |
| Lemma 3.5 supremum and substitution | The remainder must stay fixed while $n$ varies, and substituting a subset must preserve every summand. I checked $E\setminus S\subseteq R_n$, the order of the summands in Lemma 2.5, and $0\in\mathbb N$. Every $A_i$ is in $S$, so $E\cap S$ preserves the intersections and has empty remainder. The calculation admits infinite values without cancellation. |
| Theorem 3.6 statement and complement step | The shorter statement could conceal which sets the σ-algebra contains. I checked that “集合全体” means exactly the sets satisfying Definition 3.3 and that the closure proof applies to that family. Replacing $A$ by $A^c$ interchanges the two parts by the definitions of complement and difference. |
| Theorem 3.6 intersection and union steps | The proof could assume closure too early or compare the wrong remainder terms. I checked the remainder identity, the union bound from Lemma 3.2, and the reduction to the first two terms via Lemma 2.4. Complement and intersection closure give binary union closure, so each prefix lies in the family, including the empty prefix. Each difference then belongs to the family. For $i<j$, $B_j$ avoids $A_i\supseteq B_i$, and the least-index argument gives equality of unions before Lemma 3.5 is used. |

No further issue emerged from these checks.

## Numbering and verification

All seven item numbers, kinds, and Lean names were retained. Theorem 3.6 is the only numbered statement with changed wording. All three readers found that the existential phrasing obscured the family being characterized, so the revised statement names that family directly. The exact correspondence with `Haar.exists_split_sigmaAlgebra` is described above.

- `python3 checks/check_manuscript.py` exited successfully with `3 chapter file(s), 40 numbered item(s), 0 error(s)`.
- The Markdown source for chapter 3 is **169 lines**, up from 167. The glossary is **70 lines**, up from 69. Its only change is to the row introduced by chapter 3 for the Carathéodory terminology.
- Lean correspondence was checked by reading the local source. The format checker covers numbering, references, and attributes. A Lean build was unavailable in this copy.
