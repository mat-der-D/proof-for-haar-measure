# 第4章　実数値写像の族の集積値

実数値の写像の族を考える。各座標の値が $0$ 以上で上に有界ならば、有限個の座標を同じ添字で近似できる集積値があることを示す。第7章では、コンパクト集合に割り当てた値が満たす等式や不等式を、集積値に移すためにこの結果を使う。

## 添字の条件と集積値

実数列 $(f_n)_{n\in\mathbb N}$ で、番号をいくらでも大きく取って実数 $h$ に近い項を見つけられるかを考える。番号 $N$ と誤差 $\varepsilon>0$ を指定するたびに、$n\ge N$ で $|f_n-h|<\varepsilon$ となる項があるかを確かめる。使ってよい添字の集合は $T_N=\{n\in\mathbb N\mid n\ge N\}$ である。一般の添字集合 $I$ でも、使ってよい添字の範囲を部分集合 $T\subseteq I$ で指定する。そのような $T$ を元とする集合を $\mathcal T$ とする。

::: {.definition n="4.1" lean="Haar.HasFiniteIntersections"}
$I$ の部分集合の族 $\mathcal T$ を取る。その有限部分集合を **有限部分族** という。$\mathcal T$ が **有限交叉性** をもつとは、任意の有限部分族 $\mathcal A\subseteq\mathcal T$ に対し、$\mathcal A$ のすべての集合に属する $i\in I$ があることをいう。空の部分族も許し、その共通部分は $I$ とする。
:::

空の部分族にこの条件を適用すると、$I$ は空でない。一方、$\mathcal T$ 自身は空でもよい。先ほどの $T_N$ をすべて集めた族は有限交叉性をもつ。実際、有限個の $T_{N_1},\dots,T_{N_m}$ が指定されたとき、$m>0$ ならば $N_1,\dots,N_m$ の最大値がすべてに属し、$m=0$ ならば任意の自然数を取れる。

添字 $i$ ごとにいくつもの実数がある場合、それらを一つの写像にまとめる。集合 $J$ を取り、$i\in I$ に写像 $f_i\colon J\to\mathbb R$ を対応させる。$j\in J$ に対応する値 $f_i(j)$ を $f_i$ の第 $j$ **座標** という。近似したい座標を有限個指定し、そのすべてで誤差が小さくなる $i$ を、指定された範囲 $T$ の中から探す。

::: {.definition n="4.2" lean="Haar.IsPointwiseCluster"}
$I$ の部分集合の族 $\mathcal T$ と、写像の族 $(f_i\colon J\to\mathbb R)_{i\in I}$ を取る。写像 $h\colon J\to\mathbb R$ が $(f_i)_{i\in I}$ の $\mathcal T$ に関する **集積値** であるとは、任意の $T\in\mathcal T$、有限集合 $E\subseteq J$、$\varepsilon>0$ に対し、ある $i\in T$ がすべての $j\in E$ について
$$
|f_i(j)-h(j)|<\varepsilon
$$
を満たすことをいう。
:::

座標が一つで、$\mathcal T$ が先ほどの $T_N$ の族ならば、この定義は冒頭の実数列の条件に戻る。

::: example
$I=\mathbb N$ とし、$\mathcal T$ を先ほどの $T_N$ の族とする。$J=\{1,2\}$ とし、写像 $g$ を組 $(g(1),g(2))$ で表す。偶数 $n$ では $f_n=(0,1)$、奇数 $n$ では $f_n=(1,0)$ とする。どの $T_N$ にも偶数があるので、$(0,1)$ は集積値である。

$(0,0)$ を候補にすると、座標を一つだけ指定した場合は、偶数か奇数を選んでその座標を $0$ にできる。しかし、$E=\{1,2\}$ として $\varepsilon=1/2$ を指定すると、どの $n$ でも一方の座標の誤差が $1$ になる。よって $(0,0)$ は集積値でない。
:::

## 有限交叉性を保つ拡張

指定された範囲 $T$ から誤差の小さい添字を選ぶために、有限交叉性を保ったまま $\mathcal T$ を拡張する。これ以上集合を加えられない族を作り、任意の $A\subseteq I$ について、$A$ とその補集合の少なくとも一方がその族に属することを示す。

集合の族を取り、その任意の二つの元 $A,B$ が $A\subseteq B$ または $B\subseteq A$ を満たすとき、この族を **鎖** という。鎖の各元 $A$ に対して $A\subseteq U$ となる集合 $U$ を、その鎖の **上界** という。集合の族 $\mathcal P$ の元 $M$ が **極大** であるとは、$M\subseteq B$ となる $B\in\mathcal P$ があれば $B=M$ となることをいう。次の集合論の事実は証明せずに使う。

::: {.fact n="4.3" lean="zorn_subset_nonempty" title="Zorn の補題"}
集合 $X$ の部分集合の族 $\mathcal P$ と、その元 $P_0\in\mathcal P$ を取る。$\mathcal P$ の任意の空でない鎖が $\mathcal P$ の中に上界をもつならば、$\mathcal P$ には $P_0\subseteq M$ を満たす極大な元 $M$ がある。
:::

::: {.lemma n="4.4" lean="Haar.exists_maximal_fip"}
$I$ の部分集合の族 $\mathcal T$ が有限交叉性をもつならば、$\mathcal T$ を含む族 $\mathcal F$ で、有限交叉性をもつ族の中で極大なものがある。
:::

::: proof
事実 4.3 の $X$ を $I$ の部分集合全体とする。この $X$ の部分集合は、$I$ の部分集合の族である。そのうち有限交叉性をもつものをすべて集めて $\mathcal P$ とする。空でない鎖 $\mathcal C\subseteq\mathcal P$ を取り、その元である族の和集合を $\mathcal U=\bigcup_{\mathcal G\in\mathcal C}\mathcal G$ とおく。各 $\mathcal G\in\mathcal C$ について $\mathcal G\subseteq\mathcal U$ である。あとは $\mathcal U$ が有限交叉性をもつことを示せば、$\mathcal U$ が $\mathcal P$ の中の上界となる。

$\mathcal U$ の有限部分族 $\mathcal A$ を取る。$\mathcal A\subseteq\mathcal G$ となる $\mathcal G\in\mathcal C$ があることを、$\mathcal A$ の要素の個数についての帰納法で示す。$\mathcal A=\varnothing$ ならば、空でない $\mathcal C$ の任意の元を取ればよい。$\mathcal A$ が空でなければ $A\in\mathcal A$ を一つ取る。$A\in\mathcal U$ なので、$A\in\mathcal G$ となる $\mathcal G\in\mathcal C$ がある。帰納法の仮定により、$\mathcal A\setminus\{A\}\subseteq\mathcal H$ となる $\mathcal H\in\mathcal C$ がある。$\mathcal G$ と $\mathcal H$ は鎖の元なので、一方が他方の部分集合である。大きい方の族に $\mathcal A$ のすべての集合が属する。

その族は $\mathcal P$ に属するので、有限交叉性により $\mathcal A$ のすべての集合に共通する添字がある。よって $\mathcal U\in\mathcal P$ である。仮定により $\mathcal T\in\mathcal P$ なので、事実 4.3 を $P_0=\mathcal T$ として適用すると、求める $\mathcal F$ が得られる。
:::

::: {.lemma n="4.5" lean="Haar.maximal_fip_rules"}
$\mathcal F$ を、$I$ の部分集合からなる族で、有限交叉性をもつものの中で極大な族とする。このとき、次が成り立つ。

1. $A\in\mathcal F$ かつ $A\subseteq B\subseteq I$ ならば、$B\in\mathcal F$ である。
2. 任意の有限部分族 $\mathcal A\subseteq\mathcal F$ に対し、その共通部分は $\mathcal F$ に属する。
3. 任意の $A\subseteq I$ に対し、$A$ と $I\setminus A$ の少なくとも一方が $\mathcal F$ に属する。
:::

::: proof
まず、次の主張を示す。$B\subseteq I$ が $\mathcal F$ のどの有限部分族の共通部分とも交わるならば、$B\in\mathcal F$ である。

この仮定のもとで、$\mathcal F\cup\{B\}$ は有限交叉性をもつ。実際、$\mathcal F\cup\{B\}$ の任意の有限部分族 $\mathcal D$ に対し、$\mathcal D\setminus\{B\}$ は $\mathcal F$ の有限部分族である。仮定により、$\mathcal D\setminus\{B\}$ のすべての集合と $B$ に属する添字 $i$ がある。よって $i$ は $\mathcal D$ のすべての集合に属する。極大性から $\mathcal F\cup\{B\}=\mathcal F$ となり、$B\in\mathcal F$ である。

1 を示す。$A\in\mathcal F$ かつ $A\subseteq B\subseteq I$ とする。$\mathcal F$ の任意の有限部分族に $A$ を加えても、有限交叉性により共通の添字がある。その添字は $A$ に、したがって $B$ にも入る。よってこの主張から $B\in\mathcal F$ である。

2 を示す。有限部分族 $\mathcal A\subseteq\mathcal F$ の共通部分を $B$ とする。$\mathcal F$ の任意の有限部分族 $\mathcal D$ に対し、$\mathcal A\cup\mathcal D$ は $\mathcal F$ の有限部分族であり、共通の添字をもつ。その添字は $B$ にも、$\mathcal D$ の各集合にも属する。この主張を $B$ に適用すると $B\in\mathcal F$ となる。空の部分族の共通部分は $I$ なので、特に $I\in\mathcal F$ である。

3 は $A\in\mathcal F$ ならば成り立つ。$A\notin\mathcal F$ とする。最初の主張の対偶により、ある有限部分族 $\mathcal A\subseteq\mathcal F$ の共通部分 $C$ が $A$ と交わらない。2 により $C\in\mathcal F$ であり、$C\subseteq I\setminus A$ なので、1 により $I\setminus A\in\mathcal F$ である。
:::

## 集積値の存在

すべての座標に同じ極大な族 $\mathcal F$ を使う。各座標で、値が $a$ 以上になる添字の集合が $\mathcal F$ に属するような実数 $a$ を調べ、その上限を取る。

::: {.theorem n="4.6" lean="Haar.exists_pointwise_cluster"}
$I$ の部分集合の族 $\mathcal T$ が有限交叉性をもつとする。写像の族 $(f_i\colon J\to\mathbb R)_{i\in I}$ と実数の族 $(b_j)_{j\in J}$ が、各 $i\in I$ と $j\in J$ について $0\le f_i(j)\le b_j$ を満たすならば、
$$
0\le h(j)\le b_j\qquad (j\in J)
$$
を満たす $(f_i)_{i\in I}$ の $\mathcal T$ に関する集積値 $h\colon J\to\mathbb R$ がある。
:::

::: proof
補題 4.4 により、$\mathcal T$ を含み、有限交叉性をもつ族の中で極大な族 $\mathcal F$ を取る。この $\mathcal F$ を固定し、任意の $j\in J$ を取る。実数 $a$ に対し、$A_{j,a}=\{i\in I\mid a\le f_i(j)\}$ とおく。$S_j=\{a\in\mathbb R\mid A_{j,a}\in\mathcal F\}$ とする。

仮定により各 $i\in I$ について $f_i(j)\ge 0$ なので、$A_{j,0}=I$ である。補題 4.5 の 2 で得た $I\in\mathcal F$ から $0\in S_j$ となる。$a\in S_j$ ならば、$A_{j,a}\in\mathcal F$ だから、有限交叉性を一つの集合 $A_{j,a}$ に適用して $i\in A_{j,a}$ を取れる。その $i$ について $a\le f_i(j)\le b_j$ となるので、$b_j$ は $S_j$ の上界である。よって実数の完備性により上限 $h(j)=\sup S_j$ が存在し、$0\le h(j)\le b_j$ である。

$\varepsilon>0$ を取る。$h(j)-\varepsilon$ は $S_j$ の上界でないので、$h(j)-\varepsilon<a$ となる $a\in S_j$ がある。一方、$h(j)+\varepsilon>\sup S_j$ なので $h(j)+\varepsilon$ は $S_j$ に属さない。$S_j$ の定め方から $A_{j,h(j)+\varepsilon}\notin\mathcal F$ であり、補題 4.5 の 3 により $I\setminus A_{j,h(j)+\varepsilon}\in\mathcal F$ である。

$A_{j,a}$ と $I\setminus A_{j,h(j)+\varepsilon}$ の共通部分は補題 4.5 の 2 により $\mathcal F$ に属する。その共通部分の各 $i$ について
$$
h(j)-\varepsilon<a\le f_i(j)<h(j)+\varepsilon
$$
だから、$|f_i(j)-h(j)|<\varepsilon$ である。この不等式を満たす添字の集合を $D_{j,\varepsilon}=\{i\in I\mid |f_i(j)-h(j)|<\varepsilon\}$ とおく。補題 4.5 の 1 により $D_{j,\varepsilon}\in\mathcal F$ である。

すべての $j\in J$ についてこの上限を取って $h\colon J\to\mathbb R$ を定める。定義 4.2 の条件を確かめるために、任意の $T\in\mathcal T$、有限集合 $E\subseteq J$、$\varepsilon>0$ を取る。$T$ と各 $D_{j,\varepsilon}$ （$j\in E$）は $\mathcal F$ に属する。これらは合わせて有限個なので、有限交叉性により $i\in T\cap\bigcap_{j\in E} D_{j,\varepsilon}$ となる $i$ がある。各 $j\in E$ について $i\in D_{j,\varepsilon}$ だから、$|f_i(j)-h(j)|<\varepsilon$ である。
:::
