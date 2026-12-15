# Review of chapter 9

I found no mathematical errors and nothing that blocks the proofs. I traced every cross-reference against chapters 1–8 and each one resolves, so the findings below are all minor.

## 1. Places where the reader may not follow

**Intro / 9.1 setup.** The hard part here was whether the earlier results are available in the right generality.
- 補題 1.11 needs local compactness.
- 定理 7.8 needs a Hausdorff group and a compact set with nonempty interior.
- 定理 6.9 needs a locally compact Hausdorff space.

All three hypotheses are met by "局所コンパクトな Hausdorff 位相群". The step "$L$ の内部は空でないので、定理 7.8 により" is justified, since $1\in\operatorname{int}L$. No problem.

**9.1, the invariance of $b$.** I checked the bijection between compact subsets of $B$ and of $gB$.
- Quoted: 「逆に、$gB$ に含まれるコンパクト集合 $J$ に対し、同じ補題により $g^{-1}J$ はコンパクトであり、$B$ に含まれる。」
- The inclusion $g^{-1}J\subseteq B$ needs $g^{-1}(gB)=B$, which uses associativity and $g^{-1}g=1$. This is not written out.
- Severity: minor. It is a one-line check, but this reader has only just met 集合の積.

**9.1, the symbol $L$.** In the same proof $L$ is the compact set (「$\mu(L)\ge h(L)=1$」), and $L_g$ is the left-translation map (「$L_g^{-1}(A)$」).
- Chapter 5 introduced $L_g$, so the reader meets the two uses of "L" within a few lines.
- Severity: slows the reader briefly. Renaming the compact set (for example to $C$ or $K_1$) would remove it. In 9.2 the same $L$ is the compact set, but $L_g$ does not appear there, so it is fine.

**9.1, the identity $L_g^{-1}(A)=g^{-1}A$.** The text says 「補題 5.3 により、$L_g^{-1}(A)=g^{-1}A$ である。」
- Lemma 5.3 is stated as $gA=L_{g^{-1}}^{-1}(A)$. Getting the text's form needs substituting $g^{-1}$ for $g$ and using $(g^{-1})^{-1}=g$.
- The reader can do this, and chapter 5 does it explicitly after 定義 5.15. Here it is left implicit.
- Severity: minor.

**9.1, 「この二つの対応も互いに逆である」.** The sentence follows 「逆に、$g^{-1}A$ を含む開集合 $V$ に…」. The two correspondences are $U\mapsto g^{-1}U$ and $V\mapsto gV$. It reads clearly enough, but they are never named, so "二つの対応" has to be matched by the reader. Minor.

**9.2, the infimum step.** In the display for $\nu(A)$, the second equality is $\nu(U)=c\mu(U)$ for open $U$.
- This is exactly what the previous paragraph proved, but the text only says 「同様に」 and does not say that the second line uses it.
- Severity: minor. The reader will see it, but a short 「開集合では $\nu(U)=c\mu(U)$ だから」 would remove the doubt.

**9.2, the final identification.** 「Borel 測度として等しい」 relies on the sentence in chapter 2: 「同じ σ-加法族上の二つの測度は、各可測集合に対する値が等しければ等しい」. This is supplied, and $c\mu$ is a measure by chapter 2. No gap.

## 2. Hard-to-read Japanese

- 「上限を取る値の族は同じであり」: the two sups are indexed by different sets (compact $K\subseteq B$ versus compact $J\subseteq gB$) but run over the same set of values. "値の族" is slightly off for this. "値の集まりは同じ" is closer, but it is understandable. Minor.
- 「定義 5.1 より」: the rest of the book writes 「により」. It is only a style inconsistency.
- 「ここでは実数として計算できる」 (9.2) is fine, and in fact good: it says why dividing by $\mu(L)$ is allowed.
- 「三つ目の等号には、補題 2.6 の下限の式を使った。」: the sup case, a few lines earlier, only has the lead-in 「補題 2.6 により上限と入れ替えられる」 and no matching note. The two cases are treated unevenly. Cosmetic.
- No overlong sentences. The proofs are short and each sentence has one job.

## 3. Passages the reader does not need

- The `::: remark .lean` blocks after 定理 9.1 and 定理 9.2 contain terms such as `BorelSpace`, `ENNReal.coe_ne_top` and "非負実数型". They mean nothing to this reader. Chapter 1 says to skip these notes, so they do no harm. Nothing else in the chapter is repeated or decorative.

## 4. Mathematical errors

None found. Specifically checked:
- Every hypothesis of 定理 6.9, 補題 8.2 and 定理 8.4 is met where it is used.
- $\mu(L)\ge h(L)=1$ gives 条件 1 of 定義 5.15, and 条件 3, 4, 5 come from 6.9(2)–(4).
- $0<\rho(\operatorname{int}L)\le\rho(L)<\infty$ holds for both measures, so $c=\nu(L)/\mu(L)$ is a positive real.
- Lemma 2.6 is used only with $c$ finite and positive, as required.
- The index sets are nonempty, since $\varnothing$ is compact and $G$ is open.

## Section summaries

- **存在, invariance of $b$ and $m^*$:** the hardest part was the bijection of compact sets and open covers under $g^{\pm1}$. I checked both inclusions and the direction of 補題 5.3, and they hold.
- **存在, conclusion:** I checked that the five conditions of 定義 5.15 are all covered, and they are.
- **一意性, constant and compact sets:** the hardest part was the finiteness needed to divide in $[0,\infty]$. This is handled correctly.
- **一意性, open and Borel sets:** the hardest part was swapping $c$ with sup and inf. I checked the hypotheses of 補題 2.6, and they hold.
