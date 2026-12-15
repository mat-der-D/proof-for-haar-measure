# Chapter 2 revision report

I used the background in CONCEPT.md §3 to judge the reported gaps. The revision makes the extended-real conventions and the proof transitions explicit and completes the two Lean remarks.

## Reader 1

### Places where the reader could not follow

- **1-1, “空集合の上限は $0$…” — holds.** In the extended order the reader needs to know which bounds are allowed and why every element bounds the empty set. I defined both kinds of bound, derived the empty values, clarified the finite-elements condition, and gave the empty-index calculation in 2.6.
- **1-2, “有限の値をもつ集合の和集合でも…” — holds.** The example motivating infinity requires allowing infinitely many sets. The sentence now speaks of a countable union of individually finite-valued sets.
- **1-3, “値が $0$ の項を含む有限和に…” — holds.** The finite-sum aside has no role in the chapter. I removed it and kept the arithmetic convention $0\cdot\infty=0$, which is needed for zero scaling and later measure calculations.
- **1-4, “$d>a$ ならば…” — holds.** The sum is impossible because $a$ is an upper bound. I stated the contradiction and announced existence and uniqueness before introducing the sum notation.
- **1-5, “$B=\infty$ ならば逆の不等式も…” — holds.** The direction was recoverable, but the explicit statement that the left side is at most $B$ reads directly.
- **1-6, “開集合をすべて含む最小の σ-加法族…” — holds.** Existence and the level at which the intersection is taken were both implicit on first reading. The construction now comes before Definition 2.11 and explicitly names the intersection $\mathcal B$ and what belongs to it.
- **1-7, “有限和の各項に $c$ を掛けてから…” — holds.** The scaling proof uses the extension of binary distributivity to finite sums of extended values. I named the induction.
- **1-8, “$\sum_{i\in J}$ over a finite $J$…” — holds.** The same notation is used for the two constructions. I made their agreement explicit for finite $I$ using the largest finite subsum $s_I$.

### Japanese and proposed cuts

- **“集合の外側を取ったり…” — holds.** I used Chapter 1's terms 補集合 and 和集合.
- **“最初の $n$ 項の和 $n$ に…” — holds.** The example now gives the partial sum first and then states that it grows without bound as $n$ grows.
- **“The fourth and fifth paragraphs…” and “足す元が $\infty$ ならば…” — holds on readability.** I split the arithmetic checks into short paragraphs and stated the monotonicity inequalities directly. I kept monotonicity for an arbitrary fixed extended factor, which the arithmetic definitions establish in one short case.
- **“本文の関数を可測でない集合に仮の値を置いて延ばすと” and “写し込み” — holds.** I used 拡張する for the function and 変換する for the scalar conversion.
- **“測度の等しさは、定義 2.16 により…” — holds on placement and wording.** I moved equality to the exposition following the measure definition and stated the pointwise rule directly. Later uniqueness arguments use it.
- **“The section 「測度と有限個の集合」 puts…” — holds on findability.** I placed the name and formula for the constant multiple before its verification and kept the zero measure in its own paragraph. The objection to unnumbered prose does not hold here. Later chapters can refer to the named operations, and the corresponding Lean lemmas evaluate measures on all subsets as representation bridges.
- **“Theorems 2.12 and 2.13 restate…” — holds on overlap.** I shortened the proof of 2.12 to an application of minimality. The proposed merger does not hold under the guide. Theorem 2.12 is a required M result, and Lemma 2.13 is cited within the chapter and used later.
- **“The 「収束」 definition…” — does not hold as a reason to replace it.** The two order tests are self-contained, as all three reader reports confirm. The layer plan calls for identifying this limit with the supremum. Defining the sum as the supremum would turn 2.1 into a restatement. I kept the construction and clarified the tests and their use.
- **“The sentence in 1-3 above…” — holds.** I removed the finite-sum aside for the reason recorded in 1-3.
- **“全部分集合からなる σ-加法族があるので…” — does not hold as a cut.** The sentence gives an immediate witness that the collection being intersected has a member. Keeping it also lets the construction proceed directly without appealing to an empty-intersection convention at the level of families.

**“None found” and “Sections that read well” — confirmed.** Distributivity handles zero before infinity. The sum proof uses inclusion and both strict tests. The bounds proofs use nonemptiness in 2.5 and the reciprocal in 2.6. Difference closure, the inverse-image argument, and the finite-cover induction are valid. The references for Hausdorff closedness, finite padding, Dirac measure, zero measure, and scaling supply the needed hypotheses. The edits address the reported points of friction.

## Reader 2

### Places where the reader could not follow

- **1-a, “$a=0$ では上からの条件だけがあり…” — holds.** A reader could switch the names of the tests. Both names now appear in the bullets, next to $b<a$ and $b>a$, respectively.
- **1-b, “$d>a$ ならば…” — holds.** The chosen finite sum would exceed its upper bound. I wrote the contradiction explicitly.
- **1-c, “添字集合 $I$ をもつ非負拡張実数の族…” — holds as a small transition.** Chapter 1 introduces an indexed family of sets. I used the same one-value-per-index explanation for numbers and added the corresponding glossary row.
- **1-d, “二つ目の等号では、有限和の各項に…” — holds.** I named induction for finite distributivity and stated why the finite subsum is independent of the order of addition.
- **1-e, “$Y$ の部分集合の列 $(B_i)_{i\in\mathbb N}$ に対して…” — holds.** The identities are unconditional, while using Borel closure requires $B_i\in\mathcal S$. The proof now states that hypothesis, identifies the right sides as Borel in $X$, and gives the resulting memberships in $\mathcal S$ on $Y$.
- **1-f, “定義 2.11 が、最小性の存在を示す前に…” and “$A\in\mathcal B$ とする” — holds.** Existence now precedes the definition and $\mathcal B$ is named as the intersection before its membership is used.
- **1-g, “有限個の集合に対する「互いに素」が未定義” — holds as an issue of scope.** The condition on different indices works uniformly for finite and infinite families. I stated it before 2.16 for a general indexed family.
- **1-h, “空でない集合の上限は、$\infty$ を含むか…” — holds.** I made the two alternatives explicit, including that the real upper bound concerns the set of finite elements.

### Japanese and proposed cuts

- **“有限の値をもつ集合の和集合でも…” — holds.** The revision gives the number of sets and says whose value may be infinite.
- **“最初の $n$ 項の和 $n$ に有限な上界がないので” — holds.** I separated the equation for the partial sum from its unboundedness.
- **“$\mathcal S$ の元からなる任意の列” and “集めたどの族” — confirmed as acceptable.** The first phrase specifies a sequence of members. The second refers to the candidate σ-algebras, now explicitly introduced as the families being intersected. No wording change is needed at those uses.
- **“測度の等しさは、定義 2.16 により…” — holds.** I moved and simplified the rule. It remains available for the later proofs of equality of measures.
- **“選んだ集合の和集合の測度が…” — holds.** I replaced the ambiguous description with the inequality over $J$ and spelled out the scope of the induction.
- **“値が $0$ の項を含む有限和に…” — holds.** I removed the aside about an infinite coefficient and kept the multiplication convention.
- **“上と下の条件を同時に使うときは…” — holds.** The sentence is unused in the chapter. I removed it. The union $J_0\cup L$ in the uniqueness proof still has a role, since it enforces the upper test while containing the indices of $s_L$.
- **“しかも $\mathcal B$ は集めた各族に…” — holds on duplication.** The construction establishes minimality before the definition. The proof of 2.12 now invokes that property directly.
- **“補題 2.13 は定義の再述…” — confirmed on scope.** I kept both numbered results with short proofs. They have distinct Lean declarations and are used as references.

**“見つかりませんでした” and “セクションごとの確認” — confirmed.** I found no false numbered statement or proof. I checked the distributive cases, existence and uniqueness of the sum, nonemptiness for addition, the reciprocal for positive scaling, both set identities, and the finite-cover induction. The Borel example uses real rays and intersection closure. The Dirac example uses 2.4 with the supports now stated.

## Reader 3

### Places where the reader could not follow

- **1, “値が $0$ の項を含む有限和に…” — holds.** The aside was an interruption. I removed it and retained $0\cdot\infty=0$.
- **2, “空でない集合の上限は…” — holds.** The revised text defines the bounds in the extended order and states the two ways the supremum of a nonempty set can be infinite.
- **3, “加える元や掛ける元を固定すると…” — holds on readability.** I separated the addition and multiplication checks. The start of 2.5 now names monotonicity at its first step, where the reader can see why it matters.
- **4, “The definition of…” — confirmed.** The convergence tests require only finite sets and inequalities. I kept them and supplied their names.
- **5, “Uniqueness of the limit is not announced” — holds.** The text now announces both existence and uniqueness before giving the notation.
- **6, “$d>a$ ならば…” — holds.** I stated that exceeding $a$ contradicts its upper-bound property.
- **7, “最初の $n$ 項の和 $n$ に…” — holds on wording.** The example now distinguishes the value $n$ from the fact that it is unbounded as $n$ varies. The Archimedean fact is within the reader's background.
- **8, “Reads well. Both proofs are complete” — confirmed.** The substantive proofs of 2.5 and 2.6 stand. I clarified the direction of the inequality and added the explicit empty-index calculation in response to Reader 1.
- **9, “Definition 2.11 says ‘最小の σ-加法族’…” — holds.** I moved the construction ahead of the definition and stated that $\mathcal B$ is the intersection. The proof of 2.12 now cites minimality.
- **10, “可測集合を有限個並べ” — holds as a small clarification.** I specified that the elements of $J$ are enumerated and the corresponding sets are put in that order before padding.
- **11, “Lemma 2.15: the two identities…” — confirmed.** The definition of inverse image from Chapter 1 suffices to check both identities pointwise. I kept that argument and made the closure hypotheses explicit in the following sentences.
- **12, “可算和の値は補題 2.4 による” — holds.** The two cases now give the singleton and empty supports used in 2.4.
- **13, “二つ目の等号では、有限和の各項に…” — holds.** I attributed the finite-sum step to induction using distributivity.
- **14, “帰納法の仮定で $\mu(C)$ を…” — holds on precision.** The draft described the intermediate inequality in words. I gave its formula for every finite selection of measurable sets and stated which index set the induction hypothesis covers.

### Japanese and proposed cuts

- **“集合の外側を取ったり…” — holds.** I used standard complement and union terminology.
- **“有限の値をもつ集合の和集合でも…” — holds.** I specified a countable union of individually finite-valued sets. That resolves the ambiguity without requiring an example that already assigns lengths to measurable sets.
- **“上から押さえる” — holds.** I used direct inequalities in 2.19.
- **“最初の $n$ 項の和 $n$ に…” — holds.** I separated the partial-sum value from its growth, as in item 7.
- **“延ばす”, “写し込み” — holds.** I used standard verbs in both Lean remarks.
- **“The first paragraph of `σ-加法族…” — confirmed.** The two motivations are useful and brief. The σ-algebra passage received the terminology fix above. The motivation before 2.16 needed no rewrite.
- **“The long paragraph on associativity…” — holds on density.** I broke the laws into separate paragraphs. The one-sentence cut would omit why grouping works when both $0$ and $\infty$ occur in a product.
- **“The zero measure and Dirac measure examples…” — holds for Dirac as a dependency observation.** I kept Dirac as a first worked verification of Definition 2.16. The zero measure is used immediately for scaling by zero and again in the later uniqueness argument.
- **“The chapter-opening list of forward references…” — confirmed.** The three forward references give orientation. I kept the opening paragraph.

**“None found” and “Sections that read well” — confirmed.** The one-sided convergence tests, both order-bound proofs, the σ-algebra closure proofs and the route from finite additivity to the finite-cover estimate are sound. The specific reading difficulties above warranted local edits.

## Mathematics review and writer's report

### The two mathematical findings

- **“2.1 — Imprecise Lean remark…” / “Lean では、有限部分和が…” — holds.** The draft identified the ray tests and finite-support branch. The infinite-support branch of `tsum_def` also needs existence of a `HasSum` value and identification of the value used there. The new remark names `ennreal_hasSum_finset_sup` and `ennreal_eq_finset_sup_of_hasSum` and retains the existing finite-support bridge. I checked both branches in the proof of `Haar.ennreal_tsum_eq_finset_sup`.
- **“2.6 — Imprecise Lean remark…” / “Lean では、有限な正の数 $c$ を…” — holds.** Forward coercion alone leaves the use with a compact mass implicit. I gave the finite positive extended value's `toNNReal` coefficient, its positivity via `ENNReal.toNNReal_pos`, and the round trip via `ENNReal.coe_toNNReal`. I checked both names against their use in `Haar/Uniqueness/Rectangles.lean` and retained `ENNReal.coe_ne_top` for the forward direction.

### Numbered correspondence checked against both reports

“All 19 numbered statements agree…” and the writer's “Numbered items” inventory hold. I checked the correspondence and the mathematical risks item by item. The table uses opening wording from the mathematics review and records the relevant check.

| Item and opening of finding | Check and disposition |
| --- | --- |
| 2.1, “has arbitrary index type” | No summability hypothesis was added. I made the upper-bound contradiction explicit and checked the endpoint tests and empty family. |
| 2.2, “compares two families on one index type” | Comparison uses the same finite index set on both sides and then takes the supremum. No local change. |
| 2.3, “uses `Finset.range n`” | Every finite selection lies in a prefix, including the empty prefix. I revised only the wording in the following example. |
| 2.4, “requires vanishing outside the chosen finite set” | The union with the support counts shared indices once and adds only zeros outside it. No local change. |
| 2.5, “requires `Nonempty`” | The finite case still uses a nonempty index set to bound $a$ before subtracting. The infinite case now states the direction directly. |
| 2.6, “gives both equalities” | One positive finite coefficient serves both formulas, including empty families. I added the empty calculation and completed the coercion remark. |
| 2.7, “stores a predicate on subsets” | The empty, complement, and sequence-union conditions still agree. No change to the definition. |
| 2.8, “assumes measurability only for indices in the selected finite set” | Enumeration is of indices, so equal sets at distinct indices are allowed. The empty selection pads to the all-empty sequence. |
| 2.9, “has both measurability hypotheses” | The identity for $A\setminus B$ has the correct order of operands. No local change. |
| 2.10, “asserts binary intersection closure” | The proof still applies difference closure to $A$ and the measurable complement $B^c$. No local change. |
| 2.11, “Mathlib's `borel` is…” | The paper construction checks all three closure axioms and both inclusion properties. I moved it ahead of the definition. |
| 2.12, “takes an arbitrary σ-algebra” | Minimality gives inclusion of the Borel family in the supplied family. I shortened the proof to that application. |
| 2.13, “concludes measurability in an installed σ-algebra” | The shared `BorelSpace.measurable_eq` remark identifies the measurable family with the Borel family. No local change. |
| 2.14, “has exactly the Hausdorff and compactness hypotheses” | Theorem 1.9 gives closedness, and Lemma 2.13 applies to the complement. No local change. |
| 2.15, “has a continuous map and a measurable target set” | The inverse images, complements and closures are taken on their respective spaces. I made the membership assumption in the closure step explicit. |
| 2.16, “evaluates on all sets” | The paper definition still gives both laws on the σ-algebra. The general definition of disjointness applies to the same sequences. The two adapter names still give existence and uniqueness on the Lean side. |
| 2.17, “uses `Fin n`” | An empty or nonempty finite family can be padded by empty sets without changing its union or disjointness. No local change. |
| 2.18, “requires both sets to be measurable” | The difference is measurable and adds a nonnegative value, including an infinite one. No local change. |
| 2.19, “requires measurability of `B` and of the chosen sets” | The overlap is removed in the binary case. The induction uses subadditivity on the remaining union and one selected set. The final comparison uses the cover inclusion and measurability of the union. |

### Remaining observations in both reports

- **Math, “Extended arithmetic and bounds” and “Convergence and sequence notation” — hold.** The arithmetic case checks and pointwise inequalities remain valid. The simultaneity observation about two finite sets is valid and dispensable for the paper proof. I removed it as Reader 2 suggested and kept the two tests and their endpoint behavior.
- **Math, “Sum examples”, “σ-algebra examples and Borel construction”, and “Borel interval example” — hold.** The finite telescoping sum and the unbounded all-ones sum are valid. The two sample σ-algebras include the empty-space case. The Borel construction still uses the powerset witness and closure at each candidate. The interval example still takes the complement in $\mathbb R$ and intersects two Borel sets.
- **Math, “Dirac measure”, “Zero measure, equality, and scaling”, and “Binary and finite subadditivity” — hold.** I preserved these results and clarified their supporting steps. Dirac needs a point and no measurable singleton. The zero factor uses the convention at infinity. The two-set estimate and its iteration use only nonnegative masses and the selected sets' measurability.
- **Math, “Every layer 2 dependency listed for a later layer…” and “All backward references…” — hold.** Layers 4 and 7 require no layer 2 result. Layer 3 retains the sum and measure axioms. Layers 5 and 6 retain Borel generation and the measure and supremum lemmas. Layers 8 and 9 retain the measurable-set estimates, scaling, and equality on the paper domain. I confirmed the chapter 1 closedness citation as Theorem 1.9.
- **Writer, “Both M results are numbered” and “Unnumbered declarations…” — hold.** The source still has 31 declarations, 16 that name items and 15 accounted for by the unnumbered inventory, with three Mathlib definitions naming the remaining items. The order of the closure lemmas and the padding argument still work. The inventory's observation that the union of two tails enforces both tests remains true. That observation left the paper exposition. The two limit bridges now appear explicitly in the Lean remark.
- **Writer, “Theorem 1.9, `Haar.compact_isClosed`…” — holds.** The citation uses the Chapter 1 manuscript number, Theorem 1.9. No problem found.
- **Writer, “The two tests before Theorem 2.1…”, “The Borel construction moves…”, and “The proof of Lemma 2.19 bounds…” — hold as reading risks.** The sum proof still retains the larger subsum by taking $J_0\cup L$. I clarified its other contradiction and named the tests. I named the Borel intersection and showed how membership transfers between the two spaces in 2.15. The finite-cover proof now states its intermediate estimate and preserves the final comparison by inclusion.
- **Writer, “`GUIDE.md` needs no change…”, “I found no existing entry…”, and “In `DECOMPOSITION.md`…” — hold for the draft.** The guide and shared Borel remark still suffice. The revised prose adds the family and convergence usages and moves the first uses of bounds and disjointness, so I updated the chapter 2 glossary rows. The suggested description of the zero and scaling declarations as representation bridges is accurate. The existing prose and Lean remark already convey the required correspondence, and the decomposition needs no edit for this revision.
- **Writer, “Scope and later uses”, “Item correspondence”, “Extended arithmetic”, “Measurability”, “Measure arithmetic”, and “Terms and presentation” — confirmed.** The checks below record the risks affected by the revision. The writer's successful format check and 314-line count are the baseline for the new check.

## Checks on the edits

| Change | Most likely failure and what I checked |
| --- | --- |
| Motivation and arithmetic wording | The revised prose could leave a finite union as the source of infinity or overlook $0\cdot\infty$ when regrouping. I checked that the union is countable and that the grouping, distributivity and monotonicity checks cover zero, positive finite values and infinity. |
| Extended order and 2.5–2.6 | It would be easy to mix the two empty bounds or subtract an infinite value. Every extended value bounds the empty set both ways, and $0$ and $\infty$ are the respective endpoints. Positive finite scaling fixes both. The subtraction in 2.5 still follows the proof of finiteness. |
| Family, sum, and example | The tests could be swapped, or the proof could choose a finite set that fails one of its two inclusions. I checked $b<a$ and $b>a$, $J_0\subseteq J_0\cup L$ and $L\subseteq J_0\cup L$, the upper-bound contradiction, and the finite maximum at $J=I$. The all-ones prefix is $n$, including $n=0$. |
| Lean remarks for 2.1 and 2.6 | The summation note could skip the existence witness or conflate its finite and infinite branches. The scaling note could allow zero or infinity as the positive finite coefficient. I traced the named local declarations and both conversions in the supplied Lean proofs. The paper proofs remain complete when the remarks are skipped. |
| σ-algebra introduction, 2.8, Borel construction, and 2.15 | The edits could confuse indexed sets with σ-algebras or reverse the inverse-image direction. I checked that padding leaves the union fixed, $\mathcal B$ contains subsets of $X$ and inherits all three axioms, and $B_i\in\mathcal S$ is a target-side assumption that yields Borel inverse images in the source. |
| Disjointness, equality, Dirac and scaling | General disjointness could accidentally forbid repeated empty sets. Equality could be stated for measures with different domains. I checked the distinct-index condition, the common domain of equality, the exact support in each Dirac case, and finite distributivity by induction from the empty sum with $c\cdot0=0$. The separate case $c=0$ remains valid for infinite values. |
| 2.19 induction and wording | The induction could require a disjoint cover or implicitly require the proper subset of the selection to cover $B$. I checked that the intermediate formula concerns only the measurable union, the base case is $0\le 0$, and the final comparison with $B$ is made after the induction. |
| Glossary | I checked the first locations of bounds and disjointness and the Lean forms for the added family and convergence rows. The Chapter 1 rows match the original bytes. |

## Numbering and verification

All 19 chapter 2 item headers retain their numbers, kinds, order, and Lean names. Definition 2.16 now uses the equivalent disjointness condition introduced immediately above it. Definition 2.11 follows its unnumbered existence construction. The proofs of 2.1, 2.5, 2.6, 2.8, 2.12, 2.15, and 2.19 received the edits described above. All numbered statements retain their mathematical content.

- `python3 checks/check_manuscript.py` exited with code 0 and printed `2 chapter file(s), 33 numbered item(s), 0 error(s)`.
- `wc -l` measured 336 lines in `manuscript/02-measures.md`, up from 314, and 57 lines in `manuscript/terms.md`, up from 55. The counts include blanks and fences.
- The Lean correspondence was checked against the supplied source. The copy has no Lean build, so the automated result is a manuscript format check.
- A before-and-after comparison confirmed that the earlier chapter, the earlier glossary rows, and the other repository files match their originals.
