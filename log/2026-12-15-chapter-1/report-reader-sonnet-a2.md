# Review of Chapter 1 as a second-year reader without general topology

Nothing blocks the proofs, and I found no mathematical errors. All the proofs are correct, including the empty-index cases (K = ∅, J = ∅). The findings are mostly about the Lean remarks, a few compressed steps, and some wording.

## 1. Places where the reader cannot follow

**Intro**
- "第 6 章では、コンパクト集合を、それを含む開集合の中で少し広げる。また、開被覆に沿ってコンパクト集合を有限個のコンパクトな部分で覆う。" (slows the reader)
  - The reader has not seen 第 5 章 or 第 6 章, so "少し広げる" and "開被覆に沿って" are unclear until Theorems 1.11 and 1.12.
  - The chapters are also cited in the order 6, then 5.
  - A one-line statement of the two operations, as in the theorem statements, would be enough.

**1.1 Definition and Lemma 1.2** (hard point: ∅ is not an axiom, and the induction is compressed)
- "空の族の和集合は $\varnothing$ なので、$\varnothing$ も開集合である。" (minor)
  - The convention that an empty union is ∅ is correct, but the reader may never have seen it.
  - The same convention is needed for the empty intersection in Lemma 1.2. The text covers that case: "$J=\varnothing$ のとき、共通部分は $X$ である".
- "定義 1.1 により、この操作で開集合が得られるので、集合の個数についての帰納法が使える。" (minor)
  - The induction is not set up. It does not say that the base case is J = ∅ and that the step goes from J′ to J′ ∪ {j}.
  - A second-year reader can fill this in, but it is thin.
- "距離空間では、もとの開集合の族がそのまま位相になる。" (minor)
  - "もとの" is unclear. It means the usual open sets of the metric.
  - The reader is also told this without a check, although it is the fact from the first paragraph of the section.

**1.2 Neighborhoods and interior** (hard point: the equivalence at the end)
- I checked "$x\in\operatorname{int} A$ と $A$ が $x$ の近傍であることは同値である". It follows from the definitions, but the reader must do it themselves, and it is used in Lemma 1.10.

**1.3 Compact sets** (checked Lemmas 1.4–1.7)
- The Lean remark (blocks nothing, but slows the reader): "Lean の `IsCompact` はフィルターで定義される。…添字型は空間と同じ宇宙に属する。…"
  - "フィルター" and "宇宙" are undefined for this reader, and they are in the book's own prerequisites list as things the reader has not met.
  - The remark conveys nothing to them. See section 3.
- Definition 1.3 (minor): this reader's compactness in metric spaces may be the sequential one.
  - The text never says that, for metric spaces, it agrees with the cover definition.
  - It is used silently in the example of ℝ, via Heine–Borel for [x−r/2, x+r/2].
- Proof of Lemma 1.7: "$K$ のうち $F$ に属さない点も覆われるので、これは $K$ の開被覆になる。" This is correct. I checked that the final step (removing X∖F) really needs only K∩F ⊆ F.
- The text after Lemma 1.7 ("特に、…") is correct. I cannot see where it is used in this chapter.

**1.4 Hausdorff spaces** (hard point: Theorem 1.8; I checked every step)
- "もし $z\in V\cap K$ ならば、…一方で $z\in V_y$ でもあり、" (minor)
  - It does not say why z ∈ V_y. The reason is V = ⋂_{y∈S} V_y ⊆ V_y.
- "これらの和集合が $X\setminus K$ なので、$K$ は閉じている。" (minor)
  - It does not say that the union is open by the union axiom. Also "これら" is not named. It means the open sets V_x, one for each x ∈ X∖K.
  - The edge case K = ∅ works because V = X in that case.
- The example on {0,1} is correct and well chosen. I checked the topology axioms and the claims that 0 has only X as an open neighborhood, that {1} is compact, and that {1} is not closed.

**1.5 Local compactness** (checked the ℝ example and Lemmas 1.10–1.11)
- "$x$ の近傍に含まれる開区間 $(x-r,x+r)$ を取ると、閉区間 $[x-r/2,x+r/2]$ がその中に収まる $x$ のコンパクト近傍になる。" (minor)
  - The sentence is written "x の近傍 N に含まれる開区間" without naming N.
  - The reader must supply three things: that [x−r/2, x+r/2] contains the open interval (x−r/2, x+r/2), that it is compact, and that it lies inside N.
- Proof of Theorem 1.11: "選んだ内部 $\operatorname{int} C_x$ の和集合は開いており、$K$ を含み、$L$ に含まれる。よって $K\subseteq\operatorname{int} L$ である。" (minor)
  - The reason is that int L is the union of all open subsets of L. This is not stated, though it follows from the definition given earlier.
- Theorem 1.12 statement (slows the reader): "集合族 $(L_i)_{i\in I}$ が存在し、各 $i\in J$ について…"
  - The family is indexed by all of I, but the conditions are imposed only on i ∈ J.
  - It would be clearer to index by J.
- Theorem 1.12 proof: "これらをもとの被覆の添字ごとにまとめる。" (minor)
  - It is vague at this point, and the definition of L_i follows only two sentences later.
  - L_i = ∅ for i ∉ J is left implicit.
  - The use of Theorem 1.8 (K is closed) and Lemma 1.7 is correctly justified.

**1.6 Continuous maps and products** (hard point: the proof of Proposition 1.14; I checked each paragraph)
- "これは距離空間での連続性の、開集合を使った特徴づけである。" (minor)
  - The reader may know this characterization, or may not. It is not proved, and the definition of continuity on general spaces rests on it.
- "ここで「最も粗い」とは、両方の射影が連続になるどの位相にも含まれるという意味である。" This is clear enough.
  - But the reader has to think of a topology as a subfamily of the power set, ordered by inclusion.
  - This is not said explicitly.
- Proof of Prop 1.14, first paragraph (minor): "これらの共通部分 $U\times V$ も開いている。"
  - The identity U×V = (U×Y) ∩ (X×V) is not written. It is easy.
- Proof of Prop 1.14, second paragraph (slows the reader): "二つの和集合の共通部分は、それぞれから一つずつ取った開長方形の共通部分をすべて集めた和集合になる。"
  - This is the distributive law for unions and intersections of sets. It is correct, but it is stated without any hint of why.
- Proof of Prop 1.14, third paragraph (minor): "最初の段落で示した包含関係から、この位相が直積位相である。"
  - The logic is right, but the two facts used are not named. The new topology T₀ makes both projections continuous, and every such topology contains T₀. Together these say that T₀ is the coarsest.

## 2. Japanese that is hard to read

- "距離空間の開集合をいくつ集めても、その和集合は開いている。" "いくつ集めても" conveys arbitrary many only loosely. "任意個の開集合の和集合は開いている" would be unambiguous. Minor.
- "こうした性質を公理とし、どの集合を開とするかを直接指定する。" The sentence is awkward. Its meaning is: turn these properties into axioms and specify the open sets themselves.
- "開被覆に沿って" in the intro. The usage is not standard Japanese mathematical writing.
- "開長方形の和集合をいくつ集めて和を取っても、開長方形の和集合である。" Two "和" (集めて/和を取っても) in one phrase. The union of any family of such unions is a union of open rectangles, and the sentence should say that.
- "開長方形" is the name of the product-space rectangle. It is understandable, but 基本開集合 or 開矩形 is more common. Minor.
- "それを $x$ の **コンパクト近傍** という" and "$x$ の近傍がコンパクトである" are fine.
- Elsewhere the Japanese is natural and uses standard mathematical wording (開いている, 閉じている, 有限部分被覆).

## 3. Passages the reader does not need

- Both "Lean の…" remarks (after Definition 1.3 and after Definition 1.9). They use フィルター, 宇宙, 近傍フィルター and names like `Haar.mem_nhds_iff_open_subset`, none of which this reader has. They should be removed or moved to a notes section outside the text the reader follows.
- The paragraph after Lemma 1.7 ("特に、…") is not used in this chapter. It is harmless but could be dropped unless a later chapter cites it.

## 4. Mathematical errors

None found. I checked all definitions and all proofs, including the edge cases K = ∅ and J = ∅.

## Sections that read well

- **1.1 (open sets) and 1.2 (neighborhoods and interior):** read well. The only difficulty is the empty-union convention.
- **1.3 (compact sets):** Lemmas 1.4–1.7 are short and complete. I checked the finite-union induction and the "add X∖F to the cover" trick.
- **1.4 (Hausdorff, Theorem 1.8):** the proof is standard and complete. The {0,1} example is good.
- **1.5 (local compactness, Lemma 1.10, Theorem 1.11, Theorem 1.12):** correct.
- **1.6 (continuous maps and products):** Lemma 1.13 is clean. Proposition 1.14 is correct, and I checked each paragraph.
