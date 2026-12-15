# Whole-book read: cross-chapter findings

I found nothing that blocks the reader and no mathematical error. I checked every numbered citation across chapters against the cited statement and verified the long arguments step by step. These were Thm 1.13, Prop 6.4/6.5/6.8, Thm 6.9, Thm 7.8, Lemma 8.1, Prop 8.3, Thm 8.4 and Thms 9.1/9.2. Everything that follows is "slows" or "minor".

## 1. Across chapters

**Citations.** All of them supply what the citing step needs. The cases I checked most closely:
- Thm 1.13 → Prop 6.4: the hypotheses (locally compact Hausdorff) and the output (`L_i ⊆ K∩U_i`, `K=⋃_{i∈J}L_i`) match.
- Thm 5.14 → Prop 7.3(4): the "at least one of K, L is missed" form is exactly what 7.3(4) assumes.
- Lemma 5.13 → Prop 8.3: it is applied with `Q ⊆ V`, as the lemma requires.
- Thm 6.9 items 2–4 ↔ Def 5.15 items 3–5: the correspondence is stated explicitly in 9.1.
- Lemma 2.6 → 8.3, 8.4 and 9.2: the "finite positive c" hypothesis is always checked.

**Notation reused with different meanings (minor).**
- `𝒯` means the topology in ch1 ("集合 $X$ の部分集合の族 $\mathcal T$ が次の条件を満たすとき、$\mathcal T$ を $X$ の **位相** という"). In 3.7 it is a σ-algebra ("集合 $X$ の外測度 $m$ と σ-加法族 $\mathcal T$"). In ch4 it is a family of index subsets ("$I$ の部分集合の族 $\mathcal T$ を取る"). Ch2 and 3.6 use `𝒮` for σ-algebras, so 3.7 breaks that convention too.
- `b` is the function `b(B)=\sup…` in ch6. In ch8 it is a scalar bound: "補題 8.1 を $b=\mu(V)$ として適用すると". Prop 8.3 therefore has `b=μ(V)` in a chapter where `b(·)` was just a function.
- `J` is a finite index set (ch1, 2, 6), the coordinate set (ch4), the set of all compact sets (7.8), and a single compact set (6.8 and 9.1: "任意のコンパクト集合 $J\subseteq W\setminus K$").
- `m` is the outer measure (ch3), the multiplication map (ch5) and `m^*` (ch6).
- "左不変" is defined for measures in 5.15 and for contents in 7.7, with separate definitions for different objects. This is fine, but one sentence saying they correspond would help.
- "開長方形" (ch1) and "長方形" (ch8) are different notions with parallel names.

**Defined but never used (minor).** Def 5.5 (同相写像) is never cited afterwards: "各 $g\in G$ に対し、左から $g$ を掛ける同相写像を、写像 $L_g\colon x\mapsto gx$ と逆写像 $L_{g^{-1}}\colon x\mapsto g^{-1}x$ の組として定める。" Lemmas 5.6 and 9.1 go through 5.3 and 5.4 directly. A reader will wonder what it is for. The Dirac measure example in ch2 is also never used, but examples are fine.

**Objects without a number (minor).** The zero measure and the constant multiple `cμ` are defined in unnumbered prose in ch2: "有限な非負実数 $c$ と測度 $\mu$ に対し、各可測集合 $A$ の値を $c\mu(A)$ とする関数を $c\mu$ と書く。" Ch9 can only cite them as "第2章で定めた定数倍 $c\mu$". They also carry a proof that `cμ` is a measure, so they should be a numbered lemma or definition.

**Borrowed definition (minor).** Ch6 defines 正則 Borel 測度 on a locally compact Hausdorff space and points to Def 5.15: "これらは定義 5.15 にある有限性と正則性の条件である。" But 5.15 is stated only for Hausdorff topological groups. Conditions 3–5 transfer verbatim, but the reader has to do the transfer.

## 2. Line of the argument

**What reads well.** Almost every chapter opens by saying which later chapter uses it (1→6, 5, 8; 2→3, 6, 8; 4→7; 5→7, 8, 9; 6→9; 7→9; 8→9). This works well. Without it, ch4 (an ultrafilter-style Zorn argument) and ch1's Thm 1.13 would feel unmotivated.

**Chapter 8 gives no strategy up front (slows).** The intro says only "二つの正則左 Haar 測度 $\mu,\nu$ をコンパクト集合の上で比べる。" §1 then starts with "二つの可測空間 $X,Y$ と、それぞれの上の測度 $\mu,\nu$ を取る。" and introduces 長方形, 断面 and 分割. Nothing says that this replaces Fubini. That only becomes clear at the start of §3 ("$1$ の対称な開近傍 $V$ に含まれるコンパクト集合 $Q$ を取る。…"). One sentence in the intro would fix this.

**Chapter 5's intro is incomplete (minor).** "第7章と第8章で使うために、こうして得た有限個の集合でコンパクト集合を覆う方法を示す。" The intro never mentions 対称な開近傍 or Thm 5.14, which is the only thing ch7 uses besides 5.8. The reader meets 5.14 with no forward pointer, although its own preamble in §5.5 does say it is for ch7.

**Chapter 6 §1 promises something it doesn't do (minor).** The lead-in says "開集合の値は、その中に入るコンパクト集合の値の上限とする。ここでは非負の実数 $h(K)$ を $[0,\infty]$ の有限な元とみなす。第9章では任意の部分集合について左移動の前後でこの値を比べる。" Def 6.2 then defines `b(B)` for arbitrary `B`, not only open sets. The sentence about ch9 is an unexplained forward jump, and it is where the general-`B` definition is justified.

**Chapter 9's intro is thin (minor).** It skips Thm 6.9 entirely: "定理 7.8 で得た左不変な内容から、正則左 Haar 測度を作る。" There is no roadmap for the book as a whole. The chapter-by-chapter forward pointers compensate, but a short overview ("existence = 7→6→9.1, uniqueness = 8→9.2") would help a reader who has lost the thread by ch7.

## 3. Steps that are hard to follow

- **Thm 7.8 proof, paragraph beginning "任意の $V\in I$ を固定する。" (slows).** "二つの式 $A_U,B_U$ はそれぞれ、定数、一つの値 $f_U(K)$、または二つの値の和 $f_U(K)+f_U(L)$ のいずれかとする。" This is an abstract template in the middle of a long proof. It is not used until much later, and `V` is fixed here but then replaced by `G` and by the `V` from 5.14. It would read much better as a separate lemma ("limit transfer") before the theorem.
- **Same proof (slows).** "単位元の対称な開近傍 $G$ については $T_G=I$ である。" Calling the whole group a "neighbourhood" of the identity and writing `T_G` is jarring, because `G` is also the group. Say "V = G は I の元であり、T_G = I".
- **Thm 8.4 proof (slows).** "最初の下限と $\nu(O)$ 倍を入れ替えるには、$\nu(O)$ が有限であればよい。" It is unclear which "first infimum" is meant (it is the infimum over `P`). Formula (2) comes only afterwards. The ordering is hard to follow at first reading.
- Thm 1.13 and Lemma 8.1 are long but each step is justified. The `D_P` partition trick in 8.1 is clear thanks to the worked example before it.

## 4. Japanese that is hard to read

- **Ch1 intro (slows).** "その族から有限個を選び、選んだ各開集合と $K$ の共通部分にコンパクト集合を一つずつ取って、$K$ を覆う方法を示す。" It is hard to see that this describes Thm 1.13 (`L_i ⊆ K∩U_i`, `K=⋃L_i`). The sentence does not say the compact sets lie inside the intersection or that they cover `K`.
- **Ch7 §1 lead (slows).** "このとき、$g$ が各左移動の添字である。" This is odd, since `g` ranges over `F` and indexes the translates. It follows the equally awkward "ある有限集合 $F\subseteq G$ の元 $g$ による左移動 $gU$ で覆える".
- **Ch4 lead (minor).** "そのような $T$ を元とする集合を $\mathcal T$ とする。" Better to say "そのような `T` を集めた族を `𝒯` とする".
- **Ch6 Def 6.6 (minor).** It is labelled 定義 but contains a claim and a proof: "定義 6.3 の関数 $m^*$ は定義 3.1 の三つの条件を満たす。この関数で定まる外測度も $m^*$ と書く。" This should be a proposition.
- **Verb choice varies between chapters (minor).** "補題 X を使う" (ch2, 3, 5, 6) alternates with "補題 X を適用して" (ch1, 8, 9). Both are understandable.

I found none of the problems the project guidelines warn about (no 読み for 理解, no 版 for バージョン, no 和語 renderings of overlay and similar loanwords).

## 5. Mathematical errors

None found. The proofs I re-derived were consistent in every case, including edge cases (empty index sets, `0·∞=0`, `μ(K)=0`, `F=∅`). The examples are also correct, including the two-point space, the 1/n content, the counting-measure check in ch8 and the finite-group Haar measure.
