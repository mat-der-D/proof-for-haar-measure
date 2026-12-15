# 2026-12-15　AGENTS.md and CLAUDE.md

- **Target:** `AGENTS.md` and `CLAUDE.md`, written from nothing, after `CONCEPT.md` had been approved (`2026-12-15-concept-interview.md`).
- **Who:** the human; Claude (Claude Code, Opus 5.5).

The human's words are quoted verbatim. `［省略］` marks a passage removed because it refers to a non-public project outside this repository (`CONCEPT.md` §6).

## Before: a branch nobody asked for

Claude had committed the concept on a new branch, calling that "the policy" of not committing to main. The human asked:

> main には直接入れない方針とはどこにあった方針ですか？

It was a default built into Claude Code, not a rule of the human or of this repository; calling it a policy was inaccurate. On the human's answer 「はい、そうしてください。」 the branch was fast-forwarded into main and deleted. Commits in this repository go to main.

## The request

> 良い忘れてましたが、AGENTS.md や CLAUDE.md も整備したいなと思っていました。

Claude decided the form without asking: the guidance goes in `AGENTS.md`, which agents other than Claude also read, and `CLAUDE.md` only imports `AGENTS.md` and `CONCEPT.md`. Both are in English, as documents read by models.

## Decisions

**1. The concept outranks the human's remarks during the work.** Claude asked whether the repository takes this stance, which comes from the method this repository is a reduced sample of. The human: 「はい、同じ立場を取ります。」 Claude drafted the section on the concept, and the human approved it: 「これで正しいです。」

**2. What needs the human's permission.** The human added:

> あと、CONCEPT.md の編集は人間の許可なしには行わない、というような原則も必要かと思います。
> 他、［省略］でどのような範囲を「人間の許可なく行ってはいけない」という範囲にしているか確認してもらえますか？

Claude looked up that list. Of its five items, two did not apply here (the division into parts, and whether to skip the proof of a tedious result, which `CONCEPT.md` does not allow). Claude proposed to keep the other three: cost and priority; anything that goes outside the repository; a gap in the concept. The human: 「はい、そうしてください。」

**3. Nothing private in the repository.** Claude added this section on its own, copying the human's decision of the concept interview (not to name the non-public project) into `AGENTS.md`, so that it also binds agents other than Claude, and widening it to personal details. The rule on bulk fetching was written out in full rather than pointing to the human's global instructions, which public readers cannot see. The human approved the whole file: 「はい、それでOKです。」
