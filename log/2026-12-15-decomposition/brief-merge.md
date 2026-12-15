# Task: produce the decomposition of the Haar proof from two independent drafts

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository. **Do not read or write anything outside this working directory.** Mathlib's source is under `.lake/packages/mathlib`, and you may read it. Do not run `git`. Do not fetch anything from the network.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `STATUS.md`, and every file under `log/`.

## Where the work stands

The theorem is stated in `Haar/Basic.lean`. The step now is to decompose its proof into layers, down to the lowest candidate reader of `CONCEPT.md` §3, so that later runs prove the results one by one and the Japanese text follows the same decomposition (each numbered result of the text is one Lean declaration, §5), and so that each layer can be measured to fix the prerequisites (§3).

Two runs were given the same instruction independently. Their results:

- **Draft B** is the state of this working directory: `decomposition-b.md`, the Lean interfaces under `Haar/`, and `checks/CheckPolicy.lean`.
- **Draft A** is in `alt/`: `alt/decomposition-a.md` and its policy check `alt/CheckLayerPolicy-a.lean`. Its Lean interfaces are not included.

Both chose the same route (normalized covering numbers and a compact-content extension for existence; finite rectangle counting for uniqueness, with no integration). They differ in structure.

## Decisions already taken

The coordinator (Claude, who decides structure in this repository, `PROCESS.md` §1) compared the drafts and took these decisions. Each comes with its reason. **If one of them is mathematically wrong, or breaks something in the decomposition, say so with the reason and do what is right instead**; do not follow a decision you have found to be wrong.

1. **Draft B's structure is the base**: its nine layers, their order, its file layout (including the regularity predicate moved to `Haar/Measure/Regularity.lean`), and its uniqueness argument (8.3–8.5: disjoint pieces $E_i$ of $K$ from a cover by $x_iW$, and $F_i=x_iQ$). Reasons: the separate layers for the Carathéodory criterion and for compact sets in topological groups give more cut points for the prerequisites; the uniqueness argument needs neither the tube lemma nor compactness of products, so layer 1 can lose those results if nothing else uses them.
2. **Zorn's lemma is not proved here; it is used as a principle, as in draft A.** Draft B plans to prove the maximality principle from the axiom of choice by a chain construction (its 4.3, an estimated half of layer 4). Zorn's lemma is equivalent to the axiom of choice; the text states it as a principle of set theory that the reader accepts as they accept choice, and the Lean proof uses Mathlib's `zorn_subset_nonempty` (or the closest form) as an explicit, named allowance of the policy. Reason: its proof is foundations of set theory, not a step towards the Haar theorem, and the reader does not need it to follow the argument. Its application to finite-intersection families (B's 4.2, 4.4, 4.6) stays local and counted.
3. **The measure is packaged into Mathlib's `Measure` type with adapters, as in draft A.** Prove locally that the function on Borel sets is zero on the empty set and countably additive; then build the `Measure` with `Measure.ofMeasurable`, read values back with `Measure.ofMeasurable_apply`, and prove equality of measures from their values on measurable sets with `Measure.ext`, all three confined to one file and named in the policy. Draft B instead computes Mathlib's `trim` locally (its 2.9, 2.10, 3.5, 3.6). Reason: the text describes a measure by its values on Borel sets; the values on non-measurable sets and `trim` belong to Lean's representation, and counting them would inflate the measurement of a layer with work the text never contains. Where B's 3.6 builds a measure that agrees with the outer measure on *every* set, check whether anything above uses values on non-Borel sets; if something does, say so.

Everything else is yours to settle, taking from either draft what is better on the mathematics or on the criteria of the original task: clarity for the text, length for the lowest reader, building only what the proof uses, cut points on layer boundaries, and a policy on Mathlib that can be checked by running Lean. Where the drafts differ on mathematics (for example the separation result B 5.11 vs A 5.3, the bound on normalized covers, or which small results each needs), decide and give the reason.

## Deliverables

1. **`decomposition.md`**, in English, replacing both drafts, in the same shape as the drafts: route and sources; the layers, each with its purpose, its numbered results (kind D/M/S, Lean name, statement in mathematical words, what it uses) and an estimate of Lean lines and text pages; the cut points; the Mathlib policy and its check; the Lean layout; the risks; anything in `CONCEPT.md` under strain or for the human to decide. It must stand alone: a reader who has not seen the drafts must not need them. Add at its end a short section "Changes from the drafts" listing what was taken from which draft, and every point where you departed from a decision above, with the reason.
2. **Lean interfaces** under `Haar/`, revised to match: the result at the top of each layer, with `sorry` proofs, and the definitions they need. Remove files and declarations that the decomposition no longer has. The statement in `Haar/Basic.lean` (names and types of the two theorems, and the definition of the class) must not change; `checks/CheckTruth.lean` checks this.
3. **One policy check** under `checks/` (merge or replace `checks/CheckPolicy.lean` and draft A's check as you judge best), matching the policy in the document, including the named allowances of decisions 2 and 3. Then run: `lake build` (no warnings other than `sorry`), `lake env lean checks/CheckImports.lean`, the policy check, and `lake env lean checks/CheckTruth.lean`. Report their outcome. Delete `decomposition-b.md` and `alt/` when you are done, so that the working directory holds only the result.

## How to answer

- You are not expected to reach any particular conclusion. If something cannot be decided without the human (cost and priority, or a gap in the concept), report it and stop at what can be decided.
- If something you were asked to do is unnecessary or wrong, say so; do not manufacture findings or work.
- For each decision you make, name in one line what was most likely to go wrong there and what you checked about it.
- Write everything in English.
