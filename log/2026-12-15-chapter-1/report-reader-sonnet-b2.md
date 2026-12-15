# Reading report: Chapter 1

I found no mathematical errors. The main gaps are in the product-topology section, and there is some Lean-specific text the reader cannot use.

## 1. Where the reader cannot follow

**Product-topology section (the real problems)**

- **Continuity of projections is stated before X×Y has a topology.** Quote: 「二つの射影が連続であるとは、$X$ の任意の開集合 $U$ と $Y$ の任意の開集合 $V$ に対し、逆像 $U\times Y$ と $X\times V$ が開集合であることをいう。」
  - Continuity was defined only between topological spaces, and $X\times Y$ has none yet.
  - As written, this looks like a new definition of "continuous", not a condition on a topology of $X\times Y$.
  - The reader is missing the phrase "$X\times Y$ にある位相を入れたとき". They also need the one-line fact $\pi_X^{-1}(U)=U\times Y$.
  - Severity: slows the reader. It is confusing, but the next paragraph shows what is meant.
- **The construction of the product topology is compressed.** Quote: 「どの部分集合も開とする位相が候補にある。そこで、すべての候補で開である集合を集めると、積位相が得られる。」
  - "候補" is never defined. It means a topology on $X\times Y$ in which all $U\times Y$ and $X\times V$ are open.
  - The reader must see that this is an intersection of topologies, and that "最小" means the smallest under inclusion.
  - Also unclear: 「全体集合と指定した逆像はどの候補でも開である」. "全体集合" is $X\times Y$, and "指定した" is vague.
  - The first of the three axioms is checked and the other two are only asserted, which is acceptable.
  - Severity: slows the reader. A competent reader can reconstruct it, but the paragraph is dense and introduces "候補" without definition.
- **The directions of the proof of Lemma 1.14 are not labelled.**
  - The first paragraph proves "rectangles inside $W$ ⇒ $W$ open".
  - The second starts with 「逆に、…」 and proves the other direction by showing the rectangle-condition sets form a topology containing the generating preimages.
  - The reader must work out which direction is which.
  - Severity: minor.
- **A definition is placed inside a lemma statement.** Quote: 「$U$ と $V$ が開集合であるとき、$U\times V$ を**開長方形**という。」 It sits inside the statement of Lemma 1.14 and is also used in the proof. Severity: minor.

**Smaller gaps elsewhere**

- 「$\mathcal T$ に属する集合を任意個集めたとき」: it is not said that "任意個" includes zero sets. The next sentence, 「空の族の和集合なので開集合である」, depends on that. Severity: minor.
- 「また、$x\in\operatorname{int} A$ は、$A$ が $x$ の近傍であることと同値である。」: no justification is given. It needs two lines, using that $\operatorname{int}A$ is open and contains every open $U\subseteq A$. Lemma 1.11 relies on it. Severity: minor to slows.
- 「これは、距離空間での連続性を開集合で言い表したものである。」: stated without proof. A reader who has seen the equivalence will accept it. Severity: minor.
- 「距離空間での開被覆による判定を、コンパクト性の定義に使う。」: "判定" is unclear.
  - Many second-year courses define compactness by sequences.
  - The reader must know that the open-cover characterization is a theorem for metric spaces.
  - The definition is also applied to subsets $K\subseteq X$ with covers by open sets of $X$, not of $K$.
  - Severity: minor.
- Proof of Lemma 1.7: 「$K\cap A$ の開被覆に開集合 $X\setminus A$ を加えると、$K$ の開被覆になる。」
  - The covering step is not shown: a point of $K$ is either in $A$ or in $X\setminus A$.
  - The new index for the added set is not handled.
  - Severity: minor.
- Proof of Lemma 1.6: 「補題 1.4 を出発点とし、補題 1.5 で一つずつ集合を加える。」 The induction on $|F|$ is not named, unlike Lemma 1.1. Severity: minor.
- Proof of Proposition 1.13: 「補題 1.7 により $C_x\cap K$ はコンパクトである。」
  - Lemma 1.7 is stated with $K$ compact and $A$ closed. Here the compact set is $C_x$ and the closed set is $K$.
  - The reader must swap the roles of the letters.
  - Severity: minor.
- The final sentence of the proof of 1.13 shows $\supseteq$ explicitly. $\subseteq$ is left implicit, though it follows from $L_i\subseteq K\cap U_i$. Severity: minor.
- 1.12 and 1.13 silently use the axiom of choice (choosing $C_x$ and $i(x)$ for every $x$). This is harmless for the reader.
- The example after the Hausdorff definition ends with 「$\{1\}$ はコンパクトであって閉集合ではない」, but never says this is why Hausdorff is needed in Theorem 1.9. A one-line pointer would help. Severity: minor.

## 2. Hard-to-read Japanese

- 「あるコンパクト集合 $C\subseteq U$ に対し、$x\in\operatorname{int} C$ となる。」 (Lemma 1.11) and 「あるコンパクト集合 $L$ に対して … となる」 (Prop. 1.12).
  - "に対し" suggests $C$ is given in advance.
  - It should read 「$x\in\operatorname{int}C$ となるコンパクト集合 $C\subseteq U$ がある」 and 「…を満たすコンパクト集合 $L$ がある」.
- 「コンパクト集合を外から近似するために、与えられた開集合の中でコンパクト集合を広げる方法」 (introduction).
  - "外から近似" is measure-theory language the reader does not have.
  - "広げる" is vague. The result is: for $K\subseteq U$ there is a compact $L$ with $K\subseteq\operatorname{int}L\subseteq L\subseteq U$.
- 「有限個のコンパクト集合を切り出す」 and 「近傍を有限個に絞れる。その近傍を合わせて」: the verbs are loose, and "近傍" is used for the interiors.
- 「同じ添字に割り当てた部分をまとめる」 (before Prop. 1.13): "部分" and "まとめる" are vague, though the proof makes the meaning clear.
- 「$x$ の開近傍 $U$ と $y$ の開近傍 $V$ があり、$U\times V\subseteq W$ となることは同値である」: the sentence is long and its subject is hard to find. Two clauses would be better.
- The mathematics is fine, but the product-topology paragraph (「これらの逆像を開集合とする位相のうち、…」) packs several sentences into one block. It should be split into definition, existence, and check.

## 3. Passages the reader does not need

- Both `::: remark` blocks (after Definition 1.3 and after Definition 1.10). They mention フィルター, 宇宙, `nhds`, and Lean names. The reader has no way to use them, and "同じ宇宙に置いたとき" has no meaning for them. The `lean` attributes are ignorable, but these remarks appear in the visible text.
- The forward references to chapters 5, 6 and 8 in the introduction give no help to a reader who has only this chapter. They are also in a different order from the chapter's content.
- The one-paragraph road-maps before Propositions 1.12 and 1.13 repeat what the proofs say. The one before 1.13 is the more useful of the two.

## 4. Mathematical errors

None found. Checks I made:

- The topology axioms, and $\varnothing$ via the empty union.
- Lemma 1.1, including the empty $F$.
- Lemmas 1.4–1.8.
- The example $\{\varnothing,\{1\},X\}$ is a topology, is not Hausdorff, and $\{1\}$ is compact but not closed.
- Theorem 1.9, including the case $K=\varnothing$, where $V=X$.
- Proposition 1.12: $\operatorname{int}C_x\subseteq\operatorname{int}L$ is correct.
- Proposition 1.13: Hausdorff is used only to make $K$ closed, and $L_i\subseteq K\cap U_i$ and $K=\bigcup_{i\in J}L_i$ both hold.
- Lemma 1.14: $(U\times V)\cap(P\times Q)=(U\cap P)\times(V\cap Q)$, and the minimality argument is valid.

## Section checks

- **開集合と近傍** (open sets and neighbourhoods): the likely difficulty was the empty union and empty intersection. I checked Lemmas 1.1 and 1.2 and the interior facts. The only gap is the unproved equivalence $x\in\operatorname{int}A\iff A$ is a neighbourhood of $x$.
- **開被覆とコンパクト集合** (open covers and compact sets): the likely difficulty was the empty cover and the added-set trick. I checked 1.4–1.8. The proofs are correct, with only minor omissions.
- **Hausdorff 空間**: the likely difficulty was constructing the neighbourhood $V$ from finitely many $V_y$. I checked the whole of Theorem 1.9. It reads well.
- **コンパクトな近傍と有限被覆** (compact neighbourhoods and finite covers): the likely difficulty was moving between $\operatorname{int}C_x$ and $C_x$, and regrouping by index. I checked 1.11–1.13 line by line. They read well apart from the points above.
- **直積の位相** (product topology): this is where the problems are, namely the projection-continuity sentence and the compressed construction of the minimal topology. The proof of 1.14 itself is correct.
