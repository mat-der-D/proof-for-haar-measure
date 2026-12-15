# Review of chapter 8

Overall the chapter is mathematically correct, and I found no blocking gaps. I found no errors in any of the proofs. I checked each one line by line, including the example counts (8 = 8) and the direction of every inequality in the μ↔ν swap.

## 1. Where the reader cannot follow

**§有限個の長方形, opening paragraph (minor).**
- Passage: 「可測空間 $X,Y$ の可測集合 $E\subseteq X$、$F\subseteq Y$ の直積 $E\times F$ を **長方形** と呼び、二つの測度 $\mu,\nu$ による値の積 $\mu(E)\nu(F)$ を対応させる」
- Problem: μ, ν have not yet been said to be measures on X and Y respectively. This is only stated in 補題 8.1.
- Problem: 「長方形」 and 「直積」 here are just sets and a product of numbers. No product σ-algebra or product measure is involved, and the reader may wonder whether one is needed. Chapter 1's 「開長方形」 is a different notion with a similar name.
- Problem: the rectangles $R$ and 「断面」 are only motivation. 補題 8.1 itself never mentions $R$.

**Example in that section (minor).**
- Passage: 「長方形ごとに数えると、組 $(x,y)$ は $2\cdot3+1\cdot2=8$ 個である」
- Problem: this equals the number of points of $R$ only because $E_0,E_1$ are disjoint, which is not said.
- Problem: 「どの断面にも高々三つの点しかないので、組の総数は $3\cdot4$ 以下」 is the point of the example. It would help to name it explicitly as the case $b=3$, $\nu(O)=4$ of 補題 8.1.

**補題 8.1 proof, applying 補題 2.17 (slows).**
- Passage: 「いずれの和集合も、選んだ添字を一つずつ並べて補題 2.17 を使える」
- Problem: 補題 2.17 is stated for $A_0,\dots,A_{n-1}$. Here the index sets are $\{P\subseteq I\mid i\in P\}$ and $P$ itself.
- Problem: the reader must re-index by $0,\dots,N-1$.
- Problem: the proof does not say that the $D_P$ are pairwise disjoint (they are, because each $y$ has a unique $P$). It also does not say that the disjointness of the $E_i$ is exactly what is used for $\mu(S_y)=\sum_{i\in P}\mu(E_i)$. This is the only use of that hypothesis, and it is easy to miss.

**補題 8.1 proof, 「$P$ の選び方は … 全部で $2^n$ 通りである」 (minor).** Only finiteness is needed. The count is not used.

**命題 8.3 proof, computing $x^{-1}$ (minor).**
- Passage: 「$x^{-1}y=w^{-1}c_i^{-1}c_iq=w^{-1}q$」
- Problem: this uses $(c_iw)^{-1}=w^{-1}c_i^{-1}$ from chapter 5, which is not cited here.

**命題 8.3 proof, end (minor).**
- Passage: 「$\mu(K)$ が有限なので、補題 2.6 により $\mu(K)$ 倍は上限と入れ替えられる」
- Problem: this is correct. But 補題 2.6 needs $c$ positive and finite, and this is why the case $\mu(K)=0$ was split off. The text does not connect the two.

**定理 8.4 proof, cancellation (slows).**
- Passage: 「$\mu(V)\nu(V)$ は正で有限だから、補題 2.6 の証明と同じく、その逆数を掛ければこの因子を消せる」
- Problem: 補題 2.6 states the sup/inf equalities. Only its proof contains the fact that multiplication by $1/c$ preserves order. The reader has to dig this out.
- Problem: 「$\mu(V)\nu(V)$」 is a product of two numbers. It is not stated that it is again a positive finite number, which is what lets one write $c=\mu(V)\nu(V)$.
- Suggestion: say "$c=\mu(V)\nu(V)$ は正で有限だから、$c$ 倍は順序を保つ全単射で、逆は $1/c$ 倍(補題 2.6 の証明)".

**定理 8.4 proof, multiplying inequalities (minor).**
- Passage: 「積の単調性により二つの不等式を掛け合わせられる」
- Problem: chapter 2 only gives monotonicity in one variable with the other fixed. The step $a\le b,\ c\le d\Rightarrow ac\le bd$ needs two applications ($ac\le bc\le bd$). This is routine but unstated.

**定理 8.4 proof, 「そのときの係数を有限にするため…」 (slows).**
- Passage: 「次に、この不等式の右辺で二つの下限を取る。そのときの係数を有限にするため、開集合としてコンパクト集合の内部を使う。」
- Problem: the reader does not yet know what 「係数」 means. It only becomes clear later, where $\nu(\operatorname{int}C)$ is the coefficient while $D$ varies.
- Suggestion: say up front that the infimum over $D$ is taken with $C$ fixed, and that 補題 2.6 needs the other factor to be finite.

**定理 8.4 proof, the infimum formula (minor).** The argument is correct. The order is a little roundabout: it first shows that the infimum is ≤ every $\rho(B)$ and then invokes outer regularity. Saying explicitly "(下限) ≥ $\rho(A)$ と (下限) ≤ $\inf_B\rho(B)=\rho(A)$" would make it easier to follow.

## 2. Hard-to-read Japanese

- 補題 8.1, swap of sums: 「次の計算では、初めは $i$ を固定して $P$ について足し、次に $P$ を固定して $i$ について足す。どちらも…一度ずつ足している。」 「初めは」 is slightly odd (「最初は」). The sentence is also placed before the display and then repeats what the display shows. "和の順序の入れ替え(有限和)" would suffice.
- 命題 8.3, section intro: 「同じ $c_i$ を使うと、$y$ における断面を一つの左移動 $yV$ の中に収められる」 is compact to the point of being unclear at first reading. "収められる" is the claim of the proof, so it works as a preview, but the reader does not yet know what the "断面" is in this context.
- 定理 8.4: 「有限な係数 $\nu(\operatorname{int} C)$ について式（2）を使うと」 is fine. In the same proof, 「式（1）」 is used for the label of a displayed formula while the chapter-1 style uses 「補題」 and 「定理」. This is no problem.
- The symbols $P$ (a subset of $I$ in 補題 8.1) and $P$ (an open set in 定理 8.4) and $T$ ($T_i=c_iW$ in 命題 8.3 versus a neighbourhood in 定理 8.4) are reused for different things. They are in different proofs, so this is only a minor note.

## 3. Passages the reader does not need

- 「全部で $2^n$ 通りである」 in 補題 8.1.
- The remarks 「Lean では…」 after 補題 8.1, 補題 8.2, 命題 8.3 and 定理 8.4. Chapter 1 says these may be skipped. The ones after 補題 8.2, 命題 8.3 and 定理 8.4 only say that sets are taken as `CompactSet` or via `Subtype.val`, or that `measurable_eq` identifies Borel sets. They carry no mathematical content.
- The rectangle language in the section intro (長方形, $R=\bigcup(E_i\times F_i)$, and the displayed formula for $S_y$) is used only as motivation. 補題 8.1 restates the definition of $S_y$ itself. This is useful as motivation but could be shortened.

## 4. Mathematical errors

None found. Specific checks that passed:
- 補題 8.1: $D_P$ is a partition of $O$. The formula for $D_P$ is correct. $F_i=\bigcup_{P\ni i}D_P$ needs $F_i\subseteq O$, and that hypothesis is present. The $0\cdot\infty$ case is handled.
- 補題 8.2: it does not use local compactness, which is consistent with its statement.
- 命題 8.3: $F_i\subseteq KV\subseteq O$, $S_y\subseteq yV$, and the passage to the supremum over $Q$ (positive finite $\mu(K)$) are all correct.
- 定理 8.4: $V\subseteq C_0$ gives finite $\mu(V),\nu(V)$. The same $V$ works for both $(K,O)$ and $(L,P)$. The two-step infimum is correct, including the $a=0$ case. The symmetric argument gives the reverse inequality.

## Section by section

- **有限個の長方形 / 補題 8.1:** hardest was the double counting with the $D_P$. I checked the partition, the measurability formula, the sum swap and the $0\cdot\infty$ handling. Only the 補題 2.17 re-indexing and the unflagged use of disjointness of the $E_i$ are weak.
- **補題 8.2:** I checked the chain "nonzero ⇒ positive compact set ⇒ finite cover by $gU$ ⇒ invariance". It reads well.
- **命題 8.3:** hardest was the choice of $W$ via 補題 5.13 and the passage $S_y\subseteq yV$. I checked each inclusion and the use of symmetry. It is correct and readable.
- **定理 8.4:** hardest was the double infimum with finite coefficients. I checked (1), (2) and the order of the two limiting steps. It is correct. The weak points are the cancellation citation and the unexplained 「係数」.
