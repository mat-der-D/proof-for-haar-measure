# Chapter 7 revision report

The revision addresses points where the reader has to infer a hypothesis, identify the role of a symbol, or wait to see how an abstract argument is used. All eight numbered items retain their kind, number, and Lean declaration. Definition 7.5 now says in the item itself that the reference compact $K_0$ is fixed. The quotient and its hypotheses are the same. The two Lean correspondence corrections are in the notes after Definitions 7.1 and 7.5.

## Reader 1

Findings and pass observations from `review/reader-1.md`.

- **“$F$ を添字とする左移動” / “被覆に使える添字の個数の集合” — Holds as a reading issue.** The reader has seen indexed families, and here the indices are actual group elements. The opening now identifies $g\in F$ as the index of $gU$. Lemma 7.2's proof now identifies the set of possible cardinalities as the values $|F|$ for finite covers.
- **“Prop 7.4 uses N(K,L)” — Holds.** The application of Lemma 7.2 is valid, and the interior hypothesis on $L$ explains why $L$ can serve as the translating set. The proof now names that hypothesis and gives the two minimizing sizes explicitly.
- **“K₀ も空でないから” — Holds.** The interior of $K_0$ is contained in $K_0$. The text now gives this reason and points to the zero-count clause of Lemma 7.2.
- **“$A_U,B_U$ はそれぞれ” — Holds.** All three readers reported the delay in seeing what the expressions are for. The proof now previews the empty-set equality and the union inequality. It says explicitly that constants retain their values when $f_U$ is replaced by $h$.
- **“補題 7.6 により、座標 $K$ の上界” — Holds.** Chapter 4 uses $j$ to index a coordinate value. The proof now identifies $K\in J$ with that index and gives the uniform bound in the notation of Theorem 4.6.
- **“特に $G\in I$ であり、$T_G=I$ である。” — Holds as a placement issue.** The identity $T_G=I$ now appears where the proof first uses comparisons valid for every $U$.
- **“$G$ は開集合で $1$ とすべての逆元を含む” — Holds.** Closure under inversion is the property in Definition 5.10. The finite-intersection proof now includes $G$ as the empty intersection, with symmetry covered by the same membership argument.
- **“命題 7.3 の各式を共通の正の分母” — Holds.** The original wording names neither summand. The proof now displays the identity with $N(K,U)+N(L,U)$ in the numerator and $f_U(K)+f_U(L)$ on the other side.
- **“それを基準に選んだコンパクト集合に必要な個数で割る” — Holds.** The introduction splits counting and dividing into two sentences.
- **“基準にした集合の内容は $1$ なので” / “The last sentence of the chapter intro” — Both observations hold.** Naming $K_0$ makes the evaluation point clear. The sentence is worth keeping because the lower bound from Theorem 6.9 explains the choice of normalization.
- **“The second paragraph of 7.2” — Holds.** The existing explanation sets up the ratio and its value on the reference set. The next lead-in now identifies the bound on that ratio. **“The terminology is consistent” / “Nothing else is repeated or ornamental” — Hold.** The glossary clarification preserves the existing Japanese terminology.
- **“Section 7.1 (被覆数): reads well” / “Section 7.2 (正規化): reads well” / “Section 7.3 (集積値から内容を作る): the hardest section” / “None found. Specifically checked” — Hold as pass observations.** The proof checks in the final section below cover the least-element and count laws, the refinement and normalization, the finite-intersection condition, the comparison, and the separating neighborhood. The Hausdorff hypothesis for Theorem 5.14 is present. The localized edits address the reported slow spots.

## Reader 2

Findings and pass observations from `review/reader-2.md`.

- **“1-1. 正規化の節の冒頭” / “定義 7.5 の記法” — Hold.** The proof of positivity now derives $K_0\ne\varnothing$ from its nonempty interior and identifies the clause of Lemma 7.2 it uses. Definition 7.5 and the setup of Theorem 7.8 now explicitly tie $f_U$ to the fixed $K_0$.
- **“1-2. 定理 7.8 の前の段落” — Holds.** Its topic is the choice of approximation index for disjoint additivity. The explanation and the real-line example now sit with the definition of $T_V$ in the proof. The example spells out membership by inclusion.
- **“1-3. 不等式を $h$ に「移す」議論” / “値一つの誤差は” — Hold.** Two examples precede the general comparison. The coordinate estimate states the strict $\varepsilon/2$ bound, while the sum estimate retains the strict $\varepsilon$ bound.
- **“1-4. 補題 7.6 の前置き” / “動機の説明は足りませんが” — Hold for the missing link to boundedness.** The lead-in now identifies $N(K,K_0)$ as an upper bound independent of $U$. The existing paragraph on why the ratio is taken and the example of the ratio give the rest of the context.
- **“1-5. 記号の衝突” — Does not hold as a problem requiring revision.** The bare $T$ is local to Proposition 7.3(4). Theorem 7.8 defines $T_V$ and $\mathcal T$ afresh, and Chapter 5's $T$ was local to its own proof. The reader also reported no confusion. The symbols in Proposition 7.3 remain in place.
- **“その個数は $|F_K|+|F_L|$ 以下である” — Holds as a pass.** The phrase refers to the size of the finite union and is natural here. No edit.
- **“不等式を $h$ に移す” — Holds as a matter of wording.** The revised proof says the comparisons also hold for $h$ and expresses the equality argument as proving both inequalities. It keeps the Chapter 4 term 集積値 throughout.
- **“そこでの測度の値も $1$ 以上になる” — Holds.** The introduction names $K_0$ as the set at which the measure is evaluated.
- **“有限交叉性をもつことを確かめる” / “空の部分族の場合は” — Partly holds.** The sentences already mark the proof steps, so there was no need to split them further. Lemma 1.1 includes the empty intersection, so the proof folds $m=0$ into the definition of $W$. The statement about $T_G$ now appears at its first use.
- **“ここで近似に使う座標は” — The economy concern holds, with a mathematical qualification.** The general comparison already explains the test. Here the key information is which finite test set is used, so the revised sentence specifies that set and says it has at most three elements.
- **“なし。次を確認しました” / “局所コンパクト性は” / “難所：被覆数が有限であること” / “確認：定理 7.8 の全体” — Hold as pass observations.** The calculation, comparisons, and separation require exactly the hypotheses in the chapter. Local compactness is used in Chapter 9 to supply the reference compact and apply Theorem 6.9. These observations require no further edit.

## Reader 3

Findings and pass observations from `review/reader-3.md`.

- **“1-1. 集積値の転送で、座標が” / “定理 4.6 の $b_j$ は実数です” — Hold.** The proof identifies $K$ as the index corresponding to Chapter 4's $j$ and treats $N(K,K_0)$ as a real upper bound before applying Theorem 4.6.
- **“1-2. 「転送」の議論の抽象度” / “「ある $T_V$」の $V$” — Hold.** The comparison now follows concrete instances, including one with a constant. It starts by fixing an arbitrary $V\in I$, so it applies to the range supplied by Theorem 5.14 as well as the whole index set.
- **“1-3. $K_0$ が空でないことの根拠” — Holds.** The normalization paragraph now explains why $K_0$ is nonempty before using Lemma 7.2.
- **“1-4. $f_U$ が $K_0$ に依存すること” — Holds as a reading issue.** The definition and the existence proof now name the fixed reference behind $f_U$. The two-argument manuscript notation $f_U(K)$ is used as before.
- **“1-5. $V$ の「指定」” / “例えば実数の加法で…使える／使えない” — Hold.** The proof now says that Theorem 5.14 supplies $V$ for the given disjoint pair. The family must contain $T_V$ for each possible $V$. In the example, the smaller and larger intervals are described by membership in $T_V$, with the inclusion test stated.
- **“1-6. 命題 7.4 の「まとめられる」” — Holds as a precision improvement.** The proof now counts the set of products as the image of $F\times H$ under $(a,b)\mapsto ab$. This makes the upper bound explicit without assuming that the products are distinct.
- **“和を割った値は割った値の和になる” / “これらを $h$ に移すと” / “座標 $K$” — Hold for the same reasons as the corresponding numbered findings.** The text now gives the division identity, says that the comparisons hold for $h$, and identifies $K$ as the argument of the coordinate value.
- **“余計な段落はありません” / “第7.2節冒頭の「近傍 $U$ を小さくすると” — Hold.** The motivation stays, and the Lean notes remain optional. The empty-intersection sentence was shortened in response to Reader 2.
- **“数学的な誤りは見つかりませんでした” / “なし。次の点を確認しました” / “被覆数の存在と最小性” / “分母の正値性” / “最も重い節です” — Hold as pass observations about the mathematics.** See the proof checks below for the cover count, the normalization, the cluster comparison and the separated case. The edits address the explanations and the precision of the coordinate count.

## Mathematics review

Findings and pass observations from `review/math.md`.

- **“Lean では、可能な個数の集合に自然数の下限” — Holds.** Under the manuscript's finite-cover condition, `Nat.sInf_def` reduces the natural-number infimum to `Nat.find`, whose specification and minimality supply the minimum. When there is no finite cover, the set of sizes is empty and the Lean value is zero. The note now says both and names `Finset G` and `Finset.card`. The zero characterization of Lemma 7.2 is still restricted by its finite-cover hypotheses.
- **“Lean では、$K_0,K$ を” — Holds.** The Lean definition takes any compact $K_0$ and takes $U$ with a `Haar.SymmetricOpenOne` proof. The new note names these domains, applies `Subtype.val` to all three sets, and keeps the real cast and `div_zero` convention. Empty interior by itself says nothing about whether the denominator vanishes. For example, $\{0\}$ in the additive real group is covered by one translate of each allowed $U$. The manuscript's nonempty-interior assumption supplies the refinement bound.
- **“ここで近似に使う座標は” — Holds.** The proof now uses $E=\{K\cup L,K,L\}$ and says it has at most three elements. If one compact is empty, the union can coincide with the other compact. Testing the same coordinate once supplies its bound for each occurrence.
- **“All five proofs are mathematically sound” / “The admissible sizes count” / “The numerator, reference denominator” / “Pass.” — Hold for the mathematical statements and proofs, with the three qualifications above.** I rechecked all eight declaration matches and all five proofs. The revisions preserve the quantifiers and hypotheses in the statements. The changed proof passages still establish the same inequalities and equalities.
- **“The real-line examples are correct” / “For normalization” / “The tails are subsets” / “The unnumbered comparison principle works” — Hold.** I checked the two covers and their lower bounds, positivity and the uniform bound, the neighborhood witness and the role of $T_G$, and the tolerance and tail choices. The corresponding edits are listed above.
- **“Every explicit reference to an earlier chapter” / “Layer 8 has no layer 7 entry” — Hold.** The checker confirms the reference kinds and numbers. In the source, manuscript 7.7 is plan 7.9 and supplies both translation reindexings in 9.1a and 9.1. Manuscript 7.8 is plan 7.10 and supplies the content in 9.2. I checked both uses in `Haar/Basic.lean`.

## Writer report

Claims and observations from `review/writer-report.md`.

- **“Both count the least cardinality” / “Both divide the count” — Hold on the manuscript's domains.** The earlier notes omitted Lean's values outside the finite-cover case and Lean's wider reference domain. The corrections are recorded under the mathematics review. **“The three assertions” / “The four clauses” / “The inequality is the same product bound” / “The text unpacks membership” / “Both require equal content” / “Both give a left-invariant compact content” — Hold.** Those six items retain their statements and declarations.
- **“I numbered `coverNumber_attained`” / “I numbered `normalizedCover_bounds`” / “The three main results” — Hold.** Both numbered supporting lemmas have uses elsewhere in the chapter. The unnumbered finite-intersection and comparison arguments still belong to the proof of Theorem 7.8. **“Names in this table are relative” — The declaration locations and mathematical roles check out.** The whole-group observation now appears with the first application to all indices, and the comparison still uses one common index. The count on the final test set has been corrected to an upper bound.
- **“The chapter 9 handoff” — Holds.** I matched the earlier citations to their declaration names and checked the passage from a compact neighborhood of $1$ to the nonzero part of the measure proof. Chapter 8 uses neither interface. No edit was needed.
- **“The passage from $V$ to $T_V$” — Holds.** The proof now connects the neighborhood from separation to the range of indices and makes the distinction concrete in the interval example. **“The comparison argument uses two tolerances” — Holds.** The examples and error estimates now explain both tolerances, and the final test set has at most three elements. **“In Proposition 7.3(4)” — The risk is real and the draft already handles it.** The proof selects indices by where their translates meet the compact sets and proves coverage before counting. No edit there.
- **“`manuscript/GUIDE.md` §3 says to put both” — The suggested clarification is reasonable.** The chapter follows the existing proof-first convention for proved items with Lean notes. The guide is outside the edit scope. **“`manuscript/terms.md` needed entries” — Holds.** The three existing additions use the right declarations. I clarified the fixed reference and real quotient in the normalization row. The content predicate is distinct from the measure field cited in the earlier row.
- **“`DECOMPOSITION.md` could clarify” — Holds as a potential documentation improvement.** The support marking concerns the Lean declaration. The mathematical ranges are needed to apply Definition 4.2. The revised proof defines those ranges locally. The plan is outside the edit scope.
- **“`python3 checks/check_manuscript.py` exited successfully” / “`wc -l manuscript/07-covering-numbers.md` reported 185 lines” — Hold for the draft.** The revised results are below. The writer's risk observations beginning “A union proof could count,” “An empty reference compact,” “Independent approximations,” “A stronger or weaker statement,” “Planning IDs could,” and “Reusing a measure field” are all relevant to the corresponding checks below.

## Verification of the edits

| Passage changed or checked | Most likely error and what I checked |
| --- | --- |
| Opening and Chapter 9 preview | The two counts could use different neighborhoods, or the measure bound could turn into equality. I checked that the ratio uses the same $U$ for both counts and that Theorem 6.9 gives $1=h(K_0)\le\mu(K_0)$. Chapter 9 supplies the compact neighborhood of $1$ and the local compactness required for extension. |
| Cover indices, Lemma 7.2, and the note after Definition 7.1 | The centers could be confused with the covered points, or the empty set of admissible sizes with a cover of size zero. I checked that $F$ indexes translates, Theorem 5.8 makes the set of sizes nonempty under Lemma 7.2's hypotheses, and a cover of size zero can cover only the empty set, which admits such a cover. The Lean default in the empty set of sizes stays in the note. |
| Propositions 7.3 and 7.4 | Translation could reverse the multiplication order, the lower bound for separated sets could count one center twice, or the refinement could assume an injective map. I checked the inverse translation, the two disjoint filtered subsets, the use of Lemma 7.2 on $(K,L)$ and $(L,U)$, and the image of $(a,b)\mapsto ab$ with $a(bu)=(ab)u$. The argument also works when $K=\varnothing$. Proposition 7.3's proof needed no change. |
| Normalization, Lemma 7.6, and glossary | A missing hypothesis could allow a zero denominator or leave the bound dependent on $U$. I checked nonempty interiors for the uses of Lemma 7.2 and Proposition 7.4, positivity for division, and the cancellation of the exact factor $N(K_0,U)$. I checked the fixed-reference notation against the glossary and `normalizedCover`: two compact subtypes, one symmetric-open-neighborhood subtype, real casts, and total real division. The real-line example still gives $1/2$ and $1$. |
| Neighborhood ranges and the input to Theorem 4.6 | An intersection could be mistaken for a set of indices, or the empty family could lack a witness. I checked that $W$ is open, contains $1$, is closed under inversion, and belongs as an index to each $T_{V_j}$. For $m=0$, $W=G$. I checked the inclusion test in the example, $T_G=I$, and the real bound $b_K$ for every $U$. |
| Comparison, division identity, and the final finite test set | Separate choices of $U$ would break the sum estimate. I checked that Definition 4.2 chooses one $U$ in the chosen $T_V$ for all coordinates, that the sum of two errors less than $\varepsilon/2$ is strictly below $\varepsilon$, and that the two expression errors give the required strict contradiction. Equality uses both directions. The positive common denominator preserves all the count comparisons. Theorem 5.14 supplies one range where separated equality holds throughout, including the empty-compact cases where the test set has fewer than three elements. These steps give the four content laws, left invariance, and reference value one for the same $h$. |
| Item mapping, format, and edit scope | The revisions could change an item/declaration pairing or spill into an earlier chapter or glossary row. I compared the eight item headers and the statement text with the draft, checked the declarations against the local Lean source, and compared file contents against the originals. Only the chapter, one of its glossary rows, and this report changed. |

`python3 checks/check_manuscript.py` exited successfully.

```text
7 chapter file(s), 78 numbered item(s), 0 error(s)
```

Chapter 7 is 187 lines, including blank lines and fenced-div markers. The glossary is 99 lines. Lean correspondence was checked against the local source by inspection. This copy has no Lean build.
