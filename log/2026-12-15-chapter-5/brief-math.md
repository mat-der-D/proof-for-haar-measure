# Task: check the mathematics of a chapter and its correspondence with Lean

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof is built in Lean inside the repository and decomposed into layers; the text is written along that decomposition, one chapter per layer. `manuscript/05-topological-groups.md` is a draft of chapter 5; the chapters before it that exist are also in `manuscript/`, finished.

Read `CONCEPT.md` in full (the authority), `AGENTS.md`, `manuscript/GUIDE.md`, the plan of layer 5 in `DECOMPOSITION.md`, and `Haar/Topology/Group.lean` and `Haar/Measure/Regularity.lean`; the other layers are under `Haar/`.

**Your job is the mathematics only.** The readability of the Japanese is judged by other runs; leave it aside unless wording makes a statement wrong or ambiguous.

1. **Each numbered item against its Lean declaration** (the `lean` attribute). Does the declaration state what the item states: the same hypotheses, the same conclusion, the same quantifiers? For a definition, is the text's definition the one the Lean declaration represents? Where they differ in form, does a remark say exactly how, and does the named bridge really bridge it? Mathlib declarations are not in this copy; use what you know of Mathlib and say so where your judgment depends on it.
2. **Each proof.** Is it correct? Is it complete: does every step follow from what is stated before it in this chapter or the earlier ones, with nothing assumed that they have not established and the reader (`CONCEPT.md` §3, `manuscript/GUIDE.md` §4) does not have? Check the edge cases (empty families, empty sets, the empty intersection, indices that repeat).
3. **Each definition and unnumbered claim** used in a proof: correct as stated?
4. **What later chapters need.** From the "Uses" columns of `DECOMPOSITION.md` for the later layers, does the chapter state, in a usable form, every result of layer 5 that they use? Does it cite each earlier result by the right number?

For each finding: quote the passage verbatim, say what is wrong, how serious it is (wrong / gap / imprecise), and how to fix it. For each item and proof you pass, name in one line what was most likely to go wrong there and what you checked. If there is no problem, say so; do not manufacture findings. You are not expected to reach any particular conclusion.

Do not edit any file except `report.md`. Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network. Write your answer in English, quoting the Japanese verbatim, to `report.md`.
