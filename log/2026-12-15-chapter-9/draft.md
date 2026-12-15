# 第9章　Haar 測度の存在と一意性

定理 7.8 で得た左不変な内容から、正則左 Haar 測度を作る。次に、定理 8.4 のコンパクト集合上の等式を使い、二つの正則左 Haar 測度が正の定数倍であることを示す。

## 存在

::: {.theorem n="9.1" lean="Haar.exists_regularHaarMeasure" title="Haar 測度の存在"}
任意の局所コンパクトな Hausdorff 位相群 $G$ 上に、正則左 Haar 測度が存在する。
:::

::: proof
補題 1.11 を点 $1$ と開集合 $G$ に適用し、$1\in\operatorname{int} L$ となるコンパクト集合 $L$ を取る。$L$ の内部は空でないので、定理 7.8 により、$h(L)=1$ を満たす左不変な内容 $h$ がある。

定理 6.9 を $h$ に適用し、正則 Borel 測度 $\mu$ を得る。同じ定理により $\mu(L)\ge h(L)=1$ なので、$\mu$ は零測度でない。また、$\mu$ はコンパクト集合上で有限であり、Borel 集合上で外正則、開集合上で内正則である。定義 5.15 の残りの条件は左不変性である。

まず、定義 6.2 の $b$ について、任意の $g\in G$ と $B\subseteq G$ に対し $b(gB)=b(B)$ を示す。定義 5.1 より、左移動は包含関係を保つ。$B$ に含まれるコンパクト集合 $K$ を左移動した $gK$ は $gB$ に含まれ、補題 5.7 によりコンパクトである。逆に、$gB$ に含まれるコンパクト集合 $J$ に対し、同じ補題により $g^{-1}J$ はコンパクトであり、$B$ に含まれる。

左から掛ける $g$ と $g^{-1}$ は互いに打ち消し合うので、二つの対応は互いに逆である。定義 7.7 により $h(gK)=h(K)$ だから、上限を取る値の族は同じであり、$b(gB)=b(B)$ となる。

次に、$g\in G$ と $A\subseteq G$ を取り、定義 6.3 の $m^*$ の値を比べる。補題 5.3 により、$L_g^{-1}(A)=g^{-1}A$ である。$A$ を含む開集合 $U$ を左移動した $g^{-1}U$ は $g^{-1}A$ を含み、補題 5.6 により開集合である。逆に、$g^{-1}A$ を含む開集合 $V$ に同じ補題を使うと、$gV$ は $A$ を含む開集合である。この二つの対応も互いに逆である。

$b(g^{-1}U)=b(U)$ だから、対応する開集合の値は等しい。これらの値の下限を取ると、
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
補題 1.11 を点 $1$ と開集合 $G$ に適用し、$1\in\operatorname{int} L$ となるコンパクト集合 $L$ を取る。$\operatorname{int} L$ は $1$ を含む開集合である。補題 2.13 と補題 2.14 により、$\operatorname{int} L$ と $L$ は Borel 集合である。$\rho$ を $\mu$ または $\nu$ とすると、補題 8.2、補題 2.18、定義 5.15 のコンパクト集合上の有限性から、
$$
0<\rho(\operatorname{int} L)\le \rho(L)<\infty
$$
となる。したがって、比例定数として正の実数 $c=\nu(L)/\mu(L)$ を取れる。

任意のコンパクト集合 $K\subseteq G$ について、定理 8.4 と $c$ の定め方により
$$
\nu(K)\mu(L)=\mu(K)\nu(L)
             =\mu(K)c\mu(L)
$$
である。$\mu(K),\nu(K),\mu(L),\nu(L)$ はすべて有限なので、ここでは実数として計算できる。$\mu(L)>0$ だから、両辺を $\mu(L)$ で割ると $\nu(K)=c\mu(K)$ となる。

この等式を開集合に移す。正で有限な $c$ を掛ける操作は、補題 2.6 により上限と入れ替えられる。任意の開集合 $U$ について、定義 5.15 の内正則性を使うと、
$$
\begin{aligned}
\nu(U)
&=\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\nu(K)\\
&=\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\bigl(c\mu(K)\bigr)\\
&=c\sup_{\substack{K\subseteq U\\K\text{ はコンパクト}}}\mu(K)
=c\mu(U)
\end{aligned}
$$
となる。

任意の Borel 集合 $A$ についても、定義 5.15 の外正則性から同様に、
$$
\begin{aligned}
\nu(A)
&=\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\nu(U)\\
&=\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\bigl(c\mu(U)\bigr)\\
&=c\inf_{\substack{A\subseteq U\\U\text{ は開集合}}}\mu(U)
=c\mu(A)
\end{aligned}
$$
となる。三つ目の等号には、補題 2.6 の下限の式を使った。したがって $\nu$ と定数倍 $c\mu$ はすべての Borel 集合で値が等しく、Borel 測度として等しい。
:::

::: {.remark .lean}
Lean では、定理 9.1 と同じ Borel 構造のもとで、正の係数 $c$ を非負実数型に取り、非負拡張実数型に移した値が有限であることは `ENNReal.coe_ne_top` による。定数倍 `c • μ` の値は `Haar.measure_scale_apply` が与え、各可測集合での値から測度の等しさを `Haar.measure_ext_on_measurable` が示す。
:::
