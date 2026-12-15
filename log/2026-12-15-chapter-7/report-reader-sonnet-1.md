# Chapter 7 review

I found no mathematical errors. I checked each step of the proofs against the earlier chapters and the hypotheses of the lemmas they cite, and found no missing hypothesis and no wrong inequality. The remaining findings are small.

## 1. Places where the reader may not follow

**Section 7.1 (被覆数): reads well.**
- Hard spot: whether N(K,U) is well defined, and the case analysis in Prop 7.3.
- Checked: Def 7.1 is defined only when a finite cover exists. Lemma 7.2 supplies that via Thm 5.8 and the well-ordering of ℕ.
- Checked: Prop 7.3 items 1–4. Item 2 covers both directions via g⁻¹. Item 4's S, T, F count is correct, and S∩T=∅ uses the hypothesis correctly.
- Checked: Prop 7.4, where the product cover has at most |F||H| elements. The example N([0,2],(-1,1))=2 is correct.

Findings in this section:
- **Minor.** "$F$ を添字とする左移動"、"被覆に使える添字の個数の集合"
  - Here F is a subset of G, and its elements are group elements used as "添字".
  - The reader who has just met 添字集合 I in chapter 1 may briefly wonder what the index set is.
  - It would read more cleanly as "F の元 g による gU".
- **Minor.** Prop 7.4 uses N(K,L) with L in the role of "U".
  - Def 7.1 is stated for arbitrary subsets K, U, and Lemma 7.2 for "U の内部は空でない", so the use is justified.
  - The proof writes only "補題 7.2 により", and the reader has to notice that L plays U.

**Section 7.2 (正規化): reads well.**
- Hard spot: why N(K₀,U)>0, and why the bound does not depend on U.
- Checked: Lemma 7.6 applies Prop 7.4 with L=K₀. It needs the interior of both K₀ and U to be nonempty, and both hold. Dividing by N(K₀,U)>0 is fine. The example values 1/2 and 1 are correct.

Findings in this section:
- **Minor.** "K₀ も空でないから、補題 7.2 により $N(K_0,U)>0$ である"
  - The reason K₀ is nonempty is not stated. It is that the interior of K₀ is nonempty.
  - The implication "N=0 ⇔ K=∅" is in Lemma 7.2, so only a half-step is left out.

**Section 7.3 (集積値から内容を作る): the hardest section. It reads well, but there are slow spots.**
- Hard spot: the transfer argument that carries inequalities and equalities over to h.
- Checked: the finite intersection property of 𝒯. It uses W=⋂V_j, symmetry of W, and the empty case W=G. All correct.
- Checked: the application of Thm 4.6 with b_K=N(K,K₀).
- Checked: the transfer argument. It gives ε=(A−B)/2, error ε/2 per coordinate, and the chain A<A_U+ε≤B_U+ε<B+2ε=A. The arithmetic is correct and it covers all the cases used (constant, single value, sum of two values).
- Checked: h(∅)=0 and h(K₀)=1. Monotonicity, subadditivity and invariance are carried over correctly.
- Checked: the final disjoint case. Thm 5.14 gives V, and Prop 7.3 item 4 then holds on all of T_V. The coordinates used are K∪L, K and L.

Findings in this section:
- **Slows the reader.** "$A_U,B_U$ はそれぞれ、定数、一つの値 $f_U(K)$、または二つの値の和 $f_U(K)+f_U(L)$ のいずれかとする。それぞれの式で $f_U$ を $h$ に置き換えた値を $A,B$ とする。"
  - This is an abstract claim introduced before any use. The reader does not yet know which instances will be needed.
  - "定数" is not obviously covered by "f_U を h に置き換えた", since a constant contains no f_U. The text means A=A_U for a constant, but does not say so.
  - It would be easier to follow if the instances were listed first (f_U(K)≤f_U(L), f_U(gK)=f_U(K), and so on), or at least if "定数なら A=A_U" were added.
- **Minor.** "補題 7.6 により、座標 $K$ の上界 $N(K,K_0)$ は $U$ によらない。"
  - "座標 K" calls a compact set a coordinate. This is consistent with J being the set of compact sets, but it is odd on first reading.
  - A reader who skimmed "座標の集合 $J$ を $G$ のコンパクト集合全体とする" will stumble.
- **Minor.** The sentence "特に $G\in I$ であり、$T_G=I$ である。" sits inside the finite intersection paragraph.
  - It is needed later ("すべての $U\in T_G$ で成り立つ"), but the reader does not know that at this point.
- **Minor.** In "$G$ は開集合で $1$ とすべての逆元を含む" the intended meaning is "G は 1 を含み、逆元を取る操作で閉じている". It is understandable but loose.

## 2. Hard-to-read Japanese

- "命題 7.3 の各式を共通の正の分母 $N(K_0,U)$ で割ると、不等号の向きは保たれ、和を割った値は割った値の和になる。"
  - "和を割った値は割った値の和" is awkward.
  - Better: "和 N(K,U)+N(L,U) を割った値は、それぞれを割った値の和に等しい".
- "それを基準に選んだコンパクト集合に必要な個数で割る" (intro)
  - This is a long compound modifier that is hard to parse. It could be split in two sentences.
- "基準にした集合の内容は $1$ なので、そこでの測度の値も $1$ 以上になる。"
  - "そこでの" is vague. It could say "基準にした集合 K₀ での測度の値は 1 以上になる".
  - The claim comes from h(K)≤μ(K) in Thm 6.9, which the reader sees only in chapter 6. It is fine as a preview.
- The terminology is consistent with earlier chapters (被覆数, 左不変, 集積値). I found no 直訳 phrasing such as "読み".

## 3. Passages the reader does not need

- The last sentence of the chapter intro ("基準にした集合の内容は $1$ なので…") is only a forward pointer. It is harmless, and it motivates the normalization.
- The second paragraph of 7.2 ("近傍 $U$ を小さくすると…") is motivation. It helps the reader and is short.
- Nothing else is repeated or ornamental.

## 4. Mathematical errors

None found. Specifically checked:
- Def 7.1, Lemma 7.2 and Prop 7.3–7.4.
- Lemma 7.6.
- Thm 7.8: the finite intersection property, the hypotheses of Thm 4.6, the transfer argument, and the use of Thm 5.14 with Prop 7.3 item 4.

All hypotheses of the cited results are met. Thm 7.8 needs the Hausdorff assumption (for Thm 5.14), and the statement includes it.
