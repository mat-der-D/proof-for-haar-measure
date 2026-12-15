# 第9章　Haar 測度の存在と一意性

定理 7.8 で得た左不変な内容から、正則左 Haar 測度を作る。次に、定理 8.4 のコンパクト集合上の等式を使い、二つの正則左 Haar 測度が正の定数倍であることを示す。

## 存在

::: {.theorem n="9.1" lean="Haar.exists_regularHaarMeasure" title="Haar 測度の存在"}
任意の局所コンパクトな Hausdorff 位相群 $G$ 上に、正則左 Haar 測度が存在する。
:::

::: proof
補題 1.11 を点 $1$ と開集合 $G$ に適用し、$1\in\operatorname{int} C$ となるコンパクト集合 $C$ を取る。$C$ の内部は空でないので、定理 7.8 により、$h(C)=1$ を満たす左不変な内容 $h$ がある。

定理 6.9 を $h$ に適用し、正則 Borel 測度 $\mu$ を得る。定理 6.9 の条件 2 により $\mu(C)\ge h(C)=1$ なので、$\mu$ は零測度でない。また、条件 2 の有限性と条件 3、4 の正則性は、定義 5.15 の条件 3、4、5 にあたる。残る条件は左不変性である。

まず、定義 6.2 の $b$ について、任意の $g\in G$ と $B\subseteq G$ に対し $b(gB)=b(B)$ を示す。定義 5.1 により、左移動は包含関係を保つ。$B$ に含まれるコンパクト集合 $K$ を左移動した $gK$ は $gB$ に含まれ、補題 5.7 によりコンパクトである。逆に、$gB$ に含まれるコンパクト集合 $J$ に対し、同じ補題により $g^{-1}J$ はコンパクトである。また、$g^{-1}J\subseteq g^{-1}(gB)=B$ である。

$g^{-1}(gK)=K$ かつ $g(g^{-1}J)=J$ なので、二つの対応は互いに逆である。定義 7.7 により $h(gK)=h(K)$ である。よって、コンパクト集合 $K\subseteq B$ にわたる $h(K)$ の値の集合と、コンパクト集合 $J\subseteq gB$ にわたる $h(J)$ の値の集合は一致する。上限を取ると $b(gB)=b(B)$ となる。

次に、$g\in G$ と $A\subseteq G$ を取り、定義 6.3 の $m^*$ の値を比べる。補題 5.3 を $g^{-1}$ に適用し、$(g^{-1})^{-1}=g$ を使うと、$L_g^{-1}(A)=g^{-1}A$ となる。$A$ を含む開集合 $U$ を左移動した $g^{-1}U$ は $g^{-1}A$ を含み、補題 5.6 により開集合である。逆に、$g^{-1}A$ を含む開集合 $V$ に同じ補題を使うと、$gV$ は $A$ を含む開集合である。対応 $U\mapsto g^{-1}U$ と $V\mapsto gV$ は互いに逆である。

$b(g^{-1}U)=b(U)$ だから、$A$ を含む開集合 $U$ にわたる $b(U)$ の値の集合と、$g^{-1}A$ を含む開集合 $V$ にわたる $b(V)$ の値の集合は一致する。下限を取ると、
$$
m^*(L_g^{-1}(A))=m^*(A)
$$
となる。

$A$ が Borel 集合ならば、補題 5.4 と補題 2.15 により $L_g^{-1}(A)$ も Borel 集合である。定理 6.9 により両方の集合で $\mu$ と $m^*$ の値が一致するので、$\mu(L_g^{-1}(A))=\mu(A)$ である。これで $\mu$ は定義 5.15 の五つの条件をすべて満たす。
:::

::: {.remark .lean}
Lean では、群の可測構造を `BorelSpace` で指定し、`BorelSpace.measurable_eq` により可測集合を本文の Borel 集合と同定する。本文の測度と Lean の測度は、定義 2.16 の注にある `Haar.exists_measure_of_measurable_values` と `Haar.measure_ext_on_measurable` により、Borel 集合上の値を通じて対応する。
:::

## 一意性

::: {.theorem n="9.2" lean="Haar.regularHaarMeasure_unique" title="Haar 測度の一意性"}
局所コンパクトな Hausdorff 位相群 $G$ 上の正則左 Haar 測度を $\mu,\nu$ とする。このとき、$\nu=c\mu$ となる正の実数 $c$ が存在する。
:::

::: proof
補題 1.11 を点 $1$ と開集合 $G$ に適用し、$1\in\operatorname{int} L$ となるコンパクト集合 $L$ を取る。$\operatorname{int} L$ は $1$ を含む開集合である。補題 2.13 と補題 2.14 により、$\operatorname{int} L$ と $L$ は Borel 集合である。$\rho$ を $\mu$ または $\nu$ とする。補題 8.2 により $\rho(\operatorname{int} L)>0$ である。これに補題 2.18 の単調性と定義 5.15 のコンパクト集合上の有限性を合わせると、
$$
0<\rho(\operatorname{int} L)\le \rho(L)<\infty
$$
となる。したがって、比例定数として正の実数 $c=\nu(L)/\mu(L)$ を取れる。

任意のコンパクト集合 $K\subseteq G$ について、定理 8.4 と $c$ の定め方により
$$
\begin{aligned}
\nu(K)\mu(L)&=\mu(K)\nu(L)\\
&=\mu(K)c\mu(L)
\end{aligned}
$$
である。$\mu(K),\nu(K),\mu(L),\nu(L)$ はすべて有限なので、ここでは実数として計算できる。$\mu(L)>0$ だから、両辺を $\mu(L)$ で割ると $\nu(K)=c\mu(K)$ となる。

この等式を開集合に広げる。任意の開集合 $U$ について、定義 5.15 の内正則性を使うと、
$$
\begin{aligned}
\nu(U)
&=\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\nu(K)\\
&=\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\bigl(c\mu(K)\bigr)\\
&=c\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\mu(K)
=c\mu(U)
\end{aligned}
$$
となる。三つ目の等号には、補題 2.6 の上限の式を使った。

任意の Borel 集合 $A$ を取る。定義 5.15 の外正則性と、開集合上の等式 $\nu(U)=c\mu(U)$ により、
$$
\begin{aligned}
\nu(A)
&=\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\nu(U)\\
&=\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\bigl(c\mu(U)\bigr)\\
&=c\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\mu(U)
=c\mu(A)
\end{aligned}
$$
となる。三つ目の等号には、補題 2.6 の下限の式を使った。第2章で定めた定数倍 $c\mu$ は、各 Borel 集合 $A$ に $c\mu(A)$ を与える測度である。二つの測度 $\nu$ と $c\mu$ は、定義域である Borel 集合のすべてで値が一致するので、$\nu=c\mu$ である。
:::

::: {.remark .lean}
Lean では、定理 9.1 と同じ Borel 構造のもとで、正の係数 $c$ を非負実数型に取り、非負拡張実数型に移した値が有限であることは `ENNReal.coe_ne_top` による。定数倍 `c • μ` の値は `Haar.measure_scale_apply` が与え、各可測集合での値から測度の等しさを `Haar.measure_ext_on_measurable` が示す。
:::
