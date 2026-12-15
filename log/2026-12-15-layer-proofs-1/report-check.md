# Haar layer check

All nine layers pass the order check and are **open**. The check inspected 70 declarations in 10 production modules. It found 25 direct staged proofs. The source measurements describe the current interfaces and can be rerun as the proofs are completed for the prerequisite decision in `CONCEPT.md` §3.

## What the check measures

[CheckLayers.lean](checks/CheckLayers.lean) takes its manifest from the Lean layout in [DECOMPOSITION.md](DECOMPOSITION.md). It compares the manifest with both the `.lean` paths under `Haar/` and the modules loaded through the `Haar` aggregator. This makes even a source file omitted from the aggregator visible. A manifest entry needs both a source file and a loaded module.

The check reads direct imports from Lean's module metadata and loads the private OLean environment to inspect declaration types and bodies, including opaque proofs and private helpers. It uses each declaration's originating module to assign its layer. A layer passes the order check when every production import and declaration reference stays in its own layer or goes to an earlier one. The two layer 5 files may import and refer to one another in either direction permitted by Lean's acyclic import graph, since both belong to the same manuscript layer.

The line count includes every physical line with content after Lean's ASCII whitespace trim. Imports, comments, commands, statements and proofs all contribute. The aggregator and checks are outside the production files. For the declaration count, a structure contributes its main declaration, with its generated constructor and projections charged to that declaration. The count also excludes recursors and their wrappers, no-confusion helpers, matchers, Lean internal-detail names such as generated proofs and size-of auxiliaries, and the standard constructor-index, injectivity and size specification helpers named in the check. These constants represent work already counted in the source that generated them. Ordinary private declarations and explicitly declared inductive constructors contribute to the count.

Every production declaration, including generated ones, participates in the reference audit and staged-proof lists. The check starts at declarations that contain `sorryAx` directly and follows reverse references separately for each origin layer. It includes the starting declarations in the resulting dependency list. Inductive declarations link to their constructors, so references in field types count. External declarations are leaves. The status is **open** if the layer contains a direct `sorry`, **proved over the staged statements of layers …** if it only reaches `sorry` through other declarations, and **proved** if it has no such dependency. At this stage the table reflects the stored statements and placeholder bodies. Dependencies introduced by future proofs will appear as those bodies are filled in.

## Verification

| Part | Likely failure and what was checked |
| --- | --- |
| Manifest | A missing entry could silently drop a production file. The built-in test covers missing and stale entries. Removing `Haar.Measure.Basic` from a scratch copy of the checker gave a nonzero exit with that module named. |
| Imports | A reversed inequality could let an earlier layer import a later one, or wrongly reject a layer 5 edge. The built-in test exercises later, earlier and same-layer pairs. Moving `Haar.Topology.Compact` to layer 9 in a scratch manifest triggered the direct-import error for `Haar.Measure.Basic`. |
| Declaration references | An import-only check could miss what the elaborated terms use. The built-in test exercises the reference rule in all three orders. The same scratch manifest triggered a declaration error from `Haar.CompactContent.empty` to `Haar.compact_empty`. A Lean probe confirmed that reference collection finds constants in a type, in an opaque value and through a private helper. |
| Staged-proof reachability | A traversal could stop at a generated helper, lose an origin layer or loop on a cycle. The built-in tests cover a chain with a cycle, an empty set of seeds and all three statuses. In the library, `Haar.translateCompact._proof_1` carries the layer 5 dependency through to layer 7. The constructor type of `Haar.CompactContent` accounts for the layer 1 dependency in layers 6 and 7. |
| Measurements | Counting blanks or inflating structure counts would distort comparisons across layers. I independently counted each file's nonblank lines and matched the nine declaration counts against the 40 declarations written in the source. The audit still inspected all 70 environment declarations. |

| Command | Outcome |
| --- | --- |
| `lake build` | Passed with 25 expected `sorry` warnings. |
| `lake env lean checks/CheckImports.lean` | Passed. Inspected 3,515 modules and found zero imports under the blocked prefixes. |
| `lake env lean checks/CheckPolicy.lean` | Passed. Audited 70 declarations with 25 staged proofs. |
| `lake env lean checks/CheckTruth.lean` | Passed. Independently proved both theorem types using only `propext`, `Classical.choice` and `Quot.sound`. |
| `lake env lean checks/CheckLayers.lean` | Passed. Every layer passed the order check and reported **open**. |

Lake used the existing local packages without a package override. The production run and all four checks completed with the expected results.

## Verbatim output

```text
Self-tests passed (manifest, imports, references, staged proofs)
Checked 10 production modules and 70 declaration types and bodies for later-layer dependencies
| Layer | Files (nonblank lines) | Declarations | Direct sorry | Depends on sorryAx | Sorry origin layers | Layer order | Proof status |
| ---: | --- | ---: | --- | --- | --- | --- | --- |
| 1 | Haar/Topology/Compact.lean (36) | 7 | Haar.compact_empty, Haar.compact_inside_open, Haar.compact_isClosed, Haar.compact_subcover, Haar.compact_union, Haar.finite_compact_cover | Haar.compact_empty, Haar.compact_inside_open, Haar.compact_isClosed, Haar.compact_subcover, Haar.compact_union, Haar.finite_compact_cover | 1 | pass | open |
| 2 | Haar/Measure/Basic.lean (50) | 8 | Haar.borel_le_of_opens, Haar.measurable_compact, Haar.measurable_open, Haar.measurable_preimage_continuous, Haar.measure_fin_partition, Haar.measure_scale_apply | Haar.borel_le_of_opens, Haar.measurable_compact, Haar.measurable_open, Haar.measurable_preimage_continuous, Haar.measure_fin_partition, Haar.measure_scale_apply | 2 | pass | open |
| 3 | Haar/Measure/Caratheodory.lean (20) | 3 | Haar.exists_split_sigmaAlgebra, Haar.measure_of_outer | Haar.exists_split_sigmaAlgebra, Haar.measure_of_outer | 3 | pass | open |
| 4 | Haar/Topology/Pointwise.lean (22) | 3 | Haar.exists_pointwise_cluster | Haar.exists_pointwise_cluster | 4 | pass | open |
| 5 | Haar/Topology/Group.lean (45), Haar/Measure/Regularity.lean (25) | 10 | Haar.compact_leftTranslate, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.finite_translate_cover | Haar.compact_leftTranslate, Haar.exists_left_thickening, Haar.exists_right_thickening, Haar.exists_separating_neighborhood, Haar.finite_translate_cover, Haar.translateCompact, Haar.translateCompact._proof_1 | 5 | pass | open |
| 6 | Haar/Measure/CompactContent.lean (36) | 4 | Haar.CompactContent.exists_regular_extension | Haar.CompactContent, Haar.CompactContent._sizeOf_1, Haar.CompactContent._sizeOf_inst, Haar.CompactContent.casesOn, Haar.CompactContent.ctorIdx, Haar.CompactContent.empty, Haar.CompactContent.exists_regular_extension, Haar.CompactContent.mass, Haar.CompactContent.mk, Haar.CompactContent.mk._flat_ctor, Haar.CompactContent.mk.inj, Haar.CompactContent.mk.injEq, Haar.CompactContent.mk.noConfusion, Haar.CompactContent.mk.sizeOf_spec, Haar.CompactContent.mono, Haar.CompactContent.noConfusion, Haar.CompactContent.noConfusionType, Haar.CompactContent.openValue, Haar.CompactContent.outerValue, Haar.CompactContent.rec, Haar.CompactContent.recOn, Haar.CompactContent.union_disjoint, Haar.CompactContent.union_le | 1, 6 | pass | open |
| 7 | Haar/Construction/Covering.lean (17) | 2 | Haar.exists_normalizedContent | Haar.CompactContent.LeftInvariant, Haar.exists_normalizedContent | 1, 5, 7 | pass | open |
| 8 | Haar/Uniqueness/Rectangles.lean (16) | 1 | Haar.compact_cross_mass | Haar.compact_cross_mass | 8 | pass | open |
| 9 | Haar/Basic.lean (20) | 2 | Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique | Haar.exists_regularHaarMeasure, Haar.regularHaarMeasure_unique | 9 | pass | open |
```
