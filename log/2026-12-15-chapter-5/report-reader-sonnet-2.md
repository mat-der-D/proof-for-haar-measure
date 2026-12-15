# Report on chapter 5

I found no mathematical errors and no step that blocks the proofs. The findings are three places that slow the reader and some phrasing and trimming points.

## Section by section

- **群と位相群**: The hardest point was whether uniqueness of identity and inverse, and $(ab)^{-1}=b^{-1}a^{-1}$, are fully justified. I checked them. The step $b=b1$ is silent, but it is trivial. The ℝ example also checks out: the product-topology argument via 補題 1.14 works, and the reduction to open intervals is covered by the reader's metric-space background.
- **左移動と積**: I checked the example $A+B=(-1,2)$, including both endpoints, and the proofs of 5.3, 5.4, 5.6 and 5.7. In 5.4, the rectangle $A\times B$ around $(g,x)$ and the use of 補題 1.2 are correct. In 5.6 the argument is 5.3 plus 5.4 applied to $g^{-1}$. In 5.7 the reader needs 補題 1.8 from chapter 1, and chapter 1 supplies it.
- **有限個の左移動による被覆**: I checked 5.8 and 5.9, including $x=(xv^{-1})v$, the empty cases, and finite subcover of an index family ($F\subseteq G$, $c_i\in K$). Both are fine.
- **単位元の近傍と集合の積**: I checked 5.11, 5.12 and 5.13 in detail.
  - $S=A\cap B$ and $V=S\cap\iota^{-1}(S)$ give a symmetric neighbourhood, and $1^{-1}=1$ is established earlier.
  - In 5.12, $F=\varnothing$ is handled, and $kv\in A_xB_x$ is correct.
  - In 5.13, $(k^{-1}w^{-1})^{-1}=wk$ is correct.
- **二つのコンパクト集合に届かない条件**: I checked 5.14. It uses 定理 1.9, 5.12 and 5.11 in the right order, and $k(u^{-1}v)=\ell$ is correct. The only problem is the wording of the statement (see below).
- **正則左 Haar 測度**: I checked the remark on $\mu(gA)=\mu(A)$ in both directions, including $L_g^{-1}(A)=g^{-1}A$. I also checked the finite-group example. It reads well.

## 1. Places where the reader cannot follow

1. **「写像の行き先の各点に、もとの点がちょうど一つ対応するとき、その写像を全単射という」** (slows the reader)
   - 「行き先」 is not a term a mathematics student uses (値域 and 終域 are). 全単射 is defined here only informally.
   - The reader needs 単射 and 全射, or at least a precise statement such as 「各点にちょうど一つの元が写る」.
   - The finite-group example later relies on this: **「$L_g$ は全単射なので、$A$ の各点に $L_g^{-1}(A)$ の元がちょうど一つ対応する」**. The missing statement is that $L_g$ restricts to a bijection $L_g^{-1}(A)\to A$, so the two sets have the same number of elements.

2. **Definition 5.5 「元 $g\in G$ による左移動の同相写像は $L_g$ であり、その逆写像は $L_{g^{-1}}$ である」** (minor)
   - This is a statement (that $L_g$ is a homeomorphism), not a definition. It also gives the reader no cue that 同相写像 is never used again. See also point 3 below.

3. **Definition 5.1 「$L_g$ による $A$ の像を左移動 $gA$ と書く」** (minor)
   - Earlier in the chapter, the map $L_g$ is called 「左移動」 (**「$g$ による左移動」**). Here the set $gA$ is also called 「左移動」. Two objects share one name.

4. **Finite-group example, 「互いに素な集合の列では空でない項は有限個であり…和集合の元の個数は各項の元の個数の和になり」** (minor)
   - The reader must see that the series, which has only finitely many nonzero terms, equals the finite sum. That is 補題 2.4, which is not cited.
   - Likewise 「$A$ を含む開集合の値は $\mu(A)$ 以上」 and 「$O$ に含まれるコンパクト集合の値は $\mu(O)$ 以下」 need 補題 2.18, which is not cited.
   - It is also not stated that the Borel σ-加法族 is the family of all subsets, because every subset is open. The reader can supply this.
   - 「$\mu(\{1\})=1$ であり」 is meant to give "not the zero measure" (condition 1), but this is not said.

5. **Example for ℝ, 「開集合は開区間の和集合だから、その逆像も開集合である」, and the translation remark 「どちらも開区間の逆像が開区間なので連続」** (minor)
   - The reader must supply that a preimage of a union is the union of preimages. The reader can do this.

## 2. Japanese that is hard to read

1. **Theorem 5.14: 「$gU$ は $K$ と $L$ の両方に同時には交わらない」** (slows the reader)
   - In Japanese this can mean "meets neither", or "does not meet both". The proof shows the second meaning.
   - Better: 「$gU$ は $K$ と $L$ の少なくとも一方とは交わらない」.

2. **Section title 「一つの左移動が二つのコンパクト集合に届かない条件」, and the section opening 「両方には届かない」, 「左移動に使う集合が十分小さければ、一つの左移動で両方に点を取ることはできない」** (minor)
   - 「届かない」 is metaphorical. 「左移動に使う集合」 does not say what it refers to (it means $U$ in $gU$).
   - Better: 「$gU$ が $K$ と $L$ の両方と交わることはない」.

3. **「写像の行き先」, 「行き先からもとの点に戻す写像」** (minor)
   - Not standard. Use 終域, or 「$Y$ の各点」, and 「逆写像」.

4. **「位相を備えた群で、開集合 $V$ が…」 (Def. 5.10)** (minor)
   - 位相群 is meant and is already defined. Say 「位相群 $G$ の開集合 $V$ が…」.

5. **「開集合を移した先でも開集合として扱うには、元に戻す写像の連続性も使う」** (minor)
   - Vague. The actual use is $gU=L_{g^{-1}}^{-1}(U)$.

6. **「第8章では、開集合に収まるようにコンパクト集合へ左から掛ける元も選ぶ」** (minor)
   - Hard to parse. It means that for $WK\subseteq O$ to hold, the multiplier $W$ is chosen.

7. **「V の内部に一点でもあれば」 (before 5.8)** (minor)
   - 「内部が空でなければ」 is more natural.

## 3. Passages the reader does not need

- The paragraph introducing 全単射, 逆写像 and 同相写像, together with Definition 5.5.
  - The only later use is Lemma 5.6, and that proof needs only 5.3 and 5.4 applied to $g^{-1}$ (5.6 itself cites 5.5, but 5.4 would do).
  - Cutting this paragraph also removes the unclear 全単射 definition above.
- Lemma 5.7 is not used within this chapter, and the chapter does not say where it is used.
  - It is still fine if later chapters use it.

## 4. Mathematical errors

None found. I checked the group identities, 5.3 to 5.14, the two directions of the invariance remark, and the finite-group example.
