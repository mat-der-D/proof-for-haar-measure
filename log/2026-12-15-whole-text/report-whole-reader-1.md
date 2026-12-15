# Whole-book report

I found no mathematical errors and nothing that blocks the reader. I traced every cited result against what the citing step needs, and I rechecked the main arguments: 1.13→6.4, 3.4→3.6, 4.5→4.6, 5.x→7.8, 8.1→8.3→8.4→9.2, and the 5.15↔6.9 correspondence. Everything that matters below slows the reader or is minor.

## 1. Across chapters

**No citation gaps.** The spots most likely to hide one all hold:
- 1.13 gives exactly what 6.4 uses: `L_i ⊆ K∩U_i` and `K=⋃_{i∈J}L_i`.
- 5.14's conclusion matches the hypothesis of 7.3(4) word for word.
- 5.13 correctly reduces to 5.12 via `ι`.
- Every use of 2.5 has a nonempty index set (ℕ in 3.5, and the compact sets include ∅ in 6.8).
- 2.6 is only ever applied with a finite positive scalar, and the `μ(K)=0` and `a=0` cases are split off.
- 9.1 maps 6.9(2–4) onto 5.15(3–5) explicitly, which is needed because the numbering differs.

**Findings (all minor to slows):**

1. **(slows) Notation `T_G` in 7.8.** The proof takes the open neighbourhood `V` to be the whole group, and writes it `G`: 「単位元の対称な開近傍 $G$ については $T_G=I$ である。」 Here `G` is an element of `I`, but it reads as if `T_G` depended on the group. Write `T_V` with `V=G`, or just say "`V=G`".

2. **(minor) Letters reused with different meanings.**
   - `𝒯` is a topology in ch.1, a σ-algebra in 3.7, and a family of index sets in ch.4. `T` is a neighbourhood in 5.14 and 8.4, a set `T_V` in ch.7, and `T_i=c_iW` in 8.3.
   - `J` is a finite index set (1.6, 6.4), the coordinate set (ch.4), the set of compact sets (7.8), and a compact set (6.8, 6.9).
   - `m` is the multiplication in ch.5 and the outer measure in ch.3, though ch.6 switches to `m^*`.
   - `b(U)` in ch.6 is a function, while `b∈[0,∞]` in 8.1 is a constant. 8.3 then sets `b=μ(V)`.

3. **(minor) Two forms of "左不変".** Def 5.15(2) is `μ(L_g^{-1}(A))=μ(A)`, while Def 7.7 is `h(gK)=h(K)`. The text after 5.15 shows `μ(gA)=μ(A)` is equivalent. A sentence in 7.7 saying it is the same notion would help.

4. **(minor) Definition 5.5 and the 同相写像 paragraph are never used.** 5.6 goes through 5.3 and 5.4 directly. The reader will wonder where the homeomorphism is needed: 「位相空間の間の全単射で、写像とその逆写像がともに連続であるものを **同相写像** という。」

5. **(minor) Labels do not track weight.**
   - 定義 6.6 is a claim with a proof (「…定義 3.1 の三つの条件を満たす。」), so it should be a lemma.
   - 定理 2.12 is a one-line consequence of the definition, while the key estimate 8.3 is only a 命題.
   - Sequences are indexed from 1 in 1.9, 1.12, 1.13 and 4.1, and from 0 in 5.9, ch.7 and ch.8.

6. **(minor) The ch.2 roadmap for 2.5 and 2.6 is incomplete.** 「第3章では、最初の $n$ 個の集合の値の和に、残りに対する一定の値を加えてから上限を取る。第8章と第9章では、…」 misses 2.5's two uses in 6.8 and 2.6's use in the scalar-multiple measure inside ch.2.

## 2. The line of the argument

- **(slows) There is no overview of the whole proof.** The first place the structure appears is ch.9's two sentences: 「定理 7.8 で得た左不変な内容から、正則左 Haar 測度を作る。次に、定理 8.4 のコンパクト集合上の等式を使い、…」 A reader meets ch.4 (Zorn, maximal families) without knowing it is for ch.7. They also meet ch.6 (content → measure) before seeing where the content comes from. Each chapter's own intro does name its consumer, which helps. A short plan in ch.1 would help more: content from covering numbers (4, 5, 7) → measure (2, 3, 6) → comparison (8) → 9.

- **(slows) Ch.1's opening paragraph is unreadable at that point.** 「その族から有限個を選び、選んだ各開集合と $K$ の共通部分にコンパクト集合を一つずつ取って、$K$ を覆う方法を示す。」 It uses "コンパクト" and "覆う" before they are defined, and it is a preview of 1.13 rather than an opening.

- **(slows) Ch.8 builds "長方形" without saying why.** The text sets up 「可測集合 $E\subseteq X$ と $F\subseteq Y$ の直積 $E\times F$ を **長方形** という。」 No product measure is ever constructed. 8.1 only uses the sections `S_y` as bookkeeping, and the rectangles drop out of its statement. A reader who has heard of Fubini will look for a product measure. One sentence saying that 8.1 is a finite substitute for Fubini would remove the confusion.

- Ch.9's intro is accurate but very thin. Everything else the chapter intros promise, they deliver.

## 3. Steps that are hard to follow

- **(slows) 7.8, the transfer lemma.** 「二つの式 $A_U,B_U$ はそれぞれ、定数、一つの値 $f_U(K)$、または二つの値の和 $f_U(K)+f_U(L)$ のいずれかとする。」 The argument is correct (`A<A_U+ε≤B_U+ε<B+2ε=A`). But it is a general lemma buried inside the proof, applied afterward to six different cases. Stating it first as a separate claim, then listing the cases, would make it much easier to follow.

- **(slows) 8.4, the infimum step.** 「最初の下限と $\nu(O)$ 倍を入れ替えるには、$\nu(O)$ が有限であればよい。」 "最初の下限" is not yet identified, and the order of operations actually used later is "fix `C`, vary `D`, then vary `C`". The paragraph is correct but its preview misleads.

- **(minor) 7.1 intro.** 「ある有限集合 $F\subseteq G$ の元 $g$ による左移動 $gU$ で覆える。このとき、$g$ が各左移動の添字である。」 This says in a roundabout way that `F` is the index set.

- **(minor) 7.5.** 「$K_0$ は空でない内部を含むから」 should be "`K_0` の内部は空でないから".

- **(minor) 6.8, last line.** 「右辺の下限 $m^*(A)$ も左辺以上である」 is correct but easy to read backwards. Say "左辺は $m^*(A)$ 以下".

## 4. Japanese that is hard to read

- Chapters 1, 5 and 7 open with long chains of forward references ("第6章で…第6章と第8章では…"). Chapters 2–4 are plainer. This is a style difference between chapters rather than an error.
- The same sentence frame, "〜により…を使う / 〜を適用する", often drops what is applied to what. Examples are 3.5 and 6.5. It is always recoverable, but you have to do the work.
- Proofs in ch.7 and ch.8 are noticeably more compressed than those in ch.1 and ch.2.
- Terminology is consistent across chapters. I found no case of the same concept under two Japanese names, apart from the informal 「互いに交わらない」 (ch.1, intros) against the defined 「互いに素」 (ch.2 on), which is harmless.

## 5. What reads well

- Ch.1 is self-contained and paced for this reader.
- Ch.2's treatment of `[0,∞]`, including the `0·∞=0` convention, is complete enough that later "the order doesn't matter" steps need no further justification.
- Ch.3 and ch.4 are clear step by step.
- The ch.5 examples (ℝ under addition, the finite group) calibrate the abstractions well.
