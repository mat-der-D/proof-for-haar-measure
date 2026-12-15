# 第6章　コンパクト集合上の内容と正則 Borel 測度

コンパクト集合だけに値が与えられているとする。本章では、その値から Borel 測度を作る。まず開集合を内側からコンパクト集合で近似し、次に任意の集合を外側から開集合で近似する。こうして外測度を作り、第3章の方法で Borel 測度を得る。第9章では、この構成を使って正則左 Haar 測度を作る。そのとき、Borel 集合上で外測度と測度の値が一致することと、コンパクト集合上で測度の値がもとの値以上になることを使う。

## コンパクト集合上の値

測度を作る出発点として、コンパクト集合に有限な値を割り当てる。二つのコンパクト集合を合わせたとき、値はそれぞれの値の和以下とし、二つが互いに素ならば和に等しいとする。空集合と二つのコンパクト集合の和集合は、補題 1.4 と補題 1.5 によりコンパクトなので、以下の条件に現れる値はすべて定義できる。

::: {.definition n="6.1" lean="Haar.CompactContent"}
位相空間 $X$ の **コンパクト集合上の内容** とは、$X$ の各コンパクト集合 $K$ に非負の実数 $h(K)$ を割り当てる関数で、次の条件を満たすものである。

- $h(\varnothing)=0$ である。
- コンパクト集合 $K,L$ について、$K\subseteq L$ ならば $h(K)\le h(L)$ である。
- コンパクト集合 $K,L$ について、$h(K\cup L)\le h(K)+h(L)$ である。
- コンパクト集合 $K,L$ について、$K\cap L=\varnothing$ ならば $h(K\cup L)=h(K)+h(L)$ である。
:::

::: {.remark .lean}
Lean では、補題 1.11 の注にある `Haar.CompactSet X` を `mass` の定義域とし、値は非負実数型に取る。非負拡張実数型に移したとき、加法と順序の対応は `ENNReal.coe_add` と `ENNReal.coe_le_coe` が、有限であることは `ENNReal.coe_lt_top` が示す。
:::

開集合に値を与えるには、その中に入るコンパクト集合の値を集める。その上限を取れば、それらの値を上から押さえる最小の数が得られる。同じ式を任意の部分集合について定めておく。

::: {.definition n="6.2" lean="Haar.CompactContent.openValue"}
内容 $h$ と任意の $B\subseteq X$ に対し、非負拡張実数の範囲で
$$
b(B)=\sup_{\substack{K\subseteq B\\K\text{ はコンパクト}}}h(K)
$$
とおく。
:::

::: {.remark .lean}
Lean では、`Haar.CompactSet X` の要素 $K$ に加え、`K.val` が $B$ に含まれることの証明にも上限の添字を取る。`le_iSup` と `iSup_le` を各添字に用いると、本文と同じく、$B$ に含まれるコンパクト集合の値すべての最小の上界になる。
:::

次に、$A$ を含む開集合を使って $A$ の値を定める。どの開集合の値も $A$ の値の上界となるように、それらの下限を取る。

::: {.definition n="6.3" lean="Haar.CompactContent.outerValue"}
内容 $h$ と任意の $A\subseteq X$ に対し、
$$
m^*(A)=\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}b(U)
$$
とおく。
:::

::: {.remark .lean}
Lean では、集合 $U$ に加え、$A\subseteq U$ と $U$ が開集合であることの証明にも下限の添字を取る。`iInf_le` と `le_iInf` を各添字に用いると、本文と同じく、条件を満たす $U$ の値すべての最大の下界になる。
:::

上限を取るときには、どの $B$ に対しても空集合が候補に入る。下限を取るときには、どの $A$ に対しても全体集合 $X$ が候補に入る。

::: example
実数直線で、コンパクト集合 $K$ が点 $1,1/2,1/3,\dots$ のうち無限個を含むとき $h(K)=1$、有限個しか含まないとき $h(K)=0$ とおく。空集合の値は $0$ で、包含関係に関して単調である。また、$K\cup L$ がこれらの点を無限個含むのは、$K$ と $L$ の少なくとも一方が無限個含むときである。これで和集合についての不等式が成り立つ。

$h(K)=1$ ならば $0\in K$ である。実際、定理 1.9 により $K$ は閉集合である。$0$ が補集合にあれば、十分大きい $n$ について $1/n$ はその開集合に入るので、$K$ が含む $1/n$ は有限個に限られる。よって互いに素な二つのコンパクト集合のうち、値 $1$ を取るものは高々一つであり、和集合の値は二つの値の和に等しい。以上から $h$ は内容である。

$0$ を含む開集合 $U$ には、十分小さい $r>0$ を取るとコンパクトな閉区間 $[0,r]$ が含まれる。この区間は $1/n$ を無限個含むから、$b(U)=1$ である。よって $m^*(\{0\})=1$ となる。一点集合 $\{0\}$ は閉区間 $[0,0]$ なのでコンパクトであり、その内容は $h(\{0\})=0$ である。外側から開集合で近似すると、こうしてコンパクト集合の値も大きくなることがある。
:::

## 可算劣加法性

開集合の列で覆われたコンパクト集合を、有限個のコンパクト集合の和集合で表す。もとの開集合一つにつき一つのコンパクト集合を取ることで、開集合の値は選んだ添字ごとに一度だけ足せばよい。

::: {.proposition n="6.4" lean="Haar.CompactContent.openValue_subadditive"}
局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ と開集合の列 $(U_i)_{i\in\mathbb N}$ に対し、
$$
b\Bigl(\bigcup_{i\in\mathbb N}U_i\Bigr)\le\sum_{i=0}^{\infty}b(U_i)
$$
である。
:::

::: proof
まず、有限個のコンパクト集合 $(L_i)_{i\in J}$ の和集合に内容の不等式を繰り返し使うと、
$$
h\Bigl(\bigcup_{i\in J}L_i\Bigr)\le\sum_{i\in J}h(L_i)
$$
となる。$J=\varnothing$ のときは両辺とも $0$ である。$J$ が空でなければ、$j\in J$ を一つ取る。残りの集合の和集合は補題 1.6 によりコンパクトである。それと $L_j$ に定義 6.1 の不等式を使い、残りの和集合の値に帰納法の仮定を使えばよい。

いま、$\bigcup_i U_i$ に含まれるコンパクト集合 $K$ を任意に取る。定理 1.13 により、有限集合 $J\subseteq\mathbb N$ とコンパクト集合 $L_i\subseteq K\cap U_i$ （$i\in J$）を、$K=\bigcup_{i\in J}L_i$ となるように取れる。各 $i\in J$ について、$L_i$ は $U_i$ に含まれるので $h(L_i)\le b(U_i)$ である。よって
$$
h(K)\le\sum_{i\in J}h(L_i)\le\sum_{i\in J}b(U_i)
\le\sum_{i=0}^{\infty}b(U_i)
$$
となる。最後の不等式は、定理 2.1 による有限部分和の評価である。右辺はどの $h(K)$ の上界でもあるので、$K$ にわたる上限も右辺以下である。
:::

任意の集合の列を扱うには、各項を開集合で覆ってから命題 6.4 を使う。各項の近似の誤差を、足し合わせても小さくなるように選ぶ。

::: {.proposition n="6.5" lean="Haar.CompactContent.outerValue_subadditive"}
局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ と部分集合の列 $(A_i)_{i\in\mathbb N}$ に対し、
$$
m^*\Bigl(\bigcup_{i\in\mathbb N}A_i\Bigr)\le\sum_{i=0}^{\infty}m^*(A_i)
$$
である。
:::

::: proof
右辺を $S$ とおく。$S=\infty$ ならば不等式は成り立つ。以下では $S$ が有限とする。定理 2.1 で添字 $i$ だけの有限部分和を取ると $m^*(A_i)\le S$ となるので、各 $m^*(A_i)$ も有限である。

任意の実数 $\varepsilon>0$ を取る。各 $i\in\mathbb N$ について $\delta_i=\varepsilon 2^{-i-1}$ とおく。$\delta_i>0$ なので、$m^*(A_i)<m^*(A_i)+\delta_i$ である。よって $A_i$ を含む開集合 $U_i$ で
$$
b(U_i)<m^*(A_i)+\delta_i
$$
を満たすものが取れる。もしそのような $U_i$ がなければ、$m^*(A_i)+\delta_i$ が定義 6.3 の下限を取る族の下界となり、下限より大きいことに反する。

$\bigcup_i U_i$ は $\bigcup_i A_i$ を含む開集合である。定義 6.3 と命題 6.4 により、
$$
m^*\Bigl(\bigcup_i A_i\Bigr)\le b\Bigl(\bigcup_i U_i\Bigr)
\le\sum_{i=0}^{\infty}b(U_i)
$$
となる。各 $i$ で $\delta_i=\varepsilon 2^{-i}-\varepsilon 2^{-i-1}$ なので、最初の $n$ 項を足すと途中の項が打ち消し合い、$\sum_{0\le i<n}\delta_i=\varepsilon(1-2^{-n})\le\varepsilon$ となる。$n=0$ のときも、空の和は $0$ なので同じ式が成り立つ。したがって各 $n$ について
$$
\sum_{0\le i<n}b(U_i)
\le\sum_{0\le i<n}m^*(A_i)+\sum_{0\le i<n}\delta_i
\le S+\varepsilon
$$
である。最後の不等式では、$m^*(A_i)$ の最初の $n$ 項の和が $S$ 以下であることを使った。補題 2.3 により左辺の上限は $\sum_{i=0}^{\infty}b(U_i)$ である。よって $m^*(\bigcup_i A_i)\le S+\varepsilon$ を得る。

もし $m^*(\bigcup_i A_i)>S$ ならば、両者の間に有限な数 $t$ を取れる。$m^*(\bigcup_i A_i)$ が有限ならば両者の平均を取り、$\infty$ ならば $S+1$ を取る。$\varepsilon=t-S$ とすると、得られた上界 $S+\varepsilon=t$ に反する。よって $m^*(\bigcup_i A_i)\le S$ である。
:::

::: {.definition n="6.6" lean="Haar.CompactContent.outerMeasure"}
局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ から、外測度 $m$ を
$$
m(A)=m^*(A)\qquad(A\subseteq X)
$$
で定める。
:::

::: proof
定義 3.1 の条件を確かめる。空集合に含まれるコンパクト集合は空集合だけなので、$b(\varnothing)=h(\varnothing)=0$ である。空集合は開集合でもあるから、$0\le m(\varnothing)\le b(\varnothing)=0$ となる。

$A\subseteq B$ とする。$B$ を含む開集合 $U$ は $A$ も含むので、$m(A)\le b(U)$ である。したがって $m(A)$ は $B$ を含む開集合の $b(U)$ の下界である。それらの下限が $m(B)$ だから、$m(A)\le m(B)$ となる。

命題 6.5 の不等式は任意の列に成り立つので、互いに素な列に対する不等式も成り立つ。
:::

::: {.lemma n="6.7" lean="Haar.CompactContent.outerMeasure_apply_open"}
局所コンパクトな Hausdorff 空間上で、内容 $h$ から定めた外測度 $m$ は、任意の開集合 $U$ に対して $m(U)=b(U)$ を満たす。
:::

::: proof
$U$ 自身が定義 6.3 の下限の候補なので $m(U)\le b(U)$ である。一方、$U\subseteq V$ ならば、$U$ に含まれるコンパクト集合は $V$ にも含まれる。よって $b(U)\le b(V)$ である。特に $b(U)$ は $U$ を含む開集合 $V$ の値 $b(V)$ の下界であり、$b(U)\le m(U)$ となる。
:::

## 開集合で分ける

開集合 $U$ が外測度 $m$ に関して可測であることを示す。任意の集合 $A$ を $U$ の内と外に分けるとき、外側の開集合で $A$ を覆っておく。その開集合のうち $U$ に入る部分からコンパクト集合 $K$ を取れば、$K$ を除いた残りも開集合であり、$A$ のうち $U$ の外にある部分を覆う。

::: {.proposition n="6.8" lean="Haar.CompactContent.opens_split"}
局所コンパクトな Hausdorff 空間上で、任意の開集合 $U$ は、内容 $h$ から定めた外測度 $m$ に関して可測である。
:::

::: proof
任意の集合 $A\subseteq X$ を取る。補題 3.4 により、$m(A\cap U)+m(A\setminus U)\le m(A)$ を示せばよい。そのために $A$ を含む開集合 $W$ を一つ取り、左辺が $b(W)$ 以下になることを示す。

コンパクト集合 $K\subseteq W\cap U$ を取る。定理 1.9 により $K$ は閉集合なので、$W\setminus K=W\cap K^c$ は開集合である。また $K\subseteq U$ だから、$A\setminus U$ の点は $W$ に属し、$K$ には属さない。よって定義 6.3 により $m(A\setminus U)\le b(W\setminus K)$ である。

任意のコンパクト集合 $J\subseteq W\setminus K$ について、$K$ と $J$ は互いに素であり、その和集合は $W$ に含まれるコンパクト集合である。したがって
$$
h(K)+h(J)=h(K\cup J)\le b(W)
$$
である。この左辺の上限を $J$ について取る。空集合も $J$ に取れるので、補題 2.5 により上限は $h(K)+b(W\setminus K)$ に等しい。先ほどの不等式を合わせると
$$
h(K)+m(A\setminus U)\le h(K)+b(W\setminus K)\le b(W)
$$
となる。

この不等式は $W\cap U$ に含まれるどのコンパクト集合 $K$ についても成り立つ。今度は $K$ について左辺の上限を取る。空集合も $K$ に取れるので、加法の交換法則と補題 2.5 により、上限は $b(W\cap U)+m(A\setminus U)$ に等しい。$W\cap U$ は $A\cap U$ を含む開集合であるから、$m(A\cap U)\le b(W\cap U)$ である。よって
$$
m(A\cap U)+m(A\setminus U)\le b(W)
$$
となる。これは $A$ を含むすべての開集合 $W$ について成り立つので、右辺の下限 $m(A)$ も左辺以上である。補題 3.4 により、$U$ は $m$ に関して可測である。
:::

## Borel 測度と正則性

定義 5.15 では、コンパクト集合上で有限であることと、二つの正則性を条件に挙げた。本章では、コンパクト集合上で有限であり、Borel 集合上で外正則かつ開集合上で内正則である Borel 測度を **正則 Borel 測度** という。

::: {.theorem n="6.9" lean="Haar.CompactContent.exists_regular_extension"}
局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ に対し、次の四つの条件を満たす Borel 測度 $\mu$ が存在する。

1. 任意の Borel 集合 $A$ について、$\mu(A)=m^*(A)$ である。
2. 任意のコンパクト集合 $K$ について、$h(K)\le\mu(K)<\infty$ である。
3. 任意の Borel 集合 $A$ について、
   $$
   \mu(A)=\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\mu(U)
   $$
   である。
4. 任意の開集合 $U$ について、
   $$
   \mu(U)=\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\mu(K)
   $$
   である。
:::

::: proof
定理 3.6 により、外測度 $m$ に関して可測な集合全体は σ-加法族をなす。命題 6.8 によりこの σ-加法族はすべての開集合を含むから、定理 2.12 によりすべての Borel 集合を含む。そこで定理 3.7 を Borel σ-加法族に適用すると、各 Borel 集合 $A$ について $\mu(A)=m(A)=m^*(A)$ となる Borel 測度 $\mu$ が得られる。

コンパクト集合 $K$ を取る。補題 2.14 により $K$ は Borel 集合だから、$\mu(K)=m^*(K)$ である。$K$ を含む開集合 $U$ について、$K$ 自身が $b(U)$ の上限の候補なので $h(K)\le b(U)$ である。これらの $U$ について下限を取ると $h(K)\le m^*(K)$ となる。

次に、定理 1.12 を開集合 $X$ とコンパクト集合 $K$ に適用し、$K\subseteq\operatorname{int} L\subseteq L$ となるコンパクト集合 $L$ を取る。$\operatorname{int} L$ は $K$ を含む開集合なので、$m^*(K)\le b(\operatorname{int} L)$ である。また、$\operatorname{int} L$ に含まれるコンパクト集合 $J$ は $L$ に含まれるから、内容の単調性により $h(J)\le h(L)$ である。よって
$$
\mu(K)=m^*(K)\le b(\operatorname{int} L)\le h(L)<\infty
$$
となる。

任意の開集合 $U$ は補題 2.13 により Borel 集合である。したがって $\mu(U)=m(U)$ であり、補題 6.7 により $\mu(U)=b(U)$ である。Borel 集合 $A$ を取ると、$\mu(A)=m^*(A)$ である。その下限の式で、各 $b(U)$ を $\mu(U)$ に置き換えると外正則性の式が得られる。

最後に、開集合 $U$ について内正則性の式を示す。$U$ に含まれるコンパクト集合 $K$ は Borel 集合であり、すでに示したように $h(K)\le\mu(K)$ である。一方、補題 2.18 により $\mu(K)\le\mu(U)$ である。よって
$$
\mu(U)=b(U)
=\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}h(K)
\le\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\mu(K)
\le\mu(U)
$$
となり、求める等式が得られる。
:::

::: {.remark .lean}
Lean では、`BorelSpace.measurable_eq` により可測集合と Borel 集合が一致し、測度が可測集合上の値で決まることは `Haar.measure_ext_on_measurable` が示す。コンパクト集合と内容の値は定義 6.1 の注の形で扱い、二つの正則性の式では定義 6.2 と定義 6.3 の注と同じく、条件の証明も添字に取る。
:::
