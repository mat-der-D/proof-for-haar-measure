# Editor's decisions on the reader and consistency findings

Scope: the three whole-book readers, `consistency.md`, `intro-writer-report.md`, and an audit of the per-chapter revisions (`chapter-K/fix-report.md`). Measured against `CONCEPT.md` §§1, 3, 5, `DECOMPOSITION.md`, and `manuscript/GUIDE.md` §§3–5. No reader or checker claimed a mathematical error. Items that change what a numbered statement says, or how it matches its Lean declaration, are marked for the mathematics reviser. Every other item is the reviser's to carry out.

Verdicts: **act** (do what the finding asks, as specified), **alter** (act, but differently from the request), **decline** (no change), **math** (to be judged by the mathematics reviser).

---

## Book-wide decisions

**B1. Lean remarks: back to the guide's format, one explanation per kind of difference.** (Sources: consistency F4, F5; whole-reader 3 §3; ch8 reader-1 §3; the audit below.) Revisers lengthened several remarks at the mathematics reviewer's request. Some now explain Mathlib API lemmas, private helpers, or a bridge that an earlier remark already gives. GUIDE §3 says a remark "says in one or two sentences what differs and which declaration bridges it", and that Lean representation work appears nowhere else. The reader of `CONCEPT.md` §3 cannot use the extra detail. A reader tracing to Lean finds the bridge from the declaration name alone. Rule for the reviser:
- A remark states the difference and names the bridging declaration. It does not explain standard Mathlib lemmas (`le_iSup`, `iSup_le`, `ENNReal.coe_add`, `Set.mem_iUnion`, `Set.mem_Icc`, `Nat.sInf_def`, `Fintype.equivFin`, …) or private helpers.
- Each kind of difference is explained once, at its first occurrence. Later items that differ in the same way get no remark: compact sets as `Haar.CompactSet` (after 1.11), measures on all sets (after 2.16), measurable = Borel through `BorelSpace.measurable_eq` (after 2.13), and the Haar predicate's setting (after 5.15).
- The per-remark list is in the chapter sections below. After the edits, the book should have 24 remarks, not 31 (seven deleted: after 3.7, 5.5, 7.6, 8.2, 8.3, 8.4 and 9.1).

**B2. The skip notice lives in the introduction only.** Delete the sentence in chapter 1, line 34 (「「Lean では」で始まる注は、…読み飛ばしてよい。」). `00-introduction.md` line 29 already says it, and GUIDE §3 assigns the notice to the introduction.

**B3. Remove Definition 5.5 and renumber chapter 5.** (Sources: whole-readers 1, 2, 3; ch5 readers 2, 3. The ch5 reviser declined this. The audit overturns that decision.) The homeomorphism is never used: 5.6 now goes through 5.3 and 5.4, and 9.1 uses 5.6 and 5.7. Every reader asks what it is for. `leftTranslateHomeomorph` is marked **D**, and GUIDE §3 says D items are *normally* numbered. That leaves room to omit a definition the text never uses. Its Lean code stays (`CONCEPT.md` §4). Instruction:
- Delete the paragraph defining 同相写像 (ch5 line 69), Definition 5.5, and its Lean remark.
- Renumber 5.6→5.5, 5.7→5.6, …, 5.15→5.14 in the `n` attributes and in every reference, in all of `00`–`09` and `terms.md`. About 50 references are affected (`定義 5.15` occurs 20 times). Do it with one scripted mapping. Match whole numbers so that `5.1` does not hit `5.10`–`5.15`. Process in ascending order, so that each target number is already free. Then run `check_manuscript.py`, and grep for every old number to confirm that each reference names the intended result.
- In `terms.md`, delete the 同相写像 row. Delete the 逆写像 row if a grep shows the word no longer occurs. Keep 全単射: the finite-group example uses it.
- Note for the coordinator, not the reviser: GUIDE §3 could say that a D declaration the text never uses is not numbered.

**B4. Symbols that collide within reach of each other.** (Sources: whole-readers 1, 2, 3.) Change only the collisions a reader meets in the same chapter, or in a chapter that cites the other one. Leave clashes between unrelated chapters alone: each symbol is defined where it is used.
- **act**: in Theorem 3.7 and its proof, rename the σ-algebra $\mathcal T$ to $\mathcal M$. Chapter 2 and Theorem 3.6 use script letters for σ-algebras, and $\mathcal T$ was the topology in chapter 1.
- **act**: rename the compact set $J$ in the proofs of 6.8, 6.9 and 9.1 to $K'$, or another letter that is free there. $J$ is a finite index set in 6.4, in the same chapter.
- **act**: rename the bound $b$ in Lemma 8.1, its example, and the application in 8.3 (「$b=\mu(V)$」) to $\beta$. In chapter 6, $b(\cdot)$ is a function, and chapter 9 uses it.
- **decline**: $m$ (outer measure in ch3, multiplication in ch5). They are in separate chapters, and ch6 writes $m^*$. Also decline $T$, $P$ and $S$, which are local to single proofs. Also decline $L$ in 9.2, which no longer meets $L_g$ (9.1 now uses $C$).

**B5. Wording variations: decline.** These are 「使う」 against 「適用する」 (whole-reader 3), 「要素」 against 「元」 (whole-reader 3), 「互いに交わらない」 against 「互いに素」 (whole-reader 1), and sequences indexed from 0 in some places and from 1 in others (whole-reader 1). All are standard Japanese, each passage is clear where it stands, and GUIDE §5 asks for varied connectives. A sweep would change hundreds of lines and gain the reader nothing.

**B6. Kinds of items.** (whole-readers 1, 2, 3.)
- Definition 6.6 is a claim with a proof → change it to a proposition. See ch6 D6-1.
- 定理 2.12 being "too light" and 命題 8.3 being "too heavy": **decline**. The kind follows the item's role, the reader loses nothing, and relabeling would touch many references.

**B7. A line through the whole argument.** (whole-readers 1, 2, 3, all "slows".) The readers ran before `00-introduction.md` existed. Its chapter table and the sentence 「一意性を先に読みたい場合は…」 answer most of this finding. What is still missing is the two-line skeleton that the table's rows bury. Add it to the introduction (Intro I-1). Do not add a roadmap to chapter 1: the introduction is the place for it, and chapter 1 would repeat it.

---

## By chapter

### Introduction (`00-introduction.md`)

- **I-1** (whole-readers 1, 2, 3: "no overview of the whole proof"). **alter.** The table is there, but its rows are long and the two routes are not visible at a glance. Insert two or three sentences before the table that state the skeleton. In content: existence counts left translates to get a left-invariant content on compact sets (chapters 4, 5, 7), extends it to an outer measure and then a regular Borel measure (chapters 2, 3, 6), and checks invariance (chapter 9). Uniqueness compares two measures on compact sets by finite counting (chapter 8), and regularity carries the comparison to all Borel sets (chapter 9). Keep the table.
- **I-2** (editor; the line 29 passage 「このリポジトリで公開している」). **act.** The PDF reader is not inside a repository. Name the public repository once, with its URL; the coordinator supplies it. The sentence after it can stay.
- **I-3** (intro-writer report: forward references and checks). **No change.** The five forward references resolve, and the kinds match.

### Chapter 1

- **D1-1** (whole-readers 1, 2: the opening sentence 「その族から有限個を選び、選んだ各開集合と $K$ の共通部分にコンパクト集合を一つずつ取って…」 is unreadable at that point; whole-reader 3: the opening omits Hausdorff). **act.** Rewrite the opening as a plain list of what the chapter provides, in words the reader has at that point: open sets and continuity without a metric; compactness; Hausdorff spaces, where compact sets are closed; local compactness; and the product topology. Say where each is used: closed compact sets in chapters 2 and 6, compact sets inside open sets in chapters 6 and 8, the product topology in chapter 5. Drop the technical preview of 1.13. Its own lead-in, 「第6章で使うのは、被覆の添字ごとに…」, already does that job.
- **D1-2** (consistency F2: $X\setminus A$ is used between arbitrary sets before 2.9 explains it). **act.** At the complement sentence (line 48), define $A\setminus B=\{x\in A\mid x\notin B\}$ in general, with the complement as the case $A=X$. In Lemma 2.9, remove the bold 「差集合」 and the definition, and update the first-use cell of 差集合 in `terms.md` to chapter 1.
- **D1-3** (B2). Delete line 34.
- **D1-4** (B1). Trim the remark after 1.12 to its first sentence. The rest names a proof step (`Haar.interior_subset`), not a difference. Keep the remarks after 1.3, 1.10, 1.11 and 1.14.

### Chapter 2

- **D2-1** (whole-reader 1, §1.6: the roadmap for 2.5 and 2.6 is incomplete). **act**, as a small change. In line 101, add that chapter 6 (6.8) also adds a fixed value before taking a supremum. Do not list the use of 2.6 within chapter 2. It follows a few lines later, where the reader sees it.
- **D2-2** (whole-reader 3: define the sum directly as the supremum). **decline.** Theorem 2.1 is an **M** result. If the sum were defined as the supremum, 2.1 would become a tautology in the text, and the text's $\sum$ would stop being Lean's `tsum`. The two order tests are self-contained, and all three chapter readers followed them. The reviser's decision stands.
- **D2-3** (whole-reader 2: number the zero measure and $c\mu$). **decline.** GUIDE §3 numbers background vocabulary only when the text cites it by number. Chapter 9 cites it once, in words. To make that one citation easy to find, make it name the section: 「第2章「測度と有限個の集合」の定数倍」 (see D9-3).
- **D2-4** (consistency F4, B1). **alter.** Replace the remark after 2.1 with two sentences. First: Lean writes the sum as `tsum`, defined through Lean's own limit `HasSum`. Second: `Haar.ennreal_tsum_eq_finset_sup` (this item) identifies it with the supremum, and the equivalence of `HasSum` with the two tests of the text is proved in `Haar/Measure/Basic.lean`. Name no private helpers.
- **D2-5** (B1). Trim the remark after 2.6 to its first sentence: the coefficient is in the nonnegative reals and is cast to the extended reals, and `ENNReal.coe_ne_top` shows that the cast is finite. Delete the `toNNReal` round trip, which describes Lean code in chapter 8, not this item.

### Chapter 3

- **D3-1** (intro-writer report: the last paragraph of chapter 3 and the first paragraph of the proof of 6.9 give the same argument). **act.** Delete the final paragraph of chapter 3 (line 169). The chapter's opening already says that chapter 6 uses these results to get a Borel measure. The argument belongs in the proof of 6.9, where it is a step of the proof. Repeating it ahead of time is the kind of forward step that GUIDE §3 rules out.
- **D3-2** (B4). In 3.7, rename $\mathcal T$ to $\mathcal M$.
- **D3-3** (B1). Delete the remark after 3.7. It repeats the remark after 2.16.

### Chapter 4

- **D4-1** (whole-reader 3: the map $g$ in the example after 4.2 is not used again). **decline.** It is notation for any map on $\{1,2\}$, and it covers both $f_n$ and the candidates. Nothing to fix.
- No other whole-book findings. The chapter reads cleanly.

### Chapter 5

- **D5-1** (B3). Remove Definition 5.5 and renumber.
- **D5-2** (consistency F3: the opening omits the role of 5.14 in chapter 7). **act.** In the opening (line 3), add one clause: chapter 7 also uses the fact that a small enough neighborhood has no left translate meeting both of two disjoint compact sets.
- **D5-3** (consistency F5, B1). **alter.** Rewrite the remark after 5.15 (5.14 after renumbering) as two sentences. First: in Lean, `Haar.IsRegularHaarMeasure` is stated for a group with a topology and a `BorelSpace` structure, and Hausdorffness and continuity of the operations are not among its hypotheses. They are hypotheses of the theorems that use it. Second: measures and Borel sets correspond as in the remarks after 2.13 and 2.16. Delete the sentences about proof indices and the zero measure.
- **D5-4** (B1). Trim the remark after 5.9 (5.8 after renumbering) to one sentence: Lean numbers the centres by `Fin n`. Delete `Subtype.val` and `Fintype.equivFin`.

### Chapter 6

- **D6-1** (whole-readers 1, 2, 3; the ch6 readers: 定義 6.6 is a claim with a proof). **alter** + **math** (correspondence only). Make the item a proposition: 「局所コンパクトな Hausdorff 空間 $X$ 上の内容 $h$ に対し、定義 6.3 の $m^*$ は $X$ の外測度である。」 Keep its Lean name and its proof. The Lean remark after it becomes one sentence: Lean states this as the definition `Haar.CompactContent.outerMeasure`, which bundles `outerValue` with the three proofs. Update the first-use cell in `terms.md` (定義 6.6 → 命題 6.6). The reviser declined this because the Lean declaration is a `def`. For a reader, the item is a claim to check. The declaration still states it, because constructing the bundle requires exactly these proofs. **To the mathematics reviser:** confirm that this correspondence is acceptable under GUIDE §3 ("the declaration states what the item states"). If it is not, keep 定義 6.6 as it is now.
- **D6-2** (consistency F1; whole-reader 3: the example after 6.3 cites Theorem 6.9 before it is proved). **act.** End the example at $m^*(\{0\})=1>0=h(\{0\})$. After the proof of 6.9, add one sentence: by condition 1 the example gives $h(\{0\})<\mu(\{0\})$, so the inequality in condition 2 cannot be replaced by an equality.
- **D6-3** (whole-reader 1: the last line of 6.8, 「右辺の下限 $m^*(A)$ も左辺以上である」, is easy to read backwards). **act.** Write 「左辺は、その下限 $m^*(A)$ 以下である」.
- **D6-4** (whole-reader 3: in 6.5, the purpose of 「$\varepsilon=1$ の場合から…有限である」 is unstated). **act.** Add half a sentence saying that finiteness lets the limit $\varepsilon\to0$ be taken in the real numbers.
- **D6-5** (whole-reader 2: the lead-in to 6.2 sends the reader forward to chapter 9). **decline.** It explains why $b$ is defined on arbitrary sets, which is the use GUIDE §3 allows for a forward reference.
- **D6-6** (whole-reader 2: 正則 Borel 測度 borrows Definition 5.15, which is stated for groups). **decline.** The chapter names the three conditions itself, and Theorem 6.9 lists them. The pointer to 5.15 only shows that they are the same.
- **D6-7** (B4). Rename the compact set $J$ in 6.8 and 6.9.
- **D6-8** (B1). Trim the remarks after 6.1, 6.2 and 6.3 to their first sentences. Reduce the remark after 6.9 to one sentence: as in the remarks after 2.13 and 2.16, the measure constructed in Lean is matched with the text's measure through its values on Borel sets. Delete the description of the indices.

### Chapter 7

- **D7-1** (whole-readers 1, 2, 3, all "slows": the transfer argument in the proof of 7.8 is a general template buried in the proof). **alter.** Do not number it: it has no Lean declaration of its own, and GUIDE §3 keeps such a result inside the proof. Restructure the proof:
  1. the setup ($I$, $J$, $\mathcal T$, the finite-intersection check, Theorem 4.6);
  2. a **主張** (claim), stated in one sentence before its proof. For $V\in I$, let each of $A_U$ and $B_U$ be a constant, one value $f_U(K)$, or a sum of two values. If $A_U\le B_U$ for every $U\in T_V$, then $A\le B$, where $A$ and $B$ are obtained by replacing $f_U$ with $h$, and constants stay as they are. Then the $\varepsilon$ argument;
  3. the applications, listed in order: $h(\varnothing)=0$, $h(K_0)=1$, monotonicity, invariance, subadditivity, and additivity on disjoint sets.

  Delete the preview sentence (line 153), which the claim replaces.
- **D7-2** (whole-readers 1, 2, 3: 「単位元の対称な開近傍 $G$ については $T_G=I$」 reads as if $T_G$ depended on the group). **act.** Write: 「群 $G$ 自身も $I$ の元である。$V=G$ とすると $T_V=I$ である。」 After that, write $T_V$ with $V=G$, or just $I$, but not $T_G$.
- **D7-3** (whole-readers 1, 2: 「このとき、$g$ が各左移動の添字である」, line 7). **act.** Rewrite it as 「有限集合 $F\subseteq G$ の各元 $g$ について $gU$ を取り、それらで $K$ を覆える。」 Delete the 添字 sentence.
- **D7-4** (whole-reader 1: 「$K_0$ は空でない内部を含むから」, line 84). **act.** Write 「$K_0$ の内部は空でないので $K_0$ も空でなく、」.
- **D7-5** (whole-readers 1, 2: two forms of 左不変). **act.** After Definition 7.7, add one sentence: for measures, the paragraph after Definition 5.15 showed that left invariance is equivalent to $\mu(gA)=\mu(A)$, and 7.7 is the same condition for a content. Chapter 9 converts one into the other.
- **D7-6** (B1). Delete the remark after 7.6 (`Set.mem_Icc` adds nothing). Trim the remark after 7.1 to: Lean defines $N$ as the natural-number infimum `sInf`, which is $0$ when no finite cover exists. Keep the remarks after 7.5, 7.7 and 7.8 at one or two sentences each.

### Chapter 8

- **D8-1** (whole-readers 1, 2: the chapter builds 長方形 without saying why; a reader who knows of products may look for a product measure). **act.** In the opening, add the strategy in one or two sentences. $K$ is cut into finitely many pieces $E_i$, each paired with a translate $c_iQ$. Counting the resulting rectangles once by their pieces and once by their sections gives $\mu(K)\nu(V)\le\nu(O)\mu(V)$. No measure on the product is built. Do **not** name Fubini: the reader of `CONCEPT.md` §3 does not know Lebesgue integration.
- **D8-2** (whole-readers 1, 2: in 8.4, 「最初の下限と $\nu(O)$ 倍を入れ替えるには」 leaves "the first infimum" unidentified). **act.** Write 「$P$ についての下限と $\nu(O)$ 倍を入れ替えるには」.
- **D8-3** (whole-reader 2: 開長方形 and 長方形 have parallel names). **decline.** The chapter 8 definition and `terms.md` separate them, and both are standard.
- **D8-4** (B4). Rename $b$ to $\beta$ in 8.1, in its example and in 8.3.
- **D8-5** (B1). Delete the remarks after 8.2, 8.3 and 8.4. Each repeats a bridge given after 1.11, 2.16 or 5.15. Trim the remark after 8.1 to one sentence: Lean writes the section as a union over `Fin n`.

### Chapter 9

- **D9-1** (whole-readers 1, 2: the chapter's opening is thin and skips Theorem 6.9). **act.** In the first sentence, name the route: 定理 7.8 の内容に定理 6.9 を適用して測度を作り、左不変性を確かめる。
- **D9-2** (B4). Rename the compact set $J$ in 9.1.
- **D9-3** (D2-3). In 9.2, make the pointer 「第2章で定めた定数倍」 name the section, 「第2章「測度と有限個の集合」」.
- **D9-4** (B1). Delete the remark after 9.1, which repeats the remarks after 2.16 and 5.15. Keep the remark after 9.2 as one sentence about the coefficient in `ℝ≥0` and `c • μ`.

---

## Audit of the revisions already made

Only items that need a change, or a declined finding that should have been taken, are listed. Everything else the revisers did serves the design: the explicit empty cases, the named contradictions, the removed previews and metaphors (「届かない」, 「沿う」, 「候補」, 「切り分ける」), and the reworded statements of 3.6 and 5.14.

### Chapter 1
- **A1-1** (added skip notice, line 34). **undo** (B2).
- **A1-2** (added closing paragraph, line 274, 「第5章では、群の積が連続であることから…」). **alter.** As a chapter-end paragraph after a Lean remark, it dangles. Move its content into one clause of the lead-in before 1.14 (line 248), then delete line 274.
- **A1-3** (remark after 1.14 and the new `terms.md` rows 誘導位相 and 下限 (topologies)). Keep. These are the guide's own case: a Lean notion named as Lean's, in a skippable note.

### Chapter 2
- **A2-1** (remark after 2.1 expanded with four helper names). **trim** (D2-4).
- **A2-2** (remark after 2.6 extended with `toNNReal`). **trim** (D2-5).
- **A2-3** (the arithmetic case checks, split into separate paragraphs, lines 9–21). Keep. The reader of §3 needs each rule to check later steps that use $0\cdot\infty$ and $\infty$. Nothing there is ornament.
- **A2-4** (the convergence definition kept; reader 1 asked to define the sum as the supremum). The decline was right (D2-2).

### Chapter 3
- **A3-1** (the closing paragraph kept, and now also signposted in the opening). **undo** the closing paragraph (D3-1).
- **A3-2** (the remark after 3.7 kept "for traceability"). **delete** (D3-3).
- Otherwise sound. Removing the preview before 3.2 and adding the note after Definition 3.3 both served the reader.

### Chapter 4
- No changes needed. The reviser's refusal to discuss the axiom of choice was right: `CONCEPT.md` §3 states Zorn's lemma as a fact.

### Chapter 5
- **A5-1** (Definition 5.5 and the 同相写像 paragraph kept, "partly holds"). **overturn**: remove them (B3). The reviser's reason, that 5.5 "represents a distinct planned declaration", does not hold. A D declaration that the text does not use need not appear (GUIDE §3, "normally").
- **A5-2** (remark after 5.15 expanded at the mathematics reviewer's request). **trim** (D5-3).
- **A5-3** (the finite-group example extended with citations of 2.4, 2.13 and 2.18). Keep. It is an example the reader can now check line by line, and each citation replaces a step the reader would otherwise have to supply.
- **A5-4** (the multiplication named $m$). Keep (B4).

### Chapter 6
- **A6-1** (Definition 6.6 kept as a definition with a proof). **overturn** to a proposition (D6-1).
- **A6-2** (the example now ends with the forward reference to 6.9). **alter** (D6-2).
- **A6-3** (the remarks after 6.6 and 6.9 extended; new index detail in 6.9). **trim** (D6-8, D6-1).
- **A6-4** (the coordinator removed the derivation of countable choice from Zorn in 6.5, `chapter-6/note.md`). Correct under GUIDE §4. No further change.

### Chapter 7
- **A7-1** (the transfer argument "previewed" with two examples ahead of the general claim, line 153). **alter** into the 主張 structure (D7-1). The preview helped, but it put a third layer between the reader and the argument.
- **A7-2** (the remark after 7.1 extended with `Nat.sInf_def`, `Finset.card`). **trim** (D7-6).
- **A7-3** (the example of $T_V$ inside the proof, line 147). Keep. It is one sentence and it fixes the direction of inclusion.

### Chapter 8
- **A8-1** (Lean remarks after 8.2–8.4 extended with bridge references; ch8 reader 1 asked for them to be cut, and the reviser kept them). **delete** (D8-5). This finding should have been taken.
- **A8-2** (the example rebuilt with a third rectangle so that the bound $12<16$ is not trivial). Keep. It now illustrates exactly the inequality of 8.1.
- **A8-3** (the cancellation in 8.4 written out in place). Keep. It replaced a pointer into another proof.

### Chapter 9
- No changes needed. Renaming the reference compact to $C$ and spelling out the inverse correspondences were right.

---

## The book's main weakness for its reader

The local steps are now checkable throughout. Six readers found no gap and no error, and the revisions removed most of the stops. The main weakness is the **lack of a top-level line**. A reader working through chapters 1–4 has no picture of why maximal families (chapter 4) or a content on compact sets (chapter 6) are coming. Each chapter's opening names only its next consumer, which is a single link and not the chain. The per-chapter readers could not see this, because each saw one chapter. All three whole-book readers saw it, but they read the book before the introduction existed. The introduction's table now carries most of the line. I-1 adds the two-sentence skeleton that the table buries, and D1-1, D8-1 and D9-1 make the openings that matter most state their part in it.

The second weakness is the proof of Theorem 7.8, the longest proof in the book. All three whole-book readers flagged it independently. D7-1 restructures it without adding length.

A tendency to watch in later rounds: the mathematics review keeps asking for fuller Lean remarks, and the revisers keep granting it. Left alone, the remarks grow back. B1 states the limit. Hold later revisions to it.

---

## Count of decisions

| Section | Decisions |
|---|---|
| Book-wide | 7 (B1–B7) |
| Introduction | 3 |
| Chapter 1 | 4 + 3 audit |
| Chapter 2 | 5 + 4 audit |
| Chapter 3 | 3 + 2 audit |
| Chapter 4 | 1 + 0 audit |
| Chapter 5 | 4 + 4 audit |
| Chapter 6 | 8 + 4 audit |
| Chapter 7 | 6 + 3 audit |
| Chapter 8 | 5 + 3 audit |
| Chapter 9 | 4 + 0 audit |

Items for the mathematics reviser: D6-1, on the correspondence only. No reader or checker reported a mathematical error.
