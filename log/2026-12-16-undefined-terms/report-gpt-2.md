## 00-introduction.md

I counted the first passage that relies on each meaning. A heading that merely names its topic and a forward reference that points to a later explanation do not count as uses. Each gap appears once, at its first qualifying use.

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 1 | 群 | `群では、集合の各点に同じ元を左から掛ける操作が` | `05-topological-groups.md`, lines 9–13, `次の条件を満たす $G$ を **群** という。` | The analogy with translation assumes a group operation whose inputs and outputs are elements of the group. | sure |
| 2 | 位相群 | `本書では、局所コンパクトな Hausdorff 位相群の上で` | `05-topological-groups.md`, line 19, `$G$ を **位相群** という。` | The class of groups in the main result is specified by continuity of multiplication and inversion. | sure |
| 3 | 局所コンパクト | `本書では、局所コンパクトな Hausdorff 位相群の上で` | `01-compactness.md`, Def. 1.10, `各点 $x\in X$ の任意の近傍 $N$ に対し、$N$ に含まれる $x$ のコンパクト近傍 $C$ がある` | The reader needs the compact-neighbourhood condition to understand the scope of the result. | sure |
| 4 | Hausdorff | `本書では、局所コンパクトな Hausdorff 位相群の上で` | `01-compactness.md`, line 118, `互いに交わらない開近傍をそれぞれもつとき、$X$ を **Hausdorff 空間** という。` | The main result assumes a specific separation property of the topology. | sure |
| 5 | 測度 | `左移動で値が変わらない測度を作る` | `02-measures.md`, Def. 2.16, `**測度** とは、次の二つの条件を満たす関数` | The analogy with length leaves open which sets receive values, which values are allowed, and how the values add. | sure |
| 6 | 正則性 | `正則性などの条件を満たす測度同士は` | `05-topological-groups.md`, Def. 5.14, `Borel 集合上で **外正則**` and `開集合上で **内正則**`; `06-compact-content.md`, line 166, `これらは定義 5.14 にある有限性と正則性の条件である。` | The first uniqueness claim invokes regularity before identifying which approximation conditions it entails. | sure |
| 7 | 定数倍 of a measure, \(c\mu\) | `一方を正の定数倍すれば他方に一致する` | `02-measures.md`, line 265, `各可測集合 $A$ の値を $c\mu(A)$ とする関数を $c\mu$ と書く。` | The uniqueness statement scales a set function pointwise, including when its value is infinite. | sure |
| 8 | 零測度 | `零測度でない左不変な Borel 測度であり` | `02-measures.md`, line 263, `これを **零測度** といい、$0$ と書く。` | The definition of Haar measure excludes the function that assigns zero to every measurable set. | sure |
| 9 | Borel 測度 | `零測度でない左不変な Borel 測度であり` | `02-measures.md`, Def. 2.16, `位相空間の Borel σ-加法族を定義域とする測度を **Borel 測度** という。` | The term specifies the domain of the measure in the main result. | sure |
| 10 | コンパクト集合 in a general space | `コンパクト集合上で有限である。` | `01-compactness.md`, Def. 1.3, `$K$ の任意の開被覆 $(U_i)_{i\in I}$ に対して、有限部分集合 $J\subseteq I$ があり` | The finiteness condition applies to compact subsets of the group, so the reader needs the open-cover definition. | sure |
| 11 | Borel 集合 | `さらに、Borel 集合の値はそれを含む開集合の値の下限` | `02-measures.md`, Def. 2.11, `その元を **Borel 集合** という。` | The outer-regularity condition quantifies over this class of sets. | sure |
| 12 | 開集合 in a general space | `それを含む開集合の値の下限に等しく` | `01-compactness.md`, line 19, `$\mathcal T$ の要素を **開集合** という。` | Both approximation formulas use the open sets of the group’s topology. | sure |

## 01-compactness.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 13 | 閉集合 in a general space | `その中ではコンパクト集合が閉集合になることを示す` | `01-compactness.md`, line 21, `この補集合が開集合であるとき、$A$ を **閉集合** という。` | The opening uses closedness in an arbitrary Hausdorff space. | sure |
| 14 | 内部 in a general space | `点やコンパクト集合を内部に含むコンパクト集合` | `01-compactness.md`, line 41, `に含まれる開集合すべての和集合を $A$ の **内部** といい` | The opening describes containment in the interior computed using the space’s topology. | sure |
| 15 | 群の演算／積 | `第5章で群の演算の連続性を扱うために` | `05-topological-groups.md`, line 9, `この演算を **乗法**、その結果 $ab$ を $a,b$ の **積** という。` | The chapter later takes the inverse image of an open set under this operation. Its meaning for group elements is still pending. | sure |
| 16 | 直積位相 | `二つの空間の直積の位相を定める` | `01-compactness.md`, line 209, `開集合の族の包含関係で最小のものを **直積位相** という。` | The ordinary Cartesian product gives the underlying set. The topology on it requires its own rule. | sure |

## 02-measures.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 17 | 可算／可算個 | `それらを可算個合わせた集合の値` | never. `02-measures.md`, line 66, defines the particular term `このような和を **可算和** という。` | The reader needs the connection between countability and indexing by natural numbers, including how finite families fit the usage. | sure |
| 18 | Conditions underneath \(\sup\) or \(\inf\) | `\sup_{J\subseteq I,\ J\text{ は有限}}` | never as a general notation convention. `02-measures.md`, line 48, describes the values in this example as `すべての有限部分和`. | The conditions select the indices. The supremum is over the resulting values. Later displays stack the conditions on separate lines. | unsure |
| 19 | Omitted index range in \(\bigcup_i\), \(\sum_i\), and \(\sup_n\) | `$\bigcup_i A_i$ は $\mathcal B$ に属する` | never as a general convention. The first instance calls it `列の和集合` in the same sentence. | The reader must recover the range from context. For this union it is \(\mathbb N\), while a later sum can run over a finite list. | unsure |
| 20 | 互いに素 applied to two unindexed sets | `右辺の二つの集合は互いに素である` | never for an unindexed pair. `02-measures.md`, line 239, defines the indexed form in `となる集合族 $(A_i)_{i\in I}$ を **互いに素** という。` | This use applies the term directly to two sets. The intended condition is that their intersection is empty. | sure |

## 03-outer-measures.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 21 | 外測度 | `すべての部分集合に値を与える外測度を作る` | `03-outer-measures.md`, Def. 3.1, `$X$ のすべての部分集合に非負拡張実数を割り当てる関数 $m$ で、次の三つの条件を満たす` | The opening describes the domain and then uses the term in explaining how to obtain a measure. The defining conditions come later. | sure |
| 22 | 単調性 for a set function | `$m$ の単調性から $m(B_i)\le m(A_i)$` | never as a named property of set functions. `03-outer-measures.md`, Def. 3.1, states `$U\subseteq V\subseteq X$ ならば $m(U)\le m(V)$ である。` | Chapter 2 explains monotonicity for numeric operations. Here the input order is set inclusion, and the proof invokes the property by name. | sure |

## 04-cluster-values.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 23 | 座標 of a function | `各座標の値が $0$ 以上で上に有界ならば` | `04-cluster-values.md`, line 15, `$j\in J$ に対応する値 $f_i(j)$ を $f_i$ の第 $j$ **座標** という。` | A coordinate here is a function value at an arbitrary element of the domain. | sure |
| 24 | 集積値 of a family of functions | `有限個の座標を同じ添字で近似できる集積値` | `04-cluster-values.md`, Def. 4.2, `任意の $T\in\mathcal T$、有限集合 $E\subseteq J$、$\varepsilon>0$ に対し` | The opening gives the simultaneous-approximation idea. The definition adds the requirement that the common index lie in each prescribed \(T\) when that \(T\) is chosen. | sure |
| 25 | 対偶 | `最初の主張の対偶により、ある有限部分族` | never | The proof uses the contrapositive of an earlier implication to infer the existence of a finite subfamily. The reader may already know the inference by this name. | unsure |

## 05-topological-groups.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 26 | 単位元 | `各点に単位元の近傍の元を掛ける` | `05-topological-groups.md`, line 12, `任意の $a\in G$ に対し $1a=a1=a$ となる。これを **単位元** という。` | The opening singles out neighbourhoods of a particular group element before describing its defining property. | sure |

## 06-compact-content.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 27 | \((U_i)\) with the index set omitted | `開集合の列 $(U_i)$ で覆われたコンパクト集合` | never as a general convention. `06-compact-content.md`, Prop. 6.4, gives the full form `開集合の列 $(U_i)_{i\in\mathbb N}$`. | The book introduces family notation with the index set attached. In this shorthand, the reader has to recover the index set from the context. | unsure |

## 07-covering-numbers.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| — | No findings. | — | — | — | — |

## 08-uniqueness-on-compacts.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 28 | 長方形 of measurable sets | `長方形ごとの積 $\mu(E_i)\nu(c_iQ)$` | `08-uniqueness-on-compacts.md`, line 11, `の直積 $E\times F$ を **長方形** という。` | The opening uses products of measurable sets. The earlier definition of 開長方形 requires open factors. | sure |
| 29 | 断面 | `の和を断面ごとに数え直し、$Q$ について上限を取る` | `08-uniqueness-on-compacts.md`, line 13, `$y$ における **断面** $S_y$ という。` | The opening appeals to counting by sections before saying which coordinate is held fixed and which points form a section. | sure |

## 09-haar-theorems.md

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| — | No findings. | — | — | — | — |

## Terms and notation treated as background

- \(\varepsilon\)–\(\delta\) arguments and absolute-value error bounds
- The real line \(\mathbb R\), real arithmetic, and real inequalities
- Open, closed, half-open, and unbounded interval notation in \(\mathbb R\)
- Metric-space open and closed sets
- Open balls and the triangle inequality
- Sequences, subsequences, convergence, and limits in \(\mathbb R\) and metric spaces
- Continuity in \(\mathbb R\) and metric spaces
- Compactness of closed bounded intervals in \(\mathbb R\)
- Set membership, inclusion, equality, and the empty set
- Set-builder notation, singletons, and finite sets
- Set union, intersection, difference, and complement as set operations
- Ordered pairs and Cartesian products as constructions on sets
- Maps, domains, evaluation, images, and inverse images
- Injective, surjective, and bijective maps
- Induction and proof by contradiction
- Necessary and sufficient conditions
- Natural numbers and their usual order
- Finite sums, including numeric upper and lower bounds
- Real upper and lower bounds, suprema, and infima
- Completeness of \(\mathbb R\)
- Proportionality and proportionality constants for real quantities
- Choosing an element for each index