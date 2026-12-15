module

public import Haar.Construction.Covering
public import Haar.Uniqueness.Rectangles

/-! The existence and uniqueness statements for regular left Haar measure. -/

@[expose] public section

open MeasureTheory
open scoped ENNReal NNReal

namespace Haar

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- Left translation preserves the compact-content supremum. -/
theorem CompactContent.openValue_leftInvariant [IsTopologicalGroup G]
    (c : CompactContent G) (hc : c.LeftInvariant) (g : G) (U : Set G) :
    c.openValue (leftTranslate g U) = c.openValue U := by
  unfold CompactContent.openValue
  apply le_antisymm <;> refine iSup_le fun K => iSup_le fun hK => ?_
  · have hSubset : (translateCompact g⁻¹ K).val ⊆ U := by
      rintro x ⟨y, hy, rfl⟩
      obtain ⟨z, hz, hzy⟩ := hK hy
      rw [← hzy]
      change g⁻¹ * (g * z) ∈ U
      rwa [inv_mul_cancel_left]
    rw [← hc g⁻¹ K]
    exact le_iSup_of_le (translateCompact g⁻¹ K) (le_iSup (fun _ => _) hSubset)
  · have hSubset : (translateCompact g K).val ⊆ leftTranslate g U := by
      rintro x ⟨y, hy, rfl⟩
      exact ⟨y, hK hy, rfl⟩
    rw [← hc g K]
    exact le_iSup_of_le (translateCompact g K) (le_iSup (fun _ => _) hSubset)

/-- The outer value is invariant under translation preimages on all sets. -/
theorem CompactContent.outerValue_leftInvariant [IsTopologicalGroup G]
    (c : CompactContent G) (hc : c.LeftInvariant) (g : G) (A : Set G) :
    c.outerValue ((fun x => g * x) ⁻¹' A) = c.outerValue A := by
  unfold CompactContent.outerValue
  apply le_antisymm <;> refine le_iInf fun U => le_iInf fun hAU => le_iInf fun hU => ?_
  · have hSubset : (fun x => g * x) ⁻¹' A ⊆ leftTranslate g⁻¹ U := by
      rw [leftTranslate_eq_preimage, inv_inv]
      exact fun _ hx => hAU hx
    calc
      _ ≤ c.openValue (leftTranslate g⁻¹ U) := by
        refine iInf_le_of_le (leftTranslate g⁻¹ U) (iInf_le_of_le hSubset ?_)
        exact iInf_le (fun _ => _) (isOpen_leftTranslate g⁻¹ hU)
      _ = c.openValue U := c.openValue_leftInvariant hc g⁻¹ U
  · have hSubset : A ⊆ leftTranslate g U := by
      intro x hx
      have hPreimage : g⁻¹ * x ∈ (fun y => g * y) ⁻¹' A := by
        change g * (g⁻¹ * x) ∈ A
        rwa [mul_inv_cancel_left]
      exact ⟨g⁻¹ * x, hAU hPreimage, mul_inv_cancel_left g x⟩
    calc
      _ ≤ c.openValue (leftTranslate g U) := by
        refine iInf_le_of_le (leftTranslate g U) (iInf_le_of_le hSubset ?_)
        exact iInf_le (fun _ => _) (isOpen_leftTranslate g hU)
      _ = c.openValue U := c.openValue_leftInvariant hc g U

variable [MeasurableSpace G]

/-- Every locally compact Hausdorff topological group has a regular left Haar measure. -/
theorem exists_regularHaarMeasure [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] : ∃ μ : Measure G, IsRegularHaarMeasure μ := by
  obtain ⟨L, hL, _⟩ := compact_nhds_inside_open (show (1 : G) ∈ Set.univ from trivial)
    TopologicalSpace.isOpen_univ
  obtain ⟨c, hc, hOne⟩ := exists_normalizedContent L ⟨1, hL⟩
  obtain ⟨μ, hBorel, hCompact, hOuter, hInner⟩ := c.exists_regular_extension
  refine ⟨μ, ⟨?_, ?_, fun K hK => (hCompact ⟨K, hK⟩).2, hOuter, hInner⟩⟩
  · intro hZero
    have hMass := (hCompact L).1
    rw [hOne, ENNReal.coe_one, hZero, measure_zero_apply] at hMass
    exact (not_lt_of_ge hMass) zero_lt_one
  · intro g A hA
    have hPreimage := measurable_preimage_continuous (continuous_leftMul g) hA
    rw [hBorel _ hPreimage, hBorel A hA]
    exact c.outerValue_leftInvariant hc g A

/-- Agreement on compacts up to a positive finite factor determines the second measure. -/
theorem regular_eq_smul_of_compact [T2Space G] [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) (c : ℝ≥0) (hc : 0 < c)
    (hCompact : ∀ K : CompactSet G, ν K.val = (c : ℝ≥0∞) * μ K.val) :
    ν = c • μ := by
  have hOpen (U : Set G) (hU : IsOpen U) : ν U = (c : ℝ≥0∞) * μ U := by
    rw [hν.innerRegularOnOpens U hU, hμ.innerRegularOnOpens U hU,
      (ennreal_scale_bounds c hc _).1]
    refine iSup_congr fun K => ?_
    rw [(ennreal_scale_bounds c hc _).1]
    refine iSup_congr fun _ => ?_
    rw [(ennreal_scale_bounds c hc _).1]
    exact iSup_congr fun hK => hCompact ⟨K, hK⟩
  apply measure_ext_on_measurable
  intro A hA
  rw [measure_scale_apply, hν.outerRegular A hA, hμ.outerRegular A hA,
    (ennreal_scale_bounds c hc _).2]
  refine iInf_congr fun U => ?_
  rw [(ennreal_scale_bounds c hc _).2]
  refine iInf_congr fun _ => ?_
  rw [(ennreal_scale_bounds c hc _).2]
  exact iInf_congr (hOpen U)

/-- Two regular left Haar measures differ by multiplication by a positive real constant. -/
theorem regularHaarMeasure_unique [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [BorelSpace G] {μ ν : Measure G}
    (hμ : IsRegularHaarMeasure μ) (hν : IsRegularHaarMeasure ν) :
    ∃ c : ℝ≥0, 0 < c ∧ ν = c • μ := by
  obtain ⟨L, hL, _⟩ := compact_nhds_inside_open (show (1 : G) ∈ Set.univ from trivial)
    TopologicalSpace.isOpen_univ
  have hInterior := isOpen_interior L.val
  have hPositive {ρ : Measure G} (hρ : IsRegularHaarMeasure ρ) : 0 < ρ L.val :=
    lt_of_lt_of_le (regular_positive_open hρ hInterior ⟨1, hL⟩)
      (measure_mono_on_measurable ρ (measurable_open hInterior) (measurable_compact L.property)
        interior_subset)
  have hμFinite := ne_of_lt (hμ.finiteOnCompacts L.val L.property)
  have hνFinite := ne_of_lt (hν.finiteOnCompacts L.val L.property)
  have hμCast := ENNReal.coe_toNNReal hμFinite
  have hνCast := ENNReal.coe_toNNReal hνFinite
  have hμPos := ENNReal.toNNReal_pos (ne_of_gt (hPositive hμ)) hμFinite
  have hνPos := ENNReal.toNNReal_pos (ne_of_gt (hPositive hν)) hνFinite
  let c : ℝ≥0 := (ν L.val).toNNReal / (μ L.val).toNNReal
  have hc : 0 < c := div_pos hνPos hμPos
  have hRatio : c * (μ L.val).toNNReal = (ν L.val).toNNReal :=
    div_mul_cancel₀ _ (ne_of_gt hμPos)
  have hProduct : (c : ℝ≥0∞) * μ L.val = ν L.val := calc
    _ = ((c * (μ L.val).toNNReal : ℝ≥0) : ℝ≥0∞) := by rw [ENNReal.coe_mul, hμCast]
    _ = ((ν L.val).toNNReal : ℝ≥0∞) := by rw [hRatio]
    _ = _ := hνCast
  have hCancel (x : ℝ≥0∞) : (μ L.val)⁻¹ * (x * μ L.val) = x := by
    rw [mul_comm x, ← mul_assoc, ENNReal.inv_mul_cancel (ne_of_gt (hPositive hμ)) hμFinite, one_mul]
  refine ⟨c, hc, regular_eq_smul_of_compact hμ hν c hc fun K => ?_⟩
  have hCross : ν K.val * μ L.val = ((c : ℝ≥0∞) * μ K.val) * μ L.val := calc
    _ = μ K.val * ν L.val := (compact_cross_mass hμ hν K L).symm
    _ = μ K.val * ((c : ℝ≥0∞) * μ L.val) := by rw [hProduct]
    _ = _ := by rw [mul_comm (c : ℝ≥0∞) (μ K.val), mul_assoc]
  calc
    ν K.val = (μ L.val)⁻¹ * (ν K.val * μ L.val) := (hCancel _).symm
    _ = (μ L.val)⁻¹ * (((c : ℝ≥0∞) * μ K.val) * μ L.val) := by rw [hCross]
    _ = (c : ℝ≥0∞) * μ K.val := hCancel _

end Haar
