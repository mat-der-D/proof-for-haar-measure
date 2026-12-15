# Concept

**Status: approved by the human on 2026-12-15; §3 updated on the human's decision the same day, and §5 on the human's permission the same day (`log/2026-12-15-lean-out-of-the-pdf.md`).** Written from an interview with the human on that day (`log/2026-12-15-concept-interview.md`).

## 1　Purpose

The repository has two purposes, each with its own audience.

- **The document proves the existence and uniqueness of Haar measure.** It is for readers who want to read that proof. Most textbooks state the existence theorem and skip the proof as technical and unilluminating. Yet the proof is known to fit in modest length. This document supplies it.
- **The repository shows how such a document is made.** It is for readers who want to see the method: a proof is first built and decomposed in Lean inside the repository, and the text is then written along that decomposition. The repository is published whole as a working sample of that method.

## 2　Scope

**The document proves the existence and the uniqueness of Haar measure.** On every locally compact Hausdorff group there is a nonzero left-invariant Radon measure, and any two such measures differ by a positive constant factor.

The precise class of measures, in particular the regularity conditions under which uniqueness holds without further hypotheses on the group, is fixed when the theorem is stated in Lean.

## 3　The reader

**The document stands alone.** It relies on no other text written for it.

**The reader is a second-year undergraduate who knows ε-δ arguments and the topology of ℝ and of metric spaces, but neither general topology nor Lebesgue integration.** This was fixed by the human on 2026-12-15, after the proof had been built in Lean and each layer measured (`log/2026-12-15-prerequisites.md`). Every layer of the decomposition is therefore written in the text. Zorn's lemma is stated as a fact of set theory and not proved.

## 4　Lean

**The proof is built in Lean inside this repository.** Mathlib may be consulted, but its proof of the theorem is not imported: the proof here is organized for clarity, so that the text can follow it.

**What lies above the reader of §3 is built here.** What that reader already knows may be taken from Mathlib. Once §3 fixes the prerequisites, the layers below them are not written in the text, but their Lean code stays, so that the repository shows how far the work went.

## 5　The document

**The document is written in Japanese.**

**The document is typeset with LaTeX and published as a PDF.** The manuscript is first written in Markdown and converted to LaTeX afterwards, because language models work more effectively on Markdown.

**Each numbered result in the text corresponds to exactly one Lean declaration**, and the reader of the repository can trace it in the manuscript source; the PDF does not show it. Lean may hold more: the layers below the prerequisites (§4) and small lemmas that the text treats as evident.

## 6　The log

**A log of the work is kept in the repository and published with it**, for the readers of the second purpose in §1. It does not hold raw conversations. Each entry records one unit of work, such as one result, one section or one decomposition decision, with its main points drawn out. How entries are written is set in a separate process document.

**Entries are written at the time of the work**, not reconstructed afterwards. **The human's words are quoted verbatim**, with when and about what they were said. A passage that would disclose something outside this repository that is not public is removed from the quotation, and the removal is marked.
