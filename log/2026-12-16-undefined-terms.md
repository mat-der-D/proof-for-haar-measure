# 2026-12-16 — A sweep for terms used before they are defined

- **Target** — the whole manuscript (`manuscript/00-introduction.md` … `09-haar-theorems.md`).
- **Who** — two `gpt-6.2-sol` high runs (codex, serial) and two Sonnet runs (`claude -p --model sonnet --tools ""` from an empty directory, the text in the prompt); the same instruction for all four (`2026-12-16-undefined-terms/prompt.md`). Claude Opus (coordinator) triaged the findings and made the changes.

## Why

The human found 「部分族」 undefined in chapter 1 (`log/2026-12-15-review-pdf.md`); none of the chapter's readers had reported it. The coordinator offered a sweep for the same kind of gap, and the human answered, 2026-12-16: 「そうですね。お願いします。」 After the GPT runs started, the human asked: 「sonnet も試してもらえますか？」

The runs got the text without the remarks on Lean and without the `lean` attributes, i.e. what the PDF prints, and the reader's background from `manuscript/GUIDE.md` §4. The 部分族 case was named as calibration.

## What came back

The reports are kept whole in `2026-12-16-undefined-terms/`. The GPT runs reported 29 findings each, most of them uses in the introduction or in a chapter's opening paragraph ahead of the definition. The Sonnet runs reported three and one. No two runs gave the same list; three of the four flagged 長方形 and 断面 in chapter 8's opening, and both GPT runs and one Sonnet run flagged 可算個.

## Decisions (the coordinator's)

Changed:

- **可算個** (chapter 2, three places; chapter 3, one): never defined. Replaced by wording the text already has: 「無限個の集合を合わせた」, 「集合の列の和集合」, 「列の和集合」.
- **互いに素 for two sets** (chapter 2, used in the proof of 補題 2.19 after being defined only for indexed families): one sentence added to the definition.
- **単調性 of an outer measure** (chapter 3): invoked by name, while 定義 3.1 states the condition without naming it. The name is added to the condition.
- **長方形, 断面 in chapter 8's opening**: a pointer 「（長方形と断面は次節で定める）」 added.

Not changed:

- **Terms in the introduction** (群, 測度, 局所コンパクト, Borel 集合, 正則, …): the introduction previews the theorem, and its 「読むための準備」 says that general topology, measures and groups are introduced in the text.
- **Terms in a chapter's opening paragraph** ahead of their definition (内部, 外測度, 単位元, 座標, 集積値): `manuscript/GUIDE.md` §5 has each chapter open by saying what it provides; the definitions follow within the chapter. 正則 Borel 測度 in chapter 6's title, likewise.
- **Omitted index ranges** (`\bigcup_i`, `\sum_i`, `\sup_n`, `(U_i)`) where the same sentence says 「列」, conditions written under `\sup`, 対偶, 写像の族: in the reader's background or fixed by the sentence they stand in.

`python3 checks/check_manuscript.py`: 83 items, 0 errors.

## Who caught what

Asked by the human (「直したものを拾ったのはどのモデルですか？」), the coordinator counted: both GPT runs reported all four of the changed items; the first Sonnet run two of them (可算個, 長方形 and 断面); the second Sonnet run none, and listed 可算和, 互いに素 and 長方形/断面 among terms it had ruled out. GPT's lists carried the changed items among about 25 that needed no change. One comparison only; the 部分族 case was given in the instruction, so no run was tested on it.
