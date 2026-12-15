# Task: find every term and notation the text uses before defining it (or never defines)

The directory `text/` holds a Japanese mathematics book in Markdown with TeX: `00-introduction.md`, then chapters `01-…md` to `09-…md`, read in that order. It proves the existence and uniqueness of Haar measure and is meant to stand alone: it cites no other text.

## The reader

A second-year undergraduate who knows ε-δ arguments and the topology of ℝ and of metric spaces (open and closed sets, convergence, continuity, compactness of closed bounded intervals in ℝ), sets and maps, induction, finite sums, suprema and infima of real numbers and the completeness of ℝ, and who chooses an element for each index freely. The reader does **not** know: general topology (topological spaces, neighbourhoods in general, Hausdorff, compactness in general, product topologies), filters or nets, groups beyond what the text introduces, measures, σ-algebras, integrals, extended reals, Zorn's lemma (stated in the text as a fact).

## What to find

Every **term or notation** that this reader cannot be assumed to know and that the text **uses before it defines it, or never defines**. A term is "defined" when the text says what it means, in a numbered definition or in running text (terms in bold usually mark a definition). Include:

- words (for example a kind of set, family, map or property);
- notation and symbols (operators, brackets, sub- and superscripts with a special meaning, conventions such as how ∞ is added or multiplied);
- a term defined for one kind of object and then used for another without saying what it means there (for example defined for indexed families and then used for unindexed ones);
- a term used in the introduction (`00-introduction.md`) only if the introduction relies on the reader knowing it to follow the overview: a forward mention that says "defined in chapter k" is fine.

For calibration: chapter 1 used 「部分族」 (a subfamily of an unindexed family of subsets) in the definition of a topology without defining it, while only indexed families 「集合族 $(U_i)_{i\in I}$」 had been defined. That one has already been fixed in the copy you have; it is the kind of thing we want.

Do **not** report: terms in the reader's background above; ordinary Japanese words; matters of style; whether proofs are right; a term defined earlier and used correctly later.

## Rules

- Read the files in order, all of them. Work only from the files in `text/`. Do not search the web or fetch anything.
- If there is nothing to report in a chapter, say so for that chapter. Do not manufacture findings. If you are unsure whether the reader knows a term, report it and mark it "unsure".
- Write nothing but your final answer.

## Answer format (English, with the Japanese quoted exactly)

One section per file. Under each, a table:

| # | Term or notation | First use: quoted passage (exact, 10–40 characters, enough to grep) | Defined where (file and quoted passage), or "never" | Why the reader needs a definition | sure / unsure |

End with a list of the terms you considered and decided were in the reader's background, one line each, so that we can see what you ruled out.
