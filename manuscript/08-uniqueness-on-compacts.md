# 第8章　コンパクト集合上の測度の比較

二つの正則左 Haar 測度 $\mu,\nu$ をコンパクト集合の上で比べる。コンパクト集合 $K,L$ に対して $\mu(K)\nu(L)=\nu(K)\mu(L)$ を示す。第9章では、両方の測度が正となるコンパクト集合 $L$ を一つ選び、$\nu(L)/\mu(L)$ を比例定数とする。その際、空でない開集合の測度が正であることも使う。

## 有限個の長方形

二つの可測空間 $X,Y$ と、それぞれの上の測度 $\mu,\nu$ を取る。可測集合 $E\subseteq X$ と $F\subseteq Y$ の直積 $E\times F$ を **長方形** という。

有限個の長方形 $(E_i\times F_i)_{i\in I}$ を考える。第二成分 $y$ を固定し、$(x,y)$ がいずれかの長方形に入るような $x$ 全体を、$y$ における **断面** $S_y$ という。これは $y\in F_i$ を満たす $i$ に対応する $E_i$ の和集合である。各断面の測度 $\mu(S_y)$ の上界を使って、$\sum_{i\in I}\mu(E_i)\nu(F_i)$ を見積もる。

二点 $y,y'$ について、属する $F_i$ の番号が一致すれば、断面 $S_y,S_{y'}$ も一致する。このことを使って、$Y$ の点を互いに素な部分に分ける。集合を、和集合がもとの集合に等しい互いに素な部分に分けることを **分割** という。以下では、添字を付けた部分の中に空集合があってもよいとする。

::: example
$X=\{a,b,c,d\}$、$Y=\{u,v,w,z\}$ とする。両方の空間ですべての部分集合を可測とし、測度を集合の元の個数で与える。$E_0=\{a,b\}$、$E_1=\{c\}$、$E_2=\{d\}$ とし、$F_0=\{u,v,z\}$、$F_1=\{v\}$、$F_2=\{w\}$ とおく。$E_i$ は互いに素なので、和集合の各組 $(x,y)$ は一つの長方形にだけ属する。長方形ごとに数えると、組は $2\cdot3+1\cdot1+1\cdot1=8$ 個である。

一方、$y=u,z$ での断面は $E_0$、$y=v$ での断面は $E_0\cup E_1$、$y=w$ での断面は $E_2$ である。$Y$ を $\{u,z\}$、$\{v\}$、$\{w\}$ に分けて、同じ断面をもつ点をまとめると、同じ組の数を $2\cdot2+1\cdot3+1\cdot1=8$ と計算できる。どの断面にも点は高々三つなので、組の総数は $3\cdot4$ 以下である。これは次の補題で $O=Y$、$b=3$ とした場合の評価である。
:::

::: {.lemma n="8.1" lean="Haar.finite_rectangle_bound"}
$\mu,\nu$ をそれぞれ可測空間 $X,Y$ 上の測度とする。$n\in\mathbb N$ とし、$I=\{i\in\mathbb N\mid i<n\}$ とおく。$(E_i)_{i\in I}$ は $X$ の互いに素な可測集合の族とし、$(F_i)_{i\in I}$ は $Y$ の可測集合 $O$ に含まれる可測集合の族とする。ある $b\in[0,\infty]$ に対し、各 $y\in O$ で断面
$$
S_y=\bigcup_{\substack{i\in I\\y\in F_i}}E_i
$$
が $\mu(S_y)\le b$ を満たすならば、
$$
\sum_{i\in I}\mu(E_i)\nu(F_i)\le b\nu(O)
$$
である。
:::

::: proof
補題 2.8 により、各断面 $S_y$ は可測である。

各 $y\in O$ について、$y$ が入る $F_i$ の番号をすべて集める。$I$ の部分集合 $P$ ごとに、その番号の集合がちょうど $P$ となる点を集めて
$$
D_P=\{y\in O\mid \{i\in I\mid y\in F_i\}=P\}
$$
とおく。$P$ は $I$ の各番号を入れるかどうかで決まるので、候補は有限個である。各 $y\in O$ はただ一つの $D_P$ に属する。よって $(D_P)_{P\subseteq I}$ は $O$ の分割である。

$D_P$ は、$i\in P$ なのに $F_i$ に入らない点と、$i\notin P$ なのに $F_i$ に入る点を $O$ から除いた集合である。つまり
$$
D_P=O\setminus\left(\bigcup_{i\in P}(Y\setminus F_i)\ \cup\ \bigcup_{i\in I\setminus P} F_i\right)
$$
となる。可測集合の補集合は定義 2.7 により可測である。有限個の和集合と差集合については補題 2.8 と補題 2.9 が使えるので、$D_P$ は可測である。

番号 $i\in I$ を固定する。$y\in F_i$ は $O$ に属し、その番号の集合は $i$ を含む。逆に、$i\in P$ ならば $D_P\subseteq F_i$ である。よって $F_i$ は $i\in P$ となる $D_P$ の和集合である。また、$y\in D_P$ ならば $S_y$ は $i\in P$ となる $E_i$ の和集合である。

$D_P$ は分割の各部分なので互いに素であり、$E_i$ も仮定により互いに素である。それぞれの和集合で、選んだ集合に $0$ から順に番号を付けて補題 2.17 を使うと、
$$
\nu(F_i)=\sum_{\substack{P\subseteq I\\i\in P}}\nu(D_P),
\qquad
\mu(S_y)=\sum_{i\in P}\mu(E_i)\quad(y\in D_P)
$$
である。

最初の等式を各 $\nu(F_i)$ に代入し、帰納法で有限和に広げた分配法則を使う。次の二つの二重和は、どちらも $i\in P$ となる組 $(i,P)$ の項を一度ずつ足している。
$$
\begin{aligned}
\sum_{i\in I}\mu(E_i)\nu(F_i)
&=\sum_{i\in I}\sum_{\substack{P\subseteq I\\i\in P}}\mu(E_i)\nu(D_P)\\
&=\sum_{P\subseteq I}\nu(D_P)\sum_{i\in P}\mu(E_i).
\end{aligned}
$$
$D_P$ が空でなければ、$y\in D_P$ を一つ取ると、内側の和は $\mu(S_y)\le b$ である。$D_P$ が空ならば、$\nu(D_P)=0$ である。$0\cdot\infty=0$ の約束により、この場合も対応する項は $b\nu(D_P)=0$ 以下である。よって全体は $\sum_{P\subseteq I} b\nu(D_P)$ 以下である。分配法則と、$O$ の分割に対する補題 2.17 により、この和は $b\nu(O)$ に等しい。
:::

::: {.remark .lean}
Lean では、断面を `Fin n` の元 $i$ と $y\in F_i$ の証明にわたる二重の和集合で書き、`Set.mem_iUnion` を二度使うと本文の断面と一致することが分かる。可測集合上の値による測度の対応は、定義 2.16 の注のとおりである。
:::

## 空でない開集合の測度

後で二つの不等式を掛け合わせ、同じ開近傍の測度を両辺から消す。そのために、空でない開集合の測度が正であることを示す。

::: {.lemma n="8.2" lean="Haar.regular_positive_open"}
Hausdorff 位相群 $G$ 上の正則左 Haar 測度 $\mu$ に対し、空でない任意の開集合 $U\subseteq G$ は $\mu(U)>0$ を満たす。
:::

::: proof
$\mu$ は零測度でないので、$\mu(A)>0$ となる Borel 集合 $A\subseteq G$ がある。補題 2.18 により $\mu(G)\ge\mu(A)>0$ である。開集合 $G$ に定義 5.15 の内正則性を使うと、$\mu(G)$ はコンパクト集合の測度の上限である。もしすべてのコンパクト集合の測度が $0$ ならば、この上限も $0$ になる。よって $\mu(K)>0$ となるコンパクト集合 $K$ がある。

$U$ は空でない開集合なので、その内部は空でない。定理 5.8 により有限個の左移動 $gU$ で $K$ を覆える。各 $gU$ は補題 5.6 により開集合である。補題 2.13 と補題 2.14 により、これらの開集合と $K$ は Borel 集合である。よって補題 2.19 により、$\mu(K)$ は選んだ $gU$ の測度の和以下である。

各 $g$ について、補題 5.3 により $gU=L_{g^{-1}}^{-1}(U)$ だから、定義 5.15 の左不変性から $\mu(gU)=\mu(U)$ である。もし $\mu(U)=0$ ならば、選んだ $gU$ の測度の和は $0$ となり、$\mu(K)>0$ に反する。
:::

::: {.remark .lean}
Lean では、定義 5.15 の注のとおり、`BorelSpace.measurable_eq` により可測集合を本文の Borel 集合と同定し、それらの集合上の値で測度を対応させる。
:::

## コンパクト集合と開集合の比較

$1$ の対称な開近傍 $V$ に含まれるコンパクト集合 $Q$ を取る。$WQ\subseteq V$ を満たす $1$ の対称な開近傍 $W$ を選び、コンパクト集合 $K$ を分割して、各部分 $E_i$ を左移動 $c_iW$ に収める。同じ $c_i$ で $Q$ を左移動し、長方形 $E_i\times c_iQ$ を作る。このとき、長方形の和集合の $y$ における断面は $yV$ に含まれる。

::: {.proposition n="8.3" lean="Haar.compact_open_mass_bound"}
Hausdorff 位相群 $G$ 上の正則左 Haar 測度を $\mu,\nu$ とする。$K\subseteq G$ をコンパクト集合、$O\subseteq G$ を開集合とする。$1$ の対称な開近傍 $V$ が $KV\subseteq O$ を満たすならば、
$$
\mu(K)\nu(V)\le\nu(O)\mu(V)
$$
である。
:::

::: proof
まずコンパクト集合 $Q\subseteq V$ を一つ取る。補題 5.13 により、$WQ\subseteq V$ を満たす $1$ の対称な開近傍 $W$ がある。補題 5.9 により、有限個の元 $c_0,\dots,c_{n-1}\in K$ を選び、$c_iW$ で $K$ を覆う。以下、この証明で $i,j$ は $0$ 以上 $n$ 未満の番号とする。

$T_i=c_iW$ とおき、$K$ の各点を、その点を含む $T_i$ のうち番号が最小のものに割り当てる。番号 $i$ に割り当てる部分は
$$
E_i=(K\cap T_i)\setminus\bigcup_{j<i} T_j
$$
である。各点はただ一つの番号に割り当てられるので、$(E_i)$ は $K$ の分割であり、各 $E_i$ は $T_i$ に含まれる。$T_i$ は補題 5.6 により開集合である。補題 2.13 と補題 2.14 により $T_i$ と $K$ は Borel 集合であり、補題 2.8、補題 2.9、補題 2.10 により $E_i$ も Borel 集合である。

各 $i$ に対して $F_i=c_iQ$ とおく。補題 5.7 により $F_i$ はコンパクトなので、補題 2.14 により Borel 集合である。$c_i\in K$、$Q\subseteq V$ だから、$F_i\subseteq KV\subseteq O$ である。

$y\in O$ を固定し、長方形 $E_i\times F_i$ の和集合の断面 $S_y$ を考える。$x\in S_y$ ならば、ある $i$ に対して $x\in E_i\subseteq c_iW$ かつ $y\in F_i=c_iQ$ である。$x=c_iw$、$y=c_iq$ と書く。ただし $w\in W$、$q\in Q$ である。第5章の積の逆元の式 $(c_iw)^{-1}=w^{-1}c_i^{-1}$ を使うと、
$$
x^{-1}y=w^{-1}c_i^{-1}c_iq=w^{-1}q\in WQ\subseteq V
$$
となる。ここで $w^{-1}\in W$ を使った。$V$ の対称性により $y^{-1}x=(x^{-1}y)^{-1}\in V$ である。$x=y(y^{-1}x)$ だから $x\in yV$ である。

これで $S_y\subseteq yV$ が得られた。$S_y$ は $E_i$ の有限個の和集合なので補題 2.8 により Borel 集合である。$yV$ は補題 5.6 により開集合であり、補題 2.13 により Borel 集合である。よって補題 2.18 により $\mu(S_y)\le\mu(yV)$ である。補題 5.3 と定義 5.15 の左不変性により、$\mu(yV)=\mu(V)$ である。

$F_i=c_iQ$ についても、補題 5.3 と定義 5.15 の左不変性により $\nu(F_i)=\nu(Q)$ である。$O$ は開集合なので Borel 集合である。補題 2.17 を $K$ の分割に使う。分配法則で積を和の中に入れ、補題 8.1 を $b=\mu(V)$ として適用すると、
$$
\begin{aligned}
\mu(K)\nu(Q)
&=\left(\sum_i\mu(E_i)\right)\nu(Q)\\
&=\sum_i\mu(E_i)\nu(F_i)\\
&\le\mu(V)\nu(O)=\nu(O)\mu(V)
\end{aligned}
$$
となる。

$\mu(K)=0$ の場合、命題の左辺は $0$ なので不等式は成り立つ。残る場合は $\mu(K)$ が正で有限なので、補題 2.6 により $\mu(K)$ 倍は上限と入れ替えられる。コンパクト集合 $Q\subseteq V$ すべてについて上の不等式の左辺の上限を取る。内正則性により $\nu(Q)$ の上限は $\nu(V)$ であり、求める不等式が得られる。
:::

::: {.remark .lean}
Lean では、$K$ を `Haar.CompactSet G` の要素として受け取り、`Subtype.val` で取り出した集合について包含関係と測度の値を述べる。コンパクト性と測度の対応は、それぞれ定義 1.3 と定義 5.15 の注のとおりである。
:::

## コンパクト集合上の等式

命題 8.3 を、測度の順序を入れ替えてもう一度使う。両方に同じ $V$ を使えば、二つの不等式を掛けたとき、$\mu(V)\nu(V)$ が両辺に現れる。

::: {.theorem n="8.4" lean="Haar.compact_cross_mass"}
局所コンパクトな Hausdorff 位相群 $G$ 上の正則左 Haar 測度を $\mu,\nu$ とする。任意のコンパクト集合 $K,L\subseteq G$ に対し、
$$
\mu(K)\nu(L)=\nu(K)\mu(L)
$$
である。
:::

::: proof
$K\subseteq O$、$L\subseteq P$ を満たす開集合 $O,P$ を取る。定理 5.12 により、$KU\subseteq O$、$LT\subseteq P$ を満たす $1$ の対称な開近傍 $U,T$ を取れる。補題 1.11 を点 $1$ と開集合 $G$ に使い、$1\in\operatorname{int} C_0$ となるコンパクト集合 $C_0$ を取る。補題 5.11 により、$W^2\subseteq\operatorname{int} C_0$ を満たす $1$ の対称な開近傍 $W$ がある。$1\in W$ なので、各 $w\in W$ は $w=w1\in W^2$ を満たす。

$V=U\cap T\cap W$ とおく。$V$ は開集合で $1$ を含み、$v\in V$ ならば $v^{-1}$ も三つの集合すべてに入るので、$1$ の対称な開近傍である。$V\subseteq U\cap T$ から $KV\subseteq KU\subseteq O$ と $LV\subseteq LT\subseteq P$ を得る。また $V\subseteq W\subseteq W^2\subseteq C_0$ である。補題 8.2 により $\mu(V)$ と $\nu(V)$ は正である。補題 2.13 と補題 2.14 により $V$ と $C_0$ は Borel 集合なので、補題 2.18 と $C_0$ の測度の有限性から、$\mu(V)$ と $\nu(V)$ はどちらも有限である。

命題 8.3 を $K,O$ と測度 $\mu,\nu$ に適用する。次に $L,P$ と測度 $\nu,\mu$ に適用する。両方に同じ $V$ を使うと、
$$
\mu(K)\nu(V)\le\nu(O)\mu(V),\qquad
\nu(L)\mu(V)\le\mu(P)\nu(V)
$$
となる。最初の不等式の両辺に $\nu(L)\mu(V)$ を掛け、次の不等式の両辺に $\nu(O)\mu(V)$ を掛ける。積の単調性で得た二つの不等式をつなぎ、因子を並べ直すと
$$
\bigl(\mu(K)\nu(L)\bigr)\,\mu(V)\nu(V)
\le
\bigl(\nu(O)\mu(P)\bigr)\,\mu(V)\nu(V)
$$
となる。$\mu(V)$ と $\nu(V)$ はともに正で有限なので、$c=\mu(V)\nu(V)$ も正で有限である。積の単調性により、両辺に $1/c$ を掛けても不等号の向きは保たれる。結合法則と $c(1/c)=1$ により、両辺から $c$ が消える。よって
$$
\mu(K)\nu(L)\le\nu(O)\mu(P)\tag{1}
$$
が任意の開集合 $O\supseteq K$、$P\supseteq L$ に対して成り立つ。

式（1）の右辺で、まず $O$ を固定して $P$ について下限を取り、次に $O$ について下限を取る。最初の下限と $\nu(O)$ 倍を入れ替えるには、$\nu(O)$ が有限であればよい。そこで $O,P$ にはコンパクト集合の内部を使う。コンパクト集合 $A$ に対し、$A\subseteq\operatorname{int} C$ を満たすコンパクト集合 $C$ の族を $\mathcal C(A)$ とおく。定理 1.12 を開集合 $G$ に使うと、この族は空でない。

$\rho$ を $\mu$ または $\nu$ とする。$C\in\mathcal C(A)$ ならば、補題 2.18 により $\rho(A)\le\rho(\operatorname{int} C)$ である。よって $\rho(A)$ は $\rho(\operatorname{int} C)$ の $C\in\mathcal C(A)$ にわたる下限以下である。

逆に、$A$ を含む任意の開集合 $B$ に対し、定理 1.12 により $A\subseteq\operatorname{int} C\subseteq C\subseteq B$ となるコンパクト集合 $C$ がある。この $C$ について $\rho(\operatorname{int} C)\le\rho(B)$ である。したがってコンパクト集合の内部にわたる下限は、どの $B$ に対しても $\rho(B)$ 以下である。ゆえにこの下限は、開集合 $B\supseteq A$ にわたる下限以下であり、外正則性により $\rho(A)$ 以下である。二つの不等式から
$$
\rho(A)=\inf_{C\in\mathcal C(A)}\rho(\operatorname{int} C)
$$
である。各 $\rho(\operatorname{int} C)$ は $\rho(C)$ 以下なので有限である。

有限な係数 $a\ge0$ については、
$$
\inf_{C\in\mathcal C(A)}\bigl(a\rho(\operatorname{int} C)\bigr)=a\rho(A)\tag{2}
$$
となる。$a>0$ ならば補題 2.6 による。$a=0$ ならば、$\mathcal C(A)$ は空でなく、左辺は $0$ だけからなる族の下限なので、両辺が $0$ である。

$C\in\mathcal C(K)$ を固定する。任意の $D\in\mathcal C(L)$ に対し、式（1）に $O=\operatorname{int} C$、$P=\operatorname{int} D$ を代入する。$\mu(K)\nu(L)$ は右辺のすべての値の下界である。有限な係数 $\nu(\operatorname{int} C)$ について式（2）を使うと、
$$
\mu(K)\nu(L)\le\nu(\operatorname{int} C)\mu(L)
$$
となる。今度は $C\in\mathcal C(K)$ を動かし、有限な係数 $\mu(L)$ について式（2）を使う。これで $\mu(K)\nu(L)\le\nu(K)\mu(L)$ が得られる。$\mu,\nu$ を入れ替えれば逆向きの不等式が得られるので、両辺は等しい。
:::

::: {.remark .lean}
Lean では、$K,L$ を `Haar.CompactSet G` の要素として受け取り、`Subtype.val` で取り出した二つの集合について等式を述べる。コンパクト性と測度の対応は、それぞれ定義 1.3 と定義 5.15 の注のとおりである。
:::
