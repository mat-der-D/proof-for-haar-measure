# Report on chapter 4

I found no mathematical errors, and nothing in the chapter blocks the proof. Chapter 4 uses nothing from chapter 1's topology; it is self-contained set theory plus the completeness of ℝ. The findings are mostly small and concern notation and phrasing.

## 1. Places where the reader cannot follow

**Chapter opening**
- "第7章では、覆いに使う集合を一つ定めると、コンパクト集合ごとに実数の比が定まる。" This is a forward reference to a chapter the reader has not read. "覆いに使う集合" and "実数の比" are not defined anywhere the reader has seen. Chapter 1 uses 被覆 and 開被覆, so "覆い" is not a term the reader has. Slows the reader, since the motivation cannot be followed. It does not block the proof. Either say less, or say it without these terms.
- "各座標で値が有界ならば" is looser than Theorem 4.6, which needs the specific bounds $0\le f_i(j)\le b_j$. Minor.

**Section 1 (添字の条件と集積値)**
- Def 4.1 and the $T_N$ example were checked. The case $m=0$ and the empty subfamily are handled, and "𝓣 自身は空でもよい" is consistent. This part reads well.
- Def 4.2 and the example were checked: $(0,1)$ is a cluster value, and $(0,0)$ fails at $E=\{1,2\}$, $\varepsilon=1/2$. Both are correct.
- "偶数 $n$ では $f_n=(0,1)$" writes a map $J\to\mathbb R$ as a pair $(f_n(1),f_n(2))$. This notation is never stated. Minor.

**Section 2 (有限交叉性を保つ拡張)**
- "誤差についての条件を集めて、あとで同じ添字で満たせるようにしたい。そのために、$\mathcal T$ に集合を加え…" The reader cannot see why a maximal family helps. The reason (4.5-3, a dichotomy that lets you split at the supremum) appears only later, in the section 3 opening. Slows the reader.
- "その鎖のすべての集合を含む集合を鎖の **上界** という。" "含む" is ambiguous between "has as an element" and "has as a subset". Here the intended meaning is ⊇ for every member. In the proof of 4.4, the same word is used for both meanings:
  - "$\mathcal U$ は $\mathcal C$ の各族を含む" means ⊇.
  - "$A$ を含む族 $\mathcal G$ が $\mathcal C$ にある" means ∈.
  
  Slows the reader.
- Lemma 4.4's proof works with a family of families of families, which is two levels of 族 above the sets of $I$. Fact 4.3's $X$ becomes "the set of all subsets of $I$", $\mathcal P$ a family of families, and $\mathcal C$ a chain of families. This is never said plainly, and the letter $X$ clashes with the topological space $X$ of chapter 1. Slows the reader.
- Fact 4.3 (Zorn's lemma) is stated without comment. The reader will probably accept it as a black box, which is fine. A single sentence saying it is accepted as an axiom-level fact would remove any worry. Minor.
- The proof of 4.4 was checked: the induction for the chain, the base case 𝒜=∅ using nonemptiness of 𝒞, and $P_0=\mathcal T$. All correct.
- Lemma 4.5's proof opens with an unnamed claim: "$B$ が $\mathcal F$ のどの有限部分族の共通部分とも交わるとする…$B\in\mathcal F$ である". It is later cited as "前の段落" and "最初の段落". It is correct, including the empty subfamily, but it should be given a name (a claim, or a lemma) for the references. Slows the reader.
- "その添字は $B$ と $\mathcal D$ の共通部分の両方に入る" (in the proof of 4.5-2) is ambiguous. It means the index lies in $B$ and in $\bigcap\mathcal D$. Minor. Also, the conclusion "$B\in\mathcal F$ となる" does not name the earlier claim it relies on. Minor.
- The statement of 4.5 and the empty-family case were checked: "$I\in\mathcal F$" follows from item 2 with the empty subfamily, which relies on the convention in Def 4.1. The reader may need to remember this convention. Minor.
- Maximality in 4.5 is relative to "the family of all FIP families", which is not written out. Minor.

**Section 3 (集積値の存在)**
- $A_a$ and $S$ depend on $j$, but the notation hides this. It becomes clear only at "すべての $j\in J$ についてこの上限を取って". It is also worth saying that $\mathcal F$ was fixed before $j$, so that one $\mathcal F$ serves all coordinates. Slows the reader.
- "$A_0=I$ なので…$0\in S$" silently uses the hypothesis $f_i(j)\ge0$. Minor.
- The following were checked and are correct:
  - boundedness of $S$ and the existence of the supremum;
  - the two inequalities at $h(j)\pm\varepsilon$ (the sentence "$h(j)+\varepsilon$ は $S$ のどの元よりも大きいので $S$ に属さない" is fine);
  - the chain $h-\varepsilon<a\le f_i(j)<h+\varepsilon$;
  - the final finite-intersection step, including $E=\varnothing$.

## 2. Japanese that is hard to read

- "$\mathcal T$ **に沿う** 集積値" (Def 4.2, Thm 4.6). This is a direct translation of English "along". A Japanese mathematics student would say "$\mathcal T$ に関する" or "$\mathcal T$ に対する". Slows the reader.
- "覆いに使う集合" (the chapter opening) is unnatural. Use 被覆 or 被覆に使う集合.
- "実数 $a$ を境にして、第 $j$ 座標が $a$ 以上になる添字を集める" (proof of 4.6). "境にして" is odd and adds nothing. Simply "実数 $a$ に対し、…".
- "誤差についての条件を集めて、あとで同じ添字で満たせるようにしたい" is vague, as noted in section 1 above.
- The sentence "実数列 … 近い項がいくらでも先に現れるかを調べたいとする" is acceptable. The opening paragraph of section 1 is long, but it parses.

## 3. Passages the reader does not need

I found nothing to cut. The motivating $T_N$ paragraph, the example, and the section 3 opening each do work.

## 4. Mathematical errors

None found. I checked the following:
- the Zorn application (the hypothesis "nonempty chain with $P_0\in\mathcal P$" is correctly used);
- all of Lemma 4.5, including the contrapositive used for item 3;
- Theorem 4.6, including the edge cases $E=\varnothing$ and $J=\varnothing$.

## Summary of severity

Nothing blocks the proof. The items that slow the reader are:
- the two meanings of "含む";
- the family-of-families layering of $X$, $\mathcal P$ and $\mathcal C$;
- the unnamed claim at the start of 4.5's proof;
- the missing $j$-dependence of $S$ and $A_a$;
- the forward-reference opening;
- "に沿う".
