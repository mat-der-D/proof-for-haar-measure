# 第2章　可測集合と測度の計算

集合に長さや体積にあたる値を割り当てるには、まずどの集合に値を与えるかを決める。位相空間では、開集合を出発点に Borel 集合を作る。第3章では、互いに交わらない集合の列について、その値の和を使う。第6章では測度を作る途中で上限と下限を取り、第8章では有限個の集合に分けて測度を比較する。これらの計算に必要な性質を示す。

## 非負拡張実数

一つ一つの集合の値が有限でも、無限個の集合を合わせた集合の値はどの実数よりも大きくなりうる。そこで測度の値には、$0$ 以上の実数に、それらすべてより大きい元 $\infty$ を加えたものを使う。この元を **無限大** と呼ぶ。こうして得られる $[0,\infty]$ の元を **非負拡張実数** という。このうち $\infty$ 以外を有限と呼ぶ。

二つの有限な元の和と積は、実数としての和と積である。片方でも $\infty$ ならば、和は $\infty$ とする。積は、片方でも $0$ ならば $0$ とし、どちらも正で片方が $\infty$ ならば $\infty$ とする。特に $0\cdot\infty=0$ である。

和と積の交換法則は、どちらの元にも同じ規則を適用することから従う。三つの元の和は、$\infty$ を含めばどちらから足しても $\infty$ になる。三つの元の積は、$0$ を含めばどちらから掛けても $0$ になり、すべて正で $\infty$ を含めば $\infty$ になる。すべて有限の場合は実数の結合法則による。よって、この約束でも和と積の結合法則が成り立つ。

分配法則 $a(b+c)=ab+ac$ では、$a=0$ または $b=c=0$ ならば両辺は $0$ である。それ以外でいずれかの元が $\infty$ ならば、$b,c$ の少なくとも一方が正なので両辺は $\infty$ になる。すべて有限の場合は実数の分配法則による。

和と積は、一方の元を固定すると、もう一方の元に関して単調である。つまり、$x\le y$ ならば $a+x\le a+y$ かつ $ax\le ay$ である。$a$ が有限ならば、加法は有限な元の順序を保ち、$\infty$ に $a$ を加えた和は $\infty$ である。$a=\infty$ ならば和は常に $\infty$ である。

$a$ が正で有限ならば、乗法も有限な元の順序を保ち、$a\cdot\infty=\infty$ である。$a=0$ ならば積は常に $0$ である。$a=\infty$ ならば、$x=0$ で積は $0$、$x>0$ では $\infty$ である。

$[0,\infty]$ でも、集合のすべての元以上の数を上界、すべての元以下の数を下界という。最小の上界が上限、最大の下界が下限である。空集合に対しては、$[0,\infty]$ のどの元も上界であり下界でもある。よって空集合の上限は $0$、下限は $\infty$ である。

空でない集合を考える。その集合が $\infty$ を含む場合、または有限な元全体に実数の上界がない場合、上限は $\infty$ である。それ以外の場合は実数としての上限である。下限は、有限な元があればそれらの実数としての下限であり、有限な元がなければ $\infty$ である。

## 非負拡張実数の和

互いに交わらない集合の列の値を足すには、項が無限にある和を定める必要がある。列では、最初の $n$ 項の和を作って $n$ を大きくしていく。一般の添字集合では、ある有限個の項から始めて、それらを含む有限個の項の和を考える。

添字集合 $I$ の各 $i$ に非負拡張実数 $a_i$ を一つずつ対応させた族を $(a_i)_{i\in I}$ と書く。有限集合 $J\subseteq I$ 上の和を $s_J=\sum_{i\in J}a_i$ と書く。加法の交換法則と結合法則により、足す順序によらず同じ値になる。$s_\varnothing=0$ とする。

**有限部分和** $s_J$ が $a\in[0,\infty]$ に収束するとは、次の二つの条件を満たすことをいう。ここで $b$ も $[0,\infty]$ の元である。

- 下からの条件　任意の $b<a$ に対し、ある有限集合 $J_0\subseteq I$ があり、$J_0\subseteq J\subseteq I$ を満たすすべての有限集合 $J$ について $b<s_J$ となる。
- 上からの条件　任意の $b>a$ に対し、ある有限集合 $J_0\subseteq I$ があり、$J_0\subseteq J\subseteq I$ を満たすすべての有限集合 $J$ について $s_J<b$ となる。

$a=0$ では上からの条件だけがあり、$a=\infty$ では下からの条件だけがある。次の定理で、極限が存在し、一意に定まることを示す。この極限を $\sum_{i\in I}a_i$ と書く。

::: {.theorem n="2.1" lean="Haar.ennreal_finset_sums_converge"}
任意の非負拡張実数の族 $(a_i)_{i\in I}$ について、有限部分和 $s_J$ は
$$
a=\sup_{J\subseteq I,\ J\text{ は有限}}\ s_J
$$
に収束し、$s_J$ が収束する $[0,\infty]$ の元は $a$ だけである。したがって
$$
\sum_{i\in I} a_i
=\sup_{J\subseteq I,\ J\text{ は有限}}\ \sum_{i\in J}a_i
$$
である。
:::

::: proof
各項が非負なので、$J\subseteq L$ ならば $s_J\le s_L$ である。$b<a$ ならば、上限の定義により $b<s_{J_0}$ となる有限集合 $J_0$ がある。$J_0$ を含む有限集合 $J$ では $b<s_{J_0}\le s_J$ となる。$b>a$ ならば、すべての有限集合 $J$ について $s_J\le a<b$ である。よって $a$ は二つの条件を満たす。

値 $d$ が二つの条件を満たすとする。$d>a$ ならば、$b=a$ として下からの条件を使う。その条件で取った $J_0$ 自身について $a<s_{J_0}$ となる。これは $a$ がすべての有限部分和の上界であることに反する。$d<a$ ならば、ある有限集合 $L$ について $d<s_L$ となる。$b=s_L$ として上からの条件を使い、そこで得た有限集合 $J_0$ と $L$ の和集合を $J$ とする。すると $s_J<s_L$ となるが、$L\subseteq J$ なので $s_L\le s_J$ である。よって $d=a$ である。
:::

::: {.remark .lean}
Lean では、和を `tsum` と書き、その定義には `HasSum` で表す収束条件を使う。`Haar.ennreal_finset_sums_converge` は本文の二つの収束条件のまま収束と一意性を述べ、`Haar.ennreal_tsum_eq_finset_sup` が `tsum` を有限部分和の上限と結び付ける。
:::

$I$ が有限ならば、有限部分和はどれも $s_I$ 以下であり、$s_I$ 自身も有限部分和である。よって定理 2.1 の和はふつうの有限和 $s_I$ に等しい。

::: {.lemma n="2.2" lean="Haar.ennreal_tsum_mono"}
同じ添字集合 $I$ をもつ非負拡張実数の族 $(a_i)_{i\in I}$、$(b_i)_{i\in I}$ について、各 $i\in I$ で $a_i\le b_i$ ならば
$$
\sum_{i\in I}a_i\le\sum_{i\in I}b_i
$$
である。
:::

::: proof
任意の有限集合 $J\subseteq I$ について、$\sum_{i\in J}a_i\le\sum_{i\in J}b_i$ である。この右辺は定理 2.1 により $\sum_{i\in I}b_i$ 以下である。左辺の上限を取れば、定理 2.1 により求める不等式が得られる。
:::

自然数の集合 $\mathbb N$ は $0$ を含む。$\mathbb N$ を添字集合とする和 $\sum_{i\in\mathbb N}a_i$ を $\sum_{i=0}^{\infty}a_i$ とも書く。このような和を **可算和** という。

::: {.lemma n="2.3" lean="Haar.ennreal_tsum_eq_range_sup"}
任意の非負拡張実数の列 $(a_i)_{i\in\mathbb N}$ について、
$$
\sum_{i=0}^{\infty}a_i=\sup_{n\in\mathbb N}\ \sum_{0\le i<n}a_i
$$
である。
:::

::: proof
最初の $n$ 項の和は有限部分和の一つなので、右辺は定理 2.1 により左辺以下である。逆に、任意の有限集合 $J\subseteq\mathbb N$ は、ある $n$ について $\{i\in\mathbb N\mid i<n\}$ に含まれる。$J$ が空ならば $n=0$ とし、空でなければ $n$ を $J$ の最大の元より大きく取る。各項が非負なので、$J$ 上の和は最初の $n$ 項の和以下である。有限部分和すべての上限を取ると、定理 2.1 により逆の不等式が得られる。
:::

::: example
$a_i=2^{-i-1}$ とすると、$a_i=2^{-i}-2^{-i-1}$ なので、最初の $n$ 項を足した値は $1-2^{-n}$ である。その上限は $1$ だから、補題 2.3 により $\sum_{i=0}^{\infty}2^{-i-1}=1$ である。一方、すべての項が $1$ ならば、最初の $n$ 項の和は $n$ である。$n$ はいくらでも大きくなるので、和は $\infty$ となる。
:::

::: {.lemma n="2.4" lean="Haar.ennreal_tsum_eq_sum_of_support"}
非負拡張実数の族 $(a_i)_{i\in I}$ と有限集合 $J\subseteq I$ を取る。各 $i\in I\setminus J$ について $a_i=0$ ならば、
$$
\sum_{i\in I}a_i=\sum_{i\in J}a_i
$$
である。
:::

::: proof
任意の有限集合 $L\subseteq I$ について、$L$ 上の和は $J\cup L$ 上の和以下である。$J$ の外で項は $0$ なので、$J\cup L$ 上の和は $J$ 上の和に等しい。よって $J$ 上の和はすべての有限部分和の上界であり、自身も有限部分和である。定理 2.1 により求める等式が得られる。
:::

## 上限と下限の計算

第3章では、最初の $n$ 個の集合の値の和に、残りに対する一定の値を加えてから上限を取る。第6章でも、一定の値を加えてから上限を取る。第8章と第9章では、値の族に一定の正の数を掛けてから上限や下限を取る。これらの操作を先に行った場合と後に行った場合を比べる。

::: {.lemma n="2.5" lean="Haar.ennreal_add_sup"}
空でない添字集合 $I$ をもつ非負拡張実数の族 $(b_i)_{i\in I}$ と $a\in[0,\infty]$ に対し、
$$
a+\sup_{i\in I}b_i=\sup_{i\in I}(a+b_i)
$$
である。
:::

::: proof
加法の単調性により、左辺は各 $a+b_i$ 以上なので、右辺以上である。右辺を $B$ とおく。$B=\infty$ ならば、左辺は $B$ 以下である。$B$ が有限ならば、各 $i\in I$ について $a\le a+b_i\le B$ である。$I$ は空でないので $a$ は有限であり、どの $b_i$ も有限である。実数の不等式 $b_i\le B-a$ がすべての $i$ について成り立つから、$\sup_{i\in I}b_i\le B-a$ である。両辺に $a$ を加えれば、左辺が $B$ 以下であることが分かる。
:::

::: {.lemma n="2.6" lean="Haar.ennreal_scale_bounds"}
有限な正の数 $c$ と非負拡張実数の族 $(b_i)_{i\in I}$ に対し、
$$
\begin{aligned}
c\sup_{i\in I}b_i&=\sup_{i\in I}(c b_i),\\
c\inf_{i\in I}b_i&=\inf_{i\in I}(c b_i)
\end{aligned}
$$
である。
:::

::: proof
$c$ 倍と $1/c$ 倍はいずれも順序を保ち、互いに逆である。実際、有限な元では実数の計算によって互いに打ち消し合い、$\infty$ はどちらを掛けても $\infty$ のままである。以下では $1/c$ を掛けることを $c$ で割ると書く。

$s=\sup_{i\in I}b_i$ とおく。各 $b_i\le s$ に $c$ を掛けると、$cs$ が $(cb_i)_{i\in I}$ の上界であることが分かる。この族の任意の上界 $u$ に対し、$cb_i\le u$ の両辺に $1/c$ を掛けると $b_i\le u/c$ となる。よって $s\le u/c$ だから $cs\le u$ である。

$t=\inf_{i\in I}b_i$ とおく。各 $t\le b_i$ に $c$ を掛けると、$ct$ が $(cb_i)_{i\in I}$ の下界であることが分かる。この族の任意の下界 $v$ に対し、$v\le cb_i$ の両辺に $1/c$ を掛けると $v/c\le b_i$ となる。よって $v/c\le t$ だから $v\le ct$ である。

$I=\varnothing$ の場合も、$c\cdot 0=0$ と $c\cdot\infty=\infty$ により二つの等式が成り立つ。
:::

::: {.remark .lean}
Lean では、係数 $c$ を非負実数型で取り、積では非負拡張実数型に変換するが、変換後も有限であることは `ENNReal.coe_ne_top` による。
:::

## σ-加法族と Borel 集合

集合の値を計算するときには、補集合を取ったり、集合の列の和集合を取ったりする。そこで、値を与える集合の族を、これらの操作をしてもその族の中にとどまるように選ぶ。

::: {.definition n="2.7" lean="MeasurableSpace"}
集合 $X$ の部分集合の族 $\mathcal S$ が次の三つの条件を満たすとき、$\mathcal S$ を $X$ の **σ-加法族** という。

- $\varnothing\in\mathcal S$ である。
- $A\in\mathcal S$ ならば、補集合 $A^c=X\setminus A$ は $\mathcal S$ に属する。
- $\mathcal S$ の元からなる任意の列 $(A_i)_{i\in\mathbb N}$ について、$\bigcup_{i\in\mathbb N}A_i$ は $\mathcal S$ に属する。

$\mathcal S$ を備えた $X$ を **可測空間** という。$\mathcal S$ の元を **可測集合** という。
:::

$X$ は空集合の補集合なので可測である。

::: example
集合 $X$ の全部分集合からなる族は σ-加法族である。$\varnothing$ と $X$ だけからなる族も σ-加法族である。補集合を取ると $\varnothing$ と $X$ は入れ替わる。この二つからなる列の和集合は、どこかに $X$ が現れれば $X$ であり、すべて空集合ならば空集合である。
:::

::: {.lemma n="2.8" lean="Haar.measurable_finset_union"}
可測空間 $X$ で集合族 $(A_i)_{i\in I}$ と有限集合 $J\subseteq I$ を取る。各 $i\in J$ について $A_i$ が可測ならば、$\bigcup_{i\in J}A_i$ は可測である。
:::

::: proof
$J$ の添字を $j_0,\dots,j_{n-1}$ と並べる。$k<n$ では $B_k=A_{j_k}$ とし、$k\ge n$ では $B_k=\varnothing$ とする。$J=\varnothing$ のときは $n=0$ である。列 $(B_k)_{k\in\mathbb N}$ の各項は可測なので、定義 2.7 により $\bigcup_{k\in\mathbb N}B_k$ は可測である。これは $\bigcup_{i\in J}A_i$ に等しい。
:::

::: {.lemma n="2.9" lean="Haar.measurable_sdiff_pair"}
$A,B$ が可測ならば、$A\setminus B$ は可測である。
:::

::: proof
$A\setminus B=(A^c\cup B)^c$ である。補題 2.8 により可測集合 $A^c$ と $B$ の和集合は可測なので、その補集合も可測である。
:::

::: {.lemma n="2.10" lean="Haar.measurable_inter_pair"}
$A,B$ が可測ならば、$A\cap B$ は可測である。
:::

::: proof
$B^c$ は可測であり、$A\cap B=A\setminus B^c$ なので補題 2.9 を使える。
:::

位相空間 $X$ で測度を作るときには、開集合に値を与えたい。そこで、開集合をすべて含む σ-加法族のうち、包含関係で最小のものを作る。

開集合をすべて含む σ-加法族の全体を $\mathfrak S$ とする。全部分集合からなる σ-加法族があるので、$\mathfrak S$ は空でない。$\mathfrak S$ の元すべての共通部分を $\mathcal B=\bigcap_{\mathcal S\in\mathfrak S}\mathcal S$ とおく。

任意の $\mathcal S\in\mathfrak S$ について $\varnothing\in\mathcal S$ なので、$\varnothing\in\mathcal B$ である。$A\in\mathcal B$ ならば各 $\mathcal S\in\mathfrak S$ で $A\in\mathcal S$ だから、$A^c\in\mathcal S$ である。よって $A^c\in\mathcal B$ である。列 $(A_i)_{i\in\mathbb N}$ の各項が $\mathcal B$ に属するときも、各 $\mathcal S\in\mathfrak S$ がすべての $A_i$ を含むので、$\bigcup_i A_i\in\mathcal S$ である。よって $\bigcup_i A_i\in\mathcal B$ であり、$\mathcal B$ は σ-加法族である。どの開集合もすべての $\mathcal S\in\mathfrak S$ に属するから $\mathcal B$ に属する。共通部分の定義により各 $\mathcal S\in\mathfrak S$ について $\mathcal B\subseteq\mathcal S$ なので、$\mathcal B$ が求める最小の σ-加法族である。

::: {.definition n="2.11" lean="borel"}
位相空間 $X$ の開集合をすべて含む最小の σ-加法族を **Borel σ-加法族** という。その元を **Borel 集合** という。
:::

::: {.remark .lean}
Lean では、`borel` を開集合から `MeasurableSpace.generateFrom` で生成する。開集合が属することは `MeasurableSpace.GenerateMeasurable.basic` が与え、最小性は `Haar.borel_le_of_opens` が示す。
:::

::: {.theorem n="2.12" lean="Haar.borel_le_of_opens"}
位相空間 $X$ で、開集合をすべて含む σ-加法族 $\mathcal S$ は、Borel 集合をすべて含む。
:::

::: proof
定義 2.11 の最小性により、Borel σ-加法族は $\mathcal S$ に含まれる。
:::

::: {.lemma n="2.13" lean="Haar.measurable_open"}
位相空間の開集合は Borel 集合である。
:::

::: proof
定義 2.11 により、Borel σ-加法族はすべての開集合を含む。
:::

::: {.remark .lean}
Lean では、この補題と後のコンパクト集合や逆像についての補題は、可測集合について述べる。`BorelSpace.measurable_eq` により、そこで使う σ-加法族は本文の Borel σ-加法族と一致する。
:::

::: {.lemma n="2.14" lean="Haar.measurable_compact"}
Hausdorff 空間のコンパクト集合は Borel 集合である。
:::

::: proof
定理 1.9 により、Hausdorff 空間のコンパクト集合 $K$ は閉集合である。よって $K^c$ は開集合であり、補題 2.13 により Borel 集合である。その補集合 $K$ も Borel 集合である。
:::

::: example
実数直線の区間 $[0,1)$ は Borel 集合である。$(-\infty,0)$ は開集合なので、その補集合 $[0,\infty)$ は Borel 集合である。これと開集合 $(-\infty,1)$ との共通部分は、補題 2.10 により Borel 集合である。
:::

::: {.lemma n="2.15" lean="Haar.measurable_preimage_continuous"}
位相空間の間の連続写像 $f\colon X\to Y$ に対し、$Y$ の Borel 集合 $A$ の逆像 $f^{-1}(A)$ は $X$ の Borel 集合である。
:::

::: proof
逆像が $X$ の Borel 集合であるような $Y$ の部分集合の族を $\mathcal S$ とする。空集合の逆像は空集合なので、$\varnothing\in\mathcal S$ である。$Y$ の部分集合の列 $(B_i)_{i\in\mathbb N}$ に対して、
$$
\begin{aligned}
f^{-1}(Y\setminus B_i)&=X\setminus f^{-1}(B_i),\\
f^{-1}\Bigl(\bigcup_i B_i\Bigr)&=\bigcup_i f^{-1}(B_i)
\end{aligned}
$$
である。どちらの式も、点 $x$ が各辺に入る条件を $f(x)$ で書けば確かめられる。各 $B_i$ が $\mathcal S$ に属するならば、どの $f^{-1}(B_i)$ も $X$ の Borel 集合である。よって二つの式の右辺も $X$ の Borel 集合であり、$Y\setminus B_i$ と $\bigcup_i B_i$ は $\mathcal S$ に属する。以上により $\mathcal S$ は $Y$ の σ-加法族である。

$f$ は連続なので、$Y$ の開集合の逆像は $X$ の開集合であり、補題 2.13 により Borel 集合である。よって $\mathcal S$ は $Y$ のすべての開集合を含む。定理 2.12 により $Y$ の Borel 集合はすべて $\mathcal S$ に属する。
:::

## 測度と有限個の集合

可測集合に値を割り当てるとき、空集合の値を $0$ とし、互いに交わらない集合を合わせるときには各集合の値を足す。列についてこの規則を課す。

異なる添字 $i,j$ に対して常に $A_i\cap A_j=\varnothing$ となる集合族 $(A_i)_{i\in I}$ を **互いに素** という。二つの集合 $A,B$ についても、$A\cap B=\varnothing$ のとき互いに素という。

::: {.definition n="2.16" lean="MeasureTheory.Measure"}
可測空間 $X$ の σ-加法族を $\mathcal S$ とする。**測度** とは、次の二つの条件を満たす関数 $\mu\colon\mathcal S\to[0,\infty]$ である。

- $\mu(\varnothing)=0$ である。
- 可測集合の列 $(A_i)_{i\in\mathbb N}$ が互いに素であるとき、

  $$
  \mu\Bigl(\bigcup_{i\in\mathbb N}A_i\Bigr)=\sum_{i=0}^{\infty}\mu(A_i)
  $$

  となる。この条件を **可算加法性** という。

位相空間の Borel σ-加法族を定義域とする測度を **Borel 測度** という。
:::

::: {.remark .lean}
Lean では、`MeasureTheory.Measure` はすべての部分集合に値をもつ。本文の関数を可測でない集合に仮の値を置いて拡張すると、`Haar.exists_measure_of_measurable_values` が可測集合上で一致する測度を与え、その値から測度が決まることを `Haar.measure_ext_on_measurable` が示す。
:::

同じ σ-加法族上の二つの測度は、各可測集合に対する値が等しければ等しい。

::: example
点 $p\in X$ を固定する。可測集合 $A$ に対し、$p\in A$ ならば $\delta_p(A)=1$、そうでなければ $\delta_p(A)=0$ とする。$\delta_p(\varnothing)=0$ である。

互いに素な可測集合の列 $(A_i)_{i\in\mathbb N}$ を取る。$p\in\bigcup_i A_i$ ならば、$p\in A_k$ となる添字 $k$ がただ一つある。補題 2.4 を $J=\{k\}$ に使うと、$\sum_i\delta_p(A_i)=\delta_p(A_k)=1$ となり、$\delta_p(\bigcup_i A_i)$ と一致する。$p\notin\bigcup_i A_i$ ならば、$J=\varnothing$ として同じ補題を使うと、どちらの値も $0$ になる。こうして得られる測度 $\delta_p$ を点 $p$ における **Dirac 測度** という。
:::

すべての可測集合の値を $0$ とする関数は、定理 2.1 により可算加法性を満たす。これを **零測度** といい、$0$ と書く。

有限な非負実数 $c$ と測度 $\mu$ に対し、各可測集合 $A$ の値を $c\mu(A)$ とする関数を $c\mu$ と書く。この関数は測度であり、$\mu$ の **定数倍** という。

$c=0$ ならば零測度である。$c>0$ の場合、互いに素な可測集合の列 $(A_i)_{i\in\mathbb N}$ を取る。$\mu$ の可算加法性により、$c\mu$ がその和集合に与える値は $c\sum_i\mu(A_i)$ である。定理 2.1 と補題 2.6 により
$$
c\sum_{i=0}^{\infty}\mu(A_i)
=\sup_{J\subseteq\mathbb N,\ J\text{ は有限}}\ c\sum_{i\in J}\mu(A_i)
=\sum_{i=0}^{\infty} c\mu(A_i)
$$
である。二つ目の等号では、分配法則を帰納法で有限和に広げてから定理 2.1 を使った。よって $c\mu$ は可算加法性を満たす。空集合の値も $0$ なので、$c\mu$ は測度である。

::: {.remark .lean}
Lean では、零測度と定数倍は可測集合以外でも評価できる。本文で使う可測集合上の値は、`Haar.measure_zero_apply` と `Haar.measure_scale_apply` が与える式のその場合にあたる。
:::

::: {.lemma n="2.17" lean="Haar.measure_fin_partition"}
測度 $\mu$ と、互いに素な可測集合 $A_0,\dots,A_{n-1}$ に対し、
$$
\mu\Bigl(\bigcup_{0\le i<n}A_i\Bigr)=\sum_{0\le i<n}\mu(A_i)
$$
である。
:::

::: proof
$i\ge n$ では $A_i=\varnothing$ として、自然数で添字付けられた列にする。加えた空集合は可測で、もとの集合とも互いにも交わらない。和集合は変わらないので、定義 2.16 により左辺は $\sum_{i=0}^{\infty}\mu(A_i)$ に等しい。$i\ge n$ では $\mu(A_i)=0$ だから、この和は補題 2.4 により最初の $n$ 項の和である。$n=0$ のときも、空集合だけからなる列を使う同じ証明が成り立つ。
:::

::: {.lemma n="2.18" lean="Haar.measure_mono_on_measurable"}
測度 $\mu$ と可測集合 $A,B$ に対し、$A\subseteq B$ ならば $\mu(A)\le\mu(B)$ である。
:::

::: proof
$B$ は $A$ と $B\setminus A$ の和集合であり、二つは交わらない。補題 2.9 により $B\setminus A$ は可測である。補題 2.17 を二つの集合に適用すると
$$
\mu(B)=\mu(A)+\mu(B\setminus A)\ge\mu(A)
$$
となる。
:::

::: {.lemma n="2.19" lean="Haar.measure_fin_cover_le"}
測度 $\mu$、可測集合 $B$、集合族 $(A_i)_{i\in I}$ と有限集合 $J\subseteq I$ を取る。各 $i\in J$ について $A_i$ が可測であり、$B\subseteq\bigcup_{i\in J}A_i$ ならば、
$$
\mu(B)\le\sum_{i\in J}\mu(A_i)
$$
である。
:::

::: proof
まず二つの可測集合 $C,D$ を取る。$C\cup D=C\cup(D\setminus C)$ であり、右辺の二つの集合は互いに素である。補題 2.9 により $D\setminus C$ は可測なので、補題 2.17 により $\mu(C\cup D)=\mu(C)+\mu(D\setminus C)$ である。$D\setminus C\subseteq D$ だから、補題 2.18 によりこれは $\mu(C)+\mu(D)$ 以下である。

次に、有限集合 $J\subseteq I$ で各 $i\in J$ について $A_i$ が可測であるものすべてに対し、次の不等式を示す。
$$
\mu\Bigl(\bigcup_{i\in J}A_i\Bigr)\le\sum_{i\in J}\mu(A_i)
$$
$J$ の要素の個数について帰納法を使う。$J=\varnothing$ ならば、和集合は空で両辺が $0$ である。$J$ が空でなければ $j\in J$ を一つ取り、残りの添字にわたる和集合を $C$ とおく。補題 2.8 により $C$ は可測である。二つの集合についての不等式を $C$ と $A_j$ に使うと、$\mu(C\cup A_j)\le\mu(C)+\mu(A_j)$ となる。帰納法の仮定により、$\mu(C)$ は $J\setminus\{j\}$ にわたる測度の和以下である。これに $\mu(A_j)$ を加えると、求める不等式が得られる。

和集合は補題 2.8 により可測であり、$B$ はその中に含まれる。補題 2.18 により $B$ の測度は和集合の測度以下である。したがって $\mu(B)\le\sum_{i\in J}\mu(A_i)$ となる。
:::
