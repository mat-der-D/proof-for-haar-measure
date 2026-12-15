# 第3章　外測度と Carathéodory の判定法

第6章では、位相空間 $X$ の開集合を使って、$X$ のすべての部分集合に値を与える外測度を作る。本章では、集合 $A$ で任意の集合 $E$ を $E\cap A$ と $E\setminus A$ に分けたとき、$E$ の値が二つの部分の値の和に等しくなるかを調べる。この条件を満たす集合が σ-加法族をなすことと、その上で外測度が測度になることを示す。この結果を使って、第6章で Borel 測度を得る。

## 外測度

集合を互いに交わらない部分に分けたとき、全体の値が各部分の値の和以下になるという不等式から始める。集合を大きくすると、その値は小さくならないことも仮定する。

::: {.definition n="3.1" lean="MeasureTheory.OuterMeasure"}
集合 $X$ の **外測度** とは、$X$ のすべての部分集合に非負拡張実数を割り当てる関数 $m$ で、次の三つの条件を満たすものである。

- $m(\varnothing)=0$ である。
- $U\subseteq V\subseteq X$ ならば $m(U)\le m(V)$ である。
- $X$ の部分集合の列 $(A_i)_{i\in\mathbb N}$ が互いに素ならば、

  $$
  m\Bigl(\bigcup_{i\in\mathbb N}A_i\Bigr)\le\sum_{i=0}^{\infty}m(A_i)
  $$

  である。
:::

::: {.lemma n="3.2" lean="Haar.outer_subadditive"}
外測度 $m$ と $X$ の部分集合の任意の列 $(A_i)_{i\in\mathbb N}$ に対して、
$$
m\Bigl(\bigcup_{i\in\mathbb N}A_i\Bigr)\le\sum_{i=0}^{\infty}m(A_i)
$$
である。この不等式が任意の列について成り立つことを **可算劣加法性** という。
:::

::: proof
各 $i$ について、$B_i=A_i\setminus\bigcup_{0\le k<i}A_k$ とおく。$i<j$ ならば、$B_i$ の点は $A_i$ に属し、$B_j$ の点は $A_i$ に属さない。よって $(B_i)_{i\in\mathbb N}$ は互いに素である。

各 $B_i$ は $A_i$ に含まれる。逆に、$\bigcup_i A_i$ の任意の点 $x$ について、$x\in A_i$ となる最小の添字 $i$ を取る。$x$ はそれより前の集合に入らないため、$x\in B_i$ である。よって $\bigcup_i B_i=\bigcup_i A_i$ である。

定義 3.1 の三つ目の条件を $(B_i)_{i\in\mathbb N}$ に適用する。また、各 $i$ について、$B_i\subseteq A_i$ と $m$ の単調性から $m(B_i)\le m(A_i)$ である。補題 2.2 と合わせると
$$
m\Bigl(\bigcup_i A_i\Bigr)=m\Bigl(\bigcup_i B_i\Bigr)
\le\sum_{i=0}^{\infty}m(B_i)\le\sum_{i=0}^{\infty}m(A_i)
$$
となる。
:::

## 集合を二つに分ける条件

外測度の値をそのまま使って測度を作るには、互いに素な集合を合わせたときの不等式を等式にしたい。そこで一つの集合 $A$ を取り、任意の集合 $E$ を $A$ に属する部分と属さない部分に分けて、外測度の値が足し合わさるかを調べる。

::: {.definition n="3.3" lean="Haar.SplitsOuter"}
集合 $A\subseteq X$ が **外測度 $m$ に関して可測** であるとは、任意の $E\subseteq X$ について
$$
m(E)=m(E\cap A)+m(E\setminus A)
$$
が成り立つことをいう。この等式を **Carathéodory の条件** という。
:::

定義 2.7 では、与えられた σ-加法族の元を可測集合と呼んだ。ここでは定義 3.3 の等式で可測な集合を定め、その全体が σ-加法族になることを定理 3.6 で示す。

::: example
$X=\{p,q\}$ を異なる二点からなる集合とする。空集合には $0$、空でない部分集合には $1$ を割り当てる関数を $m$ とする。空でない集合を含む集合も空でないので、$m$ は単調である。部分集合の列の和集合が空ならば、和集合の値は $0$ である。和集合が空でなければ、和集合の値は $1$ である。このとき、ある項の値も $1$ である。定理 2.1 でその項だけの有限部分和を取ると、可算和は $1$ 以上となる。よって可算劣加法性が成り立つ。これは定義 3.1 の三つ目の条件を含むので、$m$ は外測度である。

$A=\{p\}$ について $E=X$ を取ると、$m(E)=1$ だが $m(E\cap A)+m(E\setminus A)=1+1=2$ である。したがって $\{p\}$ は $m$ に関して可測でない。$A=X$ ならば、どの $E$ も $E$ 自身と空集合に分かれるので、$X$ は $m$ に関して可測である。
:::

外測度 $m$ に関する可測性は、次の不等式だけで判定できる。これが **Carathéodory の判定法** である。

::: {.lemma n="3.4" lean="Haar.splitsOuter_of_le"}
外測度 $m$ と集合 $A\subseteq X$ に対し、任意の $E\subseteq X$ について
$$
m(E\cap A)+m(E\setminus A)\le m(E)
$$
ならば、$A$ は $m$ に関して可測である。
:::

::: proof
任意の $E\subseteq X$ を取る。$E\cap A$、$E\setminus A$ を先頭に置き、残りをすべて空集合とした列に補題 3.2 を使う。この列の和集合は $E$ である。空集合の値は $0$ なので、補題 2.4 を $J=\{0,1\}$ に使うと、可算和は先頭の二項の和に等しい。よって
$$
m(E)\le m(E\cap A)+m(E\setminus A)
$$
である。この不等式と仮定を合わせると定義 3.3 の等式が得られる。
:::

## 互いに素な集合の和集合

外測度 $m$ に関して可測な集合を $E$ から一つずつ除き、残った部分に定義 3.3 の等式を繰り返し使う。こうして得た部分和の上限を取り、可算和に移る。

::: {.lemma n="3.5" lean="Haar.splitsOuter_disjointUnion"}
外測度 $m$ に関して可測な集合の列 $(A_i)_{i\in\mathbb N}$ が互いに素であるとする。このとき $S=\bigcup_{i\in\mathbb N}A_i$ も $m$ に関して可測である。さらに、任意の $E\subseteq X$ について
$$
m(E\cap S)=\sum_{i=0}^{\infty}m(E\cap A_i)
$$
が成り立つ。
:::

::: proof
任意の $E\subseteq X$ を取る。最初の $n$ 個の集合を $E$ から除いた残りを $R_n=E\setminus\bigcup_{0\le i<n}A_i$ とおき、$s_n=\sum_{0\le i<n}m(E\cap A_i)$ とおく。各 $n$ について
$$
m(E)=s_n+m(R_n)
$$
となることを帰納法で示す。$n=0$ では、まだどの集合も除いていないので $R_0=E$ であり、空の和 $s_0$ は $0$ である。

$n$ で等式が成り立つとする。$A_n$ はそれより前の集合と交わらないので、$E\cap A_n$ の点はすべて $R_n$ に残っている。一方、$R_n\subseteq E$ なので $R_n\cap A_n\subseteq E\cap A_n$ である。よって $R_n\cap A_n=E\cap A_n$ である。また、$R_n$ から $A_n$ を除くと $R_{n+1}$ になる。$A_n$ が $m$ に関して可測であることを $R_n$ に使うと、$m(R_n)=m(E\cap A_n)+m(R_{n+1})$ となる。帰納法の仮定に代入し、$s_n$ と $m(E\cap A_n)$ を合わせれば、$m(E)=s_{n+1}+m(R_{n+1})$ である。

$E\setminus S$ はどの $R_n$ にも含まれる。よって $m$ と加法の単調性により、各 $n$ について $m(E\setminus S)+s_n\le m(E)$ である。$\mathbb N$ は空でないので、補題 2.5 により左辺の上限は $m(E\setminus S)+\sup_n s_n$ である。補題 2.3 で $\sup_n s_n$ を可算和に直し、加法の交換法則を使うと
$$
\sum_{i=0}^{\infty}m(E\cap A_i)+m(E\setminus S)\le m(E)
\tag{1}
$$
を得る。

$E\cap S$ の点は $E$ に属し、少なくとも一つの $A_i$ に属する。よって $E\cap S=\bigcup_i(E\cap A_i)$ であり、補題 3.2 により
$$
m(E\cap S)\le\sum_{i=0}^{\infty}m(E\cap A_i)
\tag{2}
$$
である。（2）の両辺に $m(E\setminus S)$ を加えて（1）を使うと、補題 3.4 の不等式が $S$ について成り立つ。よって $S$ は $m$ に関して可測である。

（1）は任意の $E\subseteq X$ について成り立つ。そこで（2）の逆向きの不等式を得るため、（1）の $E$ に $E\cap S$ を代入する。各 $A_i$ は $S$ に含まれるので、$(E\cap S)\cap A_i=E\cap A_i$ である。残りの $(E\cap S)\setminus S$ は空集合なので、その値は $0$ である。したがって（1）は $\sum_{i=0}^{\infty}m(E\cap A_i)\le m(E\cap S)$ を与える。（2）と合わせると求める等式になる。
:::

## σ-加法族と測度

::: {.theorem n="3.6" lean="Haar.exists_split_sigmaAlgebra"}
集合 $X$ の外測度 $m$ に対し、$m$ に関して可測な集合全体は $X$ 上の σ-加法族をなす。
:::

::: proof
$m$ に関して可測な集合をすべて集めた族を $\mathcal S$ とする。定義 2.7 の三つの条件を確かめる。

まず $E\cap\varnothing=\varnothing$、$E\setminus\varnothing=E$ であり、$m(\varnothing)=0$ なので、空集合は $\mathcal S$ に属する。また、$A$ を $A^c$ に置き換えると、$E\cap A$ と $E\setminus A$ は入れ替わる。和は順序によらないので、$A\in\mathcal S$ ならば $A^c\in\mathcal S$ である。

可算個の和集合を扱うために、まず $A,B\in\mathcal S$ の共通部分を考える。任意の $E\subseteq X$ に対し、$A$ で $E$ を分け、次いで $B$ で $E\cap A$ を分けると、定義 3.3 により
$$
\begin{aligned}
m(E)&=m(E\cap A)+m(E\setminus A)\\
&=m(E\cap(A\cap B))+m((E\cap A)\setminus B)+m(E\setminus A)
\end{aligned}
$$
となる。$E$ の点が $A\cap B$ に入らないのは、その点が $A$ に入らないか、$A$ に入って $B$ に入らないときである。よって
$$
E\setminus(A\cap B)=\bigl((E\cap A)\setminus B\bigr)\cup(E\setminus A)
$$
である。右辺の二つの集合を先頭とし、残りを空集合とする列を取る。補題 3.2 により、$m(E\setminus(A\cap B))$ は各項の値の可算和以下である。空集合の値は $0$ なので、補題 2.4 を $J=\{0,1\}$ に使うと、この和は $m((E\cap A)\setminus B)+m(E\setminus A)$ に等しい。この不等式の両辺に $m(E\cap(A\cap B))$ を加え、先ほどの等式を使うと
$$
m(E\cap(A\cap B))+m(E\setminus(A\cap B))\le m(E)
$$
となる。補題 3.4 により $A\cap B\in\mathcal S$ である。

$A\cup B=(A^c\cap B^c)^c$ なので、$\mathcal S$ は二つの集合の和集合も含む。いま $\mathcal S$ の元からなる列 $(A_i)_{i\in\mathbb N}$ を取る。$F_n=\bigcup_{0\le i<n}A_i$ は各 $n$ で $\mathcal S$ に属する。実際、$F_0$ は空集合であり、$F_{n+1}=F_n\cup A_n$ なので帰納法が使える。各 $n$ について $B_n=A_n\setminus F_n=A_n\cap F_n^c$ とおく。補集合と共通部分について示したことから $B_n\in\mathcal S$ である。

$i<j$ ならば、$B_i$ は $A_i$ に含まれ、$B_j$ は $A_i$ と交わらない。よって $(B_n)_{n\in\mathbb N}$ は互いに素である。各 $B_n$ は $A_n$ に含まれ、$\bigcup_i A_i$ の各点は、その点を含む最初の $A_n$ に対応する $B_n$ に入る。よって $\bigcup_n B_n=\bigcup_i A_i$ である。補題 3.5 を $(B_n)_{n\in\mathbb N}$ に適用すると、この和集合は $\mathcal S$ に属する。よって $\mathcal S$ は σ-加法族である。
:::

::: {.theorem n="3.7" lean="Haar.measure_of_outer"}
集合 $X$ の外測度 $m$ と σ-加法族 $\mathcal T$ に対し、$\mathcal T$ のすべての元が $m$ に関して可測であるとする。このとき $\mathcal T$ 上の測度 $\mu$ が存在し、任意の $A\in\mathcal T$ について $\mu(A)=m(A)$ となる。
:::

::: proof
$\mathcal T$ の各元 $A$ に対して $\mu(A)=m(A)$ とおく。$\mu(\varnothing)=0$ は外測度の条件から従う。$\mathcal T$ の元からなる互いに素な列 $(A_i)_{i\in\mathbb N}$ を取り、$S=\bigcup_i A_i$ とおく。$\mathcal T$ は σ-加法族なので $S\in\mathcal T$ である。仮定より各 $A_i$ は $m$ に関して可測である。補題 3.5 の等式に $E=S$ を入れると、$S\cap S=S$ かつ $S\cap A_i=A_i$ なので
$$
\mu(S)=m(S)=\sum_{i=0}^{\infty}m(A_i)=\sum_{i=0}^{\infty}\mu(A_i)
$$
が得られる。よって $\mu$ は可算加法性を満たし、定義 2.16 により測度である。
:::

::: {.remark .lean}
Lean では、定義 2.16 の注のとおり、測度はすべての部分集合に値をもつ。`Haar.exists_measure_of_measurable_values` が、本文で確かめた二つの条件から、可測集合上で $m$ と一致する測度を与える。
:::

位相空間 $X$ のすべての開集合が外測度 $m$ に関して可測であるとする。定理 3.6 の σ-加法族はすべての開集合を含むから、定理 2.12 によりすべての Borel 集合を含む。そこで定理 3.7 を Borel σ-加法族に適用すれば、Borel 集合上で $m$ と一致する Borel 測度が得られる。第6章では、外測度を作ってから開集合について条件を確かめ、この手順で Borel 測度を得る。
