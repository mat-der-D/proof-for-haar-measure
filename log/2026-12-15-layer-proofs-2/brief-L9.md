# Task: prove layer 9 of the Haar decomposition in Lean

Your working directory is a copy of a repository that will produce a Japanese document proving the existence and uniqueness of Haar measure, built from a Lean proof inside the same repository.

**Your layer is layer 9, "Assemble the two Haar theorems", in `Haar/Basic.lean`.** Prove every declaration of that layer, following the plan for layer 9 in `DECOMPOSITION.md` (its table of numbered results and the paragraphs after it) and the consumer map. You may add, merge or drop supporting steps where the proof shows it should; say so in the report.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `STATUS.md`, `DECOMPOSITION.md`, and the entries under `log/` (read only: **do not write in `log/`**, which belongs to the coordinator). Mathlib's source is under `.lake/packages/mathlib` and you may read it.

**Do not read or write anything outside this working directory. Do not run `git` yourself, and do not fetch anything from the network.** Lake may invoke git internally on the package copies under `.lake/packages` when you run `lake build` or `lake env`; that is fine. If lake nevertheless fails on dependency validation, use a temporary package override as described in `log/2026-12-15-decomposition/run-notes-merge.md`, and delete it afterwards.

## Where the work stands and why

The theorem is stated in `Haar/Basic.lean`. `DECOMPOSITION.md` decomposes its proof into nine layers. Each layer has its own Lean file(s) (see "Lean layout" there), with the top results stated and proved by `sorry`. The Japanese text will present the layers in order, layer 1 first, and each numbered result of the text is one Lean declaration (`CONCEPT.md` §5). Each layer's length is measured to fix the prerequisites (`CONCEPT.md` §3).

Layers 1–4 are proved (`log/2026-12-15-layer-proofs-1.md`). The staged statements of layers 5–9 were then completed and checked against their consumers (`log/2026-12-15-layer-proofs-2.md`); the report of that pass, `log/2026-12-15-layer-proofs-2/report-interfaces.md`, has a **consumer map**: for each result of layers 5–9, the declarations its proof is expected to apply. Use it as a plan, not as a constraint. Layers 5–9 are now proved in parallel, each run proving one layer against the *staged statements* of the layers below it. This is deliberate. The human asked, about this implementation stage (2026-12-15; a remark with that scope, not a rule):

> 各層の Lean コードについて、よりあとの層に依存しない形で書けるか分かる形で、実装を進めてください。

(“Proceed with the implementation so that it is clear, for each layer's Lean code, whether it can be written without depending on later layers.”) The purpose behind it: the text is read in layer order, so a layer whose proof secretly needs something from a later layer cannot be written in that order. A proof of layer k that imports only layers below k, and closes using only their statements, shows that layer k stands on what comes before it. Lean forbids import cycles, so importing only lower layers is enough to make this visible; a separate check (being written in parallel) will report it per layer.

The human also remarked, on seeing the page estimates (2026-12-15): 「これぐらいの量なら、全部含めてもよいかもですね。」 (“At this length, it might be fine to include everything.”) The prerequisites are not decided, but it is likely that every layer ends up in the text for the lowest reader. So write the proof of your layer so that the Japanese text can follow it: the supporting steps that `DECOMPOSITION.md` lists for your layer should be separate declarations where they are steps of the argument, in an order the text could present, and not buried in one long tactic block.

## Rules for this run

1. **Edit only the file(s) of your layer**, plus the two edits to `checks/CheckPolicy.lean` described in rule 4. Do not change any other file of `Haar/`, and do not change `DECOMPOSITION.md` (propose changes in your report).
2. **Import nothing from a later layer**, directly or indirectly. Mathlib imports are allowed only for vocabulary (types, definitions, instances, notation), under the policy of `DECOMPOSITION.md` ("Mathlib policy and Lean checks"); `checks/CheckPolicy.lean` enforces the exact names actually used.
3. **If your proof needs a fact that the lower layers do not state**, decide where it belongs mathematically:
   - if it belongs to your layer, prove it in your file;
   - if it belongs to an earlier layer, do not prove it there and do not change that file. Add it at the end of your own file, in a section headed by the comment `-- Needed from layer j (to be moved there): …`, proved if you can (from layers below j only) or staged with `sorry`, and list it in your report;
   - **if it needs a result that `DECOMPOSITION.md` places in a later layer, or something only a later layer can supply, stop that part and report it.** This is the most important finding this run can make. Do not work around it by importing ahead or by moving later material down silently.
   You may also find that a staged statement of a lower layer is wrong or too weak for your use; report that with the exact statement you need.
4. **`checks/CheckPolicy.lean`.** (a) Remove from `placeholders` the entries of your layer that you have proved. (b) Add every external name your proofs use to `allowedReferences`, in a separate block marked `-- layer k`, each with a short comment giving the reason it is admissible under the policy (vocabulary, a defining field, a representation law, or an elementary fact of the starting background of layer 0). A name that carries a mathematical result the text is supposed to prove (a general-topology theorem, a measure-theory theorem, a theorem about sums that your layer is meant to prove, and so on) is not admissible: prove that step locally instead. If you are unsure whether a name is admissible, say so in the report with the name and what it proves.
5. **No `sorry` remains in your layer's own declarations**, except those staged under rule 3 for an earlier layer. Using the staged (`sorry`) statements of lower layers is expected and fine.
6. Keep the statements of your layer's staged results unchanged unless they are wrong or unusable; if you change one, say exactly how and why. Later layers are being written against them.

## Checks to run

From the working directory: `lake build` (the only warnings allowed are `sorry` warnings from other layers' staged declarations and from rule 3), then `lake env lean` on `checks/CheckImports.lean`, `checks/CheckPolicy.lean`, `checks/CheckTruth.lean` and `checks/CheckLayers.lean`. All must pass. Your layer must come out *proved* or *proved over the staged statements of layers …* in `checks/CheckLayers.lean`; give its output verbatim.

## Report

Write your report to `report.md` in the working directory, in English:

- What you proved, as a list of the declarations in your layer's file(s) in file order, each with its `DECOMPOSITION.md` ID if it has one and one line of what it states.
- **Dependence**: which lower-layer declarations your proofs use (by name), and whether your layer closed using only the lower layers' staged statements. Everything under rule 3, in full.
- **Measurement**: nonblank lines of your layer's file(s) (count it with a command and give the command), compared with the estimate in `DECOMPOSITION.md`; and where the length went.
- Every name added to the allowlist, with its reason.
- Proposed changes to `DECOMPOSITION.md` (results added, removed, reordered, restated), each with its reason.
- The checks and their outcome.
- For each part of the work, what was most likely to go wrong and what you checked about it. If there is no problem, say so; do not manufacture findings.

## Note for layer 9

The two theorem statements in this file and the predicate `IsRegularHaarMeasure` must not change; `checks/CheckTruth.lean` compares them. When your proofs are complete, `exists_regularHaarMeasure` and `regularHaarMeasure_unique` will still depend on `sorry` through the staged statements of layers 5–8; that is expected. Say in the report whether each of the two theorems closes using only the staged statements, and check with `#print axioms` that no `sorryAx` enters from your own layer.
