# Review of chapter 8

I found no mathematical errors. I checked every step, including the extended-real conventions (0·∞ = 0, finite coefficients, cancellation). The proofs are correct and complete at the level of detail this text uses. The findings below are about how easy the text is to follow.

## Section by section

**Intro and 有限個の長方形 (definitions and the worked example)**
- Hardest part: the new words 長方形, 断面, 分割.
- I checked the example's counts (8 pairs, and 4+3+1 = 8 from the sections u,z / v / w) and that the bound 3·4 matches b·ν(O).
- The notion is fine, but see findings 1–3.

**Lemma 8.1**
- Hardest part: the bookkeeping with D_P and the double sum.
- I checked three things:
  - The D_P partition and its set formula are correct.
  - F_i ⊆ O is used where it is needed, to put points of F_i into some D_P.
  - The interchange of sums and the case D_P = ∅ (via 0·∞ = 0) are handled.
- No gap that blocks the proof.

**Lemma 8.2**
- Read well. I checked:
  - Zero measure means a Borel set of positive value exists.
  - The sup over compact sets is positive because ∅ is compact, so the family is nonempty.
  - Theorem 5.8 applies because int U ≠ ∅.
  - Left invariance is applied with g⁻¹.

**Proposition 8.3**
- Hardest part: the construction of E_i, F_i and the inclusion S_y ⊆ yV.
- I checked:
  - Lemma 5.13 is applied to Q ⊆ V (V open).
  - Lemma 5.9 gives c_i ∈ K.
  - F_i ⊆ KV ⊆ O.
  - The computation x⁻¹y = w⁻¹q uses w⁻¹ ∈ W (symmetry), and y⁻¹x = (x⁻¹y)⁻¹ ∈ V.
  - Lemma 2.6 is applied with μ(K) finite and positive.
  - The sup over Q uses inner regularity of ν on the open set V.
- All correct.

**Theorem 8.4**
- Hardest part: passing from (1) to the equality through the inf over 𝒞(A).
- I checked:
  - V ⊆ C₀, so μ(V) and ν(V) are finite.
  - The product inequality uses monotonicity in each factor.
  - 𝒞(A) is nonempty by Theorem 1.12.
  - Both inequalities for ρ(A) = inf ρ(int C).
  - Formula (2), including a = 0.
  - The order of the two infima (C first, then D, and the reverse).
- All correct.

## 1. Places where the reader may not follow

1. **長方形 is a new notion and never used in the statements.**
   - Quote: 「$E\times F$ を **長方形** と呼び、二つの測度 $\mu,\nu$ による値の積 $\mu(E)\nu(F)$ を対応させる」
   - Chapter 1 defined 開長方形, which is open. Here 長方形 is a product of measurable sets.
   - Lemma 8.1 and the later proofs only use the numbers μ(E_i)ν(F_i) and the sets S_y. The set R and the product σ-algebra on X×Y are never needed.
   - Severity: minor, but the reader may wonder whether R must be measurable.

2. **The purpose of sections is not stated.**
   - Quote: 「積の和を見積もるため、第二成分 $y$ を固定して、長方形の和集合に入る組を調べる。」
   - The reader does not yet see why fixing y helps. "積の和" is also ambiguous; it means Σ μ(E_i)ν(F_i).
   - The motivation is only clear after Lemma 8.1.
   - Severity: slows the reader.

3. **Lemma 2.17 is stated for A_0,…,A_{n−1}, but here the index set is the set of subsets P ⊆ I.**
   - Quote: 「いずれの和集合も、選んだ添字を一つずつ並べて補題 2.17 を使える。」
   - This is legitimate (enumerate the 2ⁿ sets D_P). A student can supply it, but it is a gap in wording.
   - Severity: minor.

4. **Distributivity over finite sums and exchange of double sums in [0,∞].**
   - Chapter 2 proves a(b+c) = ab+ac for two terms. The extension to finite sums is only mentioned in passing in the 定数倍 paragraph.
   - Chapter 8 says "分配法則で積を和の中に入れる" without comment.
   - Severity: minor.

5. **Cancellation by a positive finite number is justified by pointing at a proof.**
   - Quote: 「$\mu(V)\nu(V)$ は正で有限だから、補題 2.6 の証明と同じく、その逆数を掛ければこの因子を消せる。」
   - Lemma 2.6 states a result about sup/inf, not cancellation.
   - A reader must reconstruct "x·c ≤ y·c ⇒ x ≤ y" from the sentence in that proof saying c· and (1/c)· preserve order.
   - Severity: slows the reader.

6. **The conclusion "ρ(A) = inf" is not spelled out.**
   - Quote: 「したがって $\rho(\operatorname{int} C)$ の $C\in\mathcal C(A)$ にわたる下限は、どの $B$ に対しても $\rho(B)$ 以下である。外正則性により、$A$ を含む開集合 $B$ にわたる下限は $\rho(A)$ なので、」
   - The step "inf over 𝒞(A) ≤ inf over B = ρ(A)" is implicit. Together with the earlier "ρ(A) ≤ ρ(int C)" this gives the equality, but the sentence ends before saying so.
   - Severity: minor.

7. **The reason for using int C is cryptic.**
   - Quote: 「そのときの係数を有限にするため、開集合としてコンパクト集合の内部を使う。」
   - The reader does not know "係数" refers to ν(int C) and μ(L) in the next display. The point is that outer regularity alone allows ν(O) = ∞.
   - Severity: slows the reader.

## 2. Japanese that is hard to read

- 「補題 2.6 の証明と同じく」 (see 1.5). It reads as if the lemma's proof contains the cancellation argument.
- 「積の和を見積もるため」 is a compressed phrase. 「$\sum_i\mu(E_i)\nu(F_i)$ を上から評価するため」 would be clearer.
- 「そのときの係数を有限にするため」 (see 1.7).
- The sentence in Proposition 8.3, 「$O$ も開集合なので Borel 集合であり、補題 8.1 を $b=\mu(V)$ として使える。」, sits in the middle of the S_y ⊆ yV argument, before the display where the lemma is actually applied. The reader has to hold it until the display.
- 命題 (Proposition 8.3) is a label not used in the earlier chapters, which use only 補題 and 定理. It is harmless, but it introduces a third kind of statement with no comment.

## 3. Passages the reader does not need

- 「$P$ の選び方は、$I$ の各番号を入れるかどうかで決まるので、全部で $2^n$ 通りである。」 Only finiteness of the family matters.
- 「定義 5.15 により $\mu(K)$ は有限でもある。」 in Lemma 8.2. It is not used there. The conclusion μ(K) ≤ 0 < μ(K) needs no finiteness.
- The phrase 「二つの測度 $\mu,\nu$ による値の積 $\mu(E)\nu(F)$ を対応させる」 (no function is ever defined or used).
- The Lean remarks are skippable as the text says.

## 4. Mathematical errors

None found.
