# Chapter 3 report

## Numbered items

| Item | Lean declaration | Statement correspondence |
| --- | --- | --- |
| Definition 3.1 | `MeasureTheory.OuterMeasure` | The function takes extended nonnegative values on all subsets and has the three defining properties `empty`, `mono`, and `iUnion_nat`, with `iUnion_nat` requiring pairwise disjointness. |
| Lemma 3.2 | `Haar.outer_subadditive` | The inequality bounds the value of the union by the series for any sequence of subsets. |
| Definition 3.3 | `Haar.SplitsOuter` | The equality for every subset $E$ is the predicate in the declaration, expressed as measurability with respect to the outer measure. |
| Lemma 3.4 | `Haar.splitsOuter_of_le` | The upper bound on the sum of the two parts for every $E$ implies that the given set satisfies the splitting equality. |
| Lemma 3.5 | `Haar.splitsOuter_disjointUnion` | The two conclusions are that the union splits and that its intersection with each $E$ has the stated series of intersection values. |
| Theorem 3.6 | `Haar.exists_split_sigmaAlgebra` | The item asserts existence of a σ-algebra and the same pointwise equivalence between membership in it and splitting. |
| Theorem 3.7 | `Haar.measure_of_outer` | With a fixed σ-algebra of splitting sets, the item gives a measure agreeing with the outer measure on every member of that σ-algebra. The Lean remark names `Haar.exists_measure_of_measurable_values` for the representation used in Definition 2.16. |

Definition 3.1 adds a numbered entry for the Mathlib notion. I stated its disjoint-sequence axiom as it appears in Lean and put the arbitrary-sequence formulation in Lemma 3.2. The two formulations are equivalent since the latter immediately includes disjoint sequences. Lemmas 3.2, 3.4, and 3.5 are the supporting results cited in other proofs. In particular, Lemma 3.4 is the form needed for the open-set argument in chapter 6. I kept both conclusions of Lemma 3.5 together and proved the closure under finite set operations inside Theorem 3.6.

## Other declarations in `Haar/Measure/Caratheodory.lean`

| Declaration | Where the mathematics appears |
| --- | --- |
| `initialUnion` | The Lean helper is omitted. The proofs of Lemma 3.5 and Theorem 3.6 use ordinary indexed unions of the first $n$ sets. |
| `initialUnion_zero` | Lemma 3.5 starts with $R_0=E$ because there are no sets to remove. Theorem 3.6 starts its finite-union induction with $F_0=\varnothing$. |
| `initialUnion_succ` | The induction in Lemma 3.5 removes $A_n$ from $R_n$ to get $R_{n+1}$. Theorem 3.6 uses $F_{n+1}=F_n\cup A_n$. |
| `disjointPiece` | The Lean helper is omitted. In Lemma 3.2 and Theorem 3.6, the successive differences are written as ordinary set expressions. |
| `disjointPiece_pairwise` | Lemma 3.2 uses $i<j$ to show $B_j$ avoids $A_i$. Theorem 3.6 uses the uniqueness of the first index assigned to each point. |
| `iUnion_disjointPiece` | Lemma 3.2 proves both inclusions using $B_i\subseteq A_i$ and the least index containing a point. The same equality follows from the first-index assignment in Theorem 3.6. |
| `splitsOuter_partialSum` | In Lemma 3.5, the induction establishes $m(E)=s_n+m(R_n)$ by splitting the remainder at $A_n$. |
| `outer_union_le` | The proofs of Lemma 3.4 and Theorem 3.6 pad a two-set list with empty sets and apply Lemmas 3.2 and 2.4. |
| `splitsOuter_empty` | Theorem 3.6 verifies the identity for the empty set using $m(\varnothing)=0$. |
| `splitsOuter_compl` | Theorem 3.6 exchanges the two terms by taking the complement. |
| `splitsOuter_inter` | Theorem 3.6 splits $E$ at $A$ and then $E\cap A$ at $B$. A two-set bound and Lemma 3.4 give closure under intersections. |
| `splitsOuter_union` | Theorem 3.6 uses $(A^c\cap B^c)^c=A\cup B$ after proving the complement and intersection cases. |
| `splitsOuter_initialUnion` | Theorem 3.6 establishes that each $F_n$ belongs to the family by induction using closure under two-set unions. |
| `splitsOuter_iUnion` | The final part of Theorem 3.6 applies Lemma 3.5 to the disjoint sequence $B_n=A_n\cap F_n^c$, whose union is the original union. |

## References to earlier chapters

| Item | Lean declaration | Use |
| --- | --- | --- |
| Theorem 2.1 | `Haar.ennreal_tsum_eq_finset_sup` | A term of value $1$ bounds the series below in the two-point example. |
| Lemma 2.2 | `Haar.ennreal_tsum_mono` | Compare the sums of the values of $B_i$ and $A_i$. |
| Lemma 2.3 | `Haar.ennreal_tsum_eq_range_sup` | Pass from the finite partial sums to the countable sum in Lemma 3.5. |
| Lemma 2.4 | `Haar.ennreal_tsum_eq_sum_of_support` | Reduce the series for a sequence padded with empty sets to its first two terms. |
| Lemma 2.5 | `Haar.ennreal_add_sup` | Pass the fixed remainder term through the supremum in Lemma 3.5. |
| Definition 2.7 | `MeasurableSpace` | Supplies the three conditions on a σ-algebra. |
| Theorem 2.12 | `Haar.borel_le_of_opens` | Gives the inclusion of the Borel sets in the σ-algebra of sets that satisfy the splitting condition when every open set satisfies it. |
| Definition 2.16 | `MeasureTheory.Measure` | Supplies the two laws for the restriction in Theorem 3.7. Its Lean remark already explains the representation bridge. |

## Places to try with a reader

- In Lemma 3.5 the remainder changes from $R_n$ to $E\setminus S$ before taking the supremum. The reader has to track that the latter is fixed and lies inside every $R_n$, and then use two chapter 2 results in the same step.
- The second application of (1) in Lemma 3.5 changes the set being cut, from $E$ to $E\cap S$. The reader has to see that this empties the remainder while keeping every intersection with an $A_i$ unchanged. The proof writes out both identities.
- The proof of Theorem 3.6 uses the intersection and complement arguments to show that each successive difference belongs to the family before invoking the disjoint-union result. The most demanding transition is from properties of the two original sets to a bound on the two pieces of $E\setminus(A\cap B)$.

## Notes on the guide, terms, and plan

- `GUIDE.md` §3 could state the order when an item has both a proof and a Lean remark. I followed the finished chapters by putting the proof first and the Lean remark immediately after it.
- The existing entries of `terms.md` worked for this chapter. I appended the new vocabulary, including the outer-measure qualifier on 可測 so the chapter can distinguish this condition from membership in a prescribed σ-algebra.
- `DECOMPOSITION.md` could add a row for the outer-measure definition, name `MeasureTheory.OuterMeasure`, and explain that its disjoint-sequence axiom gives the arbitrary-sequence inequality by `outer_subadditive`. The opening description uses the equivalent arbitrary-sequence formulation, while the proof plan relies on the disjoint-sequence field.

## Verification

| Part | Main risk and what I checked |
| --- | --- |
| Outer-measure definition and subadditivity | Using the conclusion of Lemma 3.2 as its own hypothesis would make the proof circular. I checked the defining fields against their use in the Lean files and verified that the manuscript applies the third field only to the disjoint sequence. The least-index argument includes points in the first term. |
| Criterion and example | A measure example alone could hide the difference between the inequality and splitting. I checked the two-point function's monotonicity and countable subadditivity, the computation $1<2$ for a cut, and the inequality direction in Lemma 3.4. |
| Disjoint-union proof | Infinite remainders could invalidate cancellation. I checked the induction at $n=0$ and $n+1$, the use of the nonempty index set $\mathbb N$ for Lemma 2.5, and the second use of the bound on $E\cap S$, where the remainder has value $0$. |
| σ-algebra and restriction | Assuming closure in order to prove it would hide a dependency. I checked that finite closure precedes the successive-difference construction and that $S$ belongs to the prescribed σ-algebra in Theorem 3.7. I checked against layer 6 that the closing Borel argument uses the one-sided test, Borel generation, and agreement on the prescribed σ-algebra in the required forms. |
| Terminology and presentation | Plain 可測 could be read as membership in the wrong family. I checked the qualifier in the statements and proofs and checked that the four new glossary rows were appended. |
| Numbering and traceability | Plan IDs can point to the wrong result in a finished chapter. I matched all earlier references by Lean name, checked all chapter 3 items and private declarations against the Lean source, and ran the format checker. These checks found no outstanding issue. |

`python3 checks/check_manuscript.py` passed with `3 chapter file(s), 40 numbered item(s), 0 error(s)`.

`wc -l manuscript/03-outer-measures.md` reported `167 manuscript/03-outer-measures.md`. This is the Markdown source line count.

I checked the declaration correspondence from the Lean sources as text. The format check and the source review are the available verification in this working copy.
