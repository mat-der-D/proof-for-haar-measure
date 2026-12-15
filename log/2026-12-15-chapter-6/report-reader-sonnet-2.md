# Chapter 6 review

I found no mathematical errors, and nothing in the chapter blocks the reader. The gaps and Japanese problems below are all minor or slow-the-reader.

## 1. Places where the reader cannot follow

**Intro to 定義 6.3.** "どの開集合の値も $A$ の値の上界となるように、それらの下限を取る。"
- The direction is stated backwards. The inf is chosen so that $m^*(A)\le b(U)$ for every open $U\supseteq A$, i.e. $m^*(A)$ is a lower bound of the $b(U)$.
- A reader who parses "上界" literally has to turn the sentence around first. (Slows the reader.)

**Example after 定義 6.3, no lead-in.**
- The example gives no hint of what it illustrates, and the point appears only in the last sentence. (Slows the reader.)
- "外側から開集合で近似すると、こうしてコンパクト集合の値も大きくなることがある。" has a vague "こうして". It should say that $m^*(\{0\})=1>0=h(\{0\})$.
- "空集合の値は $0$ で、包含関係に関して単調である" is not justified. It is trivial: if $K\subseteq L$ and $K$ contains infinitely many $1/n$, so does $L$. (Minor.)
- "$b(U)=1$" shows only $b(U)\ge 1$. The bound $b(U)\le 1$ holds because $h\le 1$, but this is not stated. (Minor.)

**Proof of 命題 6.4, first paragraph.** "有限個のコンパクト集合 $(L_i)_{i\in J}$ の和集合に…"
- $J$ is used without saying what it is. It is a finite index set, later a subset of $\mathbb N$. (Minor.)

**Proof of 命題 6.5.** "もしそのような $U_i$ がなければ、$m^*(A_i)+\delta_i$ が定義 6.3 の下限を取る族の下界となり、下限より大きいことに反する。"
- The mathematics is right. The contradiction is that a lower bound exceeds the greatest lower bound, and the phrase "下限より大きいことに反する" hides this. (Slows the reader.)
- Finiteness of $m^*(A_i)$ is what makes this work, and it was established earlier, so this is fine.

**Final paragraph of 命題 6.5.**
- The detour through $t$ (average, or $S+1$ when the value is $\infty$) is correct. "$\varepsilon\to0$ とすれば $m^*\le S$" is shorter if $m^*(\bigcup A_i)$ is allowed to be $\infty$ by a one-line remark. (Minor.)

**定義 6.6.**
- A definition is followed by a `proof` block that checks the outer-measure axioms. The reader does not know at first what is being proved. (Minor.)
- The symbol $m$ is introduced as a renaming of $m^*$ and does nothing new. Lemma 6.7 and Proposition 6.8 use $m$, while Theorem 6.9 uses both $m$ and $m^*$ in one proof. The reader has to keep two names for one object. (Minor.)

**6.3 intro.** "本章では、…Borel 測度を **正則 Borel 測度** という。"
- The term is defined inside a running paragraph, not as a definition block, so it is easy to miss.
- It is never used afterwards. Theorem 6.9 lists conditions 1–4 without the name. (Minor.)

**Proof of 定理 6.9.** "そこで定理 3.7 を Borel σ-加法族に適用すると"
- This is correct. It needs "Borel ⊆ the σ-algebra of $m$-measurable sets", which the preceding sentence gives. Spelling out that this is Theorem 3.7's hypothesis would help. (Minor.)

## 2. Japanese that is hard to read

- **"候補"** in "空集合が候補に入る", "全体集合 $X$ が候補に入る", "下限の候補".
  - It stands for "a member of the family over which the sup or inf is taken". The earlier chapters never use it this way, and a student would more naturally say "上限・下限を取る族の元" or "添字に取れる".
  - (Slows the reader.)
- **"上から押さえる最小の数"** is acceptable colloquial Japanese. "最小の上界" would match chapter 2.
- **"こうして"** in "こうしてコンパクト集合の値も大きくなる" refers to nothing definite. Note also that "値が大きくなる" has no stated comparison, namely $h(\{0\})$ versus $m^*(\{0\})$.
- **"得られた上界 $S+\varepsilon=t$ に反する"** is compressed. Say "$m^*(\bigcup A_i)\le t$ に反する".
- I found no instances of the flagged words ("読み", "版", 凝った言い換え) or of long unparsable sentences.

## 3. Passages the reader does not need

- The remark "下限を取るときには、どの $A$ に対しても全体集合 $X$ が候補に入る" is never used in this chapter. The corresponding remark for the empty set is used, in 命題 6.8, for the nonempty-index condition of 補題 2.5.
- 定義 6.2 defines $b(B)$ for arbitrary $B$, but the chapter only evaluates $b$ on open sets. The generality is harmless but unused.
- The restatement "Borel 集合 $A$ を取ると、$\mu(A)=m^*(A)$ である" in the proof of 6.9 repeats item 1.

## 4. Mathematical errors

None found. I checked:
- the example's content axioms, including that value 1 forces $0\in K$ via 定理 1.9;
- the use of 定理 1.13 in 6.4;
- the ε-bookkeeping in 6.5, including the telescoping sum;
- both applications of 補題 2.5 in 6.8, where the nonempty-index requirement is met by $\varnothing$;
- the inf/sup arguments in 6.9, including $\mu(K)\le b(\operatorname{int}L)\le h(L)$.

## Section by section

- **6.1 (内容, $b$, $m^*$, example).**
  - Hardest: the example, which has no stated purpose and one unjustified bound.
  - Checked: the content axioms, the closedness argument, and that $b(U)=1$ and $m^*(\{0\})=1$.
- **6.2 可算劣加法性 (命題 6.4, 6.5, 定義 6.6, 補題 6.7).**
  - Hardest: the ε-argument at $\infty$ in 6.5. I checked it and it is correct.
  - It reads well apart from the points above.
- **6.3 開集合で分ける (命題 6.8).**
  - Hardest: two sup-then-add steps via 補題 2.5. I checked that every cited index set is nonempty, the inclusions $A\setminus U\subseteq W\setminus K$ and $K\cup J\subseteq W$, and the openness of $W\setminus K$. It reads well.
- **6.4 Borel 測度と正則性 (定理 6.9).**
  - Hardest: where $h(K)\le\mu(K)<\infty$ comes from, since 定理 1.12 is applied with $U=X$.
  - Checked: every cited lemma exists and its hypotheses hold in a locally compact Hausdorff space. All four conditions follow.
