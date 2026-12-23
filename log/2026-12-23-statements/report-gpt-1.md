## 1. Findings

| # | Item | Kind (1–6) | Statement as written | Passage that shows the gap | What the statement would need to say | Sure / unsure |
|---|---|---|---|---|---|---|
| 1 | 補題 1.14 | 2 | `$W\subseteq X\times Y$ が直積位相の開集合であるための必要十分条件は、$W$ の各点が $W$ に含まれる開長方形に属することである。` | `次の補題の証明で、この最小の位相を作る。` [01-compactness.md](01-compactness.md) | State that a least topology making both projections continuous exists, and that its open sets are exactly the sets satisfying the open-rectangle condition. The statement currently presupposes the topology whose existence the proof establishes. | sure |
| 2 | 補題 3.4 | 1 | `外測度 $m$ と集合 $A\subseteq X$ に対し、任意の $E\subseteq X$ について`<br>`$$`<br>`m(E\cap A)+m(E\setminus A)\le m(E)`<br>`$$`<br>`ならば、$A$ は $m$ に関して可測である。` | `外測度 $m$ に関する可測性は、次の不等式だけで判定できる。これが **Carathéodory の判定法** である。` [03-outer-measures.md](03-outer-measures.md) | State that the inequality for every \(E\subseteq X\) is necessary and sufficient for \(m\)-measurability. Necessity follows directly from the equality in 定義 3.3. | sure |
| 3 | 定理 7.8 | 1 | `Hausdorff 位相群 $G$ で、$K_0$ を内部が空でないコンパクト集合とする。このとき、$h(K_0)=1$ となる左不変な内容 $h$ が存在する。` | `こうして得た比の集積値から、左移動で値が変わらない内容を作る。` [07-covering-numbers.md](07-covering-numbers.md) | If the opening promises a property of \(h\), state that the same normalized left-invariant content \(h\) is a cluster value of the normalized covering numbers as the neighborhoods shrink. The proof establishes that property, and Chapter 9 uses only the stated existence and normalization. | unsure |
| 4 | 定理 9.2 | 1 | `局所コンパクトな Hausdorff 位相群 $G$ 上の正則左 Haar 測度を $\mu,\nu$ とする。このとき、$\nu=c\mu$ となる正の実数 $c$ が存在する。` | `第9章では、両方の測度が正となるコンパクト集合 $L$ を一つ選び、$\nu(L)/\mu(L)$ を比例定数とする。` [08-uniqueness-on-compacts.md](08-uniqueness-on-compacts.md) | If the preview promises the formula as part of the result, state that such a compact \(L\) exists and that \(c=\nu(L)/\mu(L)\). The preview can also be read as describing how the proof chooses \(c\). | unsure |

## 2. Citations checked

I checked all **83 numbered items** and **266 explicit citations**. Each occurrence of an item number counts separately, including repeated mentions on the same line. I also checked references by wording alone, such as `同じ補題`, while reading the surrounding prose.

| File | Explicit citations checked |
|---|---:|
| `00-introduction.md` | 4 |
| `01-compactness.md` | 13 |
| `02-measures.md` | 32 |
| `03-outer-measures.md` | 23 |
| `04-cluster-values.md` | 8 |
| `05-topological-groups.md` | 31 |
| `06-compact-content.md` | 39 |
| `07-covering-numbers.md` | 37 |
| `08-uniqueness-on-compacts.md` | 49 |
| `09-haar-theorems.md` | 30 |
| **Total** | **266** |

## 3. Closest calls

- **定理 1.13** — Both Chapter 6 citations use \(L_i\) only for the selected indices \(i\in J\). The proof’s assignment \(L_i=\varnothing\) outside \(J\) is unused there.
- **定理 2.1** — The current statement gives convergence, uniqueness, and the supremum formula, including the empty index set and infinite values.
- **補題 2.6** — All cited uses have a positive finite coefficient. Chapter 8 handles the zero coefficient separately.
- **定義 3.1** — The disjoint-sequence axiom suffices. Every application to an arbitrary sequence invokes or has available the extension in 補題 3.2.
- **補題 4.5** — Part 2 includes the empty finite subfamily under 定義 4.1, so the later deduction \(I\in\mathcal F\) follows from the statement.
- **定義 5.14** — The later translation formula \(\mu(gA)=\mu(A)\) follows from the stated inverse-image condition and 補題 5.3, with Borel measurability established.
- **定理 6.9** — The statement includes each property used in Chapter 9. Its first condition fixes the measure on every Borel set.
- **補題 7.2** — The asserted finite cover supplies the existence condition in 定義 7.1. The statement also gives attainment, the lower bound on every cover’s size, and the zero case.
- **定義 7.5** — The fixed \(K_0\) is the compact set with nonempty interior specified immediately before the definition, where the denominator is shown to be positive.
- **命題 8.3** — The comparison holds even for infinite neighborhood measures. The proof of 定理 8.4 establishes positivity and finiteness separately before cancellation.