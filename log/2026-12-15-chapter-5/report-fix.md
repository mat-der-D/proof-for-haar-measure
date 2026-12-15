# Chapter 5 revision report

Chapter 5 now distinguishes the translated set from the map that produces it, gives the finite-group example the measure-theoretic steps it needs, and states the separation result in terms of an empty intersection. The decisions below refer to the draft reviewed in the five reports.

## Reader 1

| Finding, quoted by its opening words | Decision and action |
| --- | --- |
| 「元を開近傍の中で動かしたときに」 | Holds as a prose finding. The sentence gave no reason for the continuity assumption. I removed it and kept the definition. |
| 「$\iota$ は定義文の中で初めて現れます」 | Holds for the missing name for multiplication. I named the map $m$ and used its inverse-image notation in 5.4, 5.11, and 5.12. The introduction of $\iota$ was already clear. |
| 「写像 $L_g$ を……$g$ による」 | Holds. Using one noun for a map and a set obscured what belongs to a cover. The map is now described as multiplication on the left by $g$. Definition 5.1 and the glossary use 左移動 for the image set. |
| 「一つの元 $g$ で移す代わりに」 | Holds. The prose switched between the two factors. After Definition 5.2, I identify $AB$ as the union of $aB$ for $a\in A$ and give $\{g\}B=gB$. |
| 「写像の行き先の各点に、もとの点がちょうど一つ対応するとき」 | Holds. The reader already knows sets and maps, and 行き先 gives an imprecise definition of bijectivity. I removed that definition and the explanation of inverse maps. |
| 「$V$ の内部に一点でもあれば」 | Holds. I introduced $K$ and $V$ in the cover setup and used 内部が空でなければ. |
| 「単位元を含む開集合ならば」 | Holds. The setup now names $W$, the centers $c_i\in K$, and their translates $c_iW$. |
| 「$v\in V$ ならば $v^{-1}\in S$ かつ」 | Holds as a missing intermediate explanation. In 5.11 I unpacked both memberships that define $v\in V$ and checked both for $v^{-1}$. |
| 「定理5.14の証明中、$T$ に補題5.11を使う箇所では」 | Holds as a small reading aid. The previous sentence already guarantees an open identity neighborhood. I made that premise explicit at the application of 5.11. |
| 「互いに素な集合の列では空でない項は有限個であり」 | Holds. The finite-group example now cites Lemma 2.4 when it passes from the countable sum to a finite sum. |
| 「$A$ を含む開集合の値は $\mu(A)$ 以上」 | Holds for this and the parallel inner bound. I cited Lemma 2.18 for both before showing that the target sets attain the bounds. |
| 「各一点集合は開長方形だから」 | Holds. I stated that a subset of $G\times G$ is a union of singletons. |
| 「$A$ の各点に $L_g^{-1}(A)$ の元がちょうど一つ対応する」 | Holds. I stated that $L_g$ gives a bijection from $L_g^{-1}(A)$ onto $A$, and used equality of cardinalities. |
| 「十分小さい集合をどこへ移しても両方には届かない」 and 「一つの左移動が二つのコンパクト集合に届かない条件」 | Both hold. The metaphor could suggest two empty intersections. I rewrote the overview, renamed the section, and used explicit intersections in the separation argument. |
| 「左移動に使う集合が十分小さければ」 | Holds. The section now names $U$, $gU$, $K$, and $L$ before 5.14. |
| 「元 $g\in G$ による左移動の同相写像は」 | Holds as a presentation finding. The draft sounded like another assertion of continuity. Definition 5.5 now explicitly constructs the homeomorphism from $L_g$ and $L_{g^{-1}}$. |
| 「左右からの積が所定の開集合に収まるようにする」 | Holds. The overview now gives the compact set, the open set containing it, and the choice of an identity neighborhood. |
| 「同相写像の段落と定義5.5」 | Partly holds. Openness in 5.6 follows directly from 5.3 and 5.4, so I changed the proof and shortened the preliminaries. The numbered construction correctly represents the planned Lean definition, so I retained it and the short definition of homeomorphism. |
| 「補題5.11と定理5.12の重複」 | Holds. I reused the existing Lemma 5.11 in 5.12 and deduced $V\subseteq S$ from $V^2\subseteq S$ and $1\in V$. This removes the repeated argument within the existing numbering. |
| 「『群と位相群』冒頭の平行移動の導入文は短く」 | Agreed. It connects the reader's real-line example to the group laws. I kept it. |

The reported passes for the group identities, product topology, 5.3–5.9, the finite-cover part of 5.12, the inversion argument of 5.13, and the calculation in 5.14 hold. The Borel-domain argument and the image form of invariance also pass. The wording and local explanations addressed above were the issues.

## Reader 2

| Finding, quoted by its opening words | Decision and action |
| --- | --- |
| “The step $b=b1$ is silent” | The step is implicit and follows immediately from the just-stated identity law. It is adequate for the intended reader, so I kept the calculation. |
| 「写像の行き先の各点に、もとの点がちょうど一つ対応するとき」 and 「行き先からもとの点に戻す写像」 | The terminology finding holds. A separate introduction of injections and surjections is unnecessary with the reader's background in sets and maps. I cut both paraphrases and kept the definition of homeomorphism. |
| 「$L_g$ は全単射なので、$A$ の各点に」 | Holds. The example now explicitly gives the restricted bijection and its cardinality consequence. |
| 「元 $g\in G$ による左移動の同相写像は」 | Holds as a presentation finding. I made the forward/inverse pair the object constructed in 5.5. The named construction remains in its planned place. |
| 「$L_g$ による $A$ の像を左移動」 | Holds. The term now names the image set, and $L_g$ is described by its action. |
| 「互いに素な集合の列では空でない項は有限個であり」 | Holds. I added Lemma 2.4 for the finite sum, Lemma 2.18 for both comparison inequalities, Lemma 2.13 for the Borel domain, and the explicit conclusion from $\mu(\{1\})=1$ that the measure is nonzero. |
| 「開集合は開区間の和集合だから」 and 「どちらも開区間の逆像が開区間なので連続」 | Both identify the same implicit inverse-image rule. The reader can supply it, and writing it once is short. I stated it in the real inversion example and removed the redundant translation example. |
| 「$gU$ は $K$ と $L$ の両方に同時には交わらない」 | Holds. I used 「少なくとも一方と交わらない」 in 5.14. The quantifiers are the same. |
| 「一つの左移動が二つのコンパクト集合に届かない条件」, 「両方には届かない」, and 「左移動に使う集合が十分小さければ」 | Hold. I removed the metaphor from the overview and heading, and used $gU$ and the intersection condition in the section setup. |
| 「位相を備えた群で、開集合 $V$ が」 | The request for clearer syntax holds. Requiring a topological group would narrow Definition 5.10 beyond its Lean declaration, which only requires a group and a topology. I added the name $G$ and kept the wider domain. |
| 「開集合を移した先でも開集合として扱うには」 | Holds. I removed the vague sentence and gave the actual use of $gU=L_{g^{-1}}^{-1}(U)$ in the proof of 5.6. |
| 「第8章では、開集合に収まるようにコンパクト集合へ」 | Holds. The revised sentence names the identity neighborhood $W$ and says what happens when its elements multiply points of $K$ on the left. |
| 「V の内部に一点でもあれば」 | Holds as wording. The setup now names $V$ and says its interior is nonempty. |
| “The paragraph introducing 全単射, 逆写像 and 同相写像” | Partly holds. I removed the basic-map explanations and the real translation example, and made 5.6 independent of 5.5. I kept the homeomorphism definition and its Lean note because 5.5 represents a distinct planned declaration. |
| “Lemma 5.7 is not used within this chapter” | Holds. I verified its later uses and added the Chapter 8 reason for keeping compactness of the translated sets. |

I agree with the section-by-section checks of the group laws, real and set-product examples, finite covers, neighborhood inclusions, separation proof, invariance, and the finite-group calculation. The finite-group changes address exposition and citations. I found no mathematical error in the draft.

## Reader 3

| Finding, quoted by its opening words | Decision and action |
| --- | --- |
| 「元を開近傍の中で動かしたときに」 | Holds. I dropped the vague motive for continuity and kept the precise definition. |
| 「移動の基準となる点を選び」 and 「何個使えば…数える」 | Hold as objections to the amount of detail in the overview. I replaced these previews by the finite-cover task and explained the Chapter 8 neighborhood use in concrete terms. |
| 「開集合は開区間の和集合だから、その逆像も開集合である」 | Holds as a small reading aid. I stated the rule for the inverse image of a union. |
| 「同じ例で、加法を群の『積』とみなす対応」 | Holds. The real example now explicitly gives $m(a,b)=a+b$ as the group operation. |
| 「$L_g$ による $A$ の像を」 | Holds. The term 左移動 now identifies the set $gA$. The cover and separation paragraphs identify the particular sets they use. |
| 「補題 5.3 の記号 $L_{g^{-1}}^{-1}(A)$」 | Holds as notation friction. The statement now says in words that this is the inverse image under $L_{g^{-1}}$, while retaining the notation used later. |
| 「写像の行き先の各点に、もとの点がちょうど一つ対応するとき」 | Holds. I removed the paraphrase of bijectivity and the informal explanation of inverse maps. |
| 「元 $g\in G$ による左移動の同相写像は」 | Holds as an objection to presentation. I rewrote 5.5 as the construction of a homeomorphism from the two maps. |
| 「補題 5.6 は、定義 5.5 を経由せず」 | Holds. I made 5.6 use only 5.3 and 5.4. |
| 「実数直線を $g$ だけ平行移動する写像と」 | Holds. The justification is implicit in the real line's interval basis. I removed that repetitive example and made the union step explicit in the real inversion example. |
| 「単位元を含む開集合ならば」 | Holds. The setup now introduces $W$, $c_i\in K$, and the particular translates $c_iW$. |
| 「$r=\varepsilon/2$ とすれば」 | Holds. I introduced $\varepsilon>0$ before making the choice and stated which interval supplies the two summands. |
| 「$v$ と $v^{-1}$ がともに $S$ に入る」 | Holds as a compressed verification. I removed the second symmetrization proof by using 5.11 in 5.12. The proof in 5.11 now verifies both memberships explicitly. |
| 「第8章では、開集合に収まるようにコンパクト集合へ」 | Holds. I named the neighborhood $W$ in the setup to 5.13. |
| 「$gU$ は $K$ と $L$ の両方に同時には交わらない」 and 「両方に点を取ることはできない」 | Hold. The statement and setup now say that $gU$ misses at least one of the two compact sets. |
| 「前置きは、定理の主張に出てくる $V$ を」 | Holds. The preamble now introduces $U$ through its role in the cover. The theorem introduces $V$. |
| 「定義後の段落（$gA$ と $g^{-1}A$ の同値性）は正しい」 | Agreed. The omission noted afterward holds as a minor exposition point. I spelled out substitution of $g^{-1}$ into 5.3 and $(g^{-1})^{-1}=g$ in the reverse implication. |
| 「互いに素な集合の列では空でない項は有限個であり」 | Holds on both counts. I explained why nonempty terms supply distinct elements of a finite set and cited Lemma 2.4 for the reduction to a finite sum. |
| 「この位相の Borel σ-加法族が全部分集合の族になること」 | Holds. The example now invokes Lemma 2.13 before defining the Borel measure. |
| 「乗法と逆元を取る写像は連続である」 | Holds as a missing explanation. I identified the domains and showed that every subset of either domain is open, so each inverse image is open. |
| 「開集合を移した先でも開集合として扱うには」 and 「左移動した集合を逆像で書いておくと」 | Both hold. I cut the vague sentence and shortened the lead-in to 5.3. In 5.6 the relevant inverse image and the continuity of its map are explicit. |
| 「これで、例えば $B$ の元を $A$ の各点に右から掛けて」 | Holds. The definition now comes first and is followed by the union-of-translates identity in the same factor order. |
| 「第7章で互いに素なコンパクト集合を覆うときには」 | Holds as a wording finding. The revised preamble uses the named sets and their intersections. |
| 「その位相がさらに局所コンパクトであるときは」 | Holds. I stated Hausdorffness and local compactness as properties of $G$ with its topology. |
| 「$V$ の内部に一点でもあれば」 | Holds as wording. I introduced $V$ and used 内部が空でなければ. |
| 「このような写像で一つの集合を何度も移して」 | Holds. I removed the repeated-motion wording. The overview and proof describe a cover by different images. |
| 「全単射、逆写像、同相写像の段落、定義 5.5、その Lean 注」 | Partly holds. I compressed the preliminaries and removed the proof dependency in 5.6. The distinct planned definition and its optional representation note still serve the Lean correspondence. |
| 「冒頭の第7〜9章の予告段落、および各節冒頭の」 | Partly holds. The original previews sometimes assumed their own notation or a later construction. I shortened and clarified them. I kept application cues needed by the guide and by the reader to see the role of each result. |
| 「群の節冒頭の『実数の平行移動を二回続けて行うと』」 | The report accepts this as motivation. It introduces composition and inversion before the axioms, so I kept it. |

The checks on the group identities, the cover proofs, ordered products in 5.11–5.14, and the Borel-domain justification hold. The example before 5.12 is correct. The approximation families in 5.15 are nonempty, with $G$ among the outer indices and $\varnothing$ among the inner indices. The proofs of 5.11 and 5.12 still work without Hausdorffness. In 5.14, Hausdorffness supplies closedness of $L$. I found no further issues in those passages.

## Mathematics review

- 「Lean では、`Haar.IsRegularHaarMeasure` 自体は任意の位相を備えた群について述べ」. **Holds.** The observation that the five fields agree on the manuscript domain is correct. The draft cited extensionality alone and left the existence half of the correspondence implicit. It also left `BorelSpace` implicit and did not identify which evaluations are Borel. The revised remark names `BorelSpace` and `BorelSpace.measurable_eq`, restricts its claim to values appearing in the five conditions on Hausdorff topological groups, and points to the Lean note for Definition 2.16 for agreement and uniqueness on the measurable sets. That note names `Haar.exists_measure_of_measurable_values` and `Haar.measure_ext_on_measurable`. The revised note also names `Haar.measure_zero_apply` and explains that proof indices restrict the extrema to the sets satisfying the printed conditions.
- “The 15 numbered statements match their Lean declarations on the stated domains.” **Agreed.** I checked their headers, statements, and the lower-layer inputs used in the proofs. In 5.14 the new wording is equivalent to the negated conjunction in Lean. In 5.15 the definition is still on Hausdorff topological groups, where every set evaluated in the fields is Borel. There is no other mismatch to correct.
- “The later layers have the chapter 5 results they need.” **Agreed.** The covers still give finite centers, with centers in $K$ and enumerated in 5.9. The chapter still provides compactness and openness of translates, the two orders of multiplication for thickening, the full quantification over $U\subseteq V$ for separation, and all five Haar fields plus image invariance. These are the ingredients called for in layers 6–9.

## Writer report

The writer's “Numbered items,” “Other source declarations,” and “Earlier references” agree with the sources. The optional homeomorphism and centered-cover notes still trace the bundled Lean objects. The manuscript now uses 5.11 for the right-thickening step, and still gets left thickening by inversion. This continues to match the individual statements proved by the wrappers around the private two-sided result in Lean.

| Finding or risk, quoted by its opening words | Decision and action |
| --- | --- |
| “In Lemma 5.4 the reader must connect” | The potential difficulty is real, and the draft already made the slice explicit. I kept the argument fixing $g$ and shortened its notation by using $m^{-1}(O)$. |
| “The finite intersection in Theorem 5.12 has to supply” | Agreed. I kept the finite-cover and intersection steps and checked that the new use of 5.11 still gives a single $V$ inside every selected $B_x$. |
| “Lemma 5.13 asks the reader to keep an image” | Agreed about the possible difficulty. The argument was followed by the readers, and the ordered inverse product and compact image are justified. I clarified the setup alone. |
| “At Definition 5.15 the two bounds serve different sets” | Agreed. The Borel-domain setup and both extrema remain. The finite-group example now cites the two bounds and clearly identifies the sets attaining them. |
| “`manuscript/GUIDE.md` §3 could clarify” | The issue is real locally. The current guide allows an optional Lean note, which suffices for this instance. I revised the note to 5.15. |
| “The separation row of `DECOMPOSITION.md` should include the Hausdorff hypothesis.” | Holds for the plan row. The chapter and Lean already have it, and the proof uses it to make $L$ closed. The manuscript changes only the wording of the separation conclusion. The plan is outside the revision scope. |
| “The regularity row could also record” | Holds as a possible precision improvement to the plan. The Lean predicate requires a group, a topology and a Borel structure. The 5.15 note now distinguishes that setup from the manuscript's Hausdorff topological group setting. |
| “The two-sided thickening proof in the decomposition fits the Lean code.” | Agreed. I retained the separate right and left statements and the shorter inversion proof of 5.13. |
| “I found no issue with the existing terminology rows.” | Agreed for the rows introduced before Chapter 5. The reader reports establish an issue with the Chapter 5 左移動 row. I updated it to match Definition 5.1. |

The writer's verification identified relevant risks and reported the draft's own results. The checks below apply to the revision.

## Numbered items and verification

All 15 numbers, kinds, and Lean names are unchanged. Definition 5.1 clarifies the term for the image, Lemma 5.3 glosses its inverse-image notation, Definition 5.5 states its construction explicitly, and Definition 5.10 names the underlying group. Theorem 5.14 now says that at least one intersection is empty. Each of these edits preserves the mathematical content. The proof of 5.6 now cites 5.3 and 5.4 directly. The proof of 5.12 now applies 5.11 to the finite intersection $S$.

| Change | Most likely failure and what I checked |
| --- | --- |
| Overview, group setup and the real additive example | Introducing group notation too early or making real inversion depend on the product topology. I checked that the overview describes the later uses in ordinary language, that $m$ is defined before every use, and that the one-variable inverse-image argument uses only the interval basis and unions. The two-variable argument still uses Lemma 1.14. |
| Left-translation terminology, Definition 5.2 explanation, and 5.3 notation | Swapping the factors or confusing an inverse map with an inverse image. I checked $AB=\bigcup_{a\in A}aB$ even with an empty factor, $\{g\}B=gB$, and $x\in gA$ exactly when $g^{-1}x\in A$. The glossary's Lean entry names the image set. |
| Definitions and proofs around 5.5–5.7 | Dropping the inverse or its continuity when shortening the construction. I checked that the two displayed inverse laws hold on all of $G$ and that 5.4 covers both maps. In 5.6 the inverse image is under $L_{g^{-1}}$, and in 5.7 the compact image is under $L_g$. Chapter 8 uses compactness to treat the translates as Borel in its Hausdorff setting. |
| Cover preambles of 5.8 and 5.9 | Suggesting the centers of the first cover must lie in $K$, or conflating centers with translated sets. I checked that the first setup uses nonempty interior and the second uses $1\in W$ with centers in $K$. The proofs, including the empty selection $n=0$, still establish their original statements. |
| Definitions and proofs around 5.10–5.13 | Narrowing the symmetry definition, dropping the common neighborhood, or reversing factors. I kept the group-with-topology domain in 5.10 and verified $\varepsilon/2>0$. In 5.11, involution ensures $v^{-1}$ belongs to both factors of $S\cap\iota^{-1}(S)$. In 5.12, $S$ is open and contains $1$, even for the empty finite intersection. Then $V\subseteq V^2\subseteq S\subseteq B_x$ for each selected $x$, and $k\in A_x$ implies $kv\in O$. The setup to 5.13 specifies left multiplication, matching $WK\subseteq O$. |
| Section heading, statement, and proof of 5.14 | Reading the claim as disjointness from both compact sets, or choosing the neighborhood after $g$ or $U$. I checked that the single $V$ precedes both universal quantifiers, that the new conclusion is equivalent to Lean's negated conjunction, and that $T$ satisfies the premise of 5.11. The ordered product $k(u^{-1}v)=\ell$ is unchanged. |
| Lean note at 5.15 and the image form of invariance | Equating Lean's values on arbitrary subsets with values of the manuscript measure, using extensionality for existence, or changing the regularity index sets. I checked both directions of the measure correspondence against the code and Definition 2.16's note. The zero measure has zero Borel values by `Haar.measure_zero_apply`, and those values determine it by extensionality. Proofs of admissibility in the extrema contribute precisely the values for the qualifying sets, by the indexed bound rules used in the two private regularity lemmas in `Haar/Measure/CompactContent.lean`. In the invariance paragraph I checked the substitution $g\mapsto g^{-1}$ and Borel measurability in both directions. |
| Finite-group example | Using countable additivity before it is shown, or evaluating a measure outside its domain. I checked that the given topologies make the two operations continuous and all subsets of $G$ Borel. Disjoint terms have distinct representatives when nonempty, and 2.4 reduces the sum to those terms. This proves additivity before monotonicity is invoked. The restricted bijection proves invariance, $\{1\}$ gives positive mass, and the target sets themselves attain the two regularity bounds. |
| Scope and numbering | Unintentionally changing finished content, earlier glossary entries, or a numbered item header. I compared file hashes, the glossary prefix, and the full list of chapter 5 item headers against the initial files. Exactly the two requested manuscript files changed and this report was added. |

`python3 checks/check_manuscript.py` exited successfully and printed `4 chapter file(s), 54 numbered item(s), 0 error(s)`. Chapter 5 has **239 Markdown source lines** (237 before revision). The terms file has **83 lines**. Lean correspondence was checked against source. Lean compilation was unavailable in this working copy.
