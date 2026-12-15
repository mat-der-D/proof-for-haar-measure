# Chapter 1 revision report

The chapter keeps all 14 numbered statements, kinds, numbers, and Lean names. The changes concern the exposition, the presentation of the two examples, the notation in Theorem 1.13, and the Lean correspondence remarks. The terms file records the Lean type for a compact set alongside the predicate and adds the terminology used by the product-topology remark.

## Current reader reports

### `review/reader-1.md`

| Finding opening | Judgment and change |
|---|---|
| “論理が追えなくなった箇所はありませんでした” | Holds as the reader's experience. The empty index set, empty `$K$`, and zero selected pairs also pass the source review below. |
| “定理 1.13 の証明の記号 J” | Holds. `$J$` consists of original cover indices and the old `$J_i$` consisted of positions of selected pairs. Renamed the latter `$M_i$` and stated what its elements number at its definition. |
| “直積位相の導入文” | Holds. The inclusion sentence conveyed the correct order after rereading. The definition now says explicitly that the family of open sets is least among the topologies making both projections continuous. |
| “例（`$[a,b]$` のコンパクト性）” | Both observations hold. Named completeness where the supremum is taken and fixed the usual metric topology on `$\mathbb R$` at its first example. Both facts are within the reader's background. |
| “Lean の remark” | Holds for the reader. Put all four remarks in the Guide §3 format, kept just the correspondence information, and added a single statement at the chapter opening that the notes may be skipped. |
| “章の冒頭の段落” | Holds as a minor orientation issue. Stated that the pieces lie in the intersection of `$K$` with each selected open set and that they cover `$K$`. |
| “数学的な誤りや抜けは” and “定理 1.13 だけが Hausdorff を使い” | No mathematical defect found. Among the two compact-neighborhood constructions, only 1.13 uses Hausdorff separation. Theorem 1.9 itself assumes it. The proof of 1.13 now explicitly identifies the use of 1.9 to close `$K$`. |

### `review/reader-2.md`

| Finding opening | Judgment and change |
|---|---|
| “論理が追えなくなった箇所も” | Holds. The named dependencies go back to earlier results and the empty cases are valid. The only touched proof among those dependencies is 1.13. |
| “直積位相の定義が「含まれる」で書かれている” | Holds. Named the least topology and specified the comparison by inclusion of open-set families. |
| “補題 1.14 の述べ方が、存在の確認より先に” | Holds as a presentation concern. The least-object specification and its constructive proof already form a valid argument. The lead-in now says the proof constructs this least topology. The numbered equivalence remains intact. |
| “二点空間の例” | Both observations hold as small presentation issues. Explicitly checked the whole space and the empty union, and named the example space `$E$` so the chapter's general `$X$` has a distinct name. The maximum and minimum arguments still cover the other axioms. |
| “`$[a,b]$` のコンパクト性の例が” | Holds. Specified the usual metric topology at the first use of the real line. The open-interval property then follows from the reader's metric background. |
| “補題 1.13 の証明で、補題 1.6 の適用に” | The reading difficulty holds. The mathematical claim of a required reindexing does not hold. The `$I$` in 1.6 is arbitrary, and here it is instantiated by `$\{1,\dots,m\}$`. Named that index set and its finite subset `$M_i$` at the application. The item is Theorem 1.13. |
| “距離空間との比較の段落が” | Holds as an observation. The openness of metric balls is part of the assumed metric topology, so it needs no additional proof. The radius sum in the Hausdorff example is made explicit for the separate issue in reader 3. |
| “Lean に関する” and “章冒頭の予告” | Both checks pass. The mathematics reads through without the notes. The later-use pointers match the plan. The new line after 1.14 gives the specific Chapter 5 application. |

### `review/reader-3.md`

| Finding opening | Judgment and change |
|---|---|
| “I could follow every proof” | Holds as the reader's experience and agrees with the proof check. |
| “The Lean remarks are opaque” and “I skipped all of these” | Holds as reported. The chapter now tells the reader once that the notes may be skipped. All the notes use the Guide §3 class, begin with “Lean では”, and take one or two sentences. |
| “Remark after 1.3” | Holds. The filter and universe are Lean vocabulary outside the assumed background. The note now gives the two bridges in two sentences and retains the same-universe qualification on the equivalence. |
| “Remark after 1.10” | Holds. The short note identifies the Lean neighborhood predicate used by the class field and names the equivalence to the paper's neighborhood condition. |
| “Remark after 1.11” | Holds as reported. The old note already explained the components. The revision names the lemma giving the bundled witness and ties `C.val` directly to its underlying set. |
| “Remark after 1.12” | Holds as reported. The note says which set the Lean inclusions concern and attaches `Haar.interior_subset` directly to the middle inclusion written on paper. |
| “そうしたどの位相にも含まれるものを直積位相という” | Holds. The new definition states the comparison family, its order, and its least element. |
| “The chapter intro says this section is there” | Holds as a missing signpost. The general open-preimage definition of continuity already applies to products. Added the particular Chapter 5 step from continuity of multiplication to a rectangle in the open preimage. |
| “Hausdorff in metric spaces” | Holds as a minor omitted arithmetic step. Stated that the two half-distance radii sum to the distance. |
| “Proof of 1.13” | Holds. Put `$C_j$` and `$K$` next to their compact and closed roles at the application of 1.7. |
| “Example of `$[a,b]$`” | Holds. Declared the usual metric topology on the real line at first use. |
| “Two-point example” | Holds as a formatting observation. Removed the bold from the familiar term 一点集合. The example still proves singleton compactness. |
| “Theorem 1.12 does not use” | The dependency observation holds. The proof of 1.13 identifies the Hausdorff step where it occurs. The hypotheses and proof of 1.12 already show that local compactness suffices there. |

## Mathematical review (`review/math.md`)

**“Imprecise — the Lean representation of the product topology is left implicit”** holds. Added a two-sentence note after the proof of 1.14. It identifies Lean's infimum of the projection-induced topologies and names `Haar.open_prod_basis` as the bridge, since the Lean instance and the topology constructed in the text have the same pointwise rectangle test for openness. The minimum on paper is expressly over the topologies making both projections continuous. The construction and theorem statement were already mathematically sound.

| Review entry opening | Judgment and change |
|---|---|
| “1.1 `Haar.open_finset_inter`” | Pass. Openness is required on the selected indices, and the empty intersection is `$X$`. No change. |
| “1.2 `Haar.isOpen_of_open_subsets`” | Pass. The witness can depend on the point and the union equals the given set, including when empty. No change. |
| “1.3 `IsCompact`” | Pass. The open-cover condition allows repeats and the empty choice. The equivalence and arbitrary-universe forward implication remain in the shortened note. |
| “1.4 `Haar.compact_empty`” | Pass. The empty choice covers the empty set, including for an empty index set. No change. |
| “1.5 `Haar.compact_union`” | Pass. Both finite selections come from the same cover and can overlap. No change. |
| “1.6 `Haar.compact_finset_union`” | Pass. Induction counts selected indices and only the selected sets must be compact. No change to the item or its proof. |
| “1.7 `Haar.compact_inter_closed`” | Pass. Closedness is ambient, and the fresh complement index can be discarded even if the original family is empty. No change to the item or its proof. |
| “1.8 `Haar.compact_image`” | Pass. Continuity is on the whole stated domain and the finite indices for the pullbacks work for the image. No change. |
| “1.9 `Haar.compact_isClosed`” | Pass. The selected pairs stay paired, the zero-fold intersection is `$X$`, and the argument for exterior points is vacuous if `$K=X$`. Only the adjacent examples changed. |
| “1.10 `LocallyCompactSpace`” | Pass. The class field uses every neighborhood of each point, without a separation axiom. Shortened the note and kept its neighborhood bridge. |
| “1.11 `Haar.compact_nhds_inside_open`” | Pass. The hypotheses are membership and openness, and the neighborhood–interior equivalence supplies the interior condition. Clarified the Lean witness in the note. |
| “1.12 `Haar.compact_inside_open`” | Pass. Only local compactness is assumed. The open interiors of the selected pieces lie in the interior of their union, including with the empty union for empty `$K$`. Clarified the note about the witness and the middle inclusion. |
| “1.13 `Haar.finite_compact_cover`” | Pass. The family is defined over every original index, with the stated compactness and containment over the selected ones. Made the two index sets and the application of ambient closedness clearer in the proof. |
| “1.14 `Haar.open_prod_basis`” | Pass. The exact rectangle criterion agrees in both directions, including empty factors. Clarified the lead-in and added the representation note described above. |

The review's unnumbered checks also hold.

| Review entry opening | Judgment and change |
|---|---|
| “Set operations and topology” | The quantifiers, ambient complement, and empty-family axioms are correct. No change. |
| “Neighborhoods, interior, and continuity” | The equivalence with neighborhood membership and both metric continuity implications are valid. Fixed the real-line convention at its first neighborhood example. |
| “Open covers and intervals” | The cover need only contain the set, and the metric sequential criterion supplies orientation. Nestedness bounds every left endpoint by every right endpoint. Named the completeness input. Degenerate nonempty intervals can be covered by one member, and an empty interval has the empty subcover. No extra case is needed in the example. |
| “Hausdorff separation and the two-point example” | The balls are strictly open, the example topology satisfies all axioms, and the compact singleton has a nonopen complement. Made the radius equality and the two implicit axiom checks explicit. |
| “Compact neighborhoods and the real-line example” | A compact neighborhood may contain an open neighborhood, and the inner interval is compact by the earlier example. The new real-line convention covers this example too. |
| “Product vocabulary” | Both projection preimages are strips and their intersection gives the rectangle. The proof is intact. Added the Chapter 5 application and the separate note on Lean's representation. |

The later-Uses audit holds. Planning IDs 1.3, 1.4, 1.5, 1.5a, 1.7, 1.7a, 1.7b, 1.8, 1.9, 1.9a–1.9c, 1.10, 1.11, 1.12, and 1.14 are supplied by Definition 1.3, Lemmas 1.4–1.6, Lemma 1.8, Lemmas 1.2 and 1.1, Theorem 1.9, Definition 1.3 for ordinary compact subsets, the interior paragraph, Lemma 1.11, Theorems 1.12–1.13, and Lemma 1.14, respectively. The Lean bundle in planning ID 1.9 is explained in the note after Lemma 1.11. Chapters 3 and 4 have no direct Layer 1 Uses entries. The convention for the empty intersection remains available for Chapter 4.

## Merge report (`review/merge-report.md`)

The merge report records decisions on drafts X and Y. The draft files and original draft critiques are represented here by the merge report's excerpts and descriptions. The judgments below address the issues as recorded there and their status in the current chapter.

### Editorial decisions and proposals

| Opening | Judgment and change |
|---|---|
| “X numbers the definition of topology” and “X places continuity and compact images” | The adopted structure holds. The axioms are close at hand, the local openness criterion is cited in Chapters 1 and 5, and the compact-image proof reuses the finite subcover argument. No change. |
| “X puts the two-point example” | The placement and half-distance construction hold. Added the radius equality, checks of the whole space and empty union, and the example's own letter. |
| “X uses the heading 局所コンパクト性” and “X labels the product criterion” | The stated roles support the heading and numbered kinds. No change. |
| “X uses 直積位相” and “X introduces 開長方形” | The terminology and one construction hold. The inclusion wording still caused hesitation, so the least open-set family is explicit. The rectangle remains defined before the lemma. |
| “X names a finite subcover” | The order and the use of `$J$` for original cover indices hold. The reported confusion with `$J_i$` warranted `$M_i$` for positions in 1.13. |
| “X defines 開近傍 first” and “X's real-line example” | The neighborhood distinctions and smaller-radius argument hold. Specified the real-line topology at first use and added the new Lean terminology to the glossary. |
| “The guides in the writer reports” and “The drafts agree on ambient closedness” | The declaration mapping, ambient closedness, arbitrary neighborhoods and omission of the unused specialization hold. The singleton proof stays. The opening now identifies where the pieces lie. |
| “Guide §3 could label all sample numbers” | Holds. The current guide labels the examples as illustrations. Used declaration names to resolve the plan and manuscript numbering. |
| “Guide §3 could specify that for a result with a proof” | Holds as a placement decision. All notes for proved items follow their proofs. |
| “Guide §3 could explain the purpose” | Holds and is implemented in the current guide. The updated chapter uses the specified note class, with a skip notice for the first chapter. |
| “`DECOMPOSITION.md` could add 1.3” | Both plan observations hold. `compact_union` calls `compact_subcover` twice and the closed-subset result requires ambient closedness. The paper already supplies both facts and the plan is outside the edits. |
| “The plan's paper route could mention” | Holds as a description of the two proof presentations. Indexing by all eligible witnesses gives the same conclusions, and the paper proofs use that construction. The filter argument remains in the plan and Lean source. |

### Earlier draft findings recorded by the merge

| Review and quoted openings | Judgment and change |
|---|---|
| X reader 1, “Compactness in ℝ” and 「閉区間 `$[x-r/2,x+r/2]$`」 | Holds for the draft. The earlier interval proof supplies the needed open-cover result. Added the usual metric topology and named completeness. |
| X reader 1, “Lean remarks (slow the reader” | Still holds as reported. Adopted the current Guide §3 format and the skip notice. |
| X reader 1, 「`$J=\varnothing$` のとき」, 「集合の個数についての帰納法が使える」 and 「添字集合 `$I$` の有限部分集合」 | Holds for the draft. The merge explains the empty intersection, writes both induction steps, and introduces the ambient family in 1.6. No additional change there. |
| X reader 1, 「こうして `$X\setminus K$` の各点を含み」 and “The purpose of the example is never stated” | Holds for the draft. The fixed outside point and the local openness criterion make the quantifiers explicit. The example identifies the hypothesis it tests. Clarified its axioms and notation. |
| X reader 1, 「`$x$` の近傍に含まれる開区間」 and 「選んだ内部」 | Holds for the draft. The local example gives the origin of the radius and the enlargement proof identifies the selected interiors. The newly stated real-line convention applies. |
| X reader 1, 「これらをもとの被覆の添字ごとにまとめる」, “補題 1.7 is applied with” and “For `$i\notin J$`” | Holds for the draft. Grouping and empty pieces are already explicit. Distinguished positions from original indices with `$M_i$`, and put the compact and closed roles at the use of 1.7. |
| X reader 1, 「これは距離空間での連続性の」 | Holds for the draft. The two open-ball arguments give the equivalence. No change. |
| X reader 1, 「ここで「最も粗い」とは」, 「二つの和集合の共通部分は」, 「最初の段落で示した包含関係から」, 「開長方形の和集合に属する点は」 and 「開長方形の和集合をいくつ集めて」 | Holds for the draft. The merged proof constructs the rectangle-property topology directly and proves both projection continuity and minimality. The current definition names the least family explicitly. |
| X reader 1, 「こうした性質を公理とし」, 「開被覆に沿って」, 「開長方形」 and “The introduction's references to chapters 5 and 6” | The vagueness and need to define rectangles hold. The term itself is standard and the chapter defines it. Clarified the opening's compact pieces and made the Chapter 5 link concrete. |
| X reader 1, “None found” and “Section-by-section” | Positive checks hold for the current route, including the empty cases and the closed-intersection argument. Current example and product edits are checked below. |
| X reader 2, 「第 6 章では、コンパクト集合を」 | Holds for the draft. The two constructions now specify interior containment and where the pieces lie. Chapter numbers follow the chapter's mathematical order. |
| X reader 2, 「空の族の和集合は」, 「定義 1.1 により、この操作で」, 「距離空間では、もとの開集合の族が」 and 「`$x\in\operatorname{int} A$` と」 | Holds for the draft. Both empty operations and both directions of the interior equivalence are explicit. The finite-intersection induction uses the stated axioms. No change. |
| X reader 2, 「Lean の `IsCompact` は」, “Definition 1.3 (minor)” and “Both ‘Lean の…’ remarks” | Holds for the Lean notes and the need to orient the metric reader. The sequence criterion and interval proof already orient the reader. Updated the Lean notes. |
| X reader 2, 「`$K$` のうち `$F$` に属さない点も」 and 「特に、…」 | The cover argument holds, and the closed-subset consequence adds no needed step. The fresh index and ambient intersection lemma already suffice. No change. |
| X reader 2, 「もし `$z\in V\cap K$` ならば」, 「これらの和集合が」 and “The example on {0,1}” | The matched-index and local-openness checks hold. The two-point topology and compact singleton also pass. Made the whole-space and empty-union checks explicit in the example. |
| X reader 2, 「`$x$` の近傍に含まれる開区間」, 「選んだ内部」, 「それを `$x$` の」 and “Elsewhere the Japanese is natural” | The merged radius and selected-interior arguments address the draft issues. The neighborhood terminology still distinguishes the relevant conditions. The new real-line convention applies. |
| X reader 2, 「集合族 `$(L_i)_{i\in I}$` が存在し」 and 「これらをもとの被覆の添字ごとに」 | The need for explicit grouping holds. The full index domain matches Lean. Clarified the selected positions and the application of 1.6. |
| X reader 2, 「これは距離空間での連続性の」 | Holds for the draft. Both implications are already given. |
| X reader 2, 「ここで「最も粗い」とは」, 「これらの共通部分」, 「二つの和集合の共通部分は」, 「最初の段落で示した包含関係から」, 「開長方形の和集合をいくつ集めて」 and 「開長方形」 | Holds for the draft. The rectangle identity and direct topology proof already settle the construction. The term stays defined before 1.14 and the definition now says least. |
| X reader 2, 「距離空間の開集合をいくつ集めても」, 「こうした性質を公理とし」 and 「開被覆に沿って」 | Holds for the draft phrasing. The arbitrary-union axiom is already explicit. The opening now specifies the location of the compact pieces. |
| X reader 2, “None found” and “Sections that read well” | The positive empty-case, induction, intersection, image, and product checks hold. No further proof change. |
| X strong reader, 「第 6 章では、コンパクト集合を」, 「局所コンパクトな Hausdorff 空間で」 and 「`$S$` は有限集合なので」 | The draft's scope and grouping issues hold. The merged statement separates existence, containment and equality, and the updated proof gives separate letters to positions and original indices. |
| X strong reader, 「`$J=\varnothing$` のとき」 and 「`$A$` が開ならば `$A$` 自身も」 | Holds for the draft. The ambient empty intersection and the role of `$A$` in the family defining its interior are already explicit. |
| X strong reader, 「を満たす有限部分集合」 (both entries), 「残りの集合の和は」 and 「特に、`$X$` で閉じた集合」 | Holds for the draft. The finite subcover vocabulary and metric criterion are already in place, induction identifies the remaining indices, and the compact closed-subset specialization remains dispensable. |
| X strong reader, 「Lean の `IsCompact` は」 and 「Lean では `$N$` が」 | Holds for the same Lean correspondence issues. Updated both remarks without moving filter material into the proofs. |
| X strong reader, 「各 `$y\in K$` に対し」, 「こうして `$X\setminus K$` の各点を含み」, 「各 `$x\in K$` に対し、補題 1.10」 and 「各 `$x\in K$` に対して `$x\in U_{i(x)}$`」 | The draft issues hold. The merged proofs form covers out of all eligible witnesses and extract finite subcovers. The outside point is fixed and then quantified over. No change to these constructions. |
| X strong reader, 「たとえば実数直線では」 and 「これは距離空間での連続性の」 | Holds for the draft. The merged chapter proves interval compactness before using it and gives both metric implications. Named the metric topology and completeness where relevant. |
| X strong reader, 「`$U$` が `$X$` で開き」, 「開長方形の和集合全体が」 and 「二つの和集合の共通部分は」 | Holds for the draft. The definition already identifies openness in each factor, and the proof uses the pointwise condition to check the axioms. The current edit clarifies minimality in the lead-in. |
| X strong reader, “Read-through” | The positive checks on the image proof and both product implications hold. The rectangle proof is intact. |
| X math, “1.10 · Imprecise Lean correspondence”, “1.11 · Imprecise Lean correspondence” and “Openness from open neighborhoods” | Holds for the draft. The bundle is recorded in the refreshed 1.11 and 1.12 notes. The criterion remains Lemma 1.2 with its own declaration. |
| X math, “Numbered items and proofs”, “Compactness bridge in 1.3”, “Unnumbered definitions and claims” and “Inputs to layers 2–9” | The checks hold for the surviving material. Confirmed the two universe scopes, examples, and later Uses again. |
| Y reader 1, “Circular-looking definition of continuity of the projections”, “The construction of the product topology is compressed”, “Lemma 1.14, converse direction”, “Lemma 1.14 statement” and “Elliptical phrases in the proof of 1.14” | Holds for the draft. The conditional projection test and construction of `$\mathcal R$` already resolve the proof issues. The lead-in now names the least family and makes the construction explicit in advance. |
| Y reader 1, “The compactness definition versus the reader's background”, “Continuity via open sets” and “ℝ example after Def 1.10” | Holds for the draft. The merged text gives the two metric implications, sequence orientation and interval proof. Added the real-line convention and completeness step. |
| Y reader 1, “Theorem 1.9, the case”, “Lemma 1.6, induction not stated” and “Quantifier phrasing in Lemma 1.11” | Holds for the draft. The exterior and interior points are distinct, induction is explicit, and the witness is stated directly. No change. |
| Y reader 1, “Forward references”, “Rough word choices” and “Spacing in notation” | The clarity concerns hold. The required previews remain short. The opening and grouping changes specify the relationships, and the new Chapter 5 pointer explains the rectangle's use. |
| Y reader 1, “The two `remark` blocks”, 「特に、`$X$` の閉集合」 and “Lemma 1.8 (image of a compact set)” | The independent paper route and Chapter 5 image argument are needed. The remarks follow the current guide, the unused corollary stays omitted, and the translation pointer stays. |
| Y reader 1, “Section by section” and “None found” | The positive proof checks hold, including the scope of separation and of unused indices. |
| Y reader 2, “Continuity of projections is stated before”, “The construction of the product topology is compressed.”, “The directions of the proof of Lemma 1.14”, “A definition is placed inside a lemma statement.”, 「`$x$` の開近傍 `$U$` と `$y$` の開近傍 `$V$`」 and 「これらの逆像を開集合とする位相のうち」 | Holds for the draft. The condition on a candidate domain topology, rectangle definition and direct construction already address the proof and definition issues. The lead-in now states the least family expressly. |
| Y reader 2, 「`$\mathcal T$` に属する集合を任意個」, 「また、`$x\in\operatorname{int} A$` は」, 「これは、距離空間での連続性を」 and 「距離空間での開被覆による判定」 | Holds for the draft. The empty family is admitted, the two equivalences are explained, and cover members are ambient opens. The metric sequence criterion serves as orientation. |
| Y reader 2, 「`$K\cap A$` の開被覆に」 and 「補題 1.4 を出発点とし」 | Holds for the draft. The added complement has a fresh index and the finite-union proof gives both induction cases. |
| Y reader 2, 「補題 1.7 により `$C_x\cap K$`」, “The final sentence of the proof of 1.13”, “1.12 and 1.13 silently use” and 「同じ添字に割り当てた部分をまとめる」 | Holds as a draft reading concern. All eligible witnesses furnish the auxiliary covers and both inclusions are shown. Made compactness, closedness and the grouping indices explicit at the uses of 1.7 and 1.6. |
| Y reader 2, “The example after the Hausdorff definition”, 「あるコンパクト集合 `$C\subseteq U$` に対し」, 「コンパクト集合を外から近似するために」 and 「有限個のコンパクト集合を切り出す」 | Holds for the draft. The placement, witness wording and concrete previews address the concerns. The opening now makes the intersection with `$K$` explicit. |
| Y reader 2, “Both `::: remark` blocks”, “The forward references to chapters 5, 6 and 8” and “The one-paragraph road-maps” | Holds for the draft's incidental obstacles. The notes now follow the updated guide and are optional. The brief orientation stays and the product section explains its specific later use. |
| Y reader 2, “None found” and “Section checks” | The positive dependency and empty-case checks hold. The use of Hausdorff separation is explicit in 1.13. |
| Y strong reader, 「第6章で開集合の和集合を扱うために」 and 「開集合の集まりを初めから指定すれば」 | Holds for the draft. The constructions are concrete and the role of the familiar open-set properties is already explained. The compact pieces' location is now stated in the opening. |
| Y strong reader, 「空集合 `$\varnothing$` は空の族の和集合」, 「添字の集合 `$I$` による」, 「`$A\subseteq X$` とする。`$A$` の各点に」 and 「これは、距離空間での連続性を」 | Holds for the draft. Both empty operations and the ambient set precede the axioms. The local openness proof establishes equality, and continuity has both metric implications. |
| Y strong reader, 「`$K\subseteq X$` が開集合族」, 「距離空間での開被覆による判定」, 「`$K\cap A$` の開被覆に…加える」 and 「特に、`$X$` の閉集合 `$A$`」 | Holds for the draft. Ambient openness, sequence orientation and the fresh index are already explicit. The later arguments use the general intersection result. |
| Y strong reader, 「Lean の `IsCompact` はフィルターで」 and 「Lean の `LocallyCompactSpace.local_compact_nhds` は」 | Holds for the Lean-note concerns. Kept the direction and universe details and the neighborhood equivalence in the revised format. |
| Y strong reader, 「各 `$y\in K$` について」, 「対応する `$x$` の開近傍で」 and 「`$K$` の各点はある `$y\in F$` の」 | Holds for the draft. All eligible pairs index the cover, and the same selected position is used for both partners. No change. |
| Y strong reader, 「あるコンパクト集合 `$C\subseteq U$` に対し」, 「各点のまわりで取った」, 「各 `$x\in K$` に対し、補題 1.11」, 「そこで有限集合 `$F\subseteq K$`」 and 「それらの内部が `$K$` を覆うので」 | Holds for the draft. The witness, cover of interiors, finite extraction and containment in the union's interior are explicit in the merged route. No change to 1.12's proof. |
| Y strong reader, 「開被覆が与えられたときは」, 「各 `$x\in K$` に対し、`$x\in U_{i(x)}$`」, 「これらは `$K$` に含まれ、なお」, 「ある有限集合 `$J\subseteq I$`」, 「`$L_i=\bigcup$`」 and 「和集合に入れた各」 | Holds for the draft. The merged cover uses all pairs, defines pieces at every original index and proves both inclusions. The new position notation and 1.6 application make the grouping easier to track. |
| Y strong reader, 「二つの射影が連続であるとは」, 「これらの逆像を開集合とする位相のうち」, 「逆に、各点を含む開長方形が」 and 「和集合の点では」 | Holds for the draft. The merged proof supplies the inverse images and the direct axiom checks. The current definition says the topology is least and the next proof constructs it. |
| Y strong reader, “Reading check” | The positive checks for the surviving steps hold. Independent reader hesitation still warranted the targeted clarity edits. |
| Y math, “1.11. Imprecise Lean correspondence” and “1.12. Imprecise Lean correspondence” | Holds for the draft. The updated notes still identify the bundled set, its underlying set field and, in 1.12, the middle inclusion. |
| Y math, “Numbered items and proofs”, “Mathlib definitions and the named bridges”, “Unnumbered definitions and claims” and “Inputs needed by later layers” | Holds for the surviving mathematical claims and dependencies. The text continues to supply the Chapter 5 openness and continuity inputs. |

### Writer self-checks recorded by the merge

| Opening | Judgment and change |
|---|---|
| “In 1.8 the same finite selection” and “In Theorem 1.9, the fixed point” | Hold. The image proof retains the indices, and the Hausdorff proof uses the same position for the two partners. No change. |
| “In 1.12 a reader may follow” and “In Proposition 1.13, `$F$` consists” | Hold. The current distinction between the positions of selected pairs and the original indices is now visible in `$M_i$` and `$J$`. |
| “In 1.14, ‘coarsest’ quantifies” and “The last section asks” | Hold. The new definition makes explicit which topologies are compared and that least refers to inclusion of the open-set families. |
| “The four chapter numbers highlighted” and “The guide's example uses Theorem 1.8” | The numbering distinction holds. All 14 items continue to map by declaration name. |
| “Finite open intersections (1.2) are numbered” and “State the finite-subcover property once” | Hold. The relevant support lemmas remain citable and the open-cover definition itself supplies finite subcovers. |
| “In the decomposition table, the Uses entry”, “The plan's 1.6 could say explicitly” and “The paragraph for plan 1.11 could also say” | Hold. The source calls the subcover lemma, closedness is ambient, and the enlargement proof shows containment in the interior. No plan edit. |
| “The plan gives the product criterion” | The presentation issue holds. The construction begins with projections and the definition now specifies the family being minimized. |
| “Declaration coverage”, “Source alignment and dependencies”, “Japanese and glossary” and “Japanese and terminology” | The coverage and terminology checks hold. The glossary records the optional Lean notions introduced by the product note and the bundled compact-set type. |

## Verification of the revision

| Change | Most likely failure and what I checked |
|---|---|
| Opening and skip notice | The preview could imply that the compact pieces only cover a subset of `$K$`, or that the reader needs the Lean notes. The opening agrees with both inclusions in 1.13. Reading past all five notes leaves every paper definition and proof available. |
| Real-line convention and completeness | The example could use a different topology or take an unbounded supremum. The usual metric applies from the first use of `$\mathbb R$`. In the interval proof the family of left endpoints is nonempty and every right endpoint is an upper bound. The same topology makes the neighborhood interval in the local compactness example valid. |
| Metric separation and two-point example | The balls could fail to be disjoint at equality, or the example could lose a topology axiom during renaming. The open balls give strict inequalities and the radii sum to the distance. The three listed opens contain the whole space and are closed under the empty union, nonempty unions and binary intersections. All references there use `$E$`, and `$\{0\}$` remains nonopen. |
| Theorem 1.13 | Positions could be mistaken for original indices, or grouping could drop a piece. Checked `$J\subseteq I$`, `$M_i\subseteq\{1,\dots,m\}$`, and that `$j\in M_i$` gives `$i_j=i$`. Lemma 1.7 uses compact `$C_j$` and ambient closed `$K$`. Lemma 1.6 takes the subfamily indexed by `$M_i$`. Each `$y\in K$` is sent to `$L_{i_j}$` for a selected position containing it, while each piece lies in `$K$`. Repeated original indices, unused indices, and `$m=0$` all work. |
| Product definition and Chapter 5 pointer | The word least could reverse the order or presuppose existence. The proof constructs `$\mathcal R$`, verifies the topology axioms including the empty union, verifies both projection conditions, and puts `$\mathcal R$` inside the open-set family of every eligible topology. This works for empty factors too. The Chapter 5 sentence applies the criterion to the open preimage of multiplication, as `exists_mul_rectangle` does in `Haar/Topology/Group.lean`. |
| Compactness and local compactness notes | Shortening could erase the universe restriction or conflate being open and being a neighborhood. Checked the signatures of `compact_iff_openCover`, `compact_subcover` and `mem_nhds_iff_open_subset`, including both neighborhood occurrences in the class field. |
| Witness and product notes | The witness could be confused with its underlying set, or Lean's lattice order with inclusion of open-set families. Checked `CompactSet`, `C.val` and `L.val` in the signatures, and that `interior_subset` gives the middle inclusion. Checked the unfolding to `tx ⊓ ty` in `open_prod_basis`. Equality of the open-set families follows from the two rectangle criteria independently of how the orders are written. |
| Terms | Checked that the paper's compactness term still links to `IsCompact` and that the bundle is identified as a Lean type. Both added terms occur first in the note after 1.14 and match the names or operator visible in its Lean proof. |

No further issue surfaced in these checks. `python3 checks/check_manuscript.py` exited 0 and printed `1 chapter file(s), 14 numbered item(s), 0 error(s)`. The chapter has **245 lines** and the glossary has **38 lines**, including blank lines and fences. Lean correspondence was checked against the available source. This copy has no Lean build.
