## 1. Changes

I revised 23 passages across Chapters 1–9. The review included proofs and examples in running text. I verified that all 83 numbered items and all 24 Lean remarks match the originals. The introduction needed no edits.

**[01-compactness.md](01-compactness.md)**

- The metric-space continuity proof used 「その開球に写る $x$ のまわりの開球」. Writing \(B(f(x),\varepsilon)\) and \(B(x,\delta)\) makes the inclusions in both directions explicit.
- 「定義 1.3 の後の例」 repeated 「もとの被覆の有限個の開集合では覆えない」 and ended with 「十分短くなった閉区間」. The cover \((U_i)_{i\in I}\), the intervals \([a_n,b_n]\) of length \(2^{-n}(b-a)\), and their common point \(t=\sup_m a_m\) now lead directly to the contradiction. The proof chooses \(k\) and \(\varepsilon\) with \((t-\varepsilon,t+\varepsilon)\subseteq U_k\), then chooses \(n\) for which \([a_n,b_n]\) fits inside that interval.
- 「補題 1.5 の証明」 used 「両方を合わせた有限集合」. The two finite index sets \(J_K,J_L\) now give the index set \(J_K\cup J_L\) of the combined cover.
- 「補題 1.7 の証明」 used 「新しい添字が選ばれていても、それを除いた残り」. The added open set is \(U_{i_*}=X\setminus A\), and \(J\cap I\) gives the indices retained from the finite subcover.
- The metric-space example under 「Hausdorff 空間」 used 「二点間の距離が半径の和より小さくなり」. The points \(x,y\), radius \(r\), and hypothetical common point \(z\) make the triangle-inequality contradiction visible as \(d(x,y)<2r=d(x,y)\).
- 「定理 1.9 の証明」 used 「これらの組を添字とし、各組の $U$ を被覆に使う」. The index set \(I_x\) makes it explicit that the finite subcover selects pairs, retaining the \(V_j\) associated with each selected \(U_j\).
- 「補題 1.14 の証明」 used 「それぞれの集合の中で $p$ を含む開長方形を取る」. Naming \(A,B\) and both rectangles at the point of choice shows how their intersection gives a rectangle in \(A\cap B\).

**[02-measures.md](02-measures.md)**

- 「補題 2.8 の証明」 used 「その順に対応する可測集合を列の先頭から置く」. The enumeration \(j_0,\dots,j_{m-1}\) and the padded sequence \(B_k\) show exactly why the two unions agree.
- The construction before 「定義 2.11」 repeated 「集めたどの族にも属する」. Naming the collection \(\mathcal F\) and writing \(\mathcal B=\bigcap_{\mathcal S\in\mathcal F}\mathcal S\) makes the membership and minimality arguments explicit.
- 「定義 2.16 の後の例」 used 「その添字だけを $J$ に取って」. The measure \(\delta_p\), the sequence \((A_i)\), and the unique index \(k\) show why \(J=\{k\}\) gives the sum in the first case.

**[03-outer-measures.md](03-outer-measures.md)**

- 「定義 3.3 の後の例」 used 「ある項の値も $1$ である」. The sequence \((A_i)\) and the index \(k\) identify the term \(m(A_k)=1\) that bounds the sum below.
- 「定理 3.6 の証明」 used 「右辺の二つの集合を先頭とし」. Naming the three pieces \(E_1,E_2,E_3\) shows which two form \(E\setminus(A\cap B)\) and which one is added back.

**[04-cluster-values.md](04-cluster-values.md)**

- 「補題 4.5 の証明」 used 「その有限部分族から $B$ を除いた残り」. The expressions \(\mathcal A\) and \(\mathcal A\setminus\{B\}\) distinguish the family being tested from the family to which the hypothesis applies.
- 「定理 4.6 の証明」 used 「$T$ とこれらの集合」. The sets \(D_{j,\varepsilon}\) identify the indices within the error bound, and \(T\cap\bigcap_{j\in E}D_{j,\varepsilon}\) shows what the common index must satisfy.

**[05-topological-groups.md](05-topological-groups.md)**

- The example in 「群と位相群」 used 「その和はこの区間に入る」. The intervals \(A,B\) and the inverse image \(m^{-1}(O)\) make the required inclusion \(A\times B\subseteq m^{-1}(O)\) explicit.
- 「定義 5.14 の後の例」 used 「空でない項の値の有限和」. Naming the sequence \((A_i)\) and its set \(J\) of nonempty terms makes the application of 補題 2.4 visible in the sum.

**[06-compact-content.md](06-compact-content.md)**

- 「定義 6.3 の後の例」 repeated 「これらの点を無限個含む」. Naming \(S=\{1/n\mid n=1,2,\dots\}\) makes the test \(K\cap S\) explicit and lets the reader apply it to \([0,r]\) as well.
- 「命題 6.4 の証明」 used 「残りの和集合の値」. The union \(L\) over \(J\setminus\{j\}\) identifies \(L,L_j\) as the two inputs to subadditivity and \(h(L)\) as the term handled by induction.
- 「命題 6.5 の証明」 used 「この条件を満たす開集合を一つずつ選び」. Naming \(U_i\) when it is chosen ties the set containing \(A_i\) directly to the error \(\delta_i\) and the later sum.

**[07-covering-numbers.md](07-covering-numbers.md)**

- 「命題 7.4 の証明」 moved from 「積 $ab$ の集合」 to 「その個数」. The existing set-product notation \(FH\) now identifies the indices of the refined cover and gives the intermediate bound \(N(K,U)\le |FH|\le |F||H|\).

**[08-uniqueness-on-compacts.md](08-uniqueness-on-compacts.md)**

- 「補題 8.1 の証明」 used 「その番号の集合がちょうど $P$ となる点」. The expression \(P(y)\) connects the membership indices of a point to its part \(D_{P(y)}\) and its section \(S_y\).
- 「補題 8.2 の証明」 repeated 「選んだ $gU$ の測度の和」. The finite index set \(F\) identifies the same sum \(\sum_{g\in F}\mu(gU)\) in both the upper bound for \(\mu(K)\) and the contradiction.

**[09-haar-theorems.md](09-haar-theorems.md)**

- 「定理 9.1 の証明」 used 「コンパクト集合 $K\subseteq B$ にわたる $h(K)$ の値の集合」 and 「$A$ を含む開集合 $U$ にわたる $b(U)$ の値の集合」. The families \(\mathcal K(B)\) and \(\mathcal U(A)\) show what translation pairs up before the supremum and infimum are taken.

## 2. Considered and left

**Introduction**

- The translation illustration already gives the interval \([0,1]\) and its length \(1\).

**Chapter 1**

- 「補題 1.1 の証明」 — \(J\setminus\{j\}\) and \(U_j\) identify the two inputs to the intersection.
- The neighborhood example — the two explicit intervals show the inclusion directly.
- 「補題 1.2 の証明」 — the union has one immediate referent throughout the three sentences.
- The interior and neighborhood argument — \(x\), \(A\), and \(\operatorname{int}A\) already identify both directions.
- 「補題 1.4 の証明」 — choosing no indices is the entire argument.
- 「補題 1.6 の証明」 — \(J\setminus\{j\}\) and \(C_j\) already identify the induction step.
- 「補題 1.8 の証明」 — the same \(J\) visibly indexes the inverse-image cover and the image cover.
- 「定理 1.9 の後の例」 — the three open sets and the two singletons are already explicit.
- 「定義 1.10 の後の例」 — \(r,s\) and the displayed interval endpoints already show the nesting.
- 「補題 1.11 の証明」 — \(x,U,C\) identify the only neighborhood choice.
- 「定理 1.12 の証明」 — \(C_j\), \(\operatorname{int}C_j\), and \(L\) already distinguish the cover from the compact union.
- 「定理 1.13 の証明」 — \((i_j,C_j)\), \(M_i\), and \(L_i\) already track the regrouping.

**Chapter 2**

- The extended-real arithmetic arguments — the cases use the operands and the values \(0,\infty\) directly.
- 「定理 2.1 の証明」 — \(s_J,a,b,d\) and the finite index sets already track existence and uniqueness.
- 「補題 2.2 の証明」 — the two finite sums appear side by side.
- 「補題 2.3 の証明」 — \(J\) and the first \(n\) indices already distinguish the two sums.
- 「補題 2.3 の後の例」 — the partial sums \(1-2^{-n}\) and \(n\) suffice.
- 「補題 2.4 の証明」 — \(L,J\cup L,J\) identify each sum in the comparison.
- 「補題 2.5 の証明」 — \(B\) already names the bound used in the finite case.
- 「補題 2.6 の証明」 — \(s,t,u,v\) already distinguish the bounds and the quantities being compared.
- 「定義 2.7 の後の例」 — \(\varnothing\) and \(X\) are the only sets in the nontrivial check.
- 「補題 2.9 の証明」 — a single set identity displays the operations used.
- 「補題 2.10 の証明」 — \(A\setminus B^c\) directly identifies the set to which the preceding lemma applies.
- 「定理 2.12 の証明」 — the conclusion follows directly from the stated minimality.
- 「補題 2.13 の証明」 — the definition supplies the inclusion in one sentence.
- 「補題 2.14 の証明」 — \(K\) and \(K^c\) already distinguish the two sets.
- 「補題 2.14 の後の例」 — the intervals themselves identify the complement and intersection.
- 「補題 2.15 の証明」 — \(\mathcal S\), \((B_i)\), and the two inverse-image identities already organize the proof.
- The zero-measure check — every term and the sum have the same value \(0\).
- The proof for a scaled measure — \(\mu,c\mu,(A_i)\) and the displayed equality already track the scaling.
- 「補題 2.17 の証明」 — the same \(A_i\) naturally extends to the empty terms.
- 「補題 2.18 の証明」 — the displayed identity already names the disjoint pieces.
- 「補題 2.19 の証明」 — \(C,D\) and \(J\setminus\{j\}\) already identify the unions used in the estimates.

**Chapter 3**

- 「補題 3.2 の証明」 — \(A_i,B_i\) and the least index already identify the disjointification.
- 「補題 3.4 の証明」 — the two pieces of \(E\) and \(J=\{0,1\}\) identify the only nonzero terms that can occur.
- 「補題 3.5 の証明」 — \(R_n,s_n,S\) already distinguish the remainder, the partial sum, and the full union.
- 「定理 3.7 の証明」 — substituting \(E=S\) visibly yields the required equality.

**Chapter 4**

- The example after 「定義 4.1」 — \(T_{N_1},\dots,T_{N_m}\) already identify the tails whose common index is needed.
- 「定義 4.2 の後の例」 — the two explicit coordinate pairs make the parity argument easy to check.
- 「補題 4.4 の証明」 — \(\mathcal C,\mathcal U,\mathcal A,\mathcal G,\mathcal H\) already distinguish the levels of sets involved.

**Chapter 5**

- The group identities in 「群と位相群」 — the variables and displayed products already expose the order of multiplication.
- The example after 「定義 5.2」 — the intervals and the three formulas for \(t\) already show where each summand belongs.
- 「補題 5.3 の証明」 — \(x=ga\) and \(g^{-1}x=a\) show the two directions directly.
- 「補題 5.4 の証明」 — \(A\times B\) and \(B\) already distinguish the rectangle from the resulting neighborhood.
- 「補題 5.5 の証明」 — the inverse-image identity and continuity give the result directly.
- 「補題 5.6 の証明」 — \(gK\) is already identified as the image under \(L_g\).
- 「定理 5.7 の証明」 — \(xv^{-1}\) and \(F\) already connect the pointwise construction to compactness.
- 「補題 5.8 の証明」 — \(xW\) and \(c_0,\dots,c_{n-1}\) already identify the cover and its finite selection.
- The real-line example after 「定義 5.9」 — \(r=\varepsilon/2\) already states the radius relation.
- 「補題 5.10 の証明」 — \(A,B,S,V\) already track the construction of the symmetric neighborhood.
- The real-line example before 「定理 5.11」 — \(K,O\) and the fixed interval identify the relevant sets.
- 「定理 5.11 の証明」 — \(A_x,B_x,F,S,V\) already distinguish the pointwise and common neighborhoods.
- 「補題 5.12 の証明」 — \(K',O'\) and the explicit products already track inversion.
- 「定理 5.13 の証明」 — \(k,\ell,u,v,T,V\) already make the contradiction traceable.
- The left-invariance equivalence after 「定義 5.14」 — the same \(g\) and \(A\) appear in the two equivalent formulas.

**Chapter 6**

- 「命題 6.6 の証明」 — \(A,B,U,b(U)\) identify the quantities used to prove monotonicity.
- 「補題 6.7 の証明」 — \(U,V\) already distinguish the open set from its open supersets.
- 「命題 6.8 の証明」 — \(W,K,K'\) identify the objects in the two successive suprema.
- 「定理 6.9 の証明」 — \(K,L,K',U\) and the displayed bounds already track the extension and regularity checks.
- The closing return to the real-line example — the displayed inequality at \(\{0\}\) already identifies the comparison.

**Chapter 7**

- 「補題 7.2 の証明」 — \(F\) and \(|F|\) already distinguish a cover from its size.
- 「補題 7.2 の後の例」 — the two concrete translates and the endpoints \(0,2\) make the minimum checkable.
- 「命題 7.3 の証明」 — \(F_K,F_L,F,S,T\) already distinguish the covers and their selected parts.
- 「定義 7.5 の後の例」 — \(K_0,U\), and the explicit ratios already make the two cases clear.
- 「補題 7.6 の証明」 — the bound and its positive divisor are both explicit.
- 「定理 7.8 の証明」 — \(T_V,E,A_U,B_U,A,B\) already organize the approximation, and the embedded example gives concrete intervals for testing \(T_V\).

**Chapter 8**

- The example in 「有限個の長方形」 — \(E_i,F_i\) and the individual points of \(Y\) already make both counts checkable.
- 「命題 8.3 の証明」 — \(T_i,E_i,F_i,S_y\) already track the cover, partition, rectangles, and sections.
- 「定理 8.4 の証明」 — \(U,T,W,V,C_0\) track the neighborhood choices, and \(\mathcal C(A)\) identifies the family used for both infima.

**Chapter 9**

- 「定理 9.2 の証明」 — \(L,c\) and the two displayed calculations already track the extension from compact sets to open sets to Borel sets.

## 3. Problems found

I found no incorrect or missing mathematical steps in the arguments reviewed.

## 4. Checker output

`python3 checks/check_manuscript.py`

```text
10 chapter file(s), 83 numbered item(s), 0 error(s)
```