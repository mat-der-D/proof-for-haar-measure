# Chapter 9 mathematics review

Both numbered statements match their Lean declarations, and both proofs are correct and complete for the prerequisites in `CONCEPT.md` §3 and `manuscript/GUIDE.md` §4. I found no wrong statements, gaps, or mathematical imprecisions in chapter 9.

## Numbered items and proofs

**9.1, existence** (`manuscript/09-haar-theorems.md`, line 8)

> 任意の局所コンパクトな Hausdorff 位相群 $G$ 上に、正則左 Haar 測度が存在する。

- **Statement passes.** The main risk is a change of measure class or invariance domain. `Haar.exists_regularHaarMeasure` has the same group hypotheses and existential conclusion, with the five conditions of Definition 5.15 and invariance quantified over every group element and Borel set.
- **Proof passes.** The main risks are inferring equality with the content on compacts or using the Borel extension on arbitrary sets. The lower bound $\mu(L)\ge h(L)=1$ suffices, and the proof checks that both arguments are Borel before using the extension formula for $\mu$.

**9.2, uniqueness** (`manuscript/09-haar-theorems.md`, line 38)

> 局所コンパクトな Hausdorff 位相群 $G$ 上の正則左 Haar 測度を $\mu,\nu$ とする。このとき、$\nu=c\mu$ となる正の実数 $c$ が存在する。

- **Statement passes.** The main risks are a changed scalar range or a reversed measure equality. `Haar.regularHaarMeasure_unique` quantifies over the same pairs of measures and gives the same equality in the same direction. Its witness is in `ℝ≥0` with `0 < c`, which represents exactly a positive real.
- **Proof passes.** The main risks are dividing by a zero or infinite mass and losing sets of infinite measure in the transfer. The nonempty interior gives both reference masses positive lower bounds, compactness gives finite upper bounds, and Lemma 2.6 handles the two order bounds in $[0,\infty]$.

## Lean correspondence

- **9.1 remark.** `[BorelSpace G]` identifies the given measurable structure with the Borel structure via `BorelSpace.measurable_eq`. The local `Haar.exists_measure_of_measurable_values` packages the manuscript's Borel-domain measure and `Haar.measure_ext_on_measurable` makes this correspondence unique. The five fields in `Haar/Measure/Regularity.lean` agree with Definition 5.15 under the theorem's hypotheses. Open sets and compact sets are Borel by Lemmas 2.13 and 2.14, and the preimages of Borel sets under left translation are Borel by Lemmas 5.4 and 2.15. The zero measure corresponds by `Haar.measure_zero_apply`, as explained in Definition 5.15's remark.
- **9.2 remark.** `ENNReal.coe_ne_top` gives finiteness after casting the scalar. `Haar.measure_scale_apply` supplies the pointwise multiplication formula for `c • μ`, and `Haar.measure_ext_on_measurable` supplies equality from the values on the Borel domain. In the local Lean proof, `ENNReal.toNNReal_pos` and `ENNReal.coe_toNNReal` justify reading the positive finite reference masses in `ℝ≥0` for the quotient, consistent with the scalar discussion at Lemma 2.6.

This was a source review. For the imported `BorelSpace` field, `ℝ≥0` and `ℝ≥0∞` representations and coercions, and underlying `Measure` interface, I used the standard Mathlib meanings and checked their uses in the local source. The Mathlib declarations themselves are absent from this copy, and I did not run a Lean build.

## Supporting mathematics and edge cases

- **Compact-content supremum (lines 16–18).** Definition 6.2 applies to an arbitrary subset $B$. The two left translations give inverse bijections of the compact-subset families by Definition 5.1, the group inverse laws, and Lemma 5.7. Definition 7.7 then gives equal values at corresponding compacts. This includes $B=\varnothing$, whose only compact subset is $\varnothing$ with content zero.
- **Outer infimum (lines 20–26).** Applying Lemma 5.3 with $g^{-1}$ gives the stated inverse-image identity. The translations give inverse bijections on the open supersets by Lemma 5.6 and preservation of inclusion. Corresponding $b$ values agree. The outer-value identity applies to all subsets, including $\varnothing$. For that case the open superset $\varnothing$ gives value zero. The measure identity at line 28 then follows on the Borel domain by Theorem 6.9.
- **Compact-to-Borel transfer (lines 48–77).** Theorem 8.4 gives the cross-product equality for every compact $K$, including $K=\varnothing$, where both compact masses are zero. Division uses the fixed $\mu(L)>0$. The regularity formulas and Lemma 2.6 apply even when open or Borel masses are infinite. The compact-subset families always contain $\varnothing$ and the open-superset families always contain $G$. Repeated values do not affect a supremum or infimum, and the translation bijections preserve the indexing sets. Chapter 9 takes no finite intersections. The finite-intersection argument it uses through Theorem 7.8 treats the empty selection as $G$, which is a symmetric open identity neighborhood, and repeated constraints leave the intersection unchanged. Chapter 2 defines the scaled measure and gives equality from agreement on all measurable sets.

## Layer coverage and references

Layer 9 is the last layer in `DECOMPOSITION.md`. There are no later Uses columns to satisfy. Both M entries appear as numbered theorems. All three S entries are proved where they are used. `CompactContent.openValue_leftInvariant` and `CompactContent.outerValue_leftInvariant` occur in the proof of 9.1, and `regular_eq_smul_of_compact` is the final transfer in the proof of 9.2.

Every explicit reference has the correct manuscript number and kind. The introduction and existence proof cite Lemmas 1.11, 2.15, 5.3, 5.4, 5.6 and 5.7, Definitions 5.1, 5.15, 6.2, 6.3 and 7.7, and Theorems 6.9, 7.8 and 8.4. The existence remark cites Definition 2.16. The uniqueness proof cites Lemmas 1.11, 2.6, 2.13, 2.14, 2.18 and 8.2, Definition 5.15, and Theorem 8.4. The uniqueness remark correctly refers to Theorem 9.1 for the Borel structure.
