# Terms

The Japanese terms of the text (`GUIDE.md` §5). A chapter that introduces a term adds it here; later chapters use the term given here. The Lean column names the declaration or Mathlib notion that represents it, where there is one.

| 日本語 | English | Lean | First used |
|---|---|---|---|
| 添字、添字集合 | index, index set | `i : ι`, `ι` | 第1章「開集合と近傍」 |
| 集合族 | family of sets | `ι → Set X` | 第1章「開集合と近傍」 |
| 和集合 | union | `Set.union`, `Set.iUnion`, `Set.sUnion` | 第1章「開集合と近傍」 |
| 共通部分 | intersection | `Set.inter`, `Set.iInter` | 第1章「開集合と近傍」 |
| 位相 | topology | `TopologicalSpace X` | 第1章「開集合と近傍」 |
| 位相空間 | topological space | `X` with `[TopologicalSpace X]` | 第1章「開集合と近傍」 |
| 開集合 | open set | `IsOpen` | 第1章「開集合と近傍」 |
| 補集合 | complement | `Aᶜ` for `A : Set X` | 第1章「開集合と近傍」 |
| 閉集合 | closed set | `IsClosed` | 第1章「開集合と近傍」 |
| 開近傍 | open neighborhood | `IsOpen U` and `x ∈ U` | 第1章「開集合と近傍」 |
| 近傍 | neighborhood | `N ∈ nhds x` | 第1章「開集合と近傍」 |
| 内部 | interior | `interior` | 第1章「開集合と近傍」 |
| 連続、連続写像 | continuous, continuous map | `Continuous` | 第1章「開集合と近傍」 |
| 逆像 | inverse image | `Set.preimage` | 第1章「開集合と近傍」 |
| 開被覆 | open cover | `∀ i, IsOpen (U i)` and `K ⊆ ⋃ i, U i` | 第1章「開被覆とコンパクト集合」 |
| 有限部分被覆 | finite subcover | `t : Finset ι` with `K ⊆ ⋃ i ∈ t, U i` | 第1章「開被覆とコンパクト集合」 |
| コンパクト、コンパクト集合、コンパクト性 | compact, compact set, compactness | `IsCompact` (predicate), `Haar.CompactSet X` (Lean type, see the remark after Lemma 1.11) | 定義 1.3 |
| フィルター | filter | `Filter` | 定義 1.3 の注 |
| 添字型 | index type | `ι : Type u` | 定義 1.3 の注 |
| 宇宙 | universe | `universe u`, `Type u` | 定義 1.3 の注 |
| 像 | image | `Set.image` | 補題 1.8 |
| Hausdorff 空間 | Hausdorff space | `T2Space` | 第1章「Hausdorff 空間」 |
| 一点集合 | singleton | `({x} : Set X)` | 第1章「Hausdorff 空間」 |
| コンパクト近傍 | compact neighborhood | `IsCompact C` and `C ∈ nhds x` | 第1章「局所コンパクト性」 |
| 局所コンパクト、局所コンパクト空間、局所コンパクト性 | locally compact, locally compact space, local compactness | `LocallyCompactSpace` | 定義 1.10 |
| 近傍フィルター | neighborhood filter | `nhds` | 定義 1.10 の注 |
| 直積 | Cartesian product | `Prod` for types, `Set.prod` for sets | 第1章「直積位相」 |
| 射影 | projection | `Prod.fst`, `Prod.snd` | 第1章「直積位相」 |
| 開長方形 | open rectangle | `U ×ˢ V` with `IsOpen U` and `IsOpen V` | 第1章「直積位相」 |
| 直積位相 | product topology | `TopologicalSpace` instance on `X × Y` | 第1章「直積位相」 |
| 誘導位相 | induced topology | `TopologicalSpace.induced` | 補題 1.14 の注 |
| 下限 | infimum (of topologies) | `⊓` on `TopologicalSpace` | 補題 1.14 の注 |
| 無限大 | infinity | `∞` in `ENNReal` | 第2章「非負拡張実数」 |
| 非負拡張実数、有限な非負拡張実数 | extended nonnegative real, finite extended nonnegative real | `ENNReal` (`ℝ≥0∞`), `a ≠ ∞` | 第2章「非負拡張実数」 |
| 単調、単調性 | monotone, monotonicity | `Monotone` | 第2章「非負拡張実数」 |
| 上限、下限（非負拡張実数） | supremum, infimum (of extended nonnegative reals) | `iSup`, `iInf` for indexed bounds | 第2章「非負拡張実数」 |
| 上界、下界 | upper bound, lower bound | `upperBounds`, `lowerBounds` | 第2章「非負拡張実数」 |
| 非負拡張実数の族 | family of extended nonnegative reals | `ι → ℝ≥0∞` | 第2章「非負拡張実数の和」 |
| 有限部分和 | finite subsum | `∑ i ∈ J, a i` | 第2章「非負拡張実数の和」 |
| 収束、極限（有限部分和） | convergence, limit (of finite subsums) | `HasSum` | 第2章「非負拡張実数の和」 |
| 非負拡張実数の和、可算和 | sum of extended nonnegative reals, countable sum | `tsum`, `∑' i, a i` | 第2章「非負拡張実数の和」 |
| σ-加法族、可測空間 | σ-algebra, measurable space | `MeasurableSpace X` | 定義 2.7 |
| 可測集合 | measurable set | `MeasurableSet` | 定義 2.7 |
| 差集合 | set difference | `A \ B` | 補題 2.9 |
| Borel σ-加法族、Borel 集合 | Borel σ-algebra, Borel set | `borel X`, `MeasurableSet` with `BorelSpace X` | 定義 2.11 |
| 互いに素（集合の族） | pairwise disjoint (family of sets) | `Pairwise` and `Disjoint` | 第2章「測度と有限個の集合」 |
| 測度、Borel 測度 | measure, Borel measure | `MeasureTheory.Measure X`, with `BorelSpace X` in the Borel case | 定義 2.16 |
| 可算加法性 | countable additivity | `MeasureTheory.Measure.m_iUnion` for disjoint measurable sequences | 定義 2.16 |
| Dirac 測度 | Dirac measure | `MeasureTheory.Measure.dirac` | 定義 2.16 の例 |
| 零測度 | zero measure | `0 : MeasureTheory.Measure X` | 第2章「測度と有限個の集合」 |
| 定数倍（測度） | scaling (of a measure) | `c • μ` | 第2章「測度と有限個の集合」 |
| 有限部分族 | finite subfamily | `t : Finset (Set I)` with `∀ A ∈ t, A ∈ F` for `F : Set (Set I)` | 定義 4.1 |
| 有限交叉性 | finite-intersection property | `Haar.HasFiniteIntersections` | 定義 4.1 |
| 座標 | coordinate | `f i j` at `j : J` | 第4章「添字の条件と集積値」 |
| 集積値、$\mathcal T$ に関する集積値 | cluster value | `Haar.IsPointwiseCluster` | 定義 4.2 |
| 鎖 | chain | `IsChain (· ⊆ ·)` | 第4章「有限交叉性を保つ拡張」 |
| 上界 | upper bound | `∀ A ∈ C, A ⊆ B` for a chain `C` | 第4章「有限交叉性を保つ拡張」 |
| 極大 | maximal | `Maximal` | 第4章「有限交叉性を保つ拡張」 |
| Zorn の補題 | Zorn's lemma | `zorn_subset_nonempty` | 事実 4.3 |
