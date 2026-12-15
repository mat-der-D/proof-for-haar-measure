# Chapter 2 writing report

## Numbered items

| Item | Lean declaration | Correspondence |
| --- | --- | --- |
| Theorem 2.1 | `Haar.ennreal_tsum_eq_finset_sup` | The equality identifies the unconditional sum of an arbitrary family in `ℝ≥0∞` with the supremum of its finite subsums. The proof establishes the existence and uniqueness needed for the paper notation. |
| Lemma 2.2 | `Haar.ennreal_tsum_mono` | The hypothesis compares the terms at every index, and the conclusion compares the two sums in the same order. |
| Lemma 2.3 | `Haar.ennreal_tsum_eq_range_sup` | The sum indexed by natural numbers equals the supremum of sums on `Finset.range n`, written as sums over the natural indices $i<n$. |
| Lemma 2.4 | `Haar.ennreal_tsum_eq_sum_of_support` | A summand outside the specified finite index set must vanish, and the sum equals the sum over that finite set. |
| Lemma 2.5 | `Haar.ennreal_add_sup` | The index type is nonempty, and adding a fixed extended nonnegative real commutes with the indexed supremum. |
| Lemma 2.6 | `Haar.ennreal_scale_bounds` | The conjunction gives both formulas for multiplication by a strictly positive `ℝ≥0` scalar, interpreted in `ℝ≥0∞` through the coercion in the note. |
| Definition 2.7 | `MeasurableSpace` | The measurable subsets are specified by the same empty set, complement and natural-number union fields. |
| Lemma 2.8 | `Haar.measurable_finset_union` | Measurability is required only at the selected indices, and the union is taken over those indices. |
| Lemma 2.9 | `Haar.measurable_sdiff_pair` | The two measurable sets give a measurable set difference in the stated order. |
| Lemma 2.10 | `Haar.measurable_inter_pair` | Both sets are measurable, and their intersection is measurable. |
| Definition 2.11 | `borel` | Lean generates a σ-algebra from the opens. The note names open membership and the result giving minimality, the two properties characterizing the paper construction. |
| Theorem 2.12 | `Haar.borel_le_of_opens` | The assumption puts every open set in the given σ-algebra, and the conclusion includes the Borel σ-algebra in it. |
| Lemma 2.13 | `Haar.measurable_open` | An open set is measurable when the measurable structure is Borel. The shared note uses `BorelSpace.measurable_eq` to identify that structure. |
| Lemma 2.14 | `Haar.measurable_compact` | The type has a Hausdorff topology and the Borel measurable structure, so measurability of a compact set is precisely the stated Borel membership. |
| Lemma 2.15 | `Haar.measurable_preimage_continuous` | Both spaces carry their Borel structures, so the measurable inverse image of the measurable target set is precisely a Borel inverse image of a Borel set. |
| Definition 2.16 | `MeasureTheory.Measure` | The item uses the values on the σ-algebra. The Lean note gives the packaging and extensionality declarations connecting the two axioms on paper to Lean measures. |
| Lemma 2.17 | `Haar.measure_fin_partition` | The measurable pieces are pairwise disjoint and indexed by `Fin n`, written on paper as the natural indices $i<n$. The empty family is allowed. |
| Lemma 2.18 | `Haar.measure_mono_on_measurable` | Both sets are measurable and ordered by inclusion, and the conclusion orders their measures. |
| Lemma 2.19 | `Haar.measure_fin_cover_le` | The target is measurable, only the pieces at the selected finite indices must be measurable, and their union covers the target. The bound sums the masses over the same indices. |

Both M results are numbered. I numbered the S results used elsewhere in the chapter or identifiable as results for later proofs in the Uses columns. I grouped the closure properties before Borel generation so the later measurability proofs could use them. I kept the two scaling identities in a single item, as in Lean. The finite-cover proof contains the intermediate estimates for two sets and for a finite union. The chapter uses direct padding for finite measurable unions in place of the Lean induction through binary unions. The least σ-algebra is constructed by intersection on paper. No numbered result combines distinct Lean statements.

## Unnumbered declarations in `Haar/Measure/Basic.lean`

Private declarations are listed under their source names. Other names in this table are in namespace `Haar`.

| Declaration | Treatment in the chapter |
| --- | --- |
| `finset_eventually_atTop` | The two tests before Theorem 2.1 quantify over all finite supersets of a chosen finite set. The union of two chosen sets imposes both restrictions. The filter identification stays in Lean. |
| `ennreal_hasSum_iff_rays` | The two tests before Theorem 2.1 define the paper limit, and the Lean note gives their correspondence with `HasSum`. |
| `ennreal_hasSum_finset_sup` | The first paragraph of the proof of Theorem 2.1 verifies both tests at the supremum. |
| `ennreal_eq_finset_sup_of_hasSum` | The second paragraph of that proof excludes a limit on either side of the supremum. |
| `ennreal_finset_sup_eq_sum_of_support` | The argument appears in the proof of Lemma 2.4. The note after Theorem 2.1 also names it for the finite branch of Lean's summation definition. |
| `ennreal_scale_orderIso` | The representation is Lean support. The first paragraph of the proof of Lemma 2.6 uses the elementary inverse relation between multiplication by $c$ and multiplication by $1/c$. |
| `pairSequence` | The helper is Lean support. The finite-union proof pads directly with empty sets, and binary additivity uses the two-element case of Lemma 2.17. |
| `measurable_union_pair` | The binary case of Lemma 2.8 gives the needed closure, including in the proof of Lemma 2.9. |
| `measure_disjoint_union` | The two-piece case of Lemma 2.17 is written out in the proofs of Lemmas 2.18 and 2.19. |
| `measure_union_le_on_measurable` | The first paragraph of the proof of Lemma 2.19 removes the overlap and applies monotonicity. |
| `measure_finset_union_le` | The second paragraph of the proof of Lemma 2.19 proves the union estimate by induction. The last paragraph applies it to the cover. |
| `exists_measure_of_measurable_values` | Definition 2.16 makes a function on the σ-algebra with the two required properties a measure. The Lean note supplies the packaging declaration for proofs that construct such values. |
| `measure_ext_on_measurable` | The prose after the Dirac example reads equality directly from the function domain of Definition 2.16. The Lean note on the definition gives the bundled extensionality declaration. |
| `measure_zero_apply` | The prose defines the zero measure on the σ-algebra. The later Lean note identifies the formula there as a case of the declaration for arbitrary set arguments. |
| `measure_scale_apply` | The prose defines $c\mu$ pointwise and verifies its measure laws. The same note relates the paper formula to the Lean formula for arbitrary set arguments. |

## Earlier results cited

- Theorem 1.9, `Haar.compact_isClosed`, supplies closedness in the proof of Lemma 2.14.

## Places to check with a reader

- The two tests before Theorem 2.1 are the least familiar use of quantifiers. The test applies to every finite superset of a chosen set of indices. In the uniqueness argument the reader must see why the union with $L$ is a permitted test and retains its sum as a lower bound.
- The Borel construction moves between points, subsets and families of subsets. In the proof of Lemma 2.15, the auxiliary family consists of subsets of the target, while the closure checks take place on the source through inverse images.
- The proof of Lemma 2.19 bounds the union first and the covered set second. A reader may have to track that the two-piece equality is used after the overlap is removed, and that inclusion gives the last inequality even if the covered set has no disjoint partition among the original pieces.

## Guidance and terminology

- `GUIDE.md` needs no change for this chapter. I used one Lean note for the three Borel measurability lemmas because the same identification of σ-algebras applies to each.
- I found no existing entry in `terms.md` that needs changing. The new row for order bounds in `ENNReal` gives the names used here alongside the existing row for the infimum of topologies.
- In `DECOMPOSITION.md`, the Uses list of layer 3's `outer_union_le` already names `ennreal_tsum_eq_sum_of_support`, which is why it has a numbered item here. For chapter writers, it would help to mark that `measure_zero_apply` and `measure_scale_apply` are also representation bridges on the paper domain, alongside the already labeled packaging and extensionality adapters. The Uses entries in layers 8 and 9 remain accurate for Lean. I found no error in the layer 2 statement inventory.

## Verification

| Part | Most likely error and check |
| --- | --- |
| Scope and later uses | A later chapter could need a mathematical result left without a number. I read the later Uses columns and checked the relevant calls in the Lean sources. Later proofs can cite the numbered mathematical lemmas and use the zero, scaling and extensionality formulas directly on the paper domain. |
| Item correspondence | A declaration could have a stronger assumption or a different domain. I compared each numbered statement with its source or defining fields. I checked the nonempty index hypothesis for addition, the positive finite scalar for bounds, the Borel structures on both sides of the inverse image, and the restriction of the finite-cover assumptions to the selected indices. |
| Extended arithmetic | Infinity could be cancelled or subtracted. I checked the $0\cdot\infty$ case, the vacuous order tests at $0$ and $\infty$, the argument for an empty finite index set, and that subtraction in Lemma 2.5 occurs only with finite values. The inverse scalar fixes $\infty$. |
| Measurability | The intersection construction could assume the family of eligible σ-algebras is nonempty, or the inverse-image proof could confuse its two spaces. The full power set provides an eligible family member, all three fields are checked on the intersection, and inverse images turn the target operations into the stated source operations. |
| Measure arithmetic | Padding could change a union, or overlaps could be counted through an additivity equality. I checked the empty family, the zero tail, and the disjointness of the two-piece decomposition. The estimate for general finite covers uses monotonicity and induction. |
| Terms and presentation | A new term could be absent from the glossary, or a reference could use a planning number. I compared the introduced terminology with the appended rows and checked Theorem 1.9 against its Lean name in chapter 1. The checker found no numbering, kind, or format problem. |

`python3 checks/check_manuscript.py` returned exit code 0 and printed `2 chapter file(s), 33 numbered item(s), 0 error(s)`.

`wc -l manuscript/02-measures.md` returned `314 manuscript/02-measures.md`. The line count includes blank lines and fences.

The source crosswalk accounted for all 31 declarations in `Haar/Measure/Basic.lean`. Sixteen name chapter items and fifteen have entries in the unnumbered inventory. Three Mathlib definitions supply the other chapter items.

The Lean declarations were checked against the supplied source text. No Lean build or separate reader run was performed in this writing pass.
