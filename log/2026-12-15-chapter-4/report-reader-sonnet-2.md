# Report on chapter 4

I found no mathematical errors. Every step of Lemmas 4.4 and 4.5 and Theorem 4.6 checks out, including the edge cases (empty subfamilies, $E=\varnothing$, and $B\in\mathcal F$ already). The problems are in how the chapter is written and in what it assumes the reader knows.

## 1. Places where the reader cannot follow

**Chapter intro**
- Quote: 「第7章では、覆いに使う集合を一つ定めると、コンパクト集合ごとに実数の比が定まる。いくつかのコンパクト集合について比が満たす等式や不等式を集積値に移すために…」
- The reader has not seen chapter 7, so "実数の比" and "覆いに使う集合" mean nothing to them. The sentence motivates nothing yet.
- Severity: slows the reader. It is a forward reference and does not block the proof.
- The title says 「同時集積値」, but the body only ever says 「集積値」. Minor.
- The intro says only 「各座標で値が有界ならば」, while Theorem 4.6 needs the two-sided range $0\le f_i(j)\le b_j$. Minor.

**Section 1, "添字の条件と集積値"**
- Definition 4.2 gives 「$\mathcal T$ に沿う集積値」 with no motivation beyond the sequence paragraph.
  - The reader has never met filters or nets, so "集積値" is new.
  - The sequence paragraph helps, but it never states that the $T_N$ case corresponds to "$h$ is a limit point of the sequence."
  - Slows the reader.
- In 「$\mathcal T$ の有限個の条件を一度に課しても、使える添字が残ることを仮定する」, the word 「条件」 means "a set $T$" without saying so. Minor.
- The chapter uses 「族」 for an unindexed set of sets ($\mathcal T$, $\mathcal F$, $\mathcal A\subseteq\mathcal T$). Chapter 1 defined 集合族 as an indexed family $(U_i)_{i\in I}$. The reader may not realise that "有限部分族 $\mathcal A\subseteq\mathcal T$" is simply a finite subset of $\mathcal T$. Minor.

**Section 2, "有限交叉性を保つ拡張"**
- Quote: 「誤差についての条件を集めて、あとで同じ添字で満たせるようにしたい。そのために、$\mathcal T$ に集合を加え、…これ以上集合を加えられない族を作る。」
  - The reader cannot see why a maximal family helps. The reason only appears in Lemma 4.5(3) and the proof of Theorem 4.6.
  - Slows the reader. One sentence saying "maximality will let us decide, for every set $A$, whether $A$ or its complement is allowed" would fix it.
- Quote: 「その鎖のすべての集合を含む集合を鎖の **上界** という。」
  - 「含む」 is ambiguous between $\supseteq$ and $\in$.
  - In the proof of Lemma 4.4 it is used both ways:
    - 「$\mathcal U$ は $\mathcal C$ の各族を含む」 means $\supseteq$.
    - 「$\mathcal A$ のすべての集合を含む一つの族が $\mathcal C$ にある」 means $\in$ (the sets of $\mathcal A$ are elements of that family).
  - The reader has to guess each time. Slows the reader, and borders on blocking in the induction.
  - Say 「部分集合として含む」 or 「の要素として含む」, or use $\subseteq$ and $\in$ explicitly.
- Fact 4.3 (Zorn's lemma) is stated with no remark that it depends on the axiom of choice and cannot be proved from the earlier material.
  - The reader will accept it because the text says "次の集合論の事実を使う", but they have no way to check it.
  - Minor, since the fact is flagged as imported.

**Lemma 4.4 proof**
- Quote: 「事実 4.3 の $X$ を $I$ の部分集合全体とする。$X$ の部分集合のうち、有限交叉性をもつものをすべて集めて $\mathcal P$ とする。」
  - This is a level shift: the elements of $\mathcal P$ are families of subsets of $I$, and the chain $\mathcal C$ is a set of families.
  - The reader may lose track of which level "族" refers to. Slows the reader.
  - Stating "$\mathcal P$ の元は $I$ の部分集合の族である" would help.

**Lemma 4.5 proof**
- Quote: 「その添字は $B$ と $\mathcal D$ の共通部分の両方に入る」
  - The phrase can be parsed as "the intersection of $B$ and $\mathcal D$." What is meant is that it lies in $B$ and in $\bigcap\mathcal D$. Slows the reader. See also section 2 below.
- The first paragraph is an unnamed claim ("if $B$ meets every finite intersection, then $B\in\mathcal F$"), referred to later as 「最初の段落」 and 「前の段落」.
  - In the last paragraph, the contrapositive is needed, and that step is silent. Minor, but a short label for the claim would help.
- Item 2 relies on the empty subfamily to get $I\in\mathcal F$. The remark 「空の部分族を取れば、特に $I\in\mathcal F$」 is placed only at the end of the proof of 2. Minor.

**Theorem 4.6 proof**
- The notation $A_a$ hides its dependence on $j$. It is fixed in the first paragraph, and the final paragraph switches to "all $j\in E$." The reader must infer that $S$ and $A_a$ are redone for each $j$ with the same $\mathcal F$. Minor.
- Quote: 「$0\in S$ である」 comes from "$A_0=I$ なので、補題 4.5 の 2 により". The reader must connect "2 with the empty subfamily" to $I\in\mathcal F$. This is covered by the previous point.
- Quote: 「一方、$h(j)+\varepsilon$ は $S$ のどの元よりも大きいので $S$ に属さない。」
  - The argument is correct (if it belonged to $S$ it would be larger than itself).
  - Slightly too fast for this reader, who might want "$S$ の元は $\sup S=h(j)$ 以下" spelled out. Minor.

## 2. Japanese that is hard to read

- 「覆いに使う集合」 (chapter intro). 「覆い」 is not a word a mathematics student uses here. Chapter 1 uses 「被覆」. Write 「被覆に使う集合」 or describe it differently.
- 「$\mathcal T$ に沿う集積値」 (Definition 4.2, Theorem 4.6, and elsewhere). This looks like a literal translation of "along $\mathcal T$." A mathematics student would say 「$\mathcal T$ に関する集積値」 or define it directly.
- 「その添字は $B$ と $\mathcal D$ の共通部分の両方に入る」 (Lemma 4.5 proof). This is ambiguous; write 「その添字は $B$ にも、$\mathcal D$ のすべての集合の共通部分にも入る」.
- 「含む」 used for both $\supseteq$ and $\in$ (see section 1).
- 「実数 $a$ を境にして、第 $j$ 座標が $a$ 以上になる添字を集める」 (Theorem 4.6). 「境にして」 is vague here; plain 「実数 $a$ に対し、…」 is clearer. Minor.
- 「近い項がいくらでも先に現れるか」 (first paragraph). Understandable, but "いくらでも先に" is loose; 「$n$ をいくらでも大きく取れて」 would be more standard. Minor.

## 3. Passages the reader does not need

- The second half of the chapter intro 「いくつかのコンパクト集合について比が満たす等式や不等式を集積値に移すために…」 is a forward reference the reader cannot use yet.
- The sentence 「一つの極大な族 $\mathcal F$ を使い、…一つの共通部分にまとめられる。」 before Theorem 4.6 is useful as an outline, but it repeats what the proof then says. Keep one of them.

## 4. Mathematical errors

None found. In particular I checked:
- Both examples (the $T_N$ family has the finite intersection property; $(0,1)$ is a cluster value of the alternating sequence and $(0,0)$ is not).
- The chain argument (induction on $|\mathcal A|$, and that the union $\mathcal U$ lies in $\mathcal P$).
- Each item of Lemma 4.5, in particular the contrapositive used for 3.
- The inequality chain $h(j)-\varepsilon<a\le f_i(j)<h(j)+\varepsilon$.
- The final assembly: $\{T\}\cup\{A_j:j\in E\}$ is a finite subfamily of $\mathcal F$, so it has a common index.

## Section-by-section notes

- **Section 1 (添字の条件と集積値):** the hard part is that "有限交叉性" and "集積値" are new and unmotivated for this reader. I checked the empty-subfamily conventions and both examples, and they are right.
- **Section 2 (有限交叉性を保つ拡張):** the hard parts are the Zorn setup with families of families, and the double meaning of 「含む」. I checked that $\mathcal U\in\mathcal P$ and the induction on $|\mathcal A|$, and both are correct. Lemma 4.5 reads well apart from the "$B$ と $\mathcal D$ の共通部分" sentence.
- **Section 3 (集積値の存在):** the hard part is the supremum argument and the $S$ / $A_a$ bookkeeping. I checked each inequality, the use of 4.5(1)–(3), and that $h$ is well defined. The proof reads well and is the clearest part of the chapter.
