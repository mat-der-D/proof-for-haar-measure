I tracked first uses across the book in reading order. For the introduction, I counted terms used to state the results or explain a step in the proof overview. I treated chapter listings and references that announce a definition as signposts.

## [00-introduction.md](00-introduction.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 1 | 群 and group multiplication | `群では、集合の各点に同じ元を左から掛ける操作が` | `05-topological-groups.md`, lines 9–13, `この演算を **乗法**、その結果 $ab$ を $a,b$ の **積** という。次の条件を満たす $G$ を **群** という。` | The analogy with translation uses multiplication of arbitrary group elements. The reader has only the real-number operation as a model. | sure |
| 2 | 局所コンパクト | `局所コンパクトな Hausdorff 位相群の上で` | `01-compactness.md`, Definition 1.10, `各点 $x\in X$ の任意の近傍 $N$ に対し、$N$ に含まれる $x$ のコンパクト近傍 $C$ があることをいう。` | This is a hypothesis on the spaces in both main results. The reader needs the condition relating compact sets and neighbourhoods. | sure |
| 3 | Hausdorff | `局所コンパクトな Hausdorff 位相群の上で` | `01-compactness.md`, line 118, `位相空間 $X$ の任意の異なる二点が、互いに交わらない開近傍をそれぞれもつとき、$X$ を **Hausdorff 空間** という。` | The reader needs to know the separation property required of the group’s topology. | sure |
| 4 | 位相群 and the combined hypothesis 局所コンパクトな Hausdorff 位相群 | `局所コンパクトな Hausdorff 位相群の上で` | `05-topological-groups.md`, line 19, `がともに連続であるとき、$G$ を **位相群** という。` The same paragraph ends with `**局所コンパクトな Hausdorff 位相群** という。` | The hypothesis requires a topology compatible with multiplication and inversion. | sure |
| 5 | 測度 | `左移動で値が変わらない測度を作る` | `02-measures.md`, Definition 2.16, `**測度** とは、次の二つの条件を満たす関数 $\mu\colon\mathcal S\to[0,\infty]$ である。` | The length analogy gives intuition. The result concerns a specific kind of set function with a domain and an additivity requirement. | sure |
| 6 | 正則性 | `正則性などの条件を満たす測度同士` | `05-topological-groups.md`, Definition 5.14, `$\mu$ は Borel 集合上で **外正則** であるという。` and `$\mu$ は開集合上で **内正則** であるという。` | The opening uniqueness claim invokes regularity before the next paragraph describes the two approximation conditions. | sure |
| 7 | Scalar multiplication of a measure, \(c\mu\) | `$\nu=c\mu$ となる正の実数` | `02-measures.md`, line 265, `各可測集合 $A$ の値を $c\mu(A)$ とする関数を $c\mu$ と書く。` | The uniqueness formula uses multiplication of a set function by a scalar. The reader needs the pointwise convention. | sure |
| 8 | 零測度 | `零測度でない左不変な Borel 測度` | `02-measures.md`, line 263, `これを **零測度** といい、$0$ と書く。` | The nonzero condition excludes the measure that assigns zero to every measurable set. | sure |
| 9 | Borel 測度 | `零測度でない左不変な Borel 測度` | `02-measures.md`, Definition 2.16, `位相空間の Borel σ-加法族を定義域とする測度を **Borel 測度** という。` | This identifies the domain of the measure in the main results. | sure |
| 10 | コンパクト集合 in a general topological space | `コンパクト集合上で有限である。` | `01-compactness.md`, Definition 1.3, `つまり、どの開被覆にも有限部分被覆がある。` | The finiteness and approximation conditions quantify over compact subsets of the group. The reader knows compactness of closed bounded real intervals. | sure |
| 11 | コンパクト集合上で有限 as a condition on a measure | `コンパクト集合上で有限である。` | `05-topological-groups.md`, Definition 5.14, `任意のコンパクト集合 $K\subseteq G$ について $\mu(K)<\infty$ である。` `02-measures.md`, line 7, explains `このうち $\infty$ 以外を有限と呼ぶ。` | The condition uses the possibility that a measure takes the value \(\infty\). It requires a finite value for each compact set. | sure |
| 12 | Borel 集合 | `さらに、Borel 集合の値は` | `02-measures.md`, Definition 2.11, `その元を **Borel 集合** という。` | The outer approximation condition quantifies over these sets. The reader needs to know how they are obtained from the open sets. | sure |
| 13 | 集積値 | `基準の集合を覆う最小個数との比の集積値から` | `04-cluster-values.md`, Definition 4.2, `$(f_i)_{i\in I}$ の $\mathcal T$ に関する **集積値** であるとは` | The construction uses a common approximation across finitely many coordinates, with the index chosen from a specified set. Sequence convergence alone gives no such rule. | sure |
| 14 | 内容 | `コンパクト集合上の左不変な内容を作る` | `06-compact-content.md`, Definition 6.1, `**コンパクト集合上の内容**（content）とは、$X$ の各コンパクト集合 $K$ に非負の実数 $h(K)$ を割り当てる関数で、次の条件を満たすものである。` | This is the set function built in the first stage of the existence proof. The reader needs its domain and the rules its values obey. | sure |
| 15 | 左不変 applied to a content | `コンパクト集合上の左不変な内容を作る` | `07-covering-numbers.md`, Definition 7.7, `任意の $g\in G$ と任意のコンパクト集合 $K$ に対し、$h(gK)=h(K)$ となることをいう。` | The opening gloss describes invariance for a measure. Here the property is applied to a function defined only on compact sets. | sure |
| 16 | 外測度 | `外測度を経て正則 Borel 測度を作り` | `03-outer-measures.md`, Definition 3.1, `**外測度** とは、$X$ のすべての部分集合に非負拡張実数を割り当てる関数 $m$ で、次の三つの条件を満たすものである。` | The existence overview uses an outer measure as an intermediate object. Its domain and subadditivity explain its role in the construction. | sure |
| 17 | 正則 Borel 測度 | `外測度を経て正則 Borel 測度を作り` | `06-compact-content.md`, line 166, `コンパクト集合上で有限であり、Borel 集合上で外正則かつ開集合上で内正則であるとき、**正則 Borel 測度** という。` | The proof overview obtains this measure before checking left invariance. The reader needs to know which conditions the intermediate measure already satisfies. | sure |

## [01-compactness.md](01-compactness.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 18 | 内部 in a general topological space | `点やコンパクト集合を内部に含む` | `01-compactness.md`, line 41, `$A\subseteq X$ に含まれる開集合すべての和集合を $A$ の **内部** といい、$\operatorname{int} A$ と書く。` | The opening describes a result about points lying in the interior of compact sets in a general space before giving the open-set definition. | sure |

## [02-measures.md](02-measures.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 19 | 可算 and 可算個 | `それらを可算個合わせた集合の値` | never | The reader needs the connection with enumeration by natural numbers and the convention for whether finite collections count. The chapter defines 可算和 for a sequence. | unsure |
| 20 | Omitted index range in `\bigcup_i A_i` | `列の和集合も含むので、$\bigcup_i A_i$` | never as a general convention. `02-measures.md`, line 182, calls this instance `列の和集合`. | The full notation introduced in Chapter 1 gives an index set. Here the reader supplies the range from the preceding sentence. | unsure |
| 21 | Infinite endpoints in real-interval notation | `$(-\infty,0)$ は開集合なので` | never | The example assumes the reader can read \((-\infty,0)\) and \([0,\infty)\) as ordinary subsets of \(\mathbb R\) unbounded on one side. This may already be familiar from real analysis. | unsure |
| 22 | Omitted index range in `\sum_i\mu(A_i)` | `値は $c\sum_i\mu(A_i)$ である` | never as a general convention. The next display in `02-measures.md` uses `c\sum_{i=0}^{\infty}\mu(A_i)`. | The reader supplies the range from the sequence in the proof. The chapter defines the two forms that show the range explicitly. | unsure |
| 23 | 互いに素 applied to two unindexed sets | `右辺の二つの集合は互いに素である` | never explicitly for two unindexed sets. `02-measures.md`, line 239, defines it for `集合族 $(A_i)_{i\in I}$`. | Here the two sets are \(C\) and \(D\setminus C\). The reader must transfer the condition on distinct indices to the statement that these two sets have empty intersection. | sure |

## [03-outer-measures.md](03-outer-measures.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 24 | 単調性 for a set function ordered by inclusion | `と $m$ の単調性から $m(B_i)` | never explicitly named before use. `03-outer-measures.md`, Definition 3.1, states the condition `$U\subseteq V\subseteq X$ ならば $m(U)\le m(V)$ である。` | Chapter 2 uses the term with numerical order on the inputs. Here the input order is set inclusion. The preceding axiom gives the rule, so the gap is in attaching the name to it. | unsure |
| 25 | Omitted index range in `\sup_n s_n` | `$m(E\setminus S)+\sup_n s_n$` | never as a general convention. `02-measures.md`, Lemma 2.3, writes `\sup_{n\in\mathbb N}` explicitly. | The reader supplies the range from context. This step takes the supremum over all natural-number indices, including \(0\). | unsure |

## [04-cluster-values.md](04-cluster-values.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 26 | 写像の族 | `実数値の写像の族を考える。` | `04-cluster-values.md`, line 15, `集合 $J$ を取り、$i\in I$ に写像 $f_i\colon J\to\mathbb R$ を対応させる。` | Earlier chapters introduce families of subsets and of numbers. Here each index is assigned a whole map on a common domain. | unsure |
| 27 | 座標 of a real-valued map on an arbitrary set | `各座標の値が $0$ 以上で上に有界` | `04-cluster-values.md`, line 15, `$j\in J$ に対応する値 $f_i(j)$ を $f_i$ の第 $j$ **座標** という。` | The opening makes a boundedness claim separately at each coordinate. A coordinate here is evaluation at an arbitrary element of \(J\). | sure |

## [05-topological-groups.md](05-topological-groups.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 28 | 単位元 | `コンパクト集合の各点に単位元の近傍の元を掛ける` | `05-topological-groups.md`, line 12, `ある元 $1\in G$ があり、任意の $a\in G$ に対し $1a=a1=a$ となる。これを **単位元** という。` | The opening explains where the neighbourhood is taken before identifying the group element that serves as its centre. | sure |

## [06-compact-content.md](06-compact-content.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 29 | Omitted index range in the family notation `(U_i)` | `開集合の列 $(U_i)$ で覆われた` | never as a general convention. `06-compact-content.md`, Proposition 6.4, gives the full notation `開集合の列 $(U_i)_{i\in\mathbb N}$`. | The full family notation specifies the index set. Here the word 列 and the next proposition supply it. | unsure |

## [07-covering-numbers.md](07-covering-numbers.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| — | Nothing to report. | — | — | — | — |

## [08-uniqueness-on-compacts.md](08-uniqueness-on-compacts.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| 30 | 長方形 in a product of measurable spaces | `長方形ごとの積 $\mu(E_i)\nu(c_iQ)$` | `08-uniqueness-on-compacts.md`, line 11, `可測集合 $E\subseteq X$ と $F\subseteq Y$ の直積 $E\times F$ を **長方形** という。` | The argument uses products of measurable sets. Chapter 1’s 開長方形 concerns products of open sets, and the geometric meaning suffices for the introductory signpost only. | sure |
| 31 | 断面 | `の和を断面ごとに数え直し` | `08-uniqueness-on-compacts.md`, line 13, `$(x,y)$ がいずれかの長方形に入るような $x$ 全体を、$y$ における **断面** $S_y$ という。` | The counting step fixes the second coordinate and collects the first coordinates that occur in the union of rectangles. | sure |

## [09-haar-theorems.md](09-haar-theorems.md)

| # | Term or notation | First use: quoted passage | Defined where, or “never” | Why the reader needs a definition | sure / unsure |
|---:|---|---|---|---|---|
| — | Nothing to report. | — | — | — | — |

### Considered part of the reader’s background

- Sets, elements, membership, subsets, inclusion, the empty set, and set-builder notation.
- Ordinary unions, intersections, set differences, and complements.
- Ordered pairs and Cartesian products of sets.
- Maps, domains, images, inverse images, bijections, inverse maps, and pointwise map notation such as \(x\mapsto f(x)\).
- Choosing an element for each index.
- Induction, contraposition, equivalence, and necessary and sufficient conditions.
- Natural numbers and finite cardinality.
- Real arithmetic, absolute value, and the triangle inequality.
- Finite sums and the associativity, commutativity, and distributivity of real arithmetic.
- Real upper and lower bounds, suprema and infima, boundedness above, and completeness.
- Real sequences, subsequences, convergence, and ordinary limit notation.
- Open and closed sets in \(\mathbb R\) and metric spaces, open balls, finite-endpoint interval notation, and continuity in metric spaces.
- Compactness of closed bounded intervals in \(\mathbb R\).
- Translation of intervals on the real line.