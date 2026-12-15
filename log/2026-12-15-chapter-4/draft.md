# 第4章　実数の族の同時集積値

実数値の写像の族を考える。各座標で値が有界ならば、有限個の座標を同時に近似できる集積値があることを示す。第7章では、覆いに使う集合を一つ定めると、コンパクト集合ごとに実数の比が定まる。いくつかのコンパクト集合について比が満たす等式や不等式を集積値に移すために、覆いに使う集合を共通にしたまま、それらの比を同時に近似する。

## 添字の条件と集積値

実数列 $(f_n)_{n\in\mathbb N}$ で、実数 $h$ に近い項がいくらでも先に現れるかを調べたいとする。番号 $N$ と誤差 $\varepsilon>0$ を指定するたびに、$n\ge N$ で $|f_n-h|<\varepsilon$ となる項があるかを確かめる。使ってよい添字の集合は $T_N=\{n\in\mathbb N\mid n\ge N\}$ である。ここでは一般の添字集合 $I$ を取り、使ってよい添字の範囲を指定する部分集合 $T\subseteq I$ を集めて、族 $\mathcal T$ とする。$\mathcal T$ の有限個の条件を一度に課しても、使える添字が残ることを仮定する。

::: {.definition n="4.1" lean="Haar.HasFiniteIntersections"}
$I$ の部分集合の族 $\mathcal T$ が **有限交叉性** をもつとは、任意の有限部分族 $\mathcal A\subseteq\mathcal T$ に対し、$\mathcal A$ のすべての集合に属する $i\in I$ があることをいう。空の部分族も許し、その共通部分は $I$ とする。
:::

空の部分族にこの条件を適用すると、$I$ は空でない。一方、$\mathcal T$ 自身は空でもよい。先ほどの $T_N$ をすべて集めた族は有限交叉性をもつ。実際、有限個の $T_{N_1},\dots,T_{N_m}$ が指定されたとき、$m>0$ ならば $N_1,\dots,N_m$ の最大値がすべてに属し、$m=0$ ならば任意の自然数を取れる。

添字 $i$ ごとにいくつもの実数がある場合、それらを一つの写像にまとめる。集合 $J$ を取り、$i\in I$ に写像 $f_i\colon J\to\mathbb R$ を対応させる。$j\in J$ に対応する値 $f_i(j)$ を $f_i$ の第 $j$ **座標** という。近似したい座標を有限個指定し、そのすべてで誤差が小さくなる $i$ を、指定された範囲 $T$ の中から探す。

::: {.definition n="4.2" lean="Haar.IsPointwiseCluster"}
$I$ の部分集合の族 $\mathcal T$ と、写像の族 $(f_i\colon J\to\mathbb R)_{i\in I}$ を取る。写像 $h\colon J\to\mathbb R$ が $(f_i)_{i\in I}$ の $\mathcal T$ に沿う **集積値** であるとは、任意の $T\in\mathcal T$、有限集合 $E\subseteq J$、$\varepsilon>0$ に対し、ある $i\in T$ がすべての $j\in E$ について
$$
|f_i(j)-h(j)|<\varepsilon
$$
を満たすことをいう。
:::

::: example
$I=\mathbb N$ とし、$\mathcal T$ を先ほどの $T_N$ の族とする。$J=\{1,2\}$ とし、二つの座標を組にして、偶数 $n$ では $f_n=(0,1)$、奇数 $n$ では $f_n=(1,0)$ とする。どの $T_N$ にも偶数があるので、$(0,1)$ は集積値である。

$(0,0)$ を候補にすると、座標を一つだけ指定した場合は、偶数か奇数を選んでその座標を $0$ にできる。しかし、$E=\{1,2\}$ として $\varepsilon=1/2$ を指定すると、どの $n$ でも一方の座標の誤差が $1$ になる。よって $(0,0)$ は集積値でない。
:::

## 有限交叉性を保つ拡張

誤差についての条件を集めて、あとで同じ添字で満たせるようにしたい。そのために、$\mathcal T$ に集合を加え、有限交叉性を保ったまま、これ以上集合を加えられない族を作る。

包含関係で二つずつ比べられる集合の族、つまり任意の二つ $A,B$ について $A\subseteq B$ または $B\subseteq A$ が成り立つ族を **鎖** という。その鎖のすべての集合を含む集合を鎖の **上界** という。集合の族 $\mathcal P$ の元 $M$ が **極大** であるとは、$M\subseteq B$ となる $B\in\mathcal P$ があれば $B=M$ となることをいう。次の集合論の事実を使う。

::: {.fact n="4.3" lean="zorn_subset_nonempty" title="Zorn の補題"}
集合 $X$ の部分集合の族 $\mathcal P$ と、その元 $P_0\in\mathcal P$ を取る。$\mathcal P$ の任意の空でない鎖が $\mathcal P$ の中に上界をもつならば、$\mathcal P$ には $P_0$ を含む極大な元がある。
:::

::: {.lemma n="4.4" lean="Haar.exists_maximal_fip"}
$I$ の部分集合の族 $\mathcal T$ が有限交叉性をもつならば、$\mathcal T$ を含む族 $\mathcal F$ で、有限交叉性をもつ族の中で極大なものがある。
:::

::: proof
事実 4.3 の $X$ を $I$ の部分集合全体とする。$X$ の部分集合のうち、有限交叉性をもつものをすべて集めて $\mathcal P$ とする。$\mathcal P$ の空でない鎖 $\mathcal C$ を取り、$\mathcal U=\bigcup_{\mathcal G\in\mathcal C}\mathcal G$ とおく。$\mathcal U$ は $\mathcal C$ の各族を含む。あとは $\mathcal U$ が有限交叉性をもつことを示せば、$\mathcal U$ が $\mathcal P$ の中の上界となる。

$\mathcal U$ の有限部分族 $\mathcal A$ を取る。$\mathcal A$ のすべての集合を含む一つの族が $\mathcal C$ にあることを、$\mathcal A$ の要素の個数についての帰納法で示す。$\mathcal A=\varnothing$ ならば、空でない $\mathcal C$ の任意の元を取ればよい。$\mathcal A$ が空でなければ $A\in\mathcal A$ を一つ取る。$A\in\mathcal U$ なので、$A$ を含む族 $\mathcal G$ が $\mathcal C$ にある。帰納法の仮定により、残りの集合をすべて含む族 $\mathcal H$ も $\mathcal C$ にある。$\mathcal G$ と $\mathcal H$ は鎖の元なので、一方が他方を含む。含む方の族に $\mathcal A$ のすべての集合が属する。

その族は $\mathcal P$ に属するので、有限交叉性により $\mathcal A$ のすべての集合に共通する添字がある。よって $\mathcal U\in\mathcal P$ である。事実 4.3 を $P_0=\mathcal T$ として適用すると、求める $\mathcal F$ が得られる。
:::

::: {.lemma n="4.5" lean="Haar.maximal_fip_rules"}
$\mathcal F$ を、$I$ の部分集合からなる族で、有限交叉性をもつものの中で極大な族とする。このとき、次が成り立つ。

1. $A\in\mathcal F$ かつ $A\subseteq B\subseteq I$ ならば、$B\in\mathcal F$ である。
2. 任意の有限部分族 $\mathcal A\subseteq\mathcal F$ に対し、その共通部分は $\mathcal F$ に属する。
3. 任意の $A\subseteq I$ に対し、$A$ と $I\setminus A$ の少なくとも一方が $\mathcal F$ に属する。
:::

::: proof
$B\subseteq I$ が $\mathcal F$ のどの有限部分族の共通部分とも交わるとする。このとき、$\mathcal F\cup\{B\}$ も有限交叉性をもつ。実際、その有限部分族から $B$ を除いた残りは $\mathcal F$ の有限部分族である。残りの共通部分と $B$ が交わるので、もとの有限部分族のすべての集合に共通する添字がある。極大性から $\mathcal F\cup\{B\}=\mathcal F$ となり、$B\in\mathcal F$ である。

まず $A\in\mathcal F$ かつ $A\subseteq B\subseteq I$ とする。$\mathcal F$ の任意の有限部分族に $A$ を加えても、有限交叉性により共通の添字がある。その添字は $A$ に、したがって $B$ にも入る。よって前の段落を $B$ に適用でき、1 が成り立つ。

次に有限部分族 $\mathcal A\subseteq\mathcal F$ の共通部分を $B$ とする。$\mathcal F$ の任意の有限部分族 $\mathcal D$ に対し、$\mathcal A\cup\mathcal D$ は $\mathcal F$ の有限部分族であり、共通の添字をもつ。その添字は $B$ と $\mathcal D$ の共通部分の両方に入るので、$B\in\mathcal F$ となる。空の部分族を取れば、特に $I\in\mathcal F$ である。

最後に、$A\in\mathcal F$ ならば 3 は成り立つ。$A\notin\mathcal F$ とする。最初の段落から、ある有限部分族 $\mathcal A\subseteq\mathcal F$ の共通部分 $C$ が $A$ と交わらない。2 により $C\in\mathcal F$ であり、$C\subseteq I\setminus A$ なので、1 により $I\setminus A\in\mathcal F$ である。
:::

## 集積値の存在

一つの極大な族 $\mathcal F$ を使い、各座標について誤差を小さくする添字の集合を $\mathcal F$ に入れる。そうすれば、指定された $T$ と有限個の誤差の条件を一つの共通部分にまとめられる。

::: {.theorem n="4.6" lean="Haar.exists_pointwise_cluster"}
$I$ の部分集合の族 $\mathcal T$ が有限交叉性をもつとする。写像の族 $(f_i\colon J\to\mathbb R)_{i\in I}$ と実数の族 $(b_j)_{j\in J}$ が、各 $i\in I$ と $j\in J$ について $0\le f_i(j)\le b_j$ を満たすならば、
$$
0\le h(j)\le b_j\qquad (j\in J)
$$
を満たす $(f_i)_{i\in I}$ の $\mathcal T$ に沿う集積値 $h\colon J\to\mathbb R$ がある。
:::

::: proof
補題 4.4 により、$\mathcal T$ を含み、有限交叉性をもつ族の中で極大な族 $\mathcal F$ を取る。$j\in J$ を一つ固定する。実数 $a$ を境にして、第 $j$ 座標が $a$ 以上になる添字を集める。この集合を $A_a=\{i\in I\mid a\le f_i(j)\}$ とし、$S=\{a\in\mathbb R\mid A_a\in\mathcal F\}$ とおく。

$A_0=I$ なので、補題 4.5 の 2 により $0\in S$ である。$a\in S$ ならば、$A_a\in\mathcal F$ だから、有限交叉性を一つの集合 $A_a$ に適用して $i\in A_a$ を取れる。その $i$ について $a\le f_i(j)\le b_j$ となるので、$b_j$ は $S$ の上界である。よって実数の完備性により上限 $h(j)=\sup S$ が存在し、$0\le h(j)\le b_j$ である。

$\varepsilon>0$ を取る。$h(j)-\varepsilon$ は $S$ の上界でないので、$h(j)-\varepsilon<a$ となる $a\in S$ がある。一方、$h(j)+\varepsilon$ は $S$ のどの元よりも大きいので $S$ に属さない。$S$ の定め方から $A_{h(j)+\varepsilon}\notin\mathcal F$ であり、補題 4.5 の 3 により $I\setminus A_{h(j)+\varepsilon}\in\mathcal F$ である。

$A_a$ と $I\setminus A_{h(j)+\varepsilon}$ の共通部分は補題 4.5 の 2 により $\mathcal F$ に属する。その共通部分の各 $i$ について
$$
h(j)-\varepsilon<a\le f_i(j)<h(j)+\varepsilon
$$
だから、$|f_i(j)-h(j)|<\varepsilon$ である。よって補題 4.5 の 1 により、集合 $\{i\in I\mid |f_i(j)-h(j)|<\varepsilon\}$ も $\mathcal F$ に属する。

すべての $j\in J$ についてこの上限を取って $h\colon J\to\mathbb R$ を定める。定義 4.2 の条件を確かめるために、任意の $T\in\mathcal T$、有限集合 $E\subseteq J$、$\varepsilon>0$ を取る。$T$ は $\mathcal F$ に属し、各 $j\in E$ について $\{i\in I\mid |f_i(j)-h(j)|<\varepsilon\}$ も同じ $\mathcal F$ に属する。$T$ とこれらの集合は合わせて有限個なので、有限交叉性によりすべてに共通する $i$ がある。この一つの $i$ が $T$ に属し、$E$ のすべての座標で誤差を $\varepsilon$ 未満にする。
:::
