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
