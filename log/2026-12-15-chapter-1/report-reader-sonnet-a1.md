# Review of Chapter 1, read as a second-year student who knows metric spaces but not general topology

I found no mathematical errors. Every statement and proof I checked is correct, and no step blocks a reader who accepts the conventions listed below. The problems are mostly small gaps, a few compressed steps, and material this reader cannot use.

## 1. Places where the reader cannot follow

**Compactness in ℝ (slows the reader).** This reader's compactness is probably sequential compactness or Heine–Borel in metric spaces, not the open-cover definition of 定義 1.3. The text never connects the two.
- Quote: 「閉区間 $[x-r/2,x+r/2]$ がその中に収まる $x$ のコンパクト近傍になる」
- This asserts that the closed interval is compact in the new sense. Heine–Borel for ℝ is the right justification. The text should say so, or say in one line that the open-cover definition agrees with the reader's metric-space compactness.

**Lean remarks (slow the reader, and are unneeded).** See also section 3.
- Quote: 「Lean の `IsCompact` はフィルターで定義される。…この同値で使う添字型は空間と同じ宇宙に属する。」
- The reader does not know フィルター, 添字型 or 宇宙, so these sentences cannot be understood.
- The same applies to 「$N$ が $x$ の近傍フィルターに属することで表す」.

**Lemma 1.2, empty intersection (minor).**
- Quote: 「$J=\varnothing$ のとき、共通部分は $X$ である。」
- This is a convention (the empty intersection is the whole space). It is not stated as one, and the reader may not accept it.
- Quote: 「集合の個数についての帰納法が使える」 says the induction can be used but never runs it. Writing "$|J|=n$ から $n+1$ へ" explicitly would settle it.

**Lemma 1.6 (minor).**
- Quote: 「添字集合 $I$ の有限部分集合 $J$ を取る。」
- $I$ is not introduced. The statement should say "有限集合 $J$ と、各 $j\in J$ に対するコンパクト集合 $K_j$".

**Theorem 1.8, last paragraph (minor).**
- Quote: 「こうして $X\setminus K$ の各点を含み、$X\setminus K$ に収まる開集合が得られた。」
- What was actually shown is $V\cap K=\varnothing$, which gives $V\subseteq X\setminus K$. The step is easy, but it is not written.
- The subject of "各点を含み" is also unclear. "各点 $x$ ごとに、$x$ を含み $X\setminus K$ に収まる開集合 $V$ が得られた" would be clearer.

**Example, two-point space (minor).**
- The purpose of the example is never stated. It shows that 定理 1.8 fails without the Hausdorff condition. One sentence saying so would help.
- The example uses 「一つの点だけからなる集合はコンパクトである」 from the previous example. This is fine.

**Example in ℝ (minor).**
- Quote: 「$x$ の近傍に含まれる開区間 $(x-r,x+r)$ を取ると」
- The neighbourhood is unnamed (it should be $N$ from 定義 1.9). The existence of $r$ is also not justified. It follows from $N$ containing an open set around $x$ and from the metric-space definition of open sets.

**Theorem 1.12, proof (slows the reader).**
- Quote: 「これらをもとの被覆の添字ごとにまとめる。」
- This sentence is vague. The next formula $L_i=\bigcup_{x\in S,\,i(x)=i}(C_x\cap K)$ is the real definition, and the sentence only gets in its way.
- 補題 1.7 is applied with $C_x$ as the compact set and $K$ as the closed set, which reverses the letters used in the lemma. A reader hunting for "K compact, F closed" will stumble.
- For $i\notin J$, $L_i$ is the empty union, which is $\varnothing$. This is fine by 補題 1.4 and 1.6, but it is not said.
- The statement quantifies $(L_i)_{i\in I}$ but constrains only $i\in J$. That is harmless but looks odd.

**Continuity (minor).**
- Quote: 「これは距離空間での連続性の、開集合を使った特徴づけである。」
- This claims an equivalence the reader may or may not have seen. If not, it is unproved, and it is not needed for the proofs.

**Product topology (slows the reader).**
- Quote: 「ここで「最も粗い」とは、両方の射影が連続になるどの位相にも含まれるという意味である。」
- "含まれる" is a statement about families of subsets (部分族). A reader new to topologies may not see this at first. The text should say "開集合の族として部分族になっている".
- Definition by "the coarsest" before existence is known is handled correctly by the pointer to the proof.

**Proposition 1.14, proof (slows the reader).**
- Quote: 「二つの和集合の共通部分は、それぞれから一つずつ取った開長方形の共通部分をすべて集めた和集合になる。」
- This uses distributivity of ∩ over ∪ without saying so.
- Quote: 「最初の段落で示した包含関係から、この位相が直積位相である」
- This step is compressed. The two facts needed are that this topology makes the projections continuous, and that it is contained in every such topology. The reader has to assemble them.
- Quote: 「開長方形の和集合に属する点は、そのうちの一つに属する。」
- This sentence is a triviality, and the logic of the last paragraph around it is hard to follow. It should be written as two directions:
  - ($\Rightarrow$) $W$ is a union of rectangles, so each of its points lies in one of those rectangles, which is contained in $W$.
  - ($\Leftarrow$) $W$ is a union of rectangles, hence open.

## 2. Hard-to-read Japanese

- 「こうした性質を公理とし、どの集合を開とするかを直接指定する。」 This is vague. "開集合の族を直接与える" says it plainly.
- 「開被覆に沿ってコンパクト集合を有限個のコンパクトな部分で覆う」 (introduction). "沿って" is unnatural here. "開被覆が与えられたとき" would be better.
- 「開長方形の和集合をいくつ集めて和を取っても、開長方形の和集合である」 repeats "和" and is awkward. Use "開長方形の和集合の任意個の和集合も、開長方形の和集合である".
- 「開長方形」 is not a common term. 基本開集合 or 開基 is standard, and a reader who later opens another book will not find this one. The definition is clear within the chapter, so this is minor.
- 「選んだ内部 $\operatorname{int} C_x$ の和集合」 (定理 1.11). "$x\in S$ について選んだ" would remove the ambiguity.

## 3. Passages the reader does not need

- Both `remark` blocks (about `IsCompact`, 宇宙, 近傍フィルター). A reader with no Lean and no filters gains nothing from them, and they raise terms the reader cannot look up.
- The introduction's references to chapters 5 and 6 (「第 6 章では…」「第 5 章で群の積の連続性を使う」) are forward references the reader cannot use yet. A single sentence on what the chapter proves would be enough.

## 4. Mathematical errors

None found. The ones I checked specifically:
- the empty-index cases in 補題 1.2 and 定理 1.8 ($K=\varnothing$ gives $S=\varnothing$ and $V=X$);
- the use of 補題 1.7 in 定理 1.12, with the roles swapped;
- the claim that $\{\varnothing,\{1\},X\}$ is a topology;
- that $\{1\}$ is compact but not closed in that example;
- the coarsest-topology argument in 命題 1.14.

## Section-by-section

- **開集合と近傍.** Hardest part: accepting the axioms and the empty union and empty intersection. I checked 補題 1.2 and the 内部 facts. These are correct, with the conventions noted above.
- **コンパクト集合.** Hardest part: the new open-cover definition against the reader's metric-space compactness. I checked 補題 1.4–1.7. They read well.
- **Hausdorff 空間.** Hardest part: following the choice of $V_y$ and the finite intersection in 定理 1.8. I checked the proof and the two-point example. Both are correct, and the proof is clear apart from the final step noted above.
- **局所コンパクト性.** Hardest part: 定理 1.11 and 1.12, where choices and finite subcovers are nested. I checked both proofs. They are correct. 定理 1.11 reads well, and 定理 1.12 needs the clarifications listed above.
- **連続写像と直積.** Hardest part: "coarsest topology" and the structure of 命題 1.14. I checked 補題 1.13 and the proof of 命題 1.14. 補題 1.13 reads well. 命題 1.14 is correct but compressed.
