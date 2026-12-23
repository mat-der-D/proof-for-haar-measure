# Task: check that every numbered statement says what the text needs it to say

The directory `text/` holds a Japanese mathematics book in Markdown with TeX: `00-introduction.md`, then chapters `01-…md` to `09-…md`, read in that order. It proves the existence and uniqueness of Haar measure for a second-year undergraduate who knows ε-δ arguments and the topology of ℝ and of metric spaces, but neither general topology nor measure theory. Numbered items are fenced divs such as `::: {.theorem n="2.1"}`; their proofs follow in `::: proof`.

## The defect we are looking for

A reader found this one, now fixed. Before 定理 2.1 the text defined when finite subsums $s_J$ converge to a value, and said: 「次の定理で、極限が存在し、一意に定まることを示す。この極限を $\sum_{i\in I}a_i$ と書く。」 The theorem then stated only $\sum_{i\in I}a_i=\sup_J s_J$. So the statement used the symbol whose meaning it was supposed to secure, and did not state the existence and uniqueness that the proof proved and the text had announced. Every earlier check had compared the statement with something else that had the same gap, so nothing caught it.

Check every numbered item (definitions, lemmas, propositions, theorems, corollaries, the one fact) for defects of this kind:

1. **Weaker than announced.** The text before the item (or the chapter's opening) says the item will show something that the statement does not state.
2. **Uses what it should establish.** The statement uses a symbol, value or object whose existence, uniqueness or well-definedness is part of what has to be shown, and does not state it.
3. **Weaker than used.** A later passage cites the item (「定理 2.1 により」「補題 5.3 から」, anywhere in the book) for something the statement does not give: a conclusion that only its proof contains, a case its hypotheses exclude, a different form. Check every citation of every item.
4. **Weaker than proved, where it matters.** The proof proves more than the statement says, and the extra is used later without being stated. (A proof that proves more than is ever used is not a defect.)
5. **A definition that does not define.** A numbered definition that names something without fixing it (an undefined part, a "the" without uniqueness, an ambiguous quantifier).
6. **Hypotheses missing or not used.** A hypothesis the proof needs but the statement omits; or the statement's conclusion is used later under weaker hypotheses than it has.

## Rules

- Work only from the files in `text/`. Do not search the web or fetch anything. Write nothing but your answer.
- Read in order and check every numbered item and every citation of a numbered item. Do not sample.
- Do not report matters of style, readability or terms used before definition; another check covered those. Do not rewrite anything.
- If an item has no defect, do not list it, except as below. Do not manufacture findings. Mark each finding "sure" or "unsure".

## Answer (English, Japanese quoted exactly)

1. **Findings**, in order of the book: | # | item | kind (1–6) | the statement as it is (quoted) | the passage that shows the gap (file, quoted exactly so that it can be grepped) | what the statement would need to say | sure / unsure |
2. **Citations checked**: the number of citations of numbered items you checked, per chapter.
3. **Closest calls**: up to ten items you looked at hardest and judged sound, one line each with what you checked.
