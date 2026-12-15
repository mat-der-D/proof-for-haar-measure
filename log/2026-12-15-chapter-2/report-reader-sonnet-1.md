# Report on Chapter 2

I found no error that blocks the proofs, and no mathematical error. The issues below are mostly in the definitions of the preliminaries and in a few missing sentences.

## 1. Where the reader cannot follow

**1-1. Empty sup/inf and the "unbounded" wording (slows the reader)**
> 「空集合の上限は $0$、下限は $\infty$ である。空でない集合の上限は、$\infty$ を含むか実数で上に有界でなければ $\infty$ であり」

- The reader knows sup only for nonempty bounded sets of reals. "Upper bound" and "least" are never defined for $[0,\infty]$.
- Nothing says why $\sup\varnothing=0$. The reason is that every element is an upper bound of $\varnothing$, and $0$ is the least.
- Lemma 2.6 uses the empty case silently when $I=\varnothing$.
- 「$\infty$ を含むか実数で上に有界でなければ」 does not parse cleanly. It means "the set contains $\infty$, or its finite elements have no real upper bound".

**1-2. Motivation sentence is false as written (minor)**
> 「有限の値をもつ集合の和集合でも、全体の値はどの実数よりも大きくなりうる」

- A finite union of finite-valued sets has a finite value.
- The sentence needs "可算個の" or "無限個の".

**1-3. A multiplication convention that is never used and is unclear (minor)**
> 「値が $0$ の項を含む有限和に係数を掛けるとき、この約束により係数が $\infty$ でもその項は $0$ のままである。」

- Every scalar in the chapter is finite: $c$ in Lemma 2.6 and in the constant multiple.
- The sentence says nothing the reader needs, and it is hard to tell what it is for.

**1-4. Theorem 2.1, uniqueness part: the contradiction is not stated (minor)**
> 「$d>a$ ならば、$a$ を下からの条件の $b$ とすると、ある有限部分和が $a$ を超えてしまう。」

- The reader must supply the contradiction: all $s_J\le a$, because $a$ is the sup.
- The $d<a$ case is written out in full, so the two cases are uneven.
- The theorem's left side is defined as "the limit". Uniqueness is what makes that legitimate, but the text never says so.

**1-5. Lemma 2.5, "the reverse inequality" is not named (minor)**
> 「$B=\infty$ ならば逆の不等式も成り立つ。」

- The reader must work out that this means (left side) $\le B$.

**1-6. Definition 2.11 comes before the existence of the minimum (slows the reader)**
> 「開集合をすべて含む最小の σ-加法族を Borel σ-加法族という。」

- Existence of a minimum is proved only after the definition ("この最小の族は次のように作れる").
- The reader meets a definite article before knowing the object exists.
- The construction also introduces $\mathcal B$ implicitly, in 「$A\in\mathcal B$ とする」, with no 「この族を $\mathcal B$ とおく」.
- Theorem 2.12's proof says 「共通部分を取る族」. The construction never says it is an intersection, so that word appears for the first time there.

**1-7. Finite distributivity (minor)**
- The proof of the constant multiple says 「有限和の各項に $c$ を掛けてから」. The chapter proves distributivity only for two terms. Induction gives the finite case, but the text does not say so.

**1-8. Consistency of notation (minor)**
- $\sum_{i\in J}$ over a finite $J$ means $s_J$. For finite $I$, that $\sum_{i\in I}$ agrees with $s_I$ follows from Theorem 2.1, but the text never says so.

## 2. Hard-to-read Japanese

- 「集合の外側を取ったり、列に並べた集合を合わせたり」 (section intro). "外側を取る" is not an expression a math student uses. Write 「補集合を取ったり、可算個の集合の和集合を取ったり」.
- 「最初の $n$ 項の和 $n$ に有限な上界がない」 (example after Lemma 2.3). It reads as if "the sum $n$" were the object. Write 「最初の $n$ 項の和 $n$ は $n$ を大きくすればいくらでも大きくなる」 or similar.
- The fourth and fifth paragraphs of the first section (associativity and distributivity, then monotonicity) are one long run of case analysis, hard to parse.
  - The monotonicity paragraph, 「足す元が $\infty$ ならば和は一定であり…」, is the worst.
  - The only fact used later is that $x\mapsto a+x$ and $x\mapsto cx$ ($c$ finite) preserve $\le$.
- 「本文の関数を可測でない集合に仮の値を置いて延ばすと」 (Lean remark). "延ばす" should be 「拡張する」. 「写し込み」 is also unnatural.
- 「測度の等しさは、定義 2.16 により、同じ σ-加法族の各集合に対する値の等しさである。」
  - "定義 2.16 により" has no work to do here, because equality of functions is just equality of values.
  - The sentence does not connect to what precedes or follows.
- The section 「測度と有限個の集合」 puts the zero measure and the constant multiple, including a full proof, in unnumbered prose. Later chapters cannot cite it, and it is easy to skim past.

## 3. Passages the reader does not need

- Theorems 2.12 and 2.13 restate the minimality and the containment of open sets that Definition 2.11 already states. They are needed only as named references. If so, merge them into the definition's text.
- The 「収束」 definition of $\sum_{i\in I}$ followed by a uniqueness proof is heavier than necessary. The chapter's own result is that the sum equals the sup.
  - Defining the sum as the sup would shorten Theorem 2.1 considerably.
  - If the definition is kept for fidelity to the Lean `HasSum`, say that this is its only purpose.
- The sentence in 1-3 above (0-term finite sums scaled by $\infty$).
- The remark 「全部分集合からなる σ-加法族があるので、この集まりは空でない」. Nonemptiness is harmless but does no work in the argument.

## 4. Mathematical errors

None found. I rechecked the following:
- the case analysis for distributivity ($a=0$, $b=c=0$, the $\infty$ cases);
- both directions of Theorem 2.1, including uniqueness for $d>a$ and $d<a$;
- the nonempty-$I$ hypothesis in Lemma 2.5, which is necessary: with $I=\varnothing$ the identity gives $a=0$;
- Lemma 2.6, including $I=\varnothing$ and $\infty$;
- the identity $A\setminus B=(A^c\cup B)^c$;
- the induction in Lemma 2.19, with the two-set case taken first;
- the proof of Lemma 2.15.

## Sections that read well

- **非負拡張実数 (arithmetic)**: the hard part was the case analysis for the laws. I checked associativity of the product with $0$ and $\infty$, and distributivity. Both hold. Only the wording problems above remain.
- **非負拡張実数の和**: the hard part was the limit over finite subsets, which the reader has no name for. The two-sided definition is explicit enough to follow without nets. I checked Theorems 2.1, 2.2, 2.3 and 2.4 and the example. They are correct and the reader can follow them.
- **上限と下限の計算**: the hard part was the infinity cases. I checked both proofs. They are fine, apart from 1-5.
- **σ-加法族と Borel 集合**: the hard part was the intersection construction. I checked Lemmas 2.8 to 2.10, the construction, and Lemmas 2.14 and 2.15. Chapter 1's Theorem 1.9 is the only outside dependency, and it is supplied.
- **測度と有限個の集合**: the hard part was the use of $0$ and $\mu(\varnothing)=0$ when padding sequences. I checked the Dirac example, the zero measure, the constant multiple, and Lemmas 2.17 to 2.19. All are correct.
