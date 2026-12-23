# 第1章　コンパクト性と局所コンパクト性

距離空間で使ってきた開集合を出発点に、距離を使わずに開集合と連続性を定め、コンパクト性を導入する。次に Hausdorff 空間を定め、その中ではコンパクト集合が閉集合になることを示す。この事実は第2章と第6章で使う。局所コンパクト空間では、与えられた開集合の中で、点やコンパクト集合を内部に含むコンパクト集合を取る方法を示す。これは第6章と第8章で使う。最後に、第5章で群の演算の連続性を扱うために、二つの空間の直積の位相を定める。

## 開集合と近傍

集合 $X$ の部分集合を各 $i\in I$ に一つずつ割り当てたものを、**添字集合** $I$ をもつ **集合族** $(U_i)_{i\in I}$ と書く。和集合 $\bigcup_{i\in I}U_i$ は、少なくとも一つの $U_i$ に属する点の集合である。共通部分 $\bigcap_{i\in I}U_i$ は、すべての $U_i$ に属する $X$ の点の集合である。$I=\varnothing$ のとき、どの点も和集合には属さず、共通部分の条件は $X$ のすべての点が満たす。よって空の和集合は $\varnothing$、空の共通部分は $X$ である。

添字を付けずに、$X$ の部分集合を集めた集合 $\mathcal A$ も、$X$ の部分集合の **族** という。$\mathcal A$ に属する集合すべての和集合を、$\mathcal A$ の和集合という。$\mathcal A$ の部分集合を $\mathcal A$ の **部分族** という。空集合も部分族であり、その和集合は $\varnothing$ である。

距離空間では、開集合の任意の和集合と、二つの開集合の共通部分は開集合である。こうした性質を公理として、開集合の族を直接指定する。

集合 $X$ の部分集合の族 $\mathcal T$ が次の条件を満たすとき、$\mathcal T$ を $X$ の **位相** という。

- $X\in\mathcal T$ である。
- $U,V\in\mathcal T$ ならば $U\cap V\in\mathcal T$ である。
- $\mathcal T$ の任意の部分族の和集合は $\mathcal T$ に属する。ここでは空の部分族も許す。

位相を備えた集合を **位相空間** といい、$\mathcal T$ の要素を **開集合** という。空集合も、空の部分族の和集合として開集合である。

集合 $A,B$ に対し、$A$ に属して $B$ に属さない点の集合 $A\setminus B=\{x\in A\mid x\notin B\}$ を **差集合** という。$A\subseteq X$ に対し、$X\setminus A$ を $X$ における $A$ の **補集合** という。この補集合が開集合であるとき、$A$ を **閉集合** という。

::: {.lemma n="1.1" lean="Haar.open_finset_inter"}
集合族 $(U_i)_{i\in I}$ と有限集合 $J\subseteq I$ を取る。各 $i\in J$ について $U_i$ が開集合ならば、$\bigcap_{i\in J}U_i$ は開集合である。
:::

::: proof
$J$ の要素の個数について帰納法を使う。$J=\varnothing$ のとき、共通部分は開集合 $X$ である。$J$ が空でなければ $j\in J$ を一つ取る。帰納法の仮定により、残りの添字 $J\setminus\{j\}$ にわたる共通部分は開集合である。これと $U_j$ の共通部分を取れば、$J$ にわたる共通部分も開集合である。
:::

$x\in X$ を含む開集合を $x$ の **開近傍** という。$x$ の開近傍を含む集合 $N\subseteq X$ を $x$ の **近傍** という。実数直線 $\mathbb R$ には通常の距離から定まる位相を入れる。例えば、$(-1,1)$ は $0$ の開近傍であり、それを含む $[-1,1]$ は $0$ の近傍である。

::: {.lemma n="1.2" lean="Haar.isOpen_of_open_subsets"}
$A\subseteq X$ の各点が、$A$ に含まれる開近傍をもつならば、$A$ は開集合である。
:::

::: proof
$A$ に含まれる開集合すべての和集合を取る。この和集合は $A$ に含まれ、仮定により $A$ の各点を含む。よって $A$ 自身が開集合の和集合であり、開集合である。
:::

$A\subseteq X$ に含まれる開集合すべての和集合を $A$ の **内部** といい、$\operatorname{int} A$ と書く。内部は開集合であり、$A$ に含まれる。$A$ が開集合ならば、$A$ 自身もこの族の一員なので $\operatorname{int} A=A$ である。

$x\in\operatorname{int} A$ ならば、$\operatorname{int} A$ が $A$ に含まれる $x$ の開近傍なので、$A$ は $x$ の近傍である。逆に、$A$ が $x$ の近傍ならば、$A$ に含まれる $x$ の開近傍は内部を定める族の一員なので、$x\in\operatorname{int} A$ である。

位相空間の間の写像 $f\colon X\to Y$ が **連続** であるとは、$Y$ の任意の開集合 $V$ に対し、その **逆像** $f^{-1}(V)=\{x\in X\mid f(x)\in V\}$ が $X$ の開集合であることをいう。

距離空間で $f$ が $\varepsilon$–$\delta$ の意味で連続だとする。開集合 $V$ に対し、$f^{-1}(V)$ の各点 $x$ について、$f(x)$ を中心とする半径 $\varepsilon>0$ の開球 $B(f(x),\varepsilon)$ を $V$ の中に取る。連続性により、$f(B(x,\delta))\subseteq B(f(x),\varepsilon)$ となる $\delta>0$ がある。よって $B(x,\delta)\subseteq f^{-1}(V)$ なので、$f^{-1}(V)$ は開集合である。

逆に、開集合の逆像が開集合だとする。任意の $x$ と $\varepsilon>0$ について、$f^{-1}(B(f(x),\varepsilon))$ は $x$ を含む開集合である。その中に半径 $\delta>0$ の開球 $B(x,\delta)$ を取れば、$\varepsilon$–$\delta$ の条件が得られる。

## 開被覆とコンパクト集合

$X$ の開集合の族 $(U_i)_{i\in I}$ が $K\subseteq\bigcup_{i\in I}U_i$ を満たすとき、この族を $K$ の **開被覆** という。各 $U_i$ は $K$ の外の点も含んでよい。有限部分集合 $J\subseteq I$ について $(U_i)_{i\in J}$ が $K$ を覆うとき、その族をもとの開被覆の **有限部分被覆** という。

::: {.definition n="1.3" lean="IsCompact"}
位相空間 $X$ の部分集合 $K$ が **コンパクト** であるとは、$K$ の任意の開被覆 $(U_i)_{i\in I}$ に対して、有限部分集合 $J\subseteq I$ があり、
$$
K\subseteq\bigcup_{i\in J}U_i
$$
となることをいう。つまり、どの開被覆にも有限部分被覆がある。
:::

::: {.remark .lean}
Lean では、`IsCompact` をフィルターで定義する。`Haar.compact_iff_openCover` は、空間と添字型が同じ宇宙にある場合に本文の条件との同値を示し、`Haar.compact_subcover` は添字型の宇宙を問わず `IsCompact` から有限部分被覆を与える。
:::

距離空間では、この条件は、$K$ の任意の点列から $K$ 内の点に収束する部分列を取れるという条件と同値である。以下では開被覆による定義を使う。

::: example
実数直線の閉区間 $[a,b]$ はコンパクトである。有限部分被覆をもたない開被覆 $(U_i)_{i\in I}$ があると仮定し、$[a_0,b_0]=[a,b]$ とおく。有限個の $U_i$ で覆えない区間 $[a_n,b_n]$ を二等分する。両方を有限個の $U_i$ で覆えれば、合わせて $[a_n,b_n]$ を覆える。そこで、どの有限集合 $J\subseteq I$ に対しても $\bigcup_{i\in J}U_i$ で覆えない方を一つ選び、$[a_{n+1},b_{n+1}]$ とする。

こうして得た区間は $[a_{n+1},b_{n+1}]\subseteq[a_n,b_n]$ を満たし、長さは $b_n-a_n=2^{-n}(b-a)$ である。区間は入れ子なので、各 $b_n$ はすべての $a_m$ の上界である。実数の完備性により $t=\sup_{n\ge0}a_n$ が存在し、各 $n$ について $a_n\le t\le b_n$ である。

$t\in[a,b]$ なので、$t\in U_k$ となる $k\in I$ を取れる。$U_k$ は開集合なので、$(t-r,t+r)\subseteq U_k$ となる $r>0$ がある。$2^{-n}(b-a)<r$ となる $n$ を取る。$a_n\le t\le b_n$ かつ $b_n-a_n<r$ なので、$t-r<a_n\le b_n<t+r$ である。よって $[a_n,b_n]\subseteq U_k$ となるが、これは $J=\{k\}$ でも $[a_n,b_n]$ を覆えないことに反する。
:::

::: {.lemma n="1.4" lean="Haar.compact_empty"}
空集合はコンパクトである。
:::

::: proof
どの開被覆からも、添字を一つも選ばずに空集合を覆える。
:::

::: {.lemma n="1.5" lean="Haar.compact_union"}
$K,L\subseteq X$ がコンパクトならば、$K\cup L$ もコンパクトである。
:::

::: proof
$K\cup L$ の開被覆 $(U_i)_{i\in I}$ を取る。$K$ と $L$ はコンパクトなので、同じ被覆から $K$ を覆う有限個の添字の集合 $J_K$ と、$L$ を覆う有限個の添字の集合 $J_L$ を選べる。有限集合 $J_K\cup J_L$ にわたる $U_i$ の和集合は $K\cup L$ を含む。
:::

::: {.lemma n="1.6" lean="Haar.compact_finset_union"}
集合族 $(C_i)_{i\in I}$ と有限集合 $J\subseteq I$ を取る。各 $i\in J$ について $C_i$ がコンパクトならば、$\bigcup_{i\in J}C_i$ はコンパクトである。
:::

::: proof
$J$ の要素の個数について帰納法を使う。$J=\varnothing$ のとき、和集合は空集合なので補題 1.4 による。$J$ が空でなければ $j\in J$ を一つ取る。帰納法の仮定により $J\setminus\{j\}$ にわたる和集合はコンパクトである。この和集合と $C_j$ の和集合は、補題 1.5 によりコンパクトである。
:::

::: {.lemma n="1.7" lean="Haar.compact_inter_closed"}
$X$ のコンパクト集合 $K$ と閉集合 $A$ に対し、$K\cap A$ はコンパクトである。
:::

::: proof
$K\cap A$ の開被覆 $(U_i)_{i\in I}$ を取る。新しい添字 $\ast\notin I$ を加え、$U_\ast=X\setminus A$ とおく。$K$ の各点は、$A$ に属すればある $U_i$ （$i\in I$）に入り、$A$ に属さなければ $U_\ast$ に入る。よって $(U_i)_{i\in I\cup\{\ast\}}$ は $K$ の開被覆である。

$K$ のコンパクト性により、有限部分被覆の添字の集合 $J\subseteq I\cup\{\ast\}$ を取る。$K\cap A$ の点は $U_\ast$ に入らないので、$J\setminus\{\ast\}$ にわたる $U_i$ で $K\cap A$ を覆える。
:::

第5章では、群の元を左から掛ける写像に次の補題を使う。

::: {.lemma n="1.8" lean="Haar.compact_image"}
$f\colon X\to Y$ が連続で $K\subseteq X$ がコンパクトならば、$K$ の **像** $f(K)=\{f(x)\mid x\in K\}$ は $Y$ でコンパクトである。
:::

::: proof
$f(K)$ の開被覆 $(V_i)_{i\in I}$ を取る。各 $x\in K$ について、$f(x)$ がいずれかの $V_i$ に入るので、$x$ は対応する逆像 $f^{-1}(V_i)$ に入る。各逆像は連続性により開集合である。よって逆像の族は $K$ の開被覆である。

$K$ のコンパクト性により、有限集合 $J\subseteq I$ を選んで $(f^{-1}(V_i))_{i\in J}$ で $K$ を覆える。任意の $z\in f(K)$ を $z=f(x)$ と書く。ただし $x\in K$ である。ある $i\in J$ について $x\in f^{-1}(V_i)$ なので、$z\in V_i$ である。よって同じ $J$ で $f(K)$ の有限部分被覆が得られる。
:::

## Hausdorff 空間

位相空間 $X$ の任意の異なる二点が、互いに交わらない開近傍をそれぞれもつとき、$X$ を **Hausdorff 空間** という。距離空間で異なる二点 $x,y$ を取り、$r=d(x,y)/2$ とおく。開球 $B(x,r)$ と $B(y,r)$ に共通の点 $z$ があれば、三角不等式により $d(x,y)\le d(x,z)+d(z,y)<2r=d(x,y)$ となり、矛盾する。よって $B(x,r)\cap B(y,r)=\varnothing$ である。すなわち、距離空間は Hausdorff 空間である。

::: {.theorem n="1.9" lean="Haar.compact_isClosed"}
Hausdorff 空間のコンパクト集合は閉集合である。
:::

::: proof
コンパクト集合を $K$ とする。補題 1.2 を $X\setminus K$ に使うため、$x\in X\setminus K$ を固定し、$K$ と交わらない $x$ の開近傍を作る。

$U,V$ が開集合で、$x\in V$ かつ $U\cap V=\varnothing$ となる組 $(U,V)$ 全体を添字集合 $I$ とする。各組 $(U,V)\in I$ に開集合 $U$ を対応させる。各 $y\in K$ は $x$ と異なるので、Hausdorff 空間の条件により、$y\in U$ となる $(U,V)\in I$ がある。よって $(U)_{(U,V)\in I}$ は $K$ の開被覆である。

$K$ のコンパクト性により、有限個の組 $(U_1,V_1),\dots,(U_m,V_m)$ を選んで $U_1,\dots,U_m$ で $K$ を覆える。それらに対応する $V_j$ の共通部分を $V_*=\bigcap_{j=1}^m V_j$ とおく。どの $V_j$ も $x$ を含むので $x\in V_*$ であり、補題 1.1 により $V_*$ は開集合である。

任意の $z\in K$ はある $U_j$ に入る。その $j$ について $U_j\cap V_j=\varnothing$ かつ $V_*\subseteq V_j$ なので、$z\notin V_*$ である。よって $V_*\subseteq X\setminus K$ である。$X\setminus K$ の各点についてこの構成ができるから、補題 1.2 により $X\setminus K$ は開集合である。
:::

::: example
Hausdorff 空間という仮定を外すと、定理 1.9 は成り立たない。二点からなる空間で反例を作る。$E=\{0,1\}$ の開集合を $\varnothing$、$\{1\}$、$E$ の三つとする。この族は全体集合 $E$ と、空の部分族の和集合 $\varnothing$ を含む。三つの集合は包含関係で並んでいる。空でない部分族の和集合はその最大の元、二つの元の共通部分は小さい方の元なので、位相の条件を満たす。

$0$ の開近傍は $E$ だけなので、$0$ と $1$ の開近傍は必ず交わる。一方、一点集合は、その点を含む開集合を被覆から一つ選べば覆えるのでコンパクトである。この空間で $\{1\}$ はコンパクトだが、その補集合 $\{0\}$ は開集合でない。よって $\{1\}$ は閉集合でない。
:::

## 局所コンパクト性

$x$ の近傍でコンパクトな集合を $x$ の **コンパクト近傍** という。

::: {.definition n="1.10" lean="LocallyCompactSpace"}
位相空間 $X$ が **局所コンパクト** であるとは、各点 $x\in X$ の任意の近傍 $N$ に対し、$N$ に含まれる $x$ のコンパクト近傍 $C$ があることをいう。このような位相空間を **局所コンパクト空間** という。
:::

::: {.remark .lean}
Lean では、`LocallyCompactSpace.local_compact_nhds` に現れる近傍を、近傍フィルター `nhds x` に属する集合として表す。本文の近傍の条件との同値を `Haar.mem_nhds_iff_open_subset` が示す。
:::

::: example
実数直線は局所コンパクトである。$x$ の近傍 $N$ は $x$ を含む開集合を含むから、ある $r>0$ について $(x-r,x+r)\subseteq N$ となる。$0<s<r$ を取ると、閉区間 $[x-s,x+s]$ は $N$ に含まれ、開区間 $(x-s,x+s)$ を含む。閉区間のコンパクト性により、これは $x$ のコンパクト近傍である。
:::

::: {.lemma n="1.11" lean="Haar.compact_nhds_inside_open"}
局所コンパクト空間 $X$ で、$x$ が開集合 $U$ に属するとする。このとき、$x\in\operatorname{int} C$ を満たすコンパクト集合 $C\subseteq U$ がある。
:::

::: proof
$U$ 自身が $x$ の近傍なので、定義 1.10 により $U$ に含まれる $x$ のコンパクト近傍 $C$ がある。$C$ が $x$ の近傍であることから、$x\in\operatorname{int} C$ である。
:::

::: {.remark .lean}
Lean では、`Haar.compact_nhds_inside_open` が与える `Haar.CompactSet X` の要素は、集合 $C$ とそのコンパクト性の証明を組にしたものである。内部と包含関係には、集合を取り出す `C.val` を使う。
:::

::: {.theorem n="1.12" lean="Haar.compact_inside_open"}
局所コンパクト空間 $X$ で、コンパクト集合 $K$ が開集合 $U$ に含まれるとする。このとき、
$$
K\subseteq\operatorname{int} L\subseteq L\subseteq U
$$
を満たすコンパクト集合 $L$ がある。
:::

::: proof
$U$ に含まれるすべてのコンパクト集合 $C$ を添字とし、$\operatorname{int} C$ の族を考える。補題 1.11 により $K$ の各点はそのような内部の一つに属する。各内部は開集合なので、この族は $K$ の開被覆である。

$K$ のコンパクト性により、有限個のコンパクト集合 $C_1,\dots,C_m$ を選んで、その内部で $K$ を覆える。$L=\bigcup_{j=1}^m C_j$ とおく。補題 1.6 により $L$ はコンパクトであり、各 $C_j$ が $U$ に含まれるので $L\subseteq U$ である。各 $\operatorname{int} C_j$ は $L$ に含まれる開集合なので、内部の定義により $\operatorname{int} L$ に含まれる。選んだ内部は $K$ を覆うから、$K\subseteq\operatorname{int} L$ である。
:::

::: {.remark .lean}
Lean では、この定理も $L$ を `Haar.CompactSet X` の要素として与え、包含関係をその集合 `L.val` について述べる。
:::

第6章で使うのは、被覆の添字ごとに一つのコンパクト集合が対応する形である。

::: {.theorem n="1.13" lean="Haar.finite_compact_cover"}
局所コンパクトな Hausdorff 空間 $X$ で、$(U_i)_{i\in I}$ をコンパクト集合 $K$ の開被覆とする。このとき、有限集合 $J\subseteq I$ と集合族 $(L_i)_{i\in I}$ を次のように取れる。各 $i\in J$ について、$L_i$ はコンパクトで $L_i\subseteq K\cap U_i$ を満たす。さらに
$$
K=\bigcup_{i\in J}L_i
$$
となる。
:::

::: proof
$i\in I$ とコンパクト集合 $C\subseteq U_i$ の組 $(i,C)$ 全体を $\Lambda$ とする。各組 $(i,C)\in\Lambda$ に開集合 $\operatorname{int} C$ を対応させる。任意の $y\in K$ はある $U_i$ に属し、補題 1.11 により、$C\subseteq U_i$ となるコンパクト集合 $C$ の内部に属する。この $(i,C)$ は $\Lambda$ に属するので、$(\operatorname{int} C)_{(i,C)\in\Lambda}$ は $K$ の開被覆である。

$K$ のコンパクト性により、$\Lambda$ から有限個の組 $(i_1,C_1),\dots,(i_m,C_m)$ を選んで、$\operatorname{int} C_1,\dots,\operatorname{int} C_m$ で $K$ を覆える。$J=\{i_1,\dots,i_m\}$ とおく。Hausdorff 空間の仮定のもとでは、定理 1.9 により $K$ は閉集合である。補題 1.7 をコンパクト集合 $C_j$ と閉集合 $K$ に適用すると、$C_j\cap K$ はコンパクトである。

各 $i\in I$ に対し、$i_j=i$ となる番号 $j$ の集合を $M_i=\{j\in\{1,\dots,m\}\mid i_j=i\}$ とおき、
$$
L_i=\bigcup_{j\in M_i}(C_j\cap K)
$$
と定める。これで、$i_j=i$ となる $C_j\cap K$ が一つの $L_i$ にまとまる。補題 1.6 を、添字集合 $\{1,\dots,m\}$ の有限部分集合 $M_i$ にわたる和集合に適用すると、$L_i$ はコンパクトである。$j\in M_i$ ならば $C_j\subseteq U_{i_j}=U_i$ だから、$L_i\subseteq K\cap U_i$ である。$i\notin J$ では $M_i$ が空なので、$L_i=\varnothing$ である。

任意の $y\in K$ は、ある $j\in\{1,\dots,m\}$ について $y\in\operatorname{int} C_j$ を満たす。このとき $y\in C_j\cap K\subseteq L_{i_j}$ であり、$i_j\in J$ である。よって $K\subseteq\bigcup_{i\in J}L_i$ である。逆に各 $L_i$ は $K$ に含まれるので、求める等式が得られる。
:::

## 直積位相

位相空間 $X,Y$ の集合としての **直積** $X\times Y$ は、$x\in X$ と $y\in Y$ の組 $(x,y)$ の集合である。各成分を取り出す写像 $\pi_X(x,y)=x$ と $\pi_Y(x,y)=y$ を **射影** という。$X$ の開集合 $U$ と $Y$ の開集合 $V$ に対し、$U\times V$ を **開長方形** という。

$X$ の開集合 $U$ と $Y$ の開集合 $V$ の射影による逆像は
$$
\pi_X^{-1}(U)=U\times Y,\qquad \pi_Y^{-1}(V)=X\times V
$$
である。$X\times Y$ に位相を入れたとき、任意の開集合 $U\subseteq X$ と $V\subseteq Y$ について $U\times Y$ と $X\times V$ がいずれも開集合であることが、両方の射影が連続になるための条件である。次の補題で、両方の射影を連続にする位相のうち、開集合の族の包含関係で最小のものが存在することを示す。これを **直積位相** という。第5章では、群の積による開集合の逆像の各点のまわりに、その逆像に含まれる開長方形を取るためにこの補題を使う。

::: {.lemma n="1.14" lean="Haar.product_topology_least"}
位相空間 $X,Y$ について、$X\times Y$ の位相のうち、両方の射影を連続にし、開集合の族の包含関係で最小のものが存在する。その開集合は、各点が $W$ に含まれる開長方形に属するような集合 $W\subseteq X\times Y$ にほかならない。
:::

::: proof
両方の射影が連続になる位相では、開長方形 $U\times V=(U\times Y)\cap(X\times V)$ は開集合である。$W$ の各点が $W$ に含まれる開長方形に属するならば、$W$ はそのような開長方形すべての和集合である。よって、そのような $W$ は両方の射影が連続になるどの位相でも開集合である。

次に、$W$ の各点が $W$ に含まれる開長方形に属するという条件を満たす $W$ をすべて集め、その族を $\mathcal R$ とする。全体集合 $X\times Y$ は一つの開長方形なので $\mathcal R$ に属する。

$W,W'\in\mathcal R$ とし、$p\in W\cap W'$ を取る。$p$ を含む開長方形 $U\times V\subseteq W$ と $U'\times V'\subseteq W'$ を取る。その共通部分は
$$
(U\times V)\cap(U'\times V')=(U\cap U')\times(V\cap V')
$$
という開長方形であり、$p$ を含み $W\cap W'$ に含まれる。よって $W\cap W'\in\mathcal R$ である。

$\mathcal R$ の任意の部分族 $\mathcal W$ を取り、その和集合を $S$ とする。$p\in S$ ならば、$p\in W$ となる $W\in\mathcal W$ がある。$W$ に含まれる $p$ のまわりの開長方形は $S$ にも含まれる。よって $S\in\mathcal R$ である。以上から $\mathcal R$ は位相である。

開長方形 $U\times V$ の任意の点 $p$ について、$U\times V$ 自身が $p$ を含み、$U\times V$ に含まれる開長方形である。よって $U\times V\in\mathcal R$ である。射影による開集合の逆像 $U\times Y$ と $X\times V$ は開長方形なので、$\mathcal R$ では両方の射影が連続である。しかも最初の段落で示したように、$\mathcal R$ は両方の射影が連続になるどの位相にも含まれる。よって $\mathcal R$ が求める最小の位相であり、その開集合は $\mathcal R$ の定め方のとおりである。
:::

::: {.remark .lean}
Lean では、直積位相は二つの射影による誘導位相の下限として最初から与えられている。`Haar.product_topology_least` は、この位相が両方の射影を連続にし、そうした位相のどれにも含まれ、開集合が開長方形で判定できることを述べる。開長方形による判定そのものは `Haar.open_prod_basis` である。
:::
