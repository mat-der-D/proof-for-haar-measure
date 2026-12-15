# Review of chapter 6

I found no mathematical errors. Every step I checked closes, using only chapters 1–5 and the earlier parts of chapter 6. The reader is blocked nowhere. The few findings below are minor or about wording.

## 1. Places where the reader may not follow

**1a. Real values versus extended values (minor).**
- Passage: 定義 6.1 takes $h(K)$ in "非負の実数", while 定義 6.2 takes $b(B)$ "非負拡張実数の範囲で". Later steps such as $h(K)\le\sum_{i\in J}h(L_i)\le\sum_{i\in J}b(U_i)\le\sum_{i=0}^{\infty}b(U_i)$ mix the two without comment.
- What is missing: a remark that a non-negative real number is also an element of $[0,\infty]$. The chapter never says it, and the reader would guess it.

**1b. A step in 命題 6.5 with no citation (minor).**
- Passage: 「最後の不等式では、$m^*(A_i)$ の最初の $n$ 項の和が $S$ 以下であることを使った。」
- The reason is 定理 2.1: a finite partial sum is at most the supremum. This is the same fact the proof cited a few lines earlier for a single index, so it is easy to supply. The citation is simply missing.

**1c. 「正則 Borel 測度」 is defined but never used (minor).**
- Passage: 「本章では、…Borel 測度を **正則 Borel 測度** という。」
- 定理 6.9 states its four conditions explicitly and never uses the term. The reader will look for where the term is applied and not find it. It appears only in the chapter title.
- The definition sits in running prose, not in a numbered definition block.

**1d. 「こうして」 in the example after 定義 6.3 (slows the reader).**
- Passage: 「外側から開集合で近似すると、こうしてコンパクト集合の値も大きくなることがある。」
- It is unclear what 「こうして」 points to. The content is clear: $h(\{0\})=0<1=m^*(\{0\})$.
- The reader also does not learn why this matters. The point is that 定理 6.9 (2) can only assert $h(K)\le\mu(K)$, not equality. Saying so would connect the example to the theorem.

**1e. The end of 命題 6.5 is clumsy (slows the reader).**
- Passage: 「$\varepsilon=t-S$ とすると、得られた上界 $S+\varepsilon=t$ に反する。」
- It does not say what it contradicts. The intended reading is $m^*(\bigcup A_i)\le t<m^*(\bigcup A_i)$.
- The reader already knows the standard ε-argument, so the whole last paragraph could be one sentence. Because $m^*(\bigcup A_i)\le S+\varepsilon$ for every $\varepsilon>0$, we get $m^*(\bigcup A_i)\le S$.

## 2. Hard-to-read Japanese

- **「候補」 (minor).**
  - Passages: 「$U$ 自身が定義 6.3 の下限の候補なので」 (補題 6.7), 「$K$ 自身が $b(U)$ の上限の候補なので」 (定理 6.9), and 「空集合が候補に入る」 (after 定義 6.3).
  - This is a literal rendering of "candidate", and Japanese mathematics does not use it this way. Better: 「$U$ 自身が下限を取る族の元なので」.
  - The first appearance, in the sentence after 定義 6.3, is also a bit hard to take in.
- **The lead-in to 定義 6.3 (minor).**
  - Passage: 「どの開集合の値も $A$ の値の上界となるように、それらの下限を取る。」
  - The sentence is hard to parse. A reader may ask whether $m^*(A)$ is chosen so that this holds. The plain statement is that $m^*(A)$ is the greatest lower bound of the values $b(U)$.
- **The lead-in to 命題 6.8 (slows the reader).**
  - Passage: 「外側の開集合で $A$ を覆っておく。その開集合のうち $U$ に入る部分からコンパクト集合 $K$ を取れば」.
  - 「外側」 here means "an open set $W\supseteq A$". It collides with "outside $U$" in the preceding clause, 「$U$ の内と外に分ける」. Naming $W$ in this paragraph, as in the proof, would remove the ambiguity.
- **The lead-in to 命題 6.4 (minor).**
  - Passage: 「開集合の値は選んだ添字ごとに一度だけ足せばよい。」
  - It is vague. The content is that each $U_i$ contributes at most $b(U_i)$ once, which the proof shows clearly.
- **Proof environment after a definition (minor).**
  - 定義 6.6 has a `::: proof` block attached to a definition. It would read better as a proposition ("$m^*$ は外測度である") followed by a definition.

## 3. Passages the reader does not need

- 定義 6.6 renames $m^*$ as $m$, and the two symbols are then used interchangeably. 命題 6.8 uses $m$, 定理 6.9 uses both, and 補題 6.7 uses $m$. Using $m^*$ throughout would be enough.
- The sentence after 定義 6.3 about the empty set and $X$ being "candidates" is only half used. The empty set is needed in 命題 6.8. The $X$ half is never used.
- The explanation 「その上限を取れば、それらの値を上から押さえる最小の数が得られる」 before 定義 6.2 is just the definition of supremum.

## 4. Mathematical errors

None. The points I checked in detail:
- The example after 定義 6.3. Closedness of $K$ gives $0\in K$ whenever $h(K)=1$. This gives additivity on disjoint sets, and $m^*(\{0\})=1$ follows.
- Telescoping $\sum_{i<n}\delta_i=\varepsilon(1-2^{-n})$ in 命題 6.5.
- The application of 補題 2.5 in 命題 6.8. It needs a non-empty index set, and the empty set is a valid compact set in both uses.
- The inclusion $A\setminus U\subseteq W\setminus K$.
- The finiteness chain $\mu(K)\le b(\operatorname{int}L)\le h(L)<\infty$ in 定理 6.9.
- The sandwich for inner regularity.

## Section by section

- **Opening, 6.1 (コンパクト集合上の値).** The likely difficulty is that the term 「内容」 is new. The definition is clear, and the claim that all values are well defined follows from 補題 1.4 and 1.5. Only 1a applies.
- **6.2–6.3 and the example.** The likely difficulties are the sup/inf over compact sets and open sets, and the example. I checked that the example really is a content and that $m^*(\{0\})=1$. The issues are 1d and the wording in §2.
- **6.4 (命題 6.4, 6.5, 補題 6.7).** The likely difficulty is the ε-argument with extended values.
  - I checked the use of 定理 1.13 (the cover by $U_i$, one compact set per index) and the induction for finite unions.
  - I checked the choice of $U_i$ with $b(U_i)<m^*(A_i)+\delta_i$ and the $\delta_i$ sum.
  - Issues are 1b and 1e.
  - 補題 6.7 reads well.
- **6.5 (命題 6.8, 開集合で分ける).** The likely difficulty is the two-stage supremum argument. I checked every inclusion, each use of 補題 2.5, and the final inf step. The proof reads well. Only the lead-in wording in §2 applies.
- **6.6 (定理 6.9).** The likely difficulty is assembling the four conditions from earlier chapters. I checked the chain through 定理 3.6, 6.8, 2.12 and 3.7, the use of 定理 1.12 with $U=X$, and the sandwich for inner regularity. It reads well. The only issue is 1c.
