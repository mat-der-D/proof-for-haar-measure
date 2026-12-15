# Review of chapter 3 (外測度と Carathéodory の判定法)

I found no mathematical errors and no step that blocks the proof. I checked every proof line by line. The findings below are minor or slow-the-reader issues.

## Intro (chapter opening)

Hardest part: seeing the plan and how it ties to chapter 6.

- "第6章では、開集合を使って、Borel 集合を含むすべての部分集合に値を与える。" *(slows the reader)*
  - "Borel 集合を含む" can be parsed as "a family of sets containing the Borel sets". What is meant is that the outer measure is defined on all subsets of $X$.
  - At this point the reader does not know what "値を与える" produces: an outer measure, not a measure.
  - Suggested wording: "開集合を使って、$X$ のすべての部分集合に値を与える外測度を作る。"
- "一つの集合を境にして任意の集合を二つに分けたとき" is understandable, but "境にして" is vague. It is clearer after Def. 3.3.
- The intro says Borel measure requires "Borel 集合の互いに素な列について可算加法性を示す必要がある". The chapter then avoids this by a general route. That is fine, but the sentence reads as if the chapter will prove it directly. *(minor)*

## 3.1 外測度

Hardest: Def. 3.1 only asks for subadditivity on disjoint sequences. I checked that Lemma 3.2 upgrades this.

- Def. 3.1 and Lemma 3.2 are correct.
- The paragraph "三つ目の不等式は、集合が重なっていても成り立つ。…" gives the proof idea before the lemma that proves it, so the same content appears twice. One of the two could go. *(minor, repetition)*
- Lemma 3.2 proof:
  - The disjointness of the $B_i$, the equality $\bigcup B_i=\bigcup A_i$, and the use of Lemma 2.2 all check out.
  - The reader must supply $m(B_i)\le m(A_i)$ from monotonicity of $m$. This is stated ("各 $i$ について $m(B_i)\le m(A_i)$ なので") and is fine.

## 3.2 集合を二つに分ける条件

Hardest: the phrase "外測度 $m$ に関して可測" collides with chapter 2's "可測集合".

- In chapter 2, "可測集合" means an element of a σ-加法族. Here "$m$ に関して可測" is a different, defined notion until Thm 3.6 connects them. The text never says the two are different at this point. *(slows the reader; a one-line note would fix it)*
- Example after Def. 3.3:
  - I checked monotonicity, countable subadditivity, the computation $1+1=2\ne1$, and the case $A=X$. All are correct.
  - The text proves subadditivity for arbitrary sequences, which is stronger than Def. 3.1 needs. This is harmless.
  - "これは単調である" is unjustified but obvious.
- Lemma 3.4 proof: correct. It uses Lemma 3.2 with $m(\varnothing)=0$ and Lemma 2.4 with $J=\{0,1\}$. The reader must infer $J=\{0,1\}$, which is minor.

## 3.3 互いに素な集合の和集合

Hardest: Lemma 3.5, with its induction on $R_n$, the sup step, and reusing (1) with $E\cap S$.

- The induction: $R_n\cap A_n=E\cap A_n$ and $R_n\setminus A_n=R_{n+1}$ are explained, and applying measurability of $A_n$ to $R_n$ is right. No subtraction is used, so $\infty$ causes no problem.
- The step to (1): the use of Lemma 2.5 needs the index set $\mathbb N$ to be nonempty. This is not mentioned. *(minor)*
- Reuse of (1) with $E\cap S$: "（1）で残りの部分の値が $0$ になるよう、$E$ の代わりに $E\cap S$ を入れる。" This works only because (1) was derived for an arbitrary $E$. The text says "任意の $E$ を取る" at the start but does not remind the reader here. *(minor)*
- The sentence "最初の $n$ 個の集合で切り分け、残った部分の値を含む等式を作ってから、$n$ にわたる上限を取る。" before the lemma is vague, but the proof is clear.
- The symbol $S$ here means $\bigcup A_i$. In Thm 3.6 $\mathcal S$ is the σ-加法族, and in the proof of 3.6 Lemma 3.5 is applied with a different $S$. The font difference helps, but the reader may stumble. *(minor)*

## 3.4 σ-加法族と測度

Hardest: Thm 3.6 (intersection, then union) and Thm 3.7.

- Statement of Thm 3.6 *(slows the reader)*:
  - "任意の $A\subseteq X$ について、$A\in\mathcal S$ であることと、$A$ が $m$ に関して可測であることは同値である。" is a roundabout way of saying "the family of $m$-measurable sets is a σ-加法族".
  - The proof starts with "$m$ に関して可測な集合をすべて集めた族を $\mathcal S$ とする", so the equivalence is true by definition. The statement hides the real content.
- Proof of Thm 3.6:
  - The complement case, the intersection case, and the identity $E\setminus(A\cap B)=((E\cap A)\setminus B)\cup(E\setminus A)$ all check out. The final inequality uses associativity of addition, which is available from chapter 2.
  - The union step ($A\cup B=(A^c\cap B^c)^c$, $F_n$, $B_n=A_n\cap F_n^c$) is correct.
  - "各点の割り当て先は一つなので、列 $(B_n)$ は互いに素であり" is a bit quick. The explicit argument is the one used in Lemma 3.2: for $i<j$, $B_j$ avoids $A_i\supseteq B_i$. *(minor)*
- Proof of Thm 3.7:
  - The use of Lemma 3.5 with $E=S$ is correct, since $S\cap S=S$ and $S\cap A_i=A_i$.
  - The symbol $\mathcal T$ was used for a topology in chapter 1. The reader may briefly confuse the two. *(minor)*
- Final paragraph: correct. It is the only place that explains why the chapter is needed. It uses Thm 2.12 and Thm 3.7 properly, and I found nothing to cut.

## Japanese readability

- "切り分ける" / "切り分け" is used for $m(E)=m(E\cap A)+m(E\setminus A)$. It is understandable but informal. "分ける" or "分割する" is the usual mathematical wording. *(minor)*
- "仮定より" (Thm 3.7) and "仮定により" (elsewhere) are inconsistent. *(trivial)*
- The sentences are otherwise short and parseable, and the vocabulary matches chapters 1 and 2.

## Passages the reader does not need

- The paragraph before Lemma 3.2 duplicates the first lines of the proof.
- The Lean remark for Thm 3.7 is skippable by design.

## Things the earlier chapters do not supply

- None are missing. Every external fact used is in chapter 2: Lemma 2.2, 2.3, 2.4, 2.5, Thm 2.1, Def. 2.7, Thm 2.12, Def. 2.16.

## Overall

The chapter reads well. The proofs are complete for the stated reader. The main improvements are:
1. Mention the clash between "可測集合" and "$m$ に関して可測".
2. Restate Thm 3.6 as "the $m$-measurable sets form a σ-加法族".
3. Tighten the intro sentence about "Borel 集合を含むすべての部分集合".
