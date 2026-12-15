# Task: write chapter 1 of the Japanese text, "Compactness and local compactness"

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof has been built in Lean inside the repository and decomposed into nine layers. The text is now being written along that decomposition, one chapter per layer. **You write chapter 1**, the first chapter of the text.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `manuscript/GUIDE.md` (the layout, the numbered items and their Lean names, the reader and the Japanese style: follow it), and `DECOMPOSITION.md`: the plan of layer 1 in detail, and the "Uses" columns of the later layers, which show which results of layer 1 the later chapters need and in what form. The Lean proof of layer 1 is `Haar/Topology/Compact.lean`; the other layers are under `Haar/`.

**Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network.** There is no Lean build here; read the Lean sources as text.

## What the chapter is for

The reader (`CONCEPT.md` §3, `manuscript/GUIDE.md` §4) knows the topology of ℝ and of metric spaces but not general topology. This chapter takes them from metric spaces to the general topological spaces the rest of the proof lives in, and proves what the later chapters use: compact sets by open covers and their basic closure properties, compact sets being closed in a Hausdorff space, local compactness, the compact set squeezed between a compact set and an open set (1.11), the finite compact pieces of an open cover (1.12), and the open rectangles of a two-factor product (1.14), which chapter 5 needs for the continuity of multiplication.

**This chapter also sets the style and the terms for the eight chapters after it.** Later runs will write those chapters with yours in front of them. Write it as you would want the whole book to read.

Points to decide with the reader in mind, not by copying Lean:

- **Lean representation work stays out of the text.** Lean defines compactness through filters, and layer 1 spends about 130 lines (`filterOfFip`, 1.1–1.2) bridging that to the open-cover definition. The text defines compactness by open covers; a short `::: remark` names the bridge (`manuscript/GUIDE.md` §3). Declarations marked *D (Lean support)* do not appear.
- **Each numbered item states what its Lean declaration states.** Where a definition in the text names a Lean or Mathlib declaration (for example local compactness and `LocallyCompactSpace`, which Mathlib defines by a basis of compact neighborhoods), the text's definition must be that one, or a remark must say exactly how the two differ and which declaration bridges them. Do not name a declaration whose statement differs from the item in substance.
- **What to number.** Every result marked M is numbered. Number an S result if another place in the text refers to it; otherwise put its argument inside a proof or an unnumbered passage. You may decide that a result the plan lists should be stated differently, merged or split for the reader; say so in the report.
- **What the reader already has.** They know open and closed sets, continuity and compactness in metric spaces. Use that: say what carries over, show by example where the metric picture misleads if it matters later, and do not re-teach ε-δ.
- **Length.** `DECOMPOSITION.md` estimates 5–8 pages at about 25–30 lines a page. This is not a target. Write what the reader needs to follow every step, and nothing as ornament.

## Deliverables

1. `manuscript/01-compactness.md`, in Japanese, in the format of `manuscript/GUIDE.md`.
2. `manuscript/terms.md`: add every term the chapter introduces.
3. `report.md` in the working directory, in English:
   - the numbered items in order, each with its Lean name and one line saying why the declaration states what the item states (and, where they differ in form, the remark that says how);
   - for every declaration of `Haar/Topology/Compact.lean` that is not a numbered item, where its argument appears in the text, or why it does not;
   - the decisions you made on terms, notation and style that later chapters should follow, and why;
   - the places where you are least sure the reader can follow, and why;
   - anything in `manuscript/GUIDE.md` or `DECOMPOSITION.md` that you think is wrong or should change for the reader, with the reason (do not edit those files);
   - the outcome of `python3 checks/check_manuscript.py` and the measured length of the chapter in lines (give the command);
   - for each part of the work, what was most likely to go wrong and what you checked about it. If there is no problem, say so; do not manufacture findings.

Edit no other file. Do not write in `log/`.
