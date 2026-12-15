# Task: write chapter 9 of the Japanese text, "Assemble the two Haar theorems"

Your working directory is a copy of a repository that produces a Japanese document proving the existence and uniqueness of Haar measure. The proof has been built in Lean inside the repository and decomposed into nine layers. The text is written along that decomposition, one chapter per layer, in the layer order. **You write chapter 9**, from layer 9 of `DECOMPOSITION.md`, as `manuscript/09-haar-theorems.md`.

## Read first

Read `CONCEPT.md` in full: it is the authority over all work here. Then `AGENTS.md`, `PROCESS.md`, `manuscript/GUIDE.md` (the layout, the numbered items and their Lean names, the reader and the Japanese style: follow it), `manuscript/terms.md`, and `DECOMPOSITION.md`: the plan of layer 9 in detail, and the "Uses" columns of the later layers, which show which results of layer 9 the later chapters need and in what form. The Lean proof of layer 9 is `Haar/Basic.lean`; the other layers are under `Haar/`.

**The chapters already finished are in `manuscript/`: `01-compactness.md`, `02-measures.md`, `03-outer-measures.md`, `04-cluster-values.md`, `05-topological-groups.md`, `06-compact-content.md`, `07-covering-numbers.md`, `08-uniqueness-on-compacts.md`.** Chapter 1 went through two drafts, readers and a revision, and sets the style and the terms: write as it does. Use the terms of `manuscript/terms.md`. Cite an earlier result by its kind and number in the finished chapter (find it by its Lean name), never by the planning ID of `DECOMPOSITION.md`. Chapters not listed are being written in parallel or later; by the layer order your chapter does not need them, and it must not refer to them except to say where a result is used.

**Do not read or write anything outside this working directory. Do not run `git`, and do not fetch anything from the network.** There is no Lean build here; read the Lean sources as text.

## What to decide with the reader in mind

- **Each numbered item states what its Lean declaration states.** Where the text's definition or statement differs in form from the declaration, a Lean remark in the form of `manuscript/GUIDE.md` §3 says how and names the bridge. Do not name a declaration whose statement differs from the item in substance. Lean representation work stays out of the text; declarations marked *D (Lean support)* do not appear.
- **What to number.** Every result marked M is numbered. Number an S result if another place in the text refers to it; otherwise put its argument inside a proof or an unnumbered passage. You may state a result differently, merge or split for the reader; say so in the report.
- **The reader** has read the chapters before this one and has what `manuscript/GUIDE.md` §4 lists, nothing more. Every step of every proof must be one they can check. Where this layer introduces a new kind of object, say what it is for before defining it, and give an example where it shortens the reader's way.
- **Length.** `DECOMPOSITION.md` gives an estimate in pages, at about 25–30 lines a page. It is not a target. Write what the reader needs to follow every step, and nothing as ornament.

## Deliverables

1. `manuscript/09-haar-theorems.md`, in Japanese, in the format of `manuscript/GUIDE.md`.
2. `manuscript/terms.md`: add every term the chapter introduces, after the existing rows.
3. `report.md` in the working directory, in English:
   - the numbered items in order, each with its Lean name and one line saying why the declaration states what the item states;
   - for every declaration of `Haar/Basic.lean` that is not a numbered item, where its argument appears in the text, or why it does not;
   - every result of an earlier chapter that you cite, with its number and Lean name;
   - the places where you are least sure the reader can follow, and why;
   - anything in `manuscript/GUIDE.md`, `manuscript/terms.md` or `DECOMPOSITION.md` that you think is wrong or should change, with the reason (do not edit `GUIDE.md` or `DECOMPOSITION.md`, and do not change existing rows of `terms.md`);
   - the outcome of `python3 checks/check_manuscript.py` and the length of the chapter in lines (give the command);
   - for each part of the work, what was most likely to go wrong and what you checked about it. If there is no problem, say so; do not manufacture findings.

Edit no other file. Do not write in `log/`.
