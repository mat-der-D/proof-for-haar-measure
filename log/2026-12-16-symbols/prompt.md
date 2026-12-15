# Task: name objects with symbols where it makes a proof easier to follow

`manuscript/` holds a Japanese mathematics book in Pandoc Markdown with TeX: `00-introduction.md`, then chapters `01-…md` to `09-…md`, read in that order. It proves the existence and uniqueness of Haar measure. `manuscript/GUIDE.md` sets the format and the Japanese style; `manuscript/terms.md` the terms. Read GUIDE.md first and follow it.

## The reader

A second-year undergraduate who knows ε-δ arguments and the topology of ℝ and of metric spaces, but neither general topology nor Lebesgue integration (GUIDE.md §4). The text must let this reader check every step.

## The problem

Some proofs and examples refer to their objects only in words: demonstratives (これ, それ, その, それら, この操作), and the same long description repeated (for example 「もとの被覆の有限個の開集合では覆えない」 several times). The reader then has to hold in mind which object each phrase means, and the structure of the argument is hard to see. Naming the objects with symbols — the intervals of a bisection $[a_n,b_n]$, the index of the open set that contains a point, the radius of a ball — can make the argument checkable at a glance.

The human who is reviewing the book said this about the example right after 定義 1.3 (compactness of $[a,b]$): 「記号を置かなさすぎて分かりづらいです。記号をもっと置いてください。」 Take that as one observed case of the problem, not as a rule to apply everywhere.

## What to do

1. **Rewrite the example after 定義 1.3** in `manuscript/01-compactness.md` so that its objects carry symbols: the open cover, the nested intervals and their lengths, the point $t$, the open set containing $t$ and the interval around $t$ inside it, the step at which the interval fits. Keep it a proof by contradiction from the completeness of ℝ, as now, and keep it short.
2. **Go through every proof and every example in the book**, in order, and decide for each whether naming objects with symbols would make it easier to follow. Where it would, rewrite it in place. Where it would not, leave it.

The criterion is the reader's ease in checking the argument, not the number of symbols. Do **not**:

- introduce a symbol that is used only once, or rename a symbol the text already uses;
- turn a short, clear proof into a heavier one;
- change any statement of a numbered item, any number, any `lean` attribute, or any `::: {.remark .lean}` block;
- add steps, results or references that are not already in the argument, or change the mathematics. If you find a step that is wrong or missing, do not fix it: report it.

Keep GUIDE.md §5 (である調, short sentences, the terms of terms.md, no translationese). A symbol is introduced in the sentence where its object first appears (「…を $U_k$ とする」「…となる $k$ を取る」).

## Rules

- Work only in this directory. Do not search the web or fetch anything.
- Edit the files in `manuscript/` directly. Change nothing outside `manuscript/0*.md`.
- After editing, run `python3 checks/check_manuscript.py` and fix any error you caused.
- If a chapter needs nothing, say so. Do not manufacture changes.

## Answer (English, Japanese quoted exactly)

1. **Changes**: one entry per changed proof or example: the file, the item (「定理 1.9 の証明」, 「定義 1.3 の後の例」), what was hard to follow before (quote the phrase), and what the symbols do now.
2. **Considered and left**: the proofs you looked at closely and left unchanged, one line each with the reason.
3. **Problems found**: any step you think is wrong or missing, quoted, without a fix.
4. The output of `python3 checks/check_manuscript.py`.
