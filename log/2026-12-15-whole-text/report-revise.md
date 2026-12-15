# Manuscript revision report

The introduction, Chapters 1–3 and 5–9, and `manuscript/terms.md` were revised. Chapter 4 required no edits. I-2 remains pending the human’s repository URL decision. The one finding referred for mathematical judgment, D6-1, holds and was implemented.

`python3 checks/check_manuscript.py` exited with status 0. It printed the following result.

```text
10 chapter file(s), 83 numbered item(s), 0 error(s)
```

I also checked numbered pointers in the glossary, the 24 Lean remarks and their sentence counts, and the mathematical steps affected by the edits against the local Lean source. Lean was not run because this copy has no Lean build.

## Numbered items and citations

The old Definition 5.5 was removed from `manuscript/05-topological-groups.md`. Its Lean declaration, `Haar.leftTranslateHomeomorph`, is still in `Haar/Topology/Group.lean`. The deleted passage contained one pointer to Lemma 5.4 and no other item cited the deleted definition.

| Old | New | Lean declaration |
|---|---|---|
| Lemma 5.6 | Lemma 5.5 | `Haar.isOpen_leftTranslate` |
| Lemma 5.7 | Lemma 5.6 | `Haar.compact_leftTranslate` |
| Theorem 5.8 | Theorem 5.7 | `Haar.finite_translate_cover` |
| Lemma 5.9 | Lemma 5.8 | `Haar.finite_centered_translate_cover` |
| Definition 5.10 | Definition 5.9 | `Haar.SymmetricOpenOne` |
| Lemma 5.11 | Lemma 5.10 | `Haar.exists_sym_square_subset` |
| Theorem 5.12 | Theorem 5.11 | `Haar.exists_right_thickening` |
| Lemma 5.13 | Lemma 5.12 | `Haar.exists_left_thickening` |
| Theorem 5.14 | Theorem 5.13 | `Haar.exists_separating_neighborhood` |
| Definition 5.15 | Definition 5.14 | `Haar.IsRegularHaarMeasure` |

The scripted renumbering updated 44 occurrences and verified that each cited Lean declaration stayed the same. The affected files were `00-introduction.md` (1), `05-topological-groups.md` (6), `06-compact-content.md` (1), `07-covering-numbers.md` (7), `08-uniqueness-on-compacts.md` (15), `09-haar-theorems.md` (8), and `terms.md` (6), all under `manuscript/`. The later removal of three Chapter 8 remarks removed three of those pointers. D7-5 added one pointer to the new Definition 5.14, giving 42 final pointers in the renumbered range. I checked the remaining occurrences of the reused numbers against their targets.

Definition 6.6 became Proposition 6.6, with `Haar.CompactContent.outerMeasure` retained. Its glossary pointer was the only citation that needed a kind change. These are the only changes to numbered items.

## Book-wide decisions

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| B1 | Done | Removed the seven specified Lean remarks in Chapters 3, 5, 7, 8 and 9, and trimmed or rewrote the remarks named in the chapter decisions below. Checked the count of 24, the opening 「Lean では」 and the one- or two-sentence length of each remark. The main risk was losing a bridge needed to trace a statement. The earlier compact-set, measure, Borel and Haar-predicate notes still supply those bridges. |
| B2 | Done | Removed the duplicate skip notice from `01-compactness.md`. Checked that `00-introduction.md` still has the single notice. |
| B3 | Done | Removed the old Definition 5.5 and its surrounding paragraph and remark. Renumbered the ten following items and checked declaration targets, including same-kind citations that the checker alone could miss. In `terms.md` removed 同相写像 and 逆写像 after checking that both terms vanished from the chapters. Kept 全単射, which the finite-group example uses. |
| B4 | Done in the approved passages | Renamed the sigma-algebra in 3.7, the compact test sets in 6.8, 6.9 and 9.1, and the rectangle bound in Chapter 8. Checked binding and scope in each proof. The editor declined the changes to the local uses of `m`, `T`, `P`, `S` and `L`. Those uses were left as written. |
| B5 | Not done, declined | Left the approved Japanese wording variants and local indexing conventions as written throughout the manuscript. |
| B6 | Done in part, as directed | Changed the kind of 6.6 and its glossary pointer. The editor declined kind changes to Theorem 2.12 and Proposition 8.3. Checked the three item headers and their citations. |
| B7 | Done | Added the proof skeleton to `00-introduction.md` before the existing table. Checked that the two branches lead independently to Chapter 9 and that Chapter 1’s opening is about its own material. |

## Decisions by file

### `manuscript/00-introduction.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| I-1 | Done | Added three sentences before the table. Existence runs from normalized counts through compact content and the two measure constructions to left invariance. Uniqueness runs from finite rectangle comparison through regularity to Borel sets. Checked that the outline names a cluster value and makes no claim of full convergence or preservation of every compact content value. |
| I-2 | Not done, deferred | Kept the existing sentence about the repository. The coordinator reserved the public URL for the human’s decision. |
| I-3 | No change, as directed | Checked the introductory references to both final theorems, the Haar predicate, Zorn’s lemma and Chapter 6’s definition of content. The Haar predicate pointer was updated under B3. |

### `manuscript/01-compactness.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D1-1 | Done | Rewrote the opening around the chapter’s topics and their later uses. Checked the closedness applications in Chapters 2 and 6, the compact neighborhoods in Chapters 6 and 8, and the rectangle basis in Chapter 5. The technical preview of 1.13 was removed and its immediate lead-in remains. |
| D1-2 | Done | Defined general set difference before its first use in Lemma 1.1. Kept relative complement as the case with ambient set \(X\). Simplified Lemma 2.9 and updated `terms.md`. Checked that its proof still uses the same identity with complement and union. |
| D1-3 | Done | Removed the duplicate notice. See B2 for the check. |
| D1-4 | Done | Kept the first sentence of the note to 1.12 and the four other Chapter 1 notes. Checked that the proof of 1.12 can use the earlier interior inclusion and that its remaining note describes the Lean representation. |

### `manuscript/02-measures.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D2-1 | Done | Added Chapter 6 to the lead-in on addition and suprema. Checked both additions of a fixed summand in the proof of 6.8 against Lemma 2.5. |
| D2-2 | Not done, declined | Kept the two convergence tests as the definition of the sum, so Theorem 2.1 continues to prove the supremum characterization. |
| D2-3 | Numbering declined, pointer done | Kept the zero measure and scaling unnumbered. The revised pointer in 9.2 names the section where scaling is defined and proved to give a measure. |
| D2-4 | Done | Replaced the remark to 2.1 with two sentences about `tsum`, `HasSum`, the public equality, and the source file containing the convergence equivalence. Checked the public declaration and the equivalence in `Haar/Measure/Basic.lean`. The wording allows Lean’s finite-support branch of `tsum`. |
| D2-5 | Done | Kept the coefficient and finite coercion in the note to 2.6. Checked the source type and use of `ENNReal.coe_ne_top` in the order-isomorphism argument. Removed the converse conversion. |

### `manuscript/03-outer-measures.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D3-1 | Done | Removed the closing repetition. Checked that the proof of 6.9 still contains each step from open sets to Borel sets and then to a measure. |
| D3-2 | Done | Changed the prescribed sigma-algebra from \(\mathcal T\) to \(\mathcal M\) throughout 3.7. Checked the domain, union closure and all memberships in the proof. |
| D3-3 | Done | Deleted the note to 3.7. The note to 2.16 still describes the same measurable-domain bridge used by `Haar.measure_of_outer`. |

### `manuscript/04-cluster-values.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D4-1 | Not done, declined | Kept the generic map \(g\) in the two-coordinate example. It specifies how any such map is written as an ordered pair, including the example maps and the candidates. |

### `manuscript/05-topological-groups.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D5-1 | Done | Removed the homeomorphism material and renumbered the chapter under B3. Open translates still follow from the preimage formula and continuity. Compact translates still follow from continuity and the compact-image lemma. |
| D5-2 | Done | Added the Chapter 7 use of separation to the opening. Checked that the separation is for each translate of a sufficiently small neighborhood and agrees with the application to disjoint-compacts additivity in 7.8. |
| D5-3 | Done | Rewrote the note to the new Definition 5.14. Checked `Haar/Measure/Regularity.lean` for the group, topology, measurable and Borel structures, and checked `Haar/Basic.lean` for where Hausdorffness and continuity enter the final theorems. The note points to the existing Borel and measure bridges. |
| D5-4 | Done | Trimmed the note to the new Lemma 5.8 to the indexing of the centers by `Fin n`. Checked that the main statement still puts the centers in the covered compact set and that the proof still covers the empty set. |

### `manuscript/06-compact-content.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D6-1 | Holds, done | The sole mathematical referral concerned correspondence. In `Haar/Measure/CompactContent.lean`, `Haar.CompactContent.outerMeasure` has the same Hausdorff and local compactness hypotheses. Its `measureOf` field is exactly `c.outerValue`, with proofs for the empty-set value, monotonicity and countable subadditivity on the sequences required by Definition 3.1. The bundle therefore certifies the claim about the specific function in Definition 6.3. I changed only the printed kind and statement, retained the proof and Lean name, and made the note and glossary pointer match. |
| D6-2 | Done | Ended the example after Definition 6.3 with the strict inequality for \(m^*\). Moved the consequence for \(\mu\) after the proof of 6.9. Checked that the singleton is Borel by 2.14 and that condition 1 gives the equality used there, so the compact lower bound in condition 2 can be strict. |
| D6-3 | Done | Rephrased the last infimum step of 6.8 from the left side. Checked that the inequality holds for every admissible \(W\), making the left side a lower bound and hence at most the infimum. |
| D6-4 | Done | Made explicit that the last limit in 6.5 takes place in the real numbers. Checked that the finite-sum branch has finite \(S\) and that the \(\varepsilon=1\) bound gives finiteness on the left. |
| D6-5 | Not done, declined | Kept the pointer to Chapter 9. It motivates defining \(b\) on arbitrary sets and is independent of any proof step in 6.2. |
| D6-6 | Not done, declined | Kept the comparison with the regularity conditions in the Haar predicate, with its number updated under B3. Checked that Chapter 6 states the three conditions on its own space. |
| D6-7 | Done | Renamed the compact test set to \(K'\) in 6.8 and 6.9. Checked the disjoint union with \(K\), the two supremum steps and the upper bound by \(h(L)\). The finite index set in 6.4 is still \(J\). |
| D6-8 | Done | Trimmed notes to 6.1–6.3 and rewrote the note to 6.9 as one sentence. Checked that 6.2 still describes the compact-subset index and 6.3 the open-superset index, and that the measure correspondence at 6.9 uses Borel values. |

### `manuscript/07-covering-numbers.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D7-1 | Done | Structured 7.8 as setup, an unnumbered 主張 with its proof, and six applications in order. Checked against the Lean comparison and content-law arguments that both sides use the same witness, the two strict errors together are less than the gap, and equality is proved in both directions. The first five applications use the full index set and disjoint additivity uses the separating neighborhood. |
| D7-2 | Done | Introduced the full range via \(V=G\). Checked that \(G\) is open, contains the identity and is stable under inversion, and that every neighborhood index is contained in it. Removed the \(T_G\) notation. |
| D7-3 | Done | Described taking one translate for each \(g\in F\). Checked that the finite-cover theorem still supplies those centers when the interior of \(U\) is nonempty. |
| D7-4 | Done | Made the implication from nonempty interior to nonemptiness explicit. Checked against 7.2 that this, together with the hypothesis on \(U\), gives a positive denominator. |
| D7-5 | Done | Added the link between the image form of measure invariance after Definition 5.14 and content invariance in 7.7. Checked the inverse-image equivalence in Chapter 5 and the matching quantification over Borel sets and compacts in their respective settings. |
| D7-6 | Done | Shortened the notes to 7.1 and 7.5, deleted the note to 7.6 and retained the short notes to 7.7 and 7.8. Checked the no-cover convention for 7.1 and the zero-denominator convention for 7.5 against the definitions. |

### `manuscript/08-uniqueness-on-compacts.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D8-1 | Done | Added the rectangle strategy to the opening, including the supremum over \(Q\) and the final inequality. Checked that the pieces and sections use only their original measures and that the supremum uses the inner regularity of \(\nu\) on \(V\). |
| D8-2 | Done | Named \(P\) as the variable of the first infimum in 8.4. Checked that \(O\) stays fixed in that step and that the proof below handles a zero fixed coefficient. |
| D8-3 | Not done, declined | Kept 開長方形 and 長方形. Their definitions distinguish open sides in Chapter 1 from measurable sides in Chapter 8. |
| D8-4 | Done | Changed the bound to \(\beta\) in the example, 8.1 and 8.3. Checked the bound in the empty-cell case and its specialization to \(\mu(V)\). The example’s point named \(b\) and Chapter 6’s function \(b\) were preserved. |
| D8-5 | Done | Trimmed the note to 8.1 to the section indexed by `Fin n` and deleted the notes to 8.2–8.4. Checked that the section still selects indices with \(y\in F_i\), and that the compact-set and Borel bridges are covered earlier. |

### `manuscript/09-haar-theorems.md`

| Decision | Outcome | What changed and what I checked |
|---|---|---|
| D9-1 | Done | Added Theorem 6.9 to the opening’s route from content to Haar measure. Checked that left invariance remains a separate step after the extension. |
| D9-2 | Done | Renamed the compact subset of \(gB\) to \(K'\) in 9.1. Checked both inverse translations, the ranges of the compact indices and equality of the resulting suprema. |
| D9-3 | Done | Made 9.2 name Chapter 2’s 「測度と有限個の集合」 section. Checked that the section gives the value of the scaled measure on each set in its domain. |
| D9-4 | Done | Removed the note to 9.1 and reduced the note to 9.2 to the scalar’s type and action on a measure. Checked \(c>0\) in `Haar.regularHaarMeasure_unique` and the value formula in `Haar.measure_scale_apply`. |

## Audit decisions

| Decision | Outcome and check |
|---|---|
| A1-1 | Done under B2 and D1-3. The introduction carries the skip notice. |
| A1-2 | Done in `01-compactness.md`. Moved the Chapter 5 use of the rectangle basis before 1.14. Checked that it is a preview and places no dependency on a later proof. |
| A1-3 | Kept as directed. The note to 1.14 and the two topology terms in `terms.md` still describe the Lean-side representation. |
| A2-1 | Done under D2-4. The public summation equality is named and the private helper names were removed. |
| A2-2 | Done under D2-5. The positive finite scalar still corresponds in the direction used by 2.6. |
| A2-3 | Kept as directed. The extended arithmetic case checks, including \(0\cdot\infty=0\), remain in Chapter 2. |
| A2-4 | Kept as directed under D2-2. The definition still precedes the proof of its supremum formula. |
| A3-1 | Done under D3-1. The chapter opening still names the Chapter 6 use. |
| A3-2 | Done under D3-3. The measurable-values bridge remains in Chapter 2. |
| A5-1 | Done under B3 and D5-1. The proofs that use translations have direct supporting lemmas. |
| A5-2 | Done under D5-3. The shortened note makes the predicate’s assumptions explicit. |
| A5-3 | Kept as directed. The finite-group example still cites 2.4, 2.13 and 2.18 for summation, Borel membership and monotonicity. |
| A5-4 | Kept as directed under B4. The multiplication map is still \(m\) in Chapter 5. |
| A6-1 | Done under D6-1. The outer-measure proof and its Lean bundle still correspond. |
| A6-2 | Done under D6-2. The example’s consequence for \(\mu\) comes after the extension theorem. |
| A6-3 | Done under D6-1 and D6-8. The notes to 6.6 and 6.9 retain the two relevant representation links. |
| A6-4 | Kept as directed. The proof of 6.5 uses the pointwise selection allowed by GUIDE §4. |
| A7-1 | Done under D7-1. The claim now precedes the error argument without an intervening preview. |
| A7-2 | Done under D7-6. The note retains the natural-number infimum and its value in the empty case. |
| A7-3 | Kept as directed. The two intervals still illustrate the correct inclusion direction for \(T_V\). |
| A8-1 | Done under D8-5. Removed the three repeated notes and checked the remaining bridges. |
| A8-2 | Kept as directed, with the bound symbol updated under D8-4. The supplied manuscript’s three-rectangle example counts 8 pairs and bounds the total by 12. The audit’s numerical description differs from the example on disk. Both counts in the manuscript give 8 and the section bound is 3. |
| A8-3 | Kept as directed. The cancellation in 8.4 still takes place with a finite positive product of the two masses of the same neighborhood. |

The Chapter 4 audit called for no changes. The Chapter 9 audit retained the reference compact \(C\) and the explicit inverse correspondences. I checked these when making the edits in 9.1. No further mathematical problem arose in the revised passages.
