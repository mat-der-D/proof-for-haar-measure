# Reader’s report on Chapter 1

The chapter is readable with the stated background. The main places I paused were the passage from one choice at a point to a whole indexed family, and the meaning of “smallest” in the construction of the product topology. Both Lean remarks require vocabulary outside the reader’s background. The mathematical statements and arguments check out under the usual set-theoretic conventions.

## Opening paragraph

> 第6章で開集合の和集合を扱うために、コンパクト集合の開被覆から有限個のコンパクト集合を切り出す。第8章でコンパクト集合を外から近似するために、与えられた開集合の中でコンパクト集合を広げる方法も示す。最後に、第5章で群の積の連続性を扱うために、二つの空間の直積の開集合を調べる。

**Minor, wording.** 「開被覆から有限個のコンパクト集合を切り出す」 leaves the relationship between the open sets and the compact pieces implicit. Proposition 1.13 constructs compact subsets of $K$ inside individual members of the cover. 「コンパクト集合を広げる」 likewise becomes precise once the reader sees that $K$ sits in the interior of the larger compact set. The chapter numbers and 「群の積」 are optional orientation on a first read. The reader can understand the objectives in terms of the constructions in this chapter.

## 開集合と近傍

**Reading check.** The main adjustment is that all the arguments use open sets directly. I checked the neighborhood example, the induction in Lemma 1.1, both inclusions in the union argument of Lemma 1.2, and both directions of the interior–neighborhood equivalence. The nearby definitions give the reader what those arguments need.

> 開集合の集まりを初めから指定すれば、距離を使わずにこれらの性質を取り出せる。

**Minor, wording.** 「性質を取り出せる」 is vague about what is being done. The preceding sentence identifies properties of metric open sets, and the next paragraph uses those properties as axioms. 「これらの性質を満たす集合の集まりを指定すれば、距離を使わずに開集合を定められる」 makes that progression explicit.

> 空集合 $\varnothing$ は空の族の和集合なので開集合である。

**Minor, order of explanation.** This is the first use of the empty-family convention. The explanation arrives two lines later. Say here that 「任意個」 includes zero, and that membership in a union requires membership in at least one member. The corresponding convention for the empty intersection is stated before Lemma 1.1 needs it.

> 添字の集合 $I$ による集合の族を $(U_i)_{i\in I}$ と書く。

**Minor, notation and wording.** 「添字の集合 $I$ による」 gives the notation without saying how the family is specified. Say that each $i\in I$ is assigned a subset $U_i\subseteq X$. Specifying the common ambient set also explains which $X$ is meant in the convention for the empty intersection.

> $A\subseteq X$ とする。$A$ の各点に $A$ に含まれる開近傍があれば、$A$ は開集合である。

**Minor, wording.** The two consecutive phrases ending in 「に」 slow the first parse. 「$A$ の各点が、$A$ に含まれる開近傍をもつならば」 reads more readily. The proof itself is short and followable.

> これは、距離空間での連続性を開集合で言い表したものである。

**Minor, bridge to prior knowledge.** A reader who knows continuity through $\varepsilon$–$\delta$ can recover this equivalence with open balls. In one direction, for a point in the preimage of an open set, choose an $\varepsilon$-ball contained in that set and use continuity to find a $\delta$-ball in the preimage. In the other direction, use the preimage of the $\varepsilon$-ball about $f(x)$ as the open neighborhood in which to find a $\delta$-ball. The chapter supplies the general definition needed for Lemma 1.8 even if the reader leaves this comparison for later.

## 開被覆とコンパクト集合

**Reading check.** The main adjustment is keeping track of the original index set when forming a finite subcover. I checked the empty selection in Lemma 1.4, union of the two finite index sets in Lemma 1.5, induction in Lemma 1.6, the augmented cover in Lemma 1.7, and the pullback and return to the original indices in Lemma 1.8. The image proof is particularly easy to follow because it traces an individual point in each direction.

> $K\subseteq X$ が開集合族 $(U_i)_{i\in I}$ の和集合に含まれるとき、この族を $K$ の**開被覆**という。

**Minor, ambient space.** The context means that the $U_i$ are open in $X$. Saying 「$X$ の開集合族」 at the definition would make that explicit for a reader who is used to considering a subset as a metric space in its own right. The proofs, especially Lemma 1.7, use ambient open sets.

> 距離空間での開被覆による判定を、コンパクト性の定義に使う。

**Slows the reader if their metric-space course used sequences.** 「判定」 refers to the equivalence between metric compactness and the finite-subcover property. The sentence leaves the equivalence and the version of metric compactness being compared implicit. The reader can proceed using Definition 1.3. Naming the familiar characterization would make the transition easier for someone who learned compactness through convergent subsequences.

> Lean の `IsCompact` はフィルターで定義される。`Haar.compact_iff_openCover` は、添字型と空間の型を同じ宇宙に置いたときの有限部分被覆の条件との同値を述べる。`Haar.compact_subcover` では、有限部分被覆を取る向きについて二つの型の宇宙を独立に選べる。

**Blocks this aside for the intended reader.** 「フィルター」「添字型」「宇宙」 have no definitions here. 「有限部分被覆を取る向き」 also asks the reader to infer which direction of which equivalence is meant. The second sentence is hard to parse because it stacks the qualification about universes onto 「有限部分被覆の条件との同値」, leaving the other side of the equivalence implicit. The whole remark is optional for following the mathematics and could sit with the Lean references.

> $K\cap A$ の開被覆に開集合 $X\setminus A$ を加えると、$K$ の開被覆になる。コンパクト性により、その有限部分被覆を取る。

**Minor, indexing.** The cover starts out as an indexed family. The reader can implement 「加える」 by assigning $X\setminus A$ a fresh index. After applying the compactness of $K$, discard that index if it was selected. The last sentence gives the reason this preserves coverage of $K\cap A$. Naming $K$ as the compact set in the second sentence would also help when the paragraph has just switched which set is being covered.

> 特に、$X$ の閉集合 $A$ がコンパクト集合 $K$ に含まれるなら、$A=K\cap A$ なので補題 1.7 により $A$ はコンパクトである。

**Optional for this chapter.** This is an immediate specialization of Lemma 1.7. Proposition 1.13 uses the lemma directly. The sentence can still serve as a familiar example of applying the lemma.

## Hausdorff 空間

**Reading check.** The most likely sticking point is why the proof takes a union on the $K$ side and an intersection on the $x$ side. I checked the role of each, including the empty $K$ case. The half-distance balls work by the triangle inequality, and the two-point example makes the need for a separation assumption concrete.

> 各 $y\in K$ について、$y$ の開近傍 $U_y$ と $x$ の開近傍 $V_y$ を、$U_y\cap V_y=\varnothing$ となるように選ぶ。

**Slows the reader, choice of an indexed family.** Hausdorff separation gives a pair for each fixed $y$, since $x$ lies outside $K$. Passing to a pair simultaneously for every $y\in K$ uses a choice principle that the chapter leaves implicit. The finite subcover is obtained after this step, when $K$ could still be infinite. The proof can also start with a cover indexed by all admissible pairs $(U,V)$ and use compactness to retain finitely many of them. The same point about simultaneous choices arises in Propositions 1.12 and 1.13.

> 対応する $x$ の開近傍で $V=\bigcap_{y\in F}V_y$ を作る。

> $K$ の各点はある $y\in F$ の $U_y$ に入る。

**Minor, wording.** 「対応する $x$ の開近傍」 makes $x$ look like the index that varies. The intended reference is to the $V_y$ corresponding to the selected indices $y\in F$. In the next paragraph, naming the point being tested $z\in K$ would also make it easier to distinguish that point from the index $y\in F$ of a set that contains it.

## コンパクトな近傍と有限被覆

**Reading check.** The main difficulty is tracking which pieces are open and which are compact. I checked the real-line example using compactness of a closed bounded interval, Lemma 1.11 using the earlier characterization by interiors, the containments in Proposition 1.12, and the closed intersection and regrouping in Proposition 1.13. In particular, Theorem 1.9 supplies exactly the closedness of $K$ needed when applying Lemma 1.7 to $C_x\cap K$.

> Lean の `LocallyCompactSpace.local_compact_nhds` は、$N$ と $C$ が $x$ の近傍であることを `nhds` への所属で表す。本文の近傍の条件との同値は `Haar.mem_nhds_iff_open_subset` である。

**Blocks this aside for the intended reader.** The object `nhds` and what it means to belong to it are unexplained. 「同値は … である」 also equates an equivalence with the name of a declaration. If retained for Lean readers, say that the declaration *states* the equivalence. The surrounding definition and proof already supply the neighborhood condition needed in the chapter.

> あるコンパクト集合 $C\subseteq U$ に対し、$x\in\operatorname{int} C$ となる。

**Minor, wording.** The existential assertion is easier to recognize if 「がある」 closes the sentence. For example, 「$x\in\operatorname{int} C$ を満たすコンパクト集合 $C\subseteq U$ がある」. Proposition 1.12 uses the same 「ある … に対して」 construction for $L$.

> 各点のまわりで取ったコンパクト近傍の内部で $K$ を覆えば、近傍を有限個に絞れる。その近傍を合わせて、$K$ 全体を内部に含むコンパクト集合を作る。

**Minor, context and repetition.** This preview uses $K$ before the proposition introduces it as a compact subset of $U$. The reader needs compactness of $K$ to justify reducing the cover by interiors to finitely many members. The proof immediately repeats both steps with the hypotheses in place. The preview is dispensable here. If kept, it would be easier to read after the statement.

> 各 $x\in K$ に対し、補題 1.11 により $x\in\operatorname{int} C_x$ かつ $C_x\subseteq U$ となるコンパクト集合 $C_x$ を選ぶ。

> そこで有限集合 $F\subseteq K$ を選び、$(\operatorname{int} C_x)_{x\in F}$ で $K$ を覆う。

**Slows the reader at the first choice, minor at the second.** The first sentence again assembles potentially infinitely many witnesses into a single family, as in Theorem 1.9. Using the family of all compact subsets of $U$ and their interiors would supply a cover directly. The second sentence is the finite-subcover step and follows from the compactness of $K$. Replacing 「そこで」 with 「$K$ のコンパクト性により」 would make that dependency visible, as in Proposition 1.13.

> それらの内部が $K$ を覆うので、$K\subseteq\operatorname{int} L$ である。

**Minor, wording.** The nearest candidate for 「それら」 is the interiors just discussed. Use 「$x\in F$ に対する $\operatorname{int} C_x$ が $K$ を覆うので」 to identify the covering sets directly.

> 開被覆が与えられたときは、各点で使うコンパクト近傍を被覆の一つの開集合に収める。第6章では被覆の添字ごとに一つのコンパクト集合が必要になるので、同じ添字に割り当てた部分をまとめる。

**Minor, wording.** 「各点で使う」 and 「同じ添字に割り当てた部分」 are vague on a first read. The point lies in some $U_i$, its compact neighborhood is chosen inside that $U_i$, and the piece later assigned to $i$ is the intersection of that neighborhood with $K$. The Chapter 6 pointer is optional. The reason for grouping pieces by $i$ is worth retaining.

> 各 $x\in K$ に対し、$x\in U_{i(x)}$ となる添字 $i(x)\in I$ を一つ選ぶ。補題 1.11 により、コンパクト集合 $C_x$ を $x\in\operatorname{int} C_x$ かつ $C_x\subseteq U_{i(x)}$ となるように取る。

**Slows the reader, choice of indexed families.** The notation $i(x)$ records a chosen index for each point, and $C_x$ records a second choice depending on it. Again, both families are selected before the finite subcover is extracted. A cover indexed by all pairs $(i,C)$ with $C$ compact and $C\subseteq U_i$, using $\operatorname{int} C$ as the corresponding open set, would let the reader defer selection until the finite-subcover step and keep the index $i$ needed for grouping.

> これらは $K$ に含まれ、なお $K$ を覆う。

**Minor, wording.** 「なお」 can read like the start of an aside. The point is that the intersections still cover $K$ after the pieces are cut down. 「集合 $C_x\cap K$（$x\in F$）はすべて $K$ に含まれ、それらの和集合は $K$ 全体を覆う」 states that directly. The following sentence correctly shows why coverage is preserved.

> ある有限集合 $J\subseteq I$ と集合族 $(L_i)_{i\in I}$ があり、各 $i\in J$ について $L_i$ はコンパクトで $L_i\subseteq K\cap U_i$ を満たす。

> $$
> L_i=\bigcup_{\substack{x\in F\\ i(x)=i}}(C_x\cap K)
> $$

**Minor, notation and scope.** This is the first union with two conditions stacked under the union sign. It is the union indexed by $\{x\in F\mid i(x)=i\}$. Spelling that out makes the bookkeeping in the statement easier too. The family is defined on all of $I$, and for $i\notin J$ the indexing set is empty, giving $L_i=\varnothing$. For $i\in J$, it groups the selected pieces assigned to $i$.

> 和集合に入れた各 $C_x\cap K$ は $K\cap U_i$ に含まれるから、$L_i\subseteq K\cap U_i$ である。

**Minor, wording.** 「和集合に入れた」 can evoke membership in the resulting set. Giving the index condition directly, 「$x\in F$ が $i(x)=i$ を満たすとき、$C_x\cap K\subseteq K\cap U_i$ である」, keeps the roles of sets and points clear.

## 直積の位相

**Reading check.** The most likely difficulty is recognizing where minimality is used in Lemma 1.14. I checked the two projection preimages, the intersection identity for rectangles, and both inclusions between the topology defined by the rectangles and the product topology. The rectangle criterion follows once the sense of “smallest” and the scope of the union check are clear.

> 二つの射影が連続であるとは、$X$ の任意の開集合 $U$ と $Y$ の任意の開集合 $V$ に対し、逆像 $U\times Y$ と $X\times V$ が開集合であることをいう。

**Slows the reader, status of the topology.** The reader has just learned that continuity requires a topology on the domain. At this point $X\times Y$ has been introduced as a set, and the sentence is describing a condition on the topology still to be chosen. Saying so up front would connect it to the earlier definition of continuity. The preimage formulas themselves follow from the two coordinate maps.

> これらの逆像を開集合とする位相のうち、開集合の集まりが最小のものを**積位相**という。どの部分集合も開とする位相が候補にある。そこで、すべての候補で開である集合を集めると、積位相が得られる。

**Slows the reader, meaning of 「最小」.** The order is inclusion of collections of open sets. The reader needs the explicit conclusion that the common collection, once shown to be a candidate, is contained in *every* candidate by construction. This also explains exactly why the final sentence of Lemma 1.14 puts each product-open set in the topology built from rectangles. The subsequent checks in this paragraph supply the topology axioms and the required projection preimages.

> 逆に、各点を含む開長方形がその中に取れる集合をすべて集めると、位相ができる。

**Minor, wording.** There are two containment relations packed into 「各点を含む開長方形がその中に取れる集合」. Making the candidate set explicit would help the reader parse the property. For each point of $W$, a rectangle contains that point and is contained in $W$.

> 和集合の点では、その点を含む一つの集合の中で開長方形を取ればよい。

**Minor, scope of the union check.** The preceding sentences discuss two sets. 「和集合」 here refers to a union of arbitrarily many sets with the rectangle property, as required by the topology axiom. Using 「この性質をもつ集合の任意の和集合」 would make that scope explicit. The point argument given then works, and in the empty union the pointwise condition holds vacuously.
