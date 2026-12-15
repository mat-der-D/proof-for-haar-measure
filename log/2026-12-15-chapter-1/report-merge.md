# Chapter 1 merge report

## Editorial decisions

Y supplied the sequence from indexed families and open sets through continuity and compact images. It also supplied the separate local criterion for openness, which gives the reader a short way to conclude the Hausdorff proof and gives Chapter 5 a result to cite. X supplied the pattern of one direct construction of the product topology, the placement of the two-point example after compact closedness, and the 直積位相 terminology. The new proofs of compact closedness and both compact-neighborhood constructions use covers indexed by all eligible witnesses. This lets the reader see the whole cover before the proofs select finitely many members.

| Disagreement | Decision and reason |
|---|---|
| X numbers the definition of topology and derives local openness in place. Y leaves the axioms in running text and numbers local openness. | Followed Y. The axioms are nearby and can be cited by name. The openness criterion is applied in this chapter and in the proof of continuity of left multiplication, so it earns a reference of its own. |
| X places continuity and compact images after local compactness. Y introduces continuity with the basic vocabulary and proves compactness of images with the other compactness lemmas. | Followed Y. The reader learns inverse images once in the vocabulary and then sees the image proof while the finite-subcover argument is fresh. This also lets the product section focus on the product. |
| X puts the two-point example after the Hausdorff theorem. Y puts it immediately before. The metric example in X uses radius $d(x,y)/3$, and Y uses half the distance. | Followed X on placement so the compact nonclosed singleton answers a question raised by the theorem. Used Y's half-distance radius and spelled out the strict triangle inequality for open balls. |
| X uses the heading 局所コンパクト性 and calls the two compact constructions theorems. Y uses コンパクトな近傍と有限被覆 and calls them propositions. | Used 局所コンパクト性 and theorem for both results. The heading names the condition just introduced. The two constructions carry the main work of the chapter into the measure arguments, and the single-point case remains a lemma. |
| X labels the product criterion a proposition and Y calls it a lemma. | Used lemma. Its role is to turn continuity of the group operation into an available rectangle in Chapter 5. |
| X uses 直積位相 and explicitly compares open-set families. Y uses 積位相 and first constructs the minimum by intersecting all admissible topologies. | Used 直積位相 because it attaches the topology to the already named 直積. Both terms are standard. The proof uses X's single construction, with Y's pointwise axiom check in place of distributing intersections over unions of rectangles. It states the two projection inverse images and proves minimality by inclusion among topologies making the projections continuous. |
| X introduces 開長方形 inside the product proof and Y introduces it inside the lemma. | Defined it immediately before the lemma, where the open factors and the underlying pair space are in view. The phrase names the particular subsets the book uses, without requiring a definition of a basis. |
| X names a finite subcover within the compactness definition. Y defines it first. X uses $J$ routinely for finite indices, while Y often uses $F$. | Defined 有限部分被覆 before compactness because any particular cover may have one. Used $I$ for the original index set and $J$ for its finite subset. In the refinement proof $j$ enumerates the finitely selected pairs and $J_i$ gives precisely the positions associated with the original index $i$. |
| X defines 開近傍 first, Y defines 近傍 first. Y's glossary also records elementary set and image vocabulary, while X's records more of the Lean vocabulary. | Defined 開近傍 first and used it to define 近傍. Kept Y's general mathematical entries and X's terms used in the remarks. Added 添字型, which occurs in the compactness remark. The glossary preserves the distinctions between an open neighborhood, a neighborhood, and a compact neighborhood. |
| X's real-line example uses a fixed half-radius interval. Y chooses any smaller positive radius and names the given neighborhood. | Used Y's quantified neighborhood and smaller radius. The example exhibits the two containments and uses the earlier closed-interval example, which proves compactness directly by bisection and real completeness. |
| The guides in the writer reports compare different sets of chapter numbers to the plan. | Kept Y's sequence of declarations, with the kinds decided above. The numbering follows first appearance. In particular, compact closedness is Theorem 1.9 and the finite compact cover is Theorem 1.13. The notation below resolves every relevant plan ID by declaration name. |

The drafts agree on ambient closedness, arbitrary neighborhoods in the local compactness axiom, and a finite subcover as part of the definition on paper. They both give the closed-subset specialization of the intersection lemma. The merge omits that separate consequence because the later Uses columns call for the intersection form and give no use of the specialization. The singleton argument stays because it makes the two-point example self-contained. The opening keeps short previews of later uses as required by Guide §5. The Lean correspondence appears in the designated remarks and never carries a step of a paper proof.

## Numbered items

| Manuscript item | Plan ID | Lean declaration | Correspondence |
|---|---|---|---|
| Lemma 1.1 | 1.7b | `Haar.open_finset_inter` | Openness at the chosen finite subset of indices implies openness of the intersection over those indices, including the empty intersection. |
| Lemma 1.2 | 1.7a | `Haar.isOpen_of_open_subsets` | Its open subset witness at each point is exactly an open neighborhood contained in the given set. |
| Definition 1.3 | 1.2, 1.3 | `IsCompact` | The remark names `Haar.compact_iff_openCover` for the same-universe equivalence and `Haar.compact_subcover` for the arbitrary-universe forward direction. |
| Lemma 1.4 | 1.4 | `Haar.compact_empty` | Both give compactness of the empty subset of an arbitrary topological space. |
| Lemma 1.5 | 1.5 | `Haar.compact_union` | Both assume compactness of the two input subsets of one space and conclude compactness of their union. |
| Lemma 1.6 | 1.5a | `Haar.compact_finset_union` | Both assume compactness only at the selected indices and give compactness of the union over that finite selection. |
| Lemma 1.7 | 1.6a | `Haar.compact_inter_closed` | The two inputs are a compact set and a set closed in the ambient space. Their intersection is compact without a separation assumption. |
| Lemma 1.8 | 1.7 | `Haar.compact_image` | The map is continuous on the whole source space, and the conclusion concerns the image of the compact subset in the target space. |
| Theorem 1.9 | 1.8 | `Haar.compact_isClosed` | The open-neighborhood definition of Hausdorff separation matches `T2Space`, under which the declaration gives ambient closedness. |
| Definition 1.10 | before 1.10 | `LocallyCompactSpace` | Its field `local_compact_nhds` gives a compact neighborhood contained in every given neighborhood of every point. The remark gives the bridge for both neighborhood predicates. |
| Lemma 1.11 | 1.10 | `Haar.compact_nhds_inside_open` | An open set containing the point admits a compact subset with that point in its interior. The remark identifies the bundled witness with its set and compactness proof. |
| Theorem 1.12 | 1.11 | `Haar.compact_inside_open` | The compact witness lies inside the open set and contains the given compact set in its interior. The remark explains bundling and supplies the middle link of the chain via `Haar.interior_subset`. |
| Theorem 1.13 | 1.12 | `Haar.finite_compact_cover` | Both assume local compactness and Hausdorff separation, return a finite set of original indices and a family on all indices, impose compactness and containment on the selected pieces, and give equality with their union. |
| Lemma 1.14 | 1.14 | `Haar.open_prod_basis` | The product instance is the infimum of the two projection-induced topologies in Lean's reverse-inclusion order, which gives the paper's smallest open-set family. A rectangle containing the point is exactly the witness specifying both open factors and their coordinate memberships. |

### Other declarations in the first Lean layer

| Declaration | Treatment |
|---|---|
| `mem_nhds_iff_open_subset` | The paper defines neighborhoods by open subsets. The remark after Definition 1.10 names the equivalence to Lean's neighborhood membership. |
| `filter_empty_mem_iff_bot`, `filterOfFip`, `filterOfFip_neBot`, `clusterPt_iff_open_inter`, `compact_subcover_of_filter` | These belong to the proof of the compactness representation bridge. The paper works directly with the open-cover condition. |
| `compact_iff_openCover`, `compact_subcover` | The remark after Definition 1.3 names the two bridges, and the definition itself justifies finite-subcover extraction in the paper. |
| `compact_closedSubset` | Its immediate argument is $A=K\cap A$ when $A\subseteq K$ is ambient closed. The manuscript gives the more general Lemma 1.7 used by the later arguments. |
| `CompactSet` | Mentioned only in the representation remarks after Lemma 1.11 and Theorem 1.12. The mathematical text uses compact subsets directly. |
| `isOpen_interior`, `interior_subset`, `subset_interior_of_isOpen` | All three are proved together from the definition of interior. Theorem 1.12 also names the middle inclusion in its remark. |
| `compact_singleton` | The two-point example gives the one-member subcover argument. |

## Finding-by-finding review

**Fixed** means the finding holds for its draft and the final text resolves it. **Avoided** means the finding holds for its draft and the final text uses a different route. **Retained** gives the extent to which a finding still applies and why the text keeps the relevant feature. **Qualified** states which part of the finding holds and which part I judged differently. Repeated findings are recorded under each reviewer so the decisions can be traced. Item and line numbers in the reviews refer to the drafts.

### X, reader-1.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| “Compactness in ℝ” and 「閉区間 $[x-r/2,x+r/2]$」 | Fixed. Stated the metric sequence equivalence as orientation and proved closed-interval compactness for the open-cover definition before using it. |
| “Lean remarks (slow the reader” | Retained. The model's difficulty with filters and universes still applies if it reads the remarks. The guide requires these bridges, and the proof works entirely from the mathematical definitions. |
| 「$J=\varnothing$ のとき」 and 「集合の個数についての帰納法が使える」 | Fixed. Explained empty intersection from point membership before using it and wrote both steps of induction on the number of indices. |
| 「添字集合 $I$ の有限部分集合」 | Fixed. The finite-union statement explicitly introduces the family and its ambient index set. |
| 「こうして $X\setminus K$ の各点を含み」 | Fixed. The proof shows $V_*\subseteq X\setminus K$ for the fixed outside point, then applies the local openness criterion for all such points. |
| “The purpose of the example is never stated.” | Fixed. The example immediately identifies the need for the Hausdorff hypothesis. The singleton argument remains in the example. |
| 「$x$ の近傍に含まれる開区間」 | Fixed. Named $N$, gave $r>0$, and used the open set in $N$ to find the interval. |
| 「これらをもとの被覆の添字ごとにまとめる。」 | Fixed. Defined the finite index set $J_i$ before taking the union and explained which pieces go into $L_i$. The resulting explanation is useful here because two index sets are in play. |
| “補題 1.7 is applied with” and “For $i\notin J$” | Fixed. Identified each compact factor and the closed factor immediately before intersecting them. Defined unused pieces by the empty union and kept the full index domain to match Lean. |
| 「これは距離空間での連続性の」 | Fixed. Gave the two open-ball arguments relating the definition to the reader's metric continuity. |
| 「ここで「最も粗い」とは」 | Fixed. The definition compares families of open sets by inclusion, with the comparison restricted to topologies making both projections continuous. The proof establishes existence. |
| 「二つの和集合の共通部分は」 | Avoided. The finite-intersection axiom follows by intersecting the two rectangle witnesses at one point. |
| 「最初の段落で示した包含関係から」 | Fixed. The last paragraph explicitly uses both continuity of the projections in $\mathcal R$ and containment in every topology with that property. |
| 「開長方形の和集合に属する点は」 | Fixed. The opening paragraph takes the pointwise condition as input and proves openness in every admissible topology. The last paragraph identifies the product topology with $\mathcal R$ and recovers the condition from it. |
| 「こうした性質を公理とし」 and 「開被覆に沿って」 | Fixed. The opening specifies the family of open sets and says how pieces lie in selected cover members. |
| 「開長方形の和集合をいくつ集めて」 | Avoided. The arbitrary-union axiom is checked directly at a point. |
| 「開長方形」 | Qualified. An unfamiliar term can slow reading, so the factors are defined in advance. 開基 names a family of basic opens, and 基本開集合 alone leaves the required factorization unstated. 開長方形 stays for the sets used in Chapter 5. |
| 「選んだ内部」 | Fixed. The proof ties the interiors to the finite list $C_1,\dots,C_m$ before passing to $\operatorname{int}L$. |
| “The introduction's references to chapters 5 and 6” | Qualified. Kept the required orientation and stated the constructions concretely. The references are motivation, and their vocabulary carries no step here. |
| “None found” and “Section-by-section” | Confirmed the positive checks for the empty cases, compact intersection, two-point topology, and product proof. The possible slow steps recorded there are addressed above or in the final verification. |

### X, reader-2.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| 「第 6 章では、コンパクト集合を」 | Fixed the vague wording by saying where each piece lies and that the larger compact set contains the original in its interior. Chapter references follow the order of topics in this chapter, so their numbers can still appear out of order. |
| 「空の族の和集合は」 and 「定義 1.1 により、この操作で」 | Fixed. Defined both empty operations from membership and spelled out the finite-intersection induction. |
| 「距離空間では、もとの開集合の族が」 | Avoided the repetition. The metric opening specifies the familiar open-set laws and the axioms then use those laws once. |
| 「$x\in\operatorname{int} A$ と」 | Fixed. Gave both directions using the open set inside $A$ and the openness of the interior. |
| 「Lean の `IsCompact` は」 and “Definition 1.3 (minor)” | Retained the optional Lean note for traceability. Fixed the separate metric issue with the sequence formulation and an independent proof for closed intervals. |
| 「$K$ のうち $F$ に属さない点も」 and 「特に、…」 | Confirmed the enlarged-cover argument and made the fresh index explicit. Omitted the unused specialization because later chapters use the intersection lemma. |
| 「もし $z\in V\cap K$ ならば」 and 「これらの和集合が」 | Fixed. Wrote $V_*\subseteq V_j$ for the same $j$ with $z\in U_j$. Applied Lemma 1.2 to the complement after constructing the open neighborhood for each outside point. The empty selection gives $V_*=X$. |
| “The example on {0,1}” | Confirmed. Retained the example and checked the topology axioms, separation failure and singleton compactness. |
| 「$x$ の近傍に含まれる開区間」 | Fixed. Named $N$ and showed both interval containments. The earlier example proves the closed interval compact. |
| 「選んだ内部」 | Fixed. For each selected $C_j$, its interior is an open subset of $L$, so the definition of interior places it in $\operatorname{int}L$. |
| 「集合族 $(L_i)_{i\in I}$ が存在し」 and 「これらをもとの被覆の添字ごとに」 | Qualified. Kept the full-index family because the Lean declaration has that domain. Broke the statement into sentences and defined $J_i$ and the unused pieces explicitly. |
| 「これは距離空間での連続性の」 | Fixed by giving the metric equivalence in both directions. |
| 「ここで「最も粗い」とは」 and 「これらの共通部分」 | Fixed. The definition states inclusion of open-set families. The proof writes the intersection identity for the two projection inverse images. |
| 「二つの和集合の共通部分は」 and 「最初の段落で示した包含関係から」 | Avoided the distribution argument. Explicitly established the rectangle-property topology and its two minimality conditions. |
| 「距離空間の開集合をいくつ集めても」, 「こうした性質を公理とし」 and 「開被覆に沿って」 | Fixed with 任意, direct specification of the open sets, and descriptions of the two compact constructions. |
| 「開長方形の和集合をいくつ集めて」 and 「開長方形」 | Avoided the repeated union wording. Qualified the terminology finding as above and defined the term up front. |
| 「それを $x$ の」 and “Elsewhere the Japanese is natural” | Confirmed the distinction between compactness and neighborhood membership. Kept the standard terms. |
| “Both ‘Lean の…’ remarks” and 「特に、…」 | Retained the Lean remarks for Guide §3. Omitted the closed-subset sentence. |
| “None found” and “Sections that read well” | Confirmed the empty selections, finite-union induction, closed-intersection argument and compact-image argument. The final product proof makes explicit the steps this reviewer supplied. |

### X, reader-strong.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| 「第 6 章では、コンパクト集合を」 | Fixed the descriptions of enlargement and refinement by identifying the interior and the selected cover members. Retained brief later-use pointers as orientation. |
| 「$J=\varnothing$ のとき」 | Fixed. The empty intersection is explained in its ambient set, and induction counts indices even if two indices name the same set. |
| 「$A$ が開ならば $A$ 自身も」 | Fixed. The text says $A$ is a member of the family of opens whose union defines the interior. |
| 「を満たす有限部分集合」, both findings | Fixed. The metric sequence connection is explicit. A separate definition of finite subcover precedes compactness and applies to any individual cover. |
| 「Lean の `IsCompact` は」 | Retained the note, including the universe restriction on the bridge. The unqualified paper definition and all mathematical arguments remain outside that note. |
| 「残りの集合の和は」 | Fixed. The remaining index set is given explicitly as $J\setminus\{j\}$. |
| 「特に、$X$ で閉じた集合」 | Fixed the redundancy by keeping the more general intersection lemma alone. |
| 「各 $y\in K$ に対し」 | Avoided simultaneous choice by using all eligible pairs $(U,V)$ as indices. |
| 「こうして $X\setminus K$ の各点を含み」 | Fixed. The construction is for a fixed $x$, after which the complement is shown open by Lemma 1.2. |
| 「Lean では $N$ が」 | Retained the distinction between paper neighborhoods and Lean membership in a remark. Its filter vocabulary remains optional for the mathematical reader. |
| 「たとえば実数直線では」 | Fixed. The open-cover compactness of a closed interval is proved before the local compactness example. |
| 「各 $x\in K$ に対し、補題 1.10」 | Avoided simultaneous choice by using the interiors of all compact subsets of $U$. The proof shows directly why each selected interior lies inside the interior of the union. |
| 「局所コンパクトな Hausdorff 空間で」 | Fixed the sentence structure. Existence, the selected-index properties, and the equality are stated separately. The full domain $I$ is retained and unused pieces are explicitly empty. |
| 「各 $x\in K$ に対して $x\in U_{i(x)}$」 | Avoided both infinite selections by indexing the cover by all eligible $(i,C)$. |
| 「$S$ は有限集合なので」 | Fixed. A named finite set $J_i$ replaces the stacked union index. The proof explicitly uses $C_j\subseteq U_{i_j}=U_i$ and membership $i_j\in J$. |
| 「これは距離空間での連続性の」 | Fixed. The two ball arguments establish the comparison without the awkward modifier. |
| 「$U$ が $X$ で開き」 | Fixed. 開長方形 is defined with “$X$ の開集合” and “$Y$ の開集合” before the lemma. |
| 「開長方形の和集合全体が」 and 「二つの和集合の共通部分は」 | Avoided that union-of-unions construction. The pointwise axiom proof names the family $\mathcal R$ and separately checks the whole space, binary intersections and arbitrary unions. |
| Repeated “Read-through” checks | Confirmed the positive mathematical checks, including the image proof and both product implications. They do not resolve the comprehension issues raised by the two other readers. |

### X, math.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| “1.10 · Imprecise Lean correspondence” | Fixed at final Lemma 1.11. The remark gives the set and proof that constitute the bundled witness and identifies the underlying set used in the assertions. |
| “1.11 · Imprecise Lean correspondence” | Fixed at final Theorem 1.12. The remark uses the same bundling and names `Haar.interior_subset` for the extra displayed inclusion. |
| “Openness from open neighborhoods” | Fixed. The general statement is Lemma 1.2 with its own Lean declaration and proof. |
| “Numbered items and proofs”, “Compactness bridge in 1.3”, “Unnumbered definitions and claims”, and “Inputs to layers 2–9” | Confirmed the mathematical checks where material carries over. Checked the same-universe reverse and independent-universe forward directions, the examples and the later inputs separately for the final version. X's numbered topology and closed-subset corollary in prose have no numbered counterpart here. |

### Y, reader-1.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| “Circular-looking definition of continuity of the projections” | Fixed. The text gives the inverse-image formulas and describes a condition on the choice of topology of the domain. |
| “The construction of the product topology is compressed” | Avoided the intersection of all candidates and the discrete-topology detour. The actual construction supplies a topology and proves its minimum property among precisely the topologies making both projections continuous. |
| “Lemma 1.14, converse direction” | Fixed. Every open rectangle supplies its own witnesses in $\mathcal R$. Its projection preimages are thus open, and the final identification gives openness implying the rectangle condition. The opening of the proof gives the other implication. |
| “The compactness definition versus the reader's background” | Fixed. Stated the metric sequence equivalence explicitly, and proved the concrete closed-interval fact directly. |
| “Continuity via open sets” | Fixed with the two metric ball arguments. |
| “Theorem 1.9, the case” | Fixed. The proof invokes the Hausdorff condition only with $y\in K$ distinct from $x\in X\setminus K$. |
| “ℝ example after Def 1.10” | Fixed. Specified where the positive radius comes from and proved interval compactness earlier. |
| “Forward references” | Qualified. The opening and short Chapter 6 pointer orient without being proof premises. Removed the repeated roadmap for enlargement. The required grouping and its dependence on compactness are explicit in the refinement proof. |
| “Lemma 1.6, induction not stated” | Fixed. Gave the empty case and the step removing one index. |
| “Quantifier phrasing in Lemma 1.11” | Fixed. Both local compactness results end the existential clause with the compact witness and がある. |
| “Lemma 1.14 statement” | Fixed. Defined 開長方形 before the statement and used its name for the pointwise condition. This eliminates the nested quantifier sentence while keeping both coordinate memberships. |
| “Elliptical phrases in the proof of 1.14” | Fixed. Named $\mathcal R$ and stated what belonging to $\mathcal R$ means in each axiom check. |
| “Rough word choices” | Fixed the vague uses of 「切り出す」「絞れる」「収める」 in the introduction and previews. The regrouping sentence in the proof ties the regrouping to a named index and the formula for $L_i$. |
| “Spacing in notation” | Fixed that construction by putting the index conditions in complete phrases and separated displays. |
| “The two `remark` blocks” | Retained them as Lean correspondence remarks for Guide §3. The reader's need for an independent mathematical route still applies and is met by the surrounding definitions and proofs. |
| 「特に、$X$ の閉集合」 | Omitted the immediate specialization because no downstream argument needs it as a separate result. |
| “Lemma 1.8 (image of a compact set)” | Retained it for Chapter 5, and added a one-line pointer to left translation. |
| “Section by section” and “None found” | Confirmed the positive mathematical checks. The final refinement retains all the properties checked here, including the scope of the Hausdorff hypothesis and the unused indices. |

### Y, reader-2.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| “Continuity of projections is stated before” | Fixed by making the topology on the domain conditional and displaying both inverse images. |
| “The construction of the product topology is compressed.” | Avoided the candidate-intersection construction. The proof builds one topology and checks the axioms and least-family condition directly. |
| “The directions of the proof of Lemma 1.14” | Fixed. Each implication now starts from an explicit condition. The identification of $\mathcal R$ as the product topology makes the second implication immediate from its definition. |
| “A definition is placed inside a lemma statement.” | Fixed. Defined 開長方形 before the lemma. |
| 「$\mathcal T$ に属する集合を任意個」 | Fixed. The axiom expressly includes the empty family, whose union was already explained. |
| 「また、$x\in\operatorname{int} A$ は」 | Fixed. Proved the equivalence in both directions. |
| 「これは、距離空間での連続性を」 | Fixed by giving the open-ball arguments. |
| 「距離空間での開被覆による判定」 | Fixed. The sequence formulation is explicit, and open covers use sets open in $X$. |
| 「$K\cap A$ の開被覆に」 | Fixed. Explained which points are covered by the additional set and assigned it a fresh index. |
| 「補題 1.4 を出発点とし」 | Fixed with explicit induction on the number of indices. |
| 「補題 1.7 により $C_x\cap K$」 | Fixed. The proof names the compact factors $C_j$ and the ambient closed set $K$. |
| “The final sentence of the proof of 1.13” | Fixed. It now proves both inclusions separately. |
| “1.12 and 1.13 silently use” | Avoided the simultaneous choices by using all admissible sets or pairs as cover indices, even though the plan allows classical selection. |
| “The example after the Hausdorff definition” | Fixed. The example follows the theorem and opens by explaining the hypothesis it tests. |
| 「あるコンパクト集合 $C\subseteq U$ に対し」 | Fixed in both statements by placing the witness at the end of the existential claim. |
| 「コンパクト集合を外から近似するために」 and 「有限個のコンパクト集合を切り出す」 | Fixed. The preview specifies containment of the old compact set in the new interior and says where the compact pieces are taken. |
| 「同じ添字に割り当てた部分をまとめる」 | Fixed. The reason to keep one compact set per index remains. The regrouping is explained next to the actual definition of $J_i$ and $L_i$. |
| 「$x$ の開近傍 $U$ と $y$ の開近傍 $V$」 | Fixed by using the short pointwise condition with the already defined open rectangle. |
| 「これらの逆像を開集合とする位相のうち」 | Avoided that packed construction. The projection constraint precedes the lemma, and existence and minimality are established in the proof. |
| “Both `::: remark` blocks” | Retained for Guide §3. The text never depends on filters or universes. |
| “The forward references to chapters 5, 6 and 8” and “The one-paragraph road-maps” | Qualified. The orientation remains as required in Guide §5. The repeated roadmaps are gone, with one sentence kept to explain why Chapter 6 needs the original indices. |
| “None found” and “Section checks” | Confirmed the positive checks. In particular, the empty-index cases still work and the Hausdorff hypothesis serves exactly to close $K$ before the intersections. |

### Y, reader-strong.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| 「第6章で開集合の和集合を扱うために」 | Fixed the implicit relationships in the preview. The pieces lie inside the selected cover members, and the enlargement places the old compact set inside the interior. The later-use pointers remain brief. |
| 「開集合の集まりを初めから指定すれば」 | Fixed. The text says which properties of metric opens become axioms for the specified family. |
| 「空集合 $\varnothing$ は空の族の和集合」 and 「添字の集合 $I$ による」 | Fixed. Indexed families with a common ambient set and the two empty operations are introduced before the axioms. |
| 「$A\subseteq X$ とする。$A$ の各点に」 | Fixed. The criterion uses 「各点が、…開近傍をもつ」 and the proof checks both inclusions. |
| 「これは、距離空間での連続性を」 | Fixed by deriving both implications with open balls. |
| 「$K\subseteq X$ が開集合族」 | Fixed by specifying that every cover member is open in $X$. |
| 「距離空間での開被覆による判定」 | Fixed. Named the sequence property and gave an example proved directly from the new definition. |
| 「Lean の `IsCompact` はフィルターで」 | Retained the necessary Lean bridge. The amended note states the direction explicitly as from `IsCompact` to a finite subcover, and keeps the universe information scoped to Lean. |
| 「$K\cap A$ の開被覆に…加える」 | Fixed. The complement receives a fresh index, and the proof explicitly applies compactness of $K$. |
| 「特に、$X$ の閉集合 $A$」 | Omitted the optional specialization. Ambient closedness is preserved in Lemma 1.7. |
| 「各 $y\in K$ について」 | Avoided the simultaneous selections by taking the cover from all admissible pairs. |
| 「対応する $x$ の開近傍で」 and 「$K$ の各点はある $y\in F$ の」 | Fixed. The varying index is a position $j$ of one of the finitely selected pairs. The point of $K$ being tested is $z$. |
| 「Lean の `LocallyCompactSpace.local_compact_nhds` は」 | Retained the optional note and changed the phrasing so the declaration states the equivalence. |
| 「あるコンパクト集合 $C\subseteq U$ に対し」 | Fixed the existential phrasing for both $C$ and $L$. |
| 「各点のまわりで取った」 | Removed the repetition and premature use of $K$. The proof supplies compactness before extracting a finite subcover. |
| 「各 $x\in K$ に対し、補題 1.11」 and 「そこで有限集合 $F\subseteq K$」 | Avoided the first selection by collecting all admissible compact sets. Explicitly uses compactness of $K$ to reduce the cover to finitely many interiors. |
| 「それらの内部が $K$ を覆うので」 | Fixed. Tied the covering interiors to the finite list and explained their containment in $\operatorname{int}L$. |
| 「開被覆が与えられたときは」 | Replaced the duplicate preview with one sentence about Chapter 6. The proof states which pairs supply the cover and groups the compact intersections next to the formula. |
| 「各 $x\in K$ に対し、$x\in U_{i(x)}$」 | Avoided the dependent simultaneous selections by using every eligible pair $(i,C)$ as an index. |
| 「これらは $K$ に含まれ、なお」 | Avoided that phrasing. The last paragraph traces a point from a selected interior through the intersection to the correct $L_i$, then gives the reverse inclusion. |
| 「ある有限集合 $J\subseteq I$」 and 「$L_i=\bigcup$」 | Fixed the scope and notation. The full family occurs in a separate sentence, $J_i$ is defined by an index condition, and an unused index gives the empty set. |
| 「和集合に入れた各」 | Fixed. The text uses $j\in J_i$ to give $C_j\subseteq U_{i_j}=U_i$ explicitly. |
| 「二つの射影が連続であるとは」 | Fixed. Defined the projection maps on the underlying set, then described the inverse-image condition on the topology to be chosen. |
| 「これらの逆像を開集合とする位相のうち」 | Fixed the inclusion order and avoided the extra candidate construction. The final paragraph gives the minimality argument among topologies satisfying the stated condition. |
| 「逆に、各点を含む開長方形が」 | Fixed. Described membership of $W$ in $\mathcal R$ with explicit point and subset relations. |
| 「和集合の点では」 | Fixed. The paragraph starts with an arbitrary subfamily of $\mathcal R$ and names the set in that subfamily containing the point. The axiom holds vacuously for the empty union. |
| Repeated “Reading check” passages | Confirmed the checked mathematical steps in the replacement proofs. The checks that succeeded in the strong run do not override reported difficulties in either of the other runs. |

### Y, math.md

| Opening words in the review or its quote | Judgment and action |
|---|---|
| “1.11. Imprecise Lean correspondence” | Fixed. The note accounts for the witness in `Haar.CompactSet X` and the use of its `val`. The witness can be assembled from the paper's compact set and its proof. Subtype constructor syntax is unnecessary for that correspondence. |
| “1.12. Imprecise Lean correspondence” | Fixed. The remark identifies the bundled witness and names the declaration giving $\operatorname{int}L\subseteq L$. |
| “Numbered items and proofs”, “Mathlib definitions and the named bridges”, “Unnumbered definitions and claims”, and “Inputs needed by later layers” | Confirmed the statement and dependency checks, except for material intentionally replaced or omitted as described above. The open-preimage definition, the local openness lemma, and the rectangle criterion supply the Chapter 5 inputs. |

### Writers' reports

The writer reports provide decisions, self-review and guide or plan suggestions. The line counts and format checks they record are for their drafts. Here are the issues they raised beyond the directly repeated reader findings.

| Report and opening words | Judgment and action |
|---|---|
| X, “In 1.8 the same finite selection” and Y, “In Theorem 1.9, the fixed point” | Holds for both drafts. The issue still matters in the final proof. The finite pairs preserve the correspondence; the text chooses the matching $j$ for the point tested in $K$. |
| X, “In 1.12 a reader may follow” and Y, “In Proposition 1.13, $F$ consists” | Holds. The point-indexed construction is gone. The remaining distinction between positions of selected pairs and original indices is made with $j$, $i_j$ and $J_i$. The proof traces one point all the way to the piece with the appropriate original index. |
| X, “In 1.14, ‘coarsest’ quantifies” and Y, “The last section asks” | Holds, and comparing collections of opens remains the abstract step. The direct verification of $\mathcal R$ and the explicit minimality conditions replace the separate minimum-existence argument. |
| X, “The four chapter numbers highlighted” and Y, “The guide's example uses Theorem 1.8” | The example is illustrative and the main-item numbers are local to the manuscript. Adopted the proposed distinction between plan IDs and chapter numbers and recorded the mapping above. |
| X, “Finite open intersections (1.2) are numbered” and Y, “State the finite-subcover property once” | The cited dependencies hold in the final version. Finite intersections, finite compact unions and ambient closed intersections each supply later proof steps; the open-cover definition itself supplies finite subcovers. Reused Y's numbered statement of the additional local openness criterion. |
| X, “In the decomposition table, the Uses entry” | Holds. The source uses `compact_subcover` twice in `compact_union`. The proposed plan correction is below. |
| Y, “The plan's 1.6 could say explicitly” and “The paragraph for plan 1.11 could also say” | Holds. Explicit ambient closedness is important for reading the declaration. The final enlargement proof spells out why every selected interior lies in $\operatorname{int}L$. |
| Y, “The plan gives the product criterion” | Holds as a presentation issue. The final proof starts with projections, their inverse images and the inclusion condition on the families of opens. The product definition remains unnumbered. |
| X, “Declaration coverage” and Y, “Source alignment and dependencies” | Confirmed the writers' coverage principle. The final declaration and downstream audits resolve the different numbering and account for the support declarations. The reviewers' bundling findings required two notes beyond what the writers included. |
| X, “Japanese and glossary” and Y, “Japanese and terminology” | Accepted their distinctions between neighborhoods and between compact sets and their interiors. The glossary reflects the final chapter's terms and locations. |

## Proposed changes to the guide and decomposition

- Guide §3 could label all sample numbers as illustrative and tell writers to resolve planning references by Lean declaration before citing an item. A planning ID and manuscript number can coincide accidentally while denoting different results.
- Guide §3 could specify that for a result with a proof the representation remark follows the proof. That placement keeps the proof directly after the item and still attaches the Lean explanation to the relevant result.
- Guide §3 could explain the purpose of the representation remarks and mark them as optional in the PDF layout. All six reader reports identify vocabulary in the original remarks outside the assumed background. The Lean-to-paper link remains available where needed.
- `DECOMPOSITION.md` could add 1.3 to the Uses entry for 1.5, since `compact_union` calls `compact_subcover` on both compact sets. The 1.6 entry could specify “closed in the ambient space” to reflect `IsClosed L`.
- The plan's paper route could mention that admissible pairs or compact sets can themselves be the cover indices. This explains the small deviation from the point-indexed Lean proofs while keeping the same statement and finite-extraction argument. The derivation of the filter bridge belongs in the decomposition for repository readers.

## Verification

| Part | Most likely failure and what was checked |
|---|---|
| Opening, notation and basic topology | An empty intersection could lose its ambient set, or a new term could appear before its definition. Checked the membership conditions for indexed unions and intersections, all three topology axioms, the empty cases and the finite-intersection induction. Checked both directions of the interior–neighborhood equivalence and of the metric continuity comparison. No mathematical issue remained. |
| Compactness and its closure properties | A cover could silently switch the ambient space or drop a repeated index when adding the complement. Checked ambient openness, the empty subcover, induction on indices, the fresh complement index, and recovery of a cover using only original indices. The compact-image proof uses the same finite indices on the way back to the original cover. For the interval example, nestedness bounds the supremum of left endpoints by every right endpoint, and the shrinking lengths place a whole selected interval inside an open neighborhood of the limit point. No mathematical issue remained. |
| Hausdorff closedness | The most likely error was intersecting neighborhoods paired with the wrong cover members. Checked that each selected pair preserves disjointness, that the intersection keeps $x$, and that the same $j$ excludes each $z\in K$. If $K$ is empty the intersection can be $X$, and if the complement is empty the openness criterion is vacuous. The two-point topology satisfies the empty-union and other axioms. |
| Local compactness and the two constructions | The neighborhood quantifier could weaken, or a compact piece could land at the wrong cover index. Checked the quantifier over all neighborhoods, the use of interiors for open covers, and that each selected interior is an open subset of the compact union in Theorem 1.12. In Theorem 1.13, checked ambient closedness of $K$, $C_j\subseteq U_{i_j}$, both inclusions in the union equality, overlap at a repeated $i_j$, and the $m=0$ case including an empty original index set. |
| Product topology | The definition could presuppose the topology it is constructing or miss one inclusion for minimality. Checked both coordinate inverse images, the closure of $\mathcal R$ under all three axioms, the projection condition, and containment of $\mathcal R$ in every topology satisfying that condition. The pointwise condition applies to the empty set and to an empty product. No circular use of the product criterion is needed. |
| Numbered statements and Lean remarks | Cross-checked the numbered statements with the local signatures and checked Mathlib notions as exposed by the local code. The two most sensitive points are the restricted reverse direction of the compactness bridge and the bundled compact witnesses. The paper's arbitrary-index criterion implies the same-universe instance required in the reverse direction. The remarks describe bundling and the extra interior inclusion. All three results marked M in Layer 1 are numbered and all 14 Lean attributes are distinct. |
| Later uses | Checked that Chapter 2 has compact closedness for Borel measurability; Chapter 5 has finite subcovers, local openness, finite intersections, continuity, compact images, interior facts, compact closedness and rectangles; Chapter 6 has the empty compact set, finite unions, compact closedness, interior facts, enlargement and one piece per original index; Chapter 7 has binary unions, the interior facts and finite open intersections including the empty one; Chapters 8 and 9 have the relevant interior facts and compact neighborhoods, with enlargement available for approximation in Chapter 8. Layers 3–4 have no direct Layer 1 use listed. |
| Japanese and terms | Checked the existential wording, the names and scope of the selected indices, the distinctions in neighborhood terminology, and all glossary first-use locations. The passages most worth testing with a fresh reader are the comparison of topology families and the switch from selected pairs to original cover indices. This merge had no fresh independent reader pass. |
| Format and length | `python3 checks/check_manuscript.py` exited 0 and printed `1 chapter file(s), 14 numbered item(s), 0 error(s)`. `wc -l manuscript/01-compactness.md manuscript/terms.md` gave 237 lines for the chapter and 36 for the glossary, including blank lines and div fences. The result is a source-line count. Lean correspondence was checked against the available source, with no Lean build in this copy. |
