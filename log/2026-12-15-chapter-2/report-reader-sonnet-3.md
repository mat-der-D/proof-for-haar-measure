# Report on chapter 2 (reader: second-year undergraduate, no general topology, no Lebesgue integration)

Overall, the chapter is readable. Nothing blocks the reader. I found no mathematical errors. I checked every proof step by step, including the distributive-law case analysis, Theorem 2.1 (both directions and uniqueness), Lemmas 2.5/2.6, and the induction in 2.19. All are correct.

## 1. Places where the reader cannot follow

**§非負拡張実数 (checked: the arithmetic conventions, the distributive-law case analysis, sup/inf of the empty set)**

1. 「値が $0$ の項を含む有限和に係数を掛けるとき、この約束により係数が $\infty$ でもその項は $0$ のままである。」
   - Missing: the reader does not know where this is needed. Nothing nearby uses it, and the sentence reads as an orphan. It is probably meant for the constant multiple $c\mu$, but there $c$ is finite.
   - Severity: slows the reader.
2. 「空でない集合の上限は、$\infty$ を含むか実数で上に有界でなければ $\infty$ であり」
   - The parse is ambiguous. It should say: "$\infty$ を含むか、有限な元が実数として上に有界でなければ".
   - The chapter also asserts that sup and inf exist without saying they are the least upper bound and greatest lower bound in the order of $[0,\infty]$. The reader can fill this in, so it is minor.
3. 「加える元や掛ける元を固定すると、和や積は残りの元に関して単調である。」
   - This is correct, but the paragraph is a list of cases. It is not stated where "単調" is used later (2.5, 2.18, 2.19). A pointer would help.
   - Severity: minor.

**§非負拡張実数の和 (checked: whether the definition is understandable without nets or filters, and the uniqueness of the limit)**

4. The definition of "$s_J$ が $a$ に収束する" is self-contained and clear. The reader has never seen a limit over finite subsets, and the introductory paragraph prepares it well. No block.
5. Uniqueness of the limit is not announced. It appears only inside the proof of 2.1 ("別の値 $d$ が条件を満たすとする"). The notation $\sum_{i\in I}a_i$ is defined as "この極限" before the reader knows the limit is unique and exists.
   - Severity: slows the reader. One sentence before 2.1 would fix it.
6. Proof of 2.1: 「$d>a$ ならば、$a$ を下からの条件の $b$ とすると、ある有限部分和が $a$ を超えてしまう。」
   - The contradiction is left implicit. The reader must supply "but every $s_J\le a$". Minor.
7. Example after 2.3: 「最初の $n$ 項の和 $n$ に有限な上界がない」
   - This uses the Archimedean property without saying so. The reader knows it, so it is fine. The phrasing is awkward (see §2).

**§上限と下限の計算 (checked: Lemma 2.5 case $B<\infty$, Lemma 2.6 including $\infty$ and empty $I$)**

8. Reads well. Both proofs are complete. In 2.5, the use of "$I$ は空でない" to conclude that $a$ is finite is correct and stated.

**§σ-加法族と Borel 集合 (checked: the construction of the smallest σ-algebra, Lemmas 2.8–2.10, 2.15)**

9. Definition 2.11 says "最小の σ-加法族" before its existence is shown. The construction comes in the unnumbered paragraph after the Lean remark. The reader who reads in order must trust the definition first.
   - Severity: slows the reader.
   - Related: Theorem 2.12's proof says 「共通部分を取る族」, but no intersection was ever named. The construction speaks only of "どの族にも属する". Minor.
10. Proof of 2.8: 「可測集合を有限個並べ」
    - $J$ is an unordered finite set, so an enumeration is needed. The step is obvious but not stated. Minor.
11. Lemma 2.15: the two identities are asserted and left as an exercise ("確かめられる"). This is fine for this reader.

**§測度と有限個の集合 (checked: the Dirac example, the $c\mu$ computation, 2.17–2.19)**

12. Dirac example: 「可算和の値は補題 2.4 による。」
    - The case "$p$ not in the union" uses 2.4 with $J=\varnothing$, and the case "$p$ in the union" uses 2.4 with $J=\{i\}$. Neither is stated. It is a short step the reader can supply. Minor.
13. The $c\mu$ computation: 「二つ目の等号では、有限和の各項に $c$ を掛けてから定理 2.1 を使った。」
    - This silently uses $c\sum_{i\in J}x_i=\sum_{i\in J}cx_i$ for finite sums in $[0,\infty]$. Only $a(b+c)=ab+ac$ was shown, so the finite version needs induction. Minor, but it is exactly the kind of step this chapter proves elsewhere.
14. Proof of 2.19: 「帰納法の仮定で $\mu(C)$ を…」
    - The induction statement ("the measure of the union over $J$ is at most the sum, for all families of measurable sets") is not stated before it is used. The reader must infer the exact claim. Minor.

## 2. Japanese that is hard to read

- 「集合の外側を取ったり、列に並べた集合を合わせたりする」: "外側" is not a term the reader uses for complement. Write "補集合を取ったり、可算個の集合の和集合を取ったり".
- 「有限の値をもつ集合の和集合でも、全体の値は…」: it is unclear that this means "countably many sets, each of finite measure, whose union has infinite measure". The reader does not yet know what "値" is attached to a union. Suggest rewriting with an example such as $\mathbb R$ = union of unit intervals.
- 「上から押さえる」 (2.19 proof, 「先ほどの和で上から押さえられる」): informal. "上から評価する" or "…以下である" is standard.
- 「最初の $n$ 項の和 $n$ に有限な上界がない」: two things named "$n$" run together. Write "最初の $n$ 項の和は $n$ であり、有限な上界がない".
- 「延ばす」, 「写し込み」 (Lean remarks): not standard. "拡張する" and "埋め込み" or "変換" fit better. These are in remarks the reader may skip, so minor.
- The first paragraph of §σ-加法族 and the one before Definition 2.16 are motivating prose. They are short and fine.

## 3. Passages the reader does not need

- The long paragraph on associativity, commutativity and the multiplication case analysis in §非負拡張実数 could be cut to one sentence, apart from the distributive-law check, which is used.
- The zero measure and Dirac measure examples are not needed by anything in this chapter. The zero measure is used in the $c=0$ case. Dirac is only an illustration, though a harmless one.
- The chapter-opening list of forward references (第3章, 第6章, 第8章) gives orientation, not content. I would keep it short, as it already is.

## 4. Mathematical errors

None found.

## Sections that read well

- §非負拡張実数の和: the definition by two one-sided conditions is natural and well motivated.
- §上限と下限の計算: complete and short.
- §σ-加法族, Lemmas 2.8–2.10: the derivations are minimal and correct.
- Lemmas 2.17–2.19: the chain from additivity to monotonicity to finite subadditivity is clear.
