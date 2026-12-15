## Changes

Revised 23 proofs and examples. I verified that the numbered statements, item numbers, `lean` attributes, and Lean remark blocks match the originals.

### [01-compactness.md](01-compactness.md)

- **Metric-space continuity argument.** 「その開球に写る $x$ のまわりの開球」 required the reader to keep two balls in mind. Writing $B(x,\delta)$ and $B(f(x),\varepsilon)$ makes the image containment explicit.
- **定義 1.3 の後の例.** 「もとの被覆の有限個の開集合では覆えない」 described the condition that each bisection must preserve. The proof now names the cover $(U_i)_{i\in I}$, the nested intervals $[a_n,b_n]$ and their lengths $2^{-n}(b-a)$, and the common point $t=\sup_{n\ge0}a_n$. It chooses $k$ and $r$ with $(t-r,t+r)\subseteq U_k$, then takes $n$ with $2^{-n}(b-a)<r$. The resulting cover by $U_k$ contradicts the condition for $J=\{k\}$.
- **補題 1.5 の証明.** 「両方を合わせた有限集合に対応する開集合」 becomes the part of the indexed cover selected by $J_K\cup J_L$. The two index sets show which compact set each selection covers.
- **補題 1.7 の証明.** 「新しい添字が選ばれていても、それを除いた残り」 becomes $J\setminus\{\ast\}$. The symbol $U_\ast=X\setminus A$ identifies exactly which open set can be dropped.
- **Metric-space Hausdorff example.** 「二つの開球に共通の点があると」 now names the two balls and their putative common point $z$. With $r=d(x,y)/2$, the triangle inequality gives the contradiction in one chain.
- **定理 1.9 の証明.** 「これらの組を添字とし、各組の $U$ を被覆に使う」 becomes the indexed cover $(U)_{(U,V)\in I}$. The notation identifies which member of each pair covers $K$ and which supplies the neighborhood of $x$.
- **補題 1.14 の証明.** 「それぞれの集合の中で $p$ を含む開長方形を取る」 now attaches each rectangle to $W$ or $W'$. The union argument names the family $(W_i)_{i\in I}$ so the reader can track the member containing $p$.

### [02-measures.md](02-measures.md)

- **補題 2.8 の証明.** 「その順に対応する可測集合を列の先頭から置く」 becomes $B_k=A_{j_k}$ for $k<n$ and $B_k=\varnothing$ thereafter. The two unions can be compared directly.
- **Borel σ-algebra construction before 定義 2.11.** 「集めたどの族にも属する」 recurred throughout the argument. The symbols $\mathfrak S$, $\mathcal S$, and $\mathcal B$ identify the collection, a member of it, and their intersection.
- **定義 2.16 の後の例.** 「その添字だけを $J$ に取って」 becomes $J=\{k\}$, where $p\in A_k$. With $\delta_p$ named, the proof displays the value of the sum and matches it to the value of the union.

### [03-outer-measures.md](03-outer-measures.md)

- **定義 3.3 の後の例.** 「ある項の値も $1$ である」 now identifies the nonempty term $A_k$ and writes the bound $\sum_i m(A_i)\ge m(A_k)$.
- **定理 3.6 の証明.** 「右辺の二つの集合を先頭とし」 referred back to two nested set differences. The symbols $P=E\setminus A$ and $Q=(E\cap A)\setminus B$ keep the same two pieces visible in the splitting identity, their union, and the measure bound.

### [04-cluster-values.md](04-cluster-values.md)

- **補題 4.5 の証明.** 「その有限部分族から $B$ を除いた残り」 becomes $\mathcal D\setminus\{B\}$. Naming the common index $i$ shows how membership in the remaining sets and in $B$ gives membership in every set of $\mathcal D$.
- **定理 4.6 の証明.** 「$T$ とこれらの集合は合わせて有限個」 now refers to the named error sets $D_{j,\varepsilon}$. The intersection $T\cap\bigcap_{j\in E}D_{j,\varepsilon}$ shows exactly what the chosen index satisfies.

### [05-topological-groups.md](05-topological-groups.md)

- **Real additive group example.** 「その和はこの区間に入る」 becomes a triangle-inequality estimate for $x\in U$ and $y\in V$. The estimate establishes $U\times V\subseteq m^{-1}(O)$.
- **定義 5.14 の後の例.** 「空でない項の値の有限和」 becomes $\sum_{i\in J}\mu(A_i)$, where $J$ indexes the nonempty terms. This identifies the finite sum that counts the union.

### [06-compact-content.md](06-compact-content.md)

- **定義 6.3 の後の例.** 「これらの点を無限個含む」 now uses the set $D=\{1/n\mid n=1,2,\dots\}$. Intersections with $D$ show which sets have content $1$ and how that condition behaves under inclusion and union.
- **命題 6.4 の証明.** 「残りの集合の和集合」 becomes $C=\bigcup_{i\in J\setminus\{j\}}L_i$. The inequality for $h(C\cup L_j)$ identifies $h(C)$ as the term handled by induction.
- **定理 6.9 の証明.** 「この σ-加法族はすべての開集合を含む」 now names the family $\mathcal S$. The inclusion $\mathcal B\subseteq\mathcal S$ identifies the Borel σ-algebra to which 定理 3.7 applies.

### [07-covering-numbers.md](07-covering-numbers.md)

- **命題 7.4 の証明.** 「積 $ab$ の集合」 becomes $FH$. The same label identifies the covering index set and the cardinality $|FH|$ bounded by the two covering numbers.

### [08-uniqueness-on-compacts.md](08-uniqueness-on-compacts.md)

- **補題 8.1 の証明.** 「その番号の集合がちょうど $P$ となる点」 now uses $P_y=\{i\in I\mid y\in F_i\}$. The condition $P_y=P$ identifies both the partition class $D_P$ and the indices in the section.
- **補題 8.2 の証明.** 「選んだ $gU$ の測度の和」 becomes $\sum_{g\in F}\mu(gU)$. The same sum bounds $\mu(K)$ and vanishes under the assumption $\mu(U)=0$.

### [09-haar-theorems.md](09-haar-theorems.md)

- **定理 9.1 の証明.** 「コンパクト集合 $K\subseteq B$ にわたる $h(K)$ の値の集合」 and 「$g^{-1}A$ を含む開集合 $V$ にわたる $b(V)$ の値の集合」 described the families being reindexed. The symbols $\mathcal K(B)$ and $\mathcal U(A)$ let the supremum and infimum calculations display the left translations directly.

## Considered and left

**Introduction.** No edits were needed. The opening illustration uses $[0,1]$ directly, and the proof roadmap needs no extra notation.

**Chapter 1**

- 補題 1.1: $J$, $j$, and $J\setminus\{j\}$ identify the induction step.
- Neighborhood example: $(-1,1)$ and $[-1,1]$ show the distinction directly.
- 補題 1.2: The argument follows one union through two inclusions.
- Interior and neighborhood equivalence: $\operatorname{int} A$ already names the set used in both directions.
- 補題 1.4: The empty selection is immediate.
- 補題 1.6: $J\setminus\{j\}$ already specifies the remaining indices.
- 補題 1.8: The same finite set $J$ already links the inverse-image cover and the image cover.
- Example after 定理 1.9: The two points and three open sets are listed explicitly.
- Example after 定義 1.10: $r$ and $s$ already distinguish the two radii.
- 補題 1.11: $U$ and $C$ suffice for the direct application of local compactness.
- 定理 1.12: The $C_j$ and $L$ already distinguish the selected pieces from their union.
- 定理 1.13: $(i_j,C_j)$, $M_i$, and $L_i$ already track the two levels of indices.

**Chapter 2**

- Extended-real arithmetic and bounds: The cases are specified by $0$, $\infty$, and the operands already in use.
- 定理 2.1: $s_J$, $J_0$, $L$, $a$, and $d$ already track the convergence and uniqueness arguments.
- Finite-index consequence after 定理 2.1: $s_I$ already names the largest finite subsum.
- 補題 2.2: The two sums are explicit in the short comparison.
- 補題 2.3: $J$ and $n$ already identify the finite set and the initial segment containing it.
- Example after 補題 2.3: The partial sums $1-2^{-n}$ and $n$ give both answers directly.
- 補題 2.4: The labels $J$, $L$, and $J\cup L$ already track the three sums.
- 補題 2.5: $B$ already names the bound used in the finite and infinite cases.
- 補題 2.6: $s,t,u,v$ already distinguish the two extremal values and the competing bounds.
- Example after 定義 2.7: Listing $\varnothing$ and $X$ makes the two cases immediate.
- 補題 2.9: The complement identity shows the whole argument.
- 補題 2.10: $A\setminus B^c$ directly identifies the difference used.
- 定理 2.12: The proof is a direct application of minimality to $\mathcal S$.
- 補題 2.13: The claim follows directly from the definition.
- 補題 2.14: $K$ and $K^c$ identify the two sets.
- Example after 補題 2.14: The explicit intervals are easy to compare.
- 補題 2.15: $\mathcal S$ and the displayed inverse-image identities already organize the argument.
- Zero measure and scaling: The constant $c$ and the displayed sums track the two cases.
- 補題 2.17: Extending the existing $A_i$ by empty sets makes the argument easy to follow.
- 補題 2.18: The displayed decomposition of $\mu(B)$ already shows the comparison.
- 補題 2.19: $C,D,j$ already identify the two-set estimate and its use in the induction.

**Chapter 3**

- 補題 3.2: $B_i$ and the least index $i$ already describe the disjointification.
- 補題 3.4: The two pieces are explicit in a short argument.
- 補題 3.5: $R_n$, $s_n$, and the tagged inequalities already track the induction and limit.
- 定理 3.7: $S$ and the equality chain already connect the outer measure to the measure.

**Chapter 4**

- Tail-set examples around 定義 4.1: $T_N$ and the finite list of thresholds already show the common-index argument.
- Example after 定義 4.2: The pairs $(0,1)$, $(1,0)$, and $(0,0)$ are easier to read directly.
- 補題 4.4: $\mathcal G$, $\mathcal H$, and $\mathcal U$ already identify the two comparable families and the upper bound.

**Chapter 5**

- Group identities: The calculations already name the elements and inverses they use.
- Example after 定義 5.2: The intervals and the three decompositions of $t$ are explicit.
- 補題 5.3: $x=ga$ and $g^{-1}x=a$ already show the correspondence.
- 補題 5.4: The two inverse images and the rectangle $A\times B$ are already written explicitly.
- 補題 5.5: A single displayed object, $L_{g^{-1}}^{-1}(U)$, carries the proof.
- 補題 5.6: The image under $L_g$ identifies the direct application of compactness.
- 定理 5.7: $v$, $xv^{-1}$, and $F$ already track the construction and finite selection.
- 補題 5.8: The selected centers are already listed as $c_0,\dots,c_{n-1}$.
- Real-line neighborhood examples around 補題 5.10 and 定理 5.11: The radii and intervals are explicit.
- 補題 5.10: $A$, $B$, $S$, and $V$ already track the neighborhood construction.
- 定理 5.11: $A_x$, $B_x$, $F$, $S$, and $V$ already show how one neighborhood works for every point.
- 補題 5.12: $K'$ and $O'$ already identify the sets to which the right-sided result applies.
- 定理 5.13: $T,V,k,\ell,u,v$ and the displayed product track the contradiction.
- Left-invariance equivalence after 定義 5.14: The formulas already show the correspondence between translation and inverse image.

**Chapter 6**

- 命題 6.5: $S$, $\delta_i$, and $U_i$ already track the bound, the errors, and the chosen open sets.
- 命題 6.6: $A$, $B$, and $U$ suffice for the monotonicity argument.
- 補題 6.7: The two inequalities are short and already written in terms of $U$ and $V$.
- 命題 6.8: $K$, $K'$, $W\cap U$, and $W\setminus K$ already identify the domains of the two supremums.

**Chapter 7**

- 補題 7.2: $F$, $|F|$, and $N(K,U)$ already distinguish the cover, its size, and the minimum.
- Example after 補題 7.2: The two translated intervals and the endpoints $0,2$ show both bounds directly.
- 命題 7.3: $F_K,F_L,S,T$ already track the covers used in the counting arguments.
- Example after 定義 7.5: The intervals and the two values of $U$ give the ratios directly.
- 補題 7.6: The displayed inequality already identifies the positive denominator.
- 定理 7.8: $T_V$, $E$, $A_U$, and $B_U$ already distinguish the choice of neighborhood, the coordinates, and the inequalities.

**Chapter 8**

- Finite rectangle example: The listed $E_i,F_i$ and the three section types suffice for both counts.
- 命題 8.3: $T_i,E_i,F_i,S_y$ already track the cover, partition, rectangles, and sections.
- 定理 8.4: $U,T,W,V$, the family $\mathcal C(A)$, and the tagged inequalities already support the two infimum steps.

**Chapter 9**

- 定理 9.2: $c$ and the displayed supremum and infimum calculations already track the extension from compact sets to Borel sets.

## Problems found

- Chapter 1 states the metric-space equivalence without proof. 「距離空間では、この条件は、$K$ の任意の点列から $K$ 内の点に収束する部分列を取れるという条件と同値である。」 The subsequent proofs use the open-cover definition.

## Checker output

```text
10 chapter file(s), 83 numbered item(s), 0 error(s)
```