**Verdict:** I could follow every proof and found no mathematical error. Reading as someone who knows metric spaces and is heading toward Haar measure, I stumbled in the places below, most serious first.

**1. The Lean remarks are opaque to this reader (four of them).**
- Remark after 1.3: "Lean の `IsCompact` はフィルターで定義される。空間と添字型が同じ宇宙にあるとき…" The chapter never introduces filters, and "宇宙" (universe) is never explained. I cannot tell what the claim is, or why it matters when the text says "以下では開被覆による定義を使う".
- Remark after 1.10: it says `local_compact_nhds` uses the neighbourhood filter `nhds x`. Again the reader cannot interpret this without filters.
- Remark after 1.11: `Haar.CompactSet X` and `C.val` are unexplained.
- Remark after 1.12: the same applies to `Haar.interior_subset`.

I skipped all of these and lost nothing mathematical. The chapter never says that the remarks can be skipped. If the intended reader does not know Lean, they should be marked as optional or moved to a separate place.

**2. The product-topology paragraph is loosely worded.**
- "そうしたどの位相にも含まれるものを直積位相という" is ambiguous. "含まれる" here has to mean "is contained in every such topology as a family of open sets", i.e. the smallest one. I only worked that out after reading the proof of 1.14. A word like "最小の" would remove the guesswork.
- The chapter intro says this section is there "第5章で群の演算の連続性を使うために". The chapter ends at 1.14 without any statement about continuity of maps into or out of $X\times Y$. The purpose is promised but not delivered. That is not a comprehension problem, but a reader looking for the link will not find it here.

**3. Smaller points.**
- Hausdorff in metric spaces: "三角不等式により二点間の距離が半径の和より小さくなり、矛盾する". The contradiction only appears because the sum of the radii equals the distance, and the text leaves that equality unstated. I filled it in myself, so this is minor.
- Proof of 1.13: Lemma 1.7 is stated for a compact $K$ and a closed $A$. Here it is applied with $C_j$ as the compact set and $K$ as the closed set, so the letter $K$ plays the opposite role. I had to stop and re-map it.
- Example of $[a,b]$: "$t$ を中心とするある開区間" silently uses the fact that open sets in $\mathbb R$ are the metric ones. This is fine for this reader, but unstated.
- Two-point example: **一点集合** is bolded as a new term inside an example, as though it were a definition. The term is trivial, but the placement is odd.

**Observation, not a problem.** Theorem 1.12 does not use the Hausdorff property. In 1.13 it is needed only to make $K$ closed, via 1.9 and 1.7. The chapter could say so. A reader trying to see why 1.13 needs Hausdorff but 1.12 does not has to work it out.
