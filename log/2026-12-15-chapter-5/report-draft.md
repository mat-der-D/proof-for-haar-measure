# Chapter 5 report

## Numbered items

| Item | Lean declaration | Correspondence |
|---|---|---|
| Definition 5.1 | `Haar.leftTranslate` | The set is the image of $A$ under multiplication on the left by $g$. |
| Definition 5.2 | `Haar.setProduct` | Membership requires a first factor in $A$ and a second in $B$ whose product is the point. |
| Lemma 5.3 | `Haar.leftTranslate_eq_preimage` | The preimage of $A$ under left multiplication by the inverse element equals the image under left multiplication by $g$, for any group. |
| Lemma 5.4 | `Haar.continuous_leftMul` | Left multiplication by an arbitrary fixed group element is continuous in a topological group. |
| Definition 5.5 | `Haar.leftTranslateHomeomorph` | The homeomorphism has forward map $x\mapsto gx$ and inverse map $x\mapsto g^{-1}x$, both continuous by Lemma 5.4. |
| Lemma 5.6 | `Haar.isOpen_leftTranslate` | An arbitrary left translate of an open set is open. |
| Lemma 5.7 | `Haar.compact_leftTranslate` | An arbitrary left translate of a compact set is compact. |
| Theorem 5.8 | `Haar.finite_translate_cover` | The set to translate has nonempty interior and the witness is a finite subset of the group indexing a cover of the compact set. |
| Lemma 5.9 | `Haar.finite_centered_translate_cover` | An open identity neighborhood has a finite translate cover of the compact set with centers in that set, indexed by $0\le i<n$. |
| Definition 5.10 | `Haar.SymmetricOpenOne` | The set is open, contains the identity, and is closed under inversion. |
| Lemma 5.11 | `Haar.exists_sym_square_subset` | An open identity neighborhood contains the product of a symmetric open identity neighborhood with itself. |
| Theorem 5.12 | `Haar.exists_right_thickening` | For compact $K$ contained in open $O$, there is a symmetric open identity neighborhood $V$ with $KV\subseteq O$. |
| Lemma 5.13 | `Haar.exists_left_thickening` | For the same hypotheses there is a symmetric open identity neighborhood $W$ with $WK\subseteq O$. |
| Theorem 5.14 | `Haar.exists_separating_neighborhood` | With Hausdorffness and disjointness of the two compact sets, one neighborhood works for every subset of it and every left translate. |
| Definition 5.15 | `Haar.IsRegularHaarMeasure` | In the manuscript's Hausdorff topological group setting, the five fields are exactly the five stated conditions on the Borel measure. The Lean remark records the specialization and the bridges for the measure domain. |

Each numbered statement retains its own declaration. The first cover uses a finite set of centers, and the second lists centers in the compact set in order. The two thickening results retain their respective orders of multiplication. Group, topological group, and homeomorphism are introduced in running text. Definition 5.5 identifies the particular homeomorphism used here. For Definition 5.15 I kept inverse-image invariance as the defining field and derived the equivalent image identity afterward.

## Other source declarations

| Declaration in `Haar/Topology/Group.lean` | Use in the chapter |
|---|---|
| `exists_mul_rectangle` (private) | Its open-rectangle argument appears inside the proofs of Lemma 5.4, Lemma 5.11 and Theorem 5.12 at $(g,x)$, $(1,1)$ and $(x,1)$, respectively. |
| `translateCompact` | This bundles a translated set with its compactness proof in Lean. Lemma 5.7 supplies the mathematical result. |
| `exists_symmetric_open_one_subset` (private) | The proofs of Lemma 5.11 and Theorem 5.12 form $S\cap\iota^{-1}(S)$ and directly verify openness, membership of the identity and symmetry. |
| `exists_mul_rectangles_near_one` (private) | Its rectangle about $(x,1)$ occurs in Theorem 5.12. The Lean proof also uses a rectangle about $(1,x)$ and intersects the factors. The manuscript obtains Lemma 5.13 by inversion from Theorem 5.12. |
| `exists_two_sided_thickening` (private) | Theorem 5.12 keeps the finite subcover, finite intersection and symmetrization for the right inclusion. Lemma 5.13 proves the left inclusion through inversion. A common witness for both inclusions is unnecessary for the statements used later and is omitted. |

The structure is the only top-level declaration in `Haar/Measure/Regularity.lean`. Its five field projections are accounted for within Definition 5.15.

| Field of `Haar.IsRegularHaarMeasure` | Where it appears |
|---|---|
| `nonzero` | Condition 1 uses the zero measure introduced in chapter 2. |
| `leftInvariant` | Condition 2 states the inverse-image equality for all group elements and Borel sets. The paragraph after the Lean remark proves its equivalence with the image equality. |
| `finiteOnCompacts` | Condition 3 requires a finite value on every compact set. |
| `outerRegular` | Condition 4 takes the infimum over all open supersets of a Borel set. |
| `innerRegularOnOpens` | Condition 5 takes the supremum over all compact subsets of an open set. |

## Earlier references

| Finished manuscript item | Lean name | Use |
|---|---|---|
| Lemma 1.1 | `Haar.open_finset_inter` | Openness of the intersection over the chosen finite cover in Theorem 5.12. |
| Lemma 1.2 | `Haar.isOpen_of_open_subsets` | From the open neighborhoods constructed pointwise to continuity in Lemma 5.4. |
| Definition 1.3 | `IsCompact` | Finite subcovers in Theorem 5.8, Lemma 5.9 and Theorem 5.12. The Lean bridge that supplies the finite subcovers is `Haar.compact_subcover`. |
| Lemma 1.8 | `Haar.compact_image` | Compactness of a left translate in Lemma 5.7 and of the inversion image in Lemma 5.13. |
| Theorem 1.9 | `Haar.compact_isClosed` | Openness of the complement of the second compact in Theorem 5.14. |
| Lemma 1.14 | `Haar.open_prod_basis` | The additive real example and the rectangle choices in Lemma 5.4, Lemma 5.11 and Theorem 5.12. |
| Lemma 2.13 | `Haar.measurable_open` | The open sets evaluated in Definition 5.15 are Borel. |
| Lemma 2.14 | `Haar.measurable_compact` | The compact sets evaluated in Definition 5.15 are Borel. |
| Lemma 2.15 | `Haar.measurable_preimage_continuous` | The preimages in the left-invariance condition are Borel. |
| Definition 2.16 | `MeasureTheory.Measure` | The Borel measure is a function on Borel sets in the manuscript. |

The Lean remark after Definition 5.15 also names `BorelSpace.measurable_eq` from the Lean remark after Lemma 2.13 and `Haar.measure_ext_on_measurable` from the Lean remark after Definition 2.16. The zero measure and the interior are used in their earlier unnumbered senses. The chapter cites no result from chapter 4.

## Where a reader may hesitate

- In Lemma 5.4 the reader must connect the two-variable inverse image with the one-variable slice. The proof identifies the rectangle about $(g,x)$ and explicitly fixes the first factor at $g$.
- The finite intersection in Theorem 5.12 has to supply the same $v$ for every compact-set point. The proof first chooses the finite cover, then intersects the matching identity neighborhoods, then picks an index containing an arbitrary $k$.
- Lemma 5.13 asks the reader to keep an image, a preimage and a reversal of products in view. The proof uses $\iota(K)$ for compactness and $\iota^{-1}(O)$ for openness, then tracks $k^{-1}w^{-1}$ before inverting it. The inverse-of-a-product rule is proved at the start of the chapter.
- At Definition 5.15 the two bounds serve different sets and different directions of approximation. The preceding paragraph checks the Borel domain, and the finite-group example identifies a set attaining each bound.

These are points identified during drafting and self-review. No independent reader run was part of this draft.

## Notes on the guide, terms and decomposition

- `manuscript/GUIDE.md` §3 could clarify the convention for specializing a Lean predicate with all-set evaluation to the setting in which the manuscript can evaluate each term on its stated measure domain. Definition 5.15 is such a case. Its Lean remark names the domain facts and distinguishes the broader formal predicate from the chapter's Hausdorff topological group setting.
- The separation row of `DECOMPOSITION.md` should include the Hausdorff hypothesis. The Lean declaration has `T2Space G` and the proof uses it to make the second compact set closed. The regularity row could also record that `Haar.IsRegularHaarMeasure` itself assumes a group, a topology and a Borel measure but does not assume continuous group operations or Hausdorffness.
- The two-sided thickening proof in the decomposition fits the Lean code. The inversion proof is a shorter route to the same separately used left inclusion in the manuscript. I found no issue with the existing terminology rows.

## Verification

| Part | Likely failure | What I checked |
|---|---|---|
| Group and translation preliminaries | A unit law could quantify the identity incorrectly, or a proof could silently commute elements. | The unit is one element for all group elements. The two cancellation identities, inverse of a product, and image-preimage formula follow with the order of factors displayed. |
| Numbered statements | A numbered item could strengthen its declaration through a misplaced hypothesis or drop a quantifier needed later. | I read every statement against the two Lean files and checked the later Uses entries. I checked in particular that the first cover needs nonempty interior, the centered cover needs an open neighborhood of the identity, and separation works for an arbitrary subset of the chosen neighborhood. |
| Uniform neighborhoods and separation | The finite choices could drop the identity or an argument could prove the inclusion on the wrong side. | I checked the empty finite intersection, the inversion step in Lemma 5.13, and the equation $k(u^{-1}v)=\ell$ in Theorem 5.14. |
| Regularity | The manuscript could evaluate a measure outside its Borel domain, or interchange image and preimage invariance. | I checked the Borel justification for each evaluation, the five structure fields, both directions of the invariance equivalence, and every field on the finite-group example. |
| Prose and terms | An example could rely on an unproved fact about integration or a new term could be left out of the ledger. | I checked the examples using interval arithmetic, the product basis and counting. I matched the introduced terms to the appended entries and kept the existing rows. |
| References, format and file scope | A planning ID could replace a manuscript number, or a declaration could be omitted from this report. | I matched the earlier numbers and kinds to the finished chapters, compared the chapter's 15 Lean item names with the source declarations, and accounted for the five unnumbered top-level declarations and the five regularity fields. Only the three requested files were edited. |

`python3 checks/check_manuscript.py` exited successfully and printed `4 chapter file(s), 54 numbered item(s), 0 error(s)`.

`wc -l manuscript/05-topological-groups.md` returned **237 lines**, counting Markdown source lines.

The Lean correspondence was reviewed in source. Lean compilation was unavailable in this workspace.
