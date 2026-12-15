# Reader report for Chapter 1

Line numbers refer to `chapter.md`. I read with the stated prerequisites. For compactness in metric spaces, I distinguish the case where the reader learned the open-cover definition from the case where they learned sequential compactness. I found no mathematical errors or proof-blocking gaps in the main text under the usual set-theoretic conventions. Three proofs use simultaneous choices over possibly infinite sets without explaining the convention.

## Opening paragraph

> 第 6 章では、コンパクト集合を、それを含む開集合の中で少し広げる。また、開被覆に沿ってコンパクト集合を有限個のコンパクトな部分で覆う。本章では、距離空間で使い慣れた開集合から出発して、この二つの操作ができることを示す。最後に、第 5 章で群の積の連続性を使うために、二つの空間の直積の開集合を調べる。

**Minor, forward references and wording (line 3).** I only learn what an 開被覆 is at line 35 and what it means for a set in a product to be open at 1.14. 群の積 also assumes vocabulary outside the stated prerequisites. These are manageable in a preview. The phrases 「少し広げる」 and 「開被覆に沿って」 are too vague to tell me what the two results promise. The first puts the original set inside the interior of a larger compact set, with equality allowed in the inclusions. The second places each compact piece inside one of the original cover members. The hypotheses for the two operations first become clear in 1.11 and 1.12.

## 開集合と近傍

**Read-through.** I checked both empty-family cases in 1.1–1.2, the induction from binary to finite intersections, and both directions of the equivalence between interior membership and being a neighborhood. The example of a neighborhood that need not be open helps fix the definition.

> $J=\varnothing$ のとき、共通部分は $X$ である。開集合を一つ加えるたびに、それまでの共通部分とその開集合との共通部分を取る。定義 1.1 により、この操作で開集合が得られるので、集合の個数についての帰納法が使える。

**Minor, convention and wording (line 26).** The empty intersection is relative to the ambient set $X$. The reason is that every point of $X$ satisfies the condition of belonging to every member of the empty family. This is the first use of that convention. Also, 「集合の個数」 briefly leaves me wondering what gets counted if two indices name the same open set. The induction is on $|J|$.

> $A$ が開ならば $A$ 自身もこの和に入るので、$\operatorname{int} A=A$ となる。

**Minor, wording (line 31).** 「この和に入る」 can sound like $A$ is an element of the resulting union. $A$ is one of the open sets being unioned. That yields $A\subseteq\operatorname{int} A$, and the preceding sentence gives the reverse inclusion.

## コンパクト集合

**Read-through.** I checked that the cover members are open in $X$, that the empty index set works in 1.4, that the finite selections can be combined in 1.5–1.6, and that in 1.7 discarding the added member from the finite selection still covers $K\cap F$. The last proof is easy to follow point by point.

> を満たす有限部分集合 $J\subseteq I$ が存在するとき、$K$ は **コンパクト** であるという。このとき、$(U_i)_{i\in J}$ をその開被覆の **有限部分被覆** という。

**Slows the reader, depending on their metric-space course (line 42).** A reader who learned compactness via open covers can recognize the definition immediately. A reader who learned it via convergent subsequences is missing the fact that the two definitions agree in metric spaces. The definition and the four proofs here are usable either way. The connection matters again when line 117 uses compactness of a closed interval.

**Minor, wording (line 42).** 「このとき」 immediately follows the definition of compactness and can sound as though the name 有限部分被覆 requires $K$ to be compact. The name applies to any finite selection from this particular cover that still covers $K$. Compactness asks for such a selection from every open cover.

> Lean の `IsCompact` はフィルターで定義される。`Haar.compact_iff_openCover` が上の定義との同値を示す。この同値で使う添字型は空間と同じ宇宙に属する。`Haar.compact_subcover` は、添字型の宇宙を空間の宇宙と独立に取っても有限部分被覆が得られることを示す。

**Slows the reader, optional material (line 46).** フィルター, 添字型, and 宇宙 are unexplained. I cannot tell what restriction 「空間と同じ宇宙に属する」 imposes or whether it qualifies the preceding definition. The four proofs use the open-cover definition directly, so the intended reader can skip the entire remark.

> 残りの集合の和は帰納法の仮定によりコンパクトであり、それと $K_j$ の和は補題 1.5 によりコンパクトである。

**Minor, wording (line 70).** 「残りの集合」 comes right after removing an index, so I have to reconstruct that it means the $K_k$ with $k\in J\setminus\{j\}$. Naming that union would also give 「それ」 a clear referent.

> 特に、$X$ で閉じた集合 $F$ がコンパクト集合 $K$ に含まれるならば、$K\cap F=F$ なので補題 1.7 により $F$ はコンパクトである。

**Optional repetition (line 81).** This immediate special case adds no proof step needed later. It is a useful point of recognition for a reader who knows the corresponding fact in metric spaces, particularly because it specifies where $F$ is closed.

## Hausdorff 空間

**Read-through.** I checked the disjoint-ball example by the triangle inequality, followed the finite intersection in 1.8 and checked why it misses $K$, and verified all three topology axioms in the two-point example, including the empty union. The example makes it clear where the Hausdorff hypothesis matters.

> 各 $y\in K$ に対し、$y$ の開近傍 $U_y$ と $x$ の開近傍 $V_y$ を $U_y\cap V_y=\varnothing$ となるように取る。

**Slows the reader, implicit choice (line 92).** The Hausdorff condition gives a pair for any fixed $y$. The next line already treats the chosen pairs as a family indexed by all of $K$, which may be infinite. The text takes simultaneous choices for granted. An alternative argument can use all qualifying pairs of open sets as the index set for the cover and then use the finitely many pairs supplied by compactness.

> こうして $X\setminus K$ の各点を含み、$X\setminus K$ に収まる開集合が得られた。これらの和集合が $X\setminus K$ なので、$K$ は閉じている。

**Slows the reader, quantifier in the Japanese (line 96).** 「各点を含み」 can make the first sentence sound as though the construction gave one open set containing all of $X\setminus K$. I only get the intended order on reading 「これら」. For each fixed $x$ outside $K$, the construction gives an open set containing that $x$ and lying inside the complement. Taking the union of those open neighborhoods gives the complement.

## 局所コンパクト性

**Read-through.** I checked that 1.9 concerns every neighborhood of every point, that 1.10 uses the earlier interior criterion, that the finite union in 1.11 stays in $U$, and that in 1.12 Hausdorffness makes $K$ closed so that 1.7 applies before regrouping. The proof of 1.10 is particularly direct.

> Lean では $N$ が $x$ の近傍であることを、$N$ が $x$ の近傍フィルターに属することで表す。`Haar.mem_nhds_iff_open_subset` により、これは $x$ を含む開集合が $N$ に含まれることと同値である。

**Slows the reader, optional material (line 114).** 近傍フィルター and what it means for a set to belong to it are unexplained. The second sentence returns to the definition at line 29. The intended reader can skip the remark.

> たとえば実数直線では、$x$ の近傍に含まれる開区間 $(x-r,x+r)$ を取ると、閉区間 $[x-r/2,x+r/2]$ がその中に収まる $x$ のコンパクト近傍になる。

**Minor, prerequisite at the example (line 117).** From the definition of a neighborhood and metric openness I can get $r>0$ and check the two containments. For a reader from a sequential-compactness course, the missing fact is that a closed bounded interval has the finite-subcover property. A reader who already knows that form of the interval theorem can follow as written.

> 各 $x\in K$ に対し、補題 1.10 により $x\in\operatorname{int} C_x$ かつ $C_x\subseteq U$ を満たすコンパクト集合 $C_x$ を取る。

**Slows the reader, implicit choice in 1.11 (line 136).** As in 1.8, a pointwise existence result becomes an indexed family all at once. Here the cover could also be formed from the interiors of all compact subsets of $U$. Once a finite subcover is fixed, its union of compact sets gives the required $L$: the union of the chosen interiors is an open subset of $L$ containing $K$, and hence lies in $\operatorname{int} L$ by the definition at line 31.

> 局所コンパクトな Hausdorff 空間で、$(U_i)_{i\in I}$ をコンパクト集合 $K$ の開被覆とする。このとき、有限部分集合 $J\subseteq I$ と集合族 $(L_i)_{i\in I}$ が存在し、各 $i\in J$ について $L_i$ はコンパクトで $L_i\subseteq K\cap U_i$ であり、
> $$
> K=\bigcup_{i\in J}L_i
> $$
> が成り立つ。

**Slows the reader, sentence structure and indexing (lines 142–146).** The second sentence stacks two existential objects, a quantifier over $J$, two properties of $L_i$, and a displayed equality. I had to reread to see that the family is defined on all of $I$ and that the conditions on the pieces concern only $i\in J$. Giving the existence and the conditions in separate sentences would make the scope easier to see. The proof in fact gives $L_i=\varnothing$ for $i\notin J$.

> 各 $x\in K$ に対して $x\in U_{i(x)}$ となる添字 $i(x)\in I$ を選ぶ。補題 1.10 により、コンパクト集合 $C_x$ で $x\in\operatorname{int} C_x$ かつ $C_x\subseteq U_{i(x)}$ となるものを取る。

**Slows the reader, implicit choice in 1.12 (line 150).** Here I need a compatible pair of choices for each $x$: an index and then a compact neighborhood contained in the open set with that index. Both are made before the finite subcover is taken. The cover could instead be indexed by all pairs $(i,C)$ with $C$ compact and contained in $U_i$, using $\operatorname{int} C$ as the cover member.

> $S$ は有限集合なので、選ばれた添字の集合 $J=\{i(x)\mid x\in S\}$ も有限である。各 $i\in I$ に対し
> $$
> L_i=\bigcup_{\substack{x\in S\\ i(x)=i}}(C_x\cap K)
> $$
> とおく。補題 1.6 により各 $L_i$ はコンパクトである。また、和を取るどの集合も $K\cap U_i$ に含まれる。

**Slows the reader, new index notation and wording (lines 156–160).** This is the first union with a second condition under the index. For fixed $i$, it runs over the finite subset of $S$ with $i(x)=i$, which can be empty. 「和を取るどの集合も」 makes me look back for the sets meant. Each one is $C_x\cap K$ for such an $x$, so $C_x\subseteq U_{i(x)}=U_i$ gives the claimed containment. In the final paragraph, the chosen $x$ satisfies $i(x)\in J$, so membership in $L_{i(x)}$ gives membership in the displayed union over $J$.

## 連続写像と直積

**Read-through.** I checked both transfers of coverage in 1.13, the order by inclusion in the definition of the product topology, all three topology axioms for unions of rectangles, continuity of both projections, and both directions of 1.14, including $W=\varnothing$. The definition of 「最も粗い」 makes the minimality argument readable.

> これは距離空間での連続性の、開集合を使った特徴づけである。

**Minor, wording and metric-space connection (line 167).** The pause in 「連続性の、開集合を使った特徴づけ」 makes the modifier awkward. If I know continuity in its pointwise $\varepsilon$–$\delta$ form, I also have to supply the connection. In one direction, use a ball about $f(x)$ inside the target open set and take a small enough ball about $x$. In the other, take the inverse image of an $\varepsilon$-ball about $f(x)$ and use its openness at $x$. The proof of 1.13 uses the stated definition directly.

> $U$ が $X$ で開き、$V$ が $Y$ で開いているとき、$U\times V$ を **開長方形** という。

**Minor, wording (line 190).** 「$X$ で開き」 sounds like an action. 「$X$ の開集合であり」 gives the intended static property and makes the symmetry with $V$ easier to see.

> 開長方形の和集合全体が位相になることを確かめる。全体 $X\times Y$ は一つの開長方形である。開長方形の和集合をいくつ集めて和を取っても、開長方形の和集合である。

**Slows the reader, levels of union (line 192).** 「和集合全体」 can initially read as the single union of all open rectangles, and 「全体」 then immediately refers to $X\times Y$. The proposed topology is the *family* of all sets that can each be written as a union of open rectangles, including the empty union. In the last sentence one starts with a family of such sets and takes the union of all the rectangles occurring in them. Keeping the rectangles, their unions, and the family of those unions distinct makes the axiom check easier to parse.

> 二つの和集合の共通部分は、それぞれから一つずつ取った開長方形の共通部分をすべて集めた和集合になる。

**Slows the reader, compressed set argument (line 196).** 「それぞれから一つずつ取った」 can sound like a single pair is chosen. The union uses *all pairs*, one rectangle from each family. A point in both unions lies in some rectangle from each family, so it lies in one of those pairwise intersections. A point in any such intersection belongs to both unions. The displayed identity just above then shows that each intersection is an open rectangle.
