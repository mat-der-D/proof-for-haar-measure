# Chapter 9 report

## Numbered items

| Item | Lean declaration | Statement match |
|---|---|---|
| Theorem 9.1, existence | `Haar.exists_regularHaarMeasure` | The hypotheses are a locally compact Hausdorff topological group with its Borel structure, and the conclusion supplies a measure with the five fields of Definition 5.15. |
| Theorem 9.2, uniqueness | `Haar.regularHaarMeasure_unique` | Under the same group hypotheses and for two measures satisfying Definition 5.15, Lean supplies a strictly positive `ℝ≥0` coefficient and the equality `ν = c • μ`, which is the stated equality with a positive real coefficient. |

Each main result has its own item. The three supporting declarations are proved within those items. The proof of existence presents the two translation arguments as inverse correspondences between indexing families. The proof of uniqueness first finds the scalar on compacts and then incorporates the two regularity steps into the same proof.

## Other declarations in `Haar/Basic.lean`

| Declaration | Where the argument appears |
|---|---|
| `Haar.CompactContent.openValue_leftInvariant` | Theorem 9.1, the two paragraphs beginning with the comparison of $b(gB)$ and $b(B)$. The correspondence $K\mapsto gK$ on compact subsets preserves each content value. |
| `Haar.CompactContent.outerValue_leftInvariant` | Theorem 9.1, the two paragraphs ending with the displayed equality $m^*(L_g^{-1}(A))=m^*(A)$. The open supersets correspond by $U\mapsto g^{-1}U$, for arbitrary $A$. |
| `Haar.regular_eq_smul_of_compact` | Theorem 9.2, from the paragraph moving the compact equality to open sets through the end of the proof. The two formulas give equality on open sets and then on Borel sets. Equality of the Borel values gives equality of measures. |

## Earlier numbered items cited

| Item | Lean declaration | Use |
|---|---|---|
| Lemma 1.11 | `Haar.compact_nhds_inside_open` | Choose a compact set whose interior contains the identity in each proof. |
| Lemma 2.6 | `Haar.ennreal_scale_bounds` | Move the positive finite factor across the supremum and the infimum. |
| Lemma 2.13 | `Haar.measurable_open` | Treat the interior of the reference compact as a Borel set. |
| Lemma 2.14 | `Haar.measurable_compact` | Treat the reference compact as a Borel set. |
| Lemma 2.15 | `Haar.measurable_preimage_continuous` | Apply the Borel extension formula to the inverse image under left translation. |
| Definition 2.16 | `MeasureTheory.Measure` | The Lean remark for existence refers to this definition's remark for the correspondence via measurable values. |
| Lemma 2.18 | `Haar.measure_mono_on_measurable` | Bound the mass of the interior by that of the reference compact. |
| Definition 5.1 | `Haar.leftTranslate` | Use that taking an image preserves inclusion. |
| Lemma 5.3 | `Haar.leftTranslate_eq_preimage` | Express the inverse image under $L_g$ as the left translate by $g^{-1}$. |
| Lemma 5.4 | `Haar.continuous_leftMul` | Supply continuity for Lemma 2.15. |
| Lemma 5.6 | `Haar.isOpen_leftTranslate` | Translate open supersets in both directions. |
| Lemma 5.7 | `Haar.compact_leftTranslate` | Translate compact subsets in both directions. |
| Definition 5.15 | `Haar.IsRegularHaarMeasure` | Specify the five conditions in existence and supply compact finiteness and the two regularity formulas in uniqueness. |
| Definition 6.2 | `Haar.CompactContent.openValue` | Express $b$ on any subset as the supremum over its compact subsets. |
| Definition 6.3 | `Haar.CompactContent.outerValue` | Express $m^*$ as the infimum over open supersets. |
| Theorem 6.9 | `Haar.CompactContent.exists_regular_extension` | Obtain the regular Borel measure, the lower bound on the reference compact, and agreement with $m^*$ on Borel sets. |
| Definition 7.7 | `Haar.CompactContent.LeftInvariant` | Match the content values of corresponding compact sets. |
| Theorem 7.8 | `Haar.exists_normalizedContent` | Obtain the left-invariant content with reference value one. |
| Lemma 8.2 | `Haar.regular_positive_open` | Show that the reference compact's interior has positive mass for both measures. |
| Theorem 8.4 | `Haar.compact_cross_mass` | Obtain the equality of cross products for the reference compact and any compact set. |

The proof also uses the unnumbered conventions in Chapter 2 for the zero measure, pointwise scaling, and equality of measures as functions on their σ-algebra. Their Lean counterparts are `Haar.measure_zero_apply`, `Haar.measure_scale_apply`, and `Haar.measure_ext_on_measurable`. The chapter introduces no new kind of mathematical object.

## Reader risks

- The two translation arguments may be hard to keep apart. The compact-subset comparison starts with a set $B$ and its image $gB$. The open-superset comparison starts with $A$ and its inverse image $g^{-1}A$. The text shows both directions of each correspondence and names the result that preserves compactness or openness.
- The measures of the chosen compact set and of its interior enter in different ways. The inequality chain in Theorem 9.2 shows exactly where positivity, monotonicity, and finiteness are used. The following paragraph makes explicit why that cancellation is ordinary real arithmetic.
- The last two displays require the reader to recognize the same scalar multiplying values that may be infinite. The text cites the two parts of Lemma 2.6 at the respective steps. The switch from equality of values to equality of measures uses the function definition from Chapter 2.

## Guide, terms, and decomposition

- In `manuscript/GUIDE.md` §3, “after the item” for a Lean remark could be made more precise for a result with a proof. The chapter follows Chapter 1 by putting the proof immediately after the theorem and the Lean remark after the proof.
- `manuscript/terms.md` had no entry for 比例定数, which already appears at the start of Chapter 8. The appended entry records that first use. The other two appended entries index the theorem titles. The existing entries required no changes.
- I found no problem in the layer 9 plan in `DECOMPOSITION.md`. Layer 9 is the final layer, so there are no later Uses columns for it.

## Verification

| Part | Likely failure and check |
|---|---|
| Numbering and statements | A planning ID could have been used as a manuscript item number, or a theorem could have been given a different measure class or direction of scaling. I matched both items against the Lean signatures and Definition 5.15, and accounted for all five declarations in `Haar/Basic.lean`. |
| Existence proof | The content could be mistaken for the final compact mass, or the inverse-image formula could be used without checking the Borel domain. I checked that the proof uses only $\mu(L)\ge h(L)$, preserves inclusion in both correspondences, and uses the Borel extension on both sets only after establishing their Borel measurability. |
| Uniqueness proof | The reference mass could be zero or infinite, the ratio could be reversed, or the extension to arbitrary Borel sets could assume finite open masses. I checked positivity and finiteness for both reference masses, the orientation $\nu(L)/\mu(L)$, and both applications of Lemma 2.6 with a positive finite coefficient and extended nonnegative values. |
| Citations and terminology | Manuscript numbering differs from planning IDs. I extracted the chapter's references and matched each to its kind and Lean name in the finished chapters. I checked the appended glossary rows against the chapter and the earlier first use of 比例定数. |
| Format and deliverables | A missing fence, duplicate declaration name, or stale count could affect the deliverables. I ran the repository checker and counted the final chapter lines. The chapter and this report are new files, and the terms file received three appended rows. |

`python3 checks/check_manuscript.py` exited successfully with `9 chapter file(s), 84 numbered item(s), 0 error(s)`. `wc -l manuscript/09-haar-theorems.md` reported 82 lines, including blank lines and Markdown fences. I checked the mathematics and declaration matches against the Lean source. The verification involved source reading and the format check.
