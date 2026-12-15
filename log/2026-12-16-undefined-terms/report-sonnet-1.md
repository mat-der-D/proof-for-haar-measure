# Results

## 00-introduction.md

| # | Term or notation | First use | Defined where | Why the reader needs a definition | sure / unsure |
|---|---|---|---|---|---|
| 1 | 集積値 (cluster value) | 「比の集積値から、コンパクト集合上の左不変な内容」 | 04-cluster-values.md 定義 4.2「写像 $h\colon J\to\mathbb R$ が $(f_i)_{i\in I}$ の $\mathcal T$ に関する **集積値** であるとは」 | The overview names it as the key step with no pointer. The table row for chapter 4 only says 「集積値の存在を示す」. The reader may take it as the limit point of a sequence, but here it is a limit point of a family of maps with respect to a family of index sets. | unsure |
| 2 | 長方形 and 断面 (finite rectangles, cross-sections) | 「有限個の長方形を二通りに数えて」 | 08-uniqueness-on-compacts.md「直積 $E\times F$ を **長方形** という」 and 「**断面** $S_y$ という」 | The overview of the uniqueness proof relies on these words. The reader has only seen 「開長方形」 (chapter 1), not rectangles built from measurable sets, and has never seen 「断面」. | unsure |

Other forward mentions in the introduction (内容, 外測度, 正則, Carathéodory の判定法) come with a chapter pointer, so I did not report them.

## 01-compactness.md

No findings. The earlier fix for 「部分族」 holds, and I found no other term used before its definition. 部分族 is defined for unindexed families, 添字集合, 集合族, 開被覆, 有限部分被覆, 近傍, 開近傍, 内部, 像, 逆像 and 直積位相 all precede their use.

## 02-measures.md

| # | Term or notation | First use | Defined where | Why the reader needs a definition | sure / unsure |
|---|---|---|---|---|---|
| 1 | 可算 (countable), as in 「可算個」 | 「それらを可算個合わせた集合の値」 | never. Only the compound 「可算和」 (a sum indexed by $\mathbb N$) and 「可算加法性」 are defined. | A reader who has not met measure theory may not know that "countably many" means "indexed by $\mathbb N$ (finite or infinite)". | unsure |

## 03-outer-measures.md

No findings.

## 04-cluster-values.md

No findings.

## 05-topological-groups.md

No findings.

## 06-compact-content.md

No findings.

## 07-covering-numbers.md

No findings.

## 08-uniqueness-on-compacts.md

| # | Term or notation | First use | Defined where | Why the reader needs a definition | sure / unsure |
|---|---|---|---|---|---|
| 1 | 長方形 and 断面 | 「の和を断面ごとに数え直し」 | Same file, section 「有限個の長方形」: 「**長方形** という」 and 「**断面** $S_y$ という」 | They are used in the chapter's opening paragraph, before the section that defines them. A reader meeting them here has no meaning for either. | unsure (the definition follows immediately) |

## 09-haar-theorems.md

No findings.

# Terms considered and ruled out as background

- 全単射 / bijection (ch. 5 example, ch. 9): reader knows sets and maps.
- 直積 $F\times H$ of finite sets (ch. 7): reader knows sets and maps; chapter 1 only adds the topology.
- $\varepsilon$–$\delta$, 三角不等式, 開球, 開区間, 閉区間 (many chapters): reader knows metric topology.
- 実数の上限・下限・完備性, 上に有界 (ch. 1, 4, 6): in the stated background.
- 帰納法 and 有限和 $\sum_{0\le i<n}$ (all chapters): in the stated background.
- 列 $(A_i)_{i\in\mathbb N}$ and 有限集合, 要素の個数 (ch. 1, 2, 7): ordinary set-theory vocabulary.
- 有限群 (ch. 5 example): a group with finitely many elements, self-explanatory.
- $|F|$ for the number of elements (ch. 7): explained at first use in 定義 7.1.
- $\sup/\inf$ with a condition under the symbol, e.g. $\sup_{K\subseteq B,\ K\text{ はコンパクト}}$ (ch. 5, 6): ordinary notation, with the empty case settled in chapter 2.
- 比例定数, 商, 正の定数倍 (ch. 8, 9): elementary.
- 部分列 and 点列の収束 (ch. 1 remark): metric-space background.
- 共通部分 of an unindexed family (ch. 4): fixed in 定義 4.1, including the empty case.
- 一点集合, 全体集合, 補集合 $A^c$ (ch. 1, 2): defined or elementary.
