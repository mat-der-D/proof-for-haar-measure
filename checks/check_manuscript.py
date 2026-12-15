"""Check the format of the numbered items in the manuscript (manuscript/GUIDE.md §3).

    python3 checks/check_manuscript.py            # format check
    python3 checks/check_manuscript.py --lean | lake env lean --stdin
                                                  # every `lean` name exists

Only the format is checked. Whether an item states what its declaration states is
judged by agents, not here.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANUSCRIPT = ROOT / "manuscript"

KINDS = {
    "definition": "定義",
    "lemma": "補題",
    "proposition": "命題",
    "theorem": "定理",
    "corollary": "系",
    "fact": "事実",
}
UNNUMBERED = {"proof", "remark", "example"}

OPEN = re.compile(r"^:::+\s*(?:\{(?P<attrs>[^}]*)\}|(?P<bare>[A-Za-z]+))\s*$")
CLOSE = re.compile(r"^:::+\s*$")
ATTR = re.compile(r'(\.[A-Za-z]+)|([A-Za-z]+)="([^"]*)"')
REF = re.compile(r"(定義|補題|命題|定理|系|事実)\s*(\d+\.\d+)")


def chapters():
    return sorted(p for p in MANUSCRIPT.glob("[0-9][0-9]-*.md"))


def parse(path):
    """Return (items, errors). An item is (kind, n, lean, line)."""
    items, errors = [], []
    depth = 0
    in_code = False
    for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        where = f"{path.relative_to(ROOT)}:{lineno}"
        if line.startswith("```"):
            in_code = not in_code
            continue
        if in_code:
            continue
        if CLOSE.match(line):
            if depth == 0:
                errors.append(f"{where}: closing ::: without an open div")
            else:
                depth -= 1
            continue
        m = OPEN.match(line)
        if not m:
            continue
        depth += 1
        if m.group("bare"):
            if m.group("bare") not in UNNUMBERED:
                errors.append(f"{where}: unknown div class {m.group('bare')!r}")
            continue
        classes, attrs = [], {}
        for cls, key, value in ATTR.findall(m.group("attrs")):
            if cls:
                classes.append(cls[1:])
            else:
                attrs[key] = value
        if sorted(classes) == ["lean", "remark"]:
            if attrs:
                errors.append(f"{where}: a Lean remark takes no attributes")
            continue
        if len(classes) != 1:
            errors.append(f"{where}: a div needs exactly one class, got {classes}")
            continue
        kind = classes[0]
        if kind in UNNUMBERED:
            continue
        if kind not in KINDS:
            errors.append(f"{where}: unknown div class {kind!r}")
            continue
        unknown = set(attrs) - {"n", "lean", "title"}
        if unknown:
            errors.append(f"{where}: unknown attributes {sorted(unknown)}")
        if "n" not in attrs or "lean" not in attrs:
            errors.append(f"{where}: a {kind} needs both n and lean")
            continue
        items.append((kind, attrs["n"], attrs["lean"], where))
    if depth:
        errors.append(f"{path.relative_to(ROOT)}: {depth} div(s) left open")
    return items, errors


def main():
    paths = chapters()
    all_items, errors = [], []
    for path in paths:
        items, errs = parse(path)
        errors += errs
        chapter = int(path.name[:2])
        for k, (kind, n, lean, where) in enumerate(items, 1):
            if n != f"{chapter}.{k}":
                errors.append(f"{where}: expected n=\"{chapter}.{k}\", got {n!r}")
        if chapter == 0 and items:
            errors.append(f"{path.relative_to(ROOT)}: the introduction has no numbered items")
        all_items += items

    if "--lean" in sys.argv:
        print("import Haar\n")
        for kind, n, lean, where in all_items:
            print(f"#check @{lean}  -- {KINDS[kind]} {n}")
        return 0

    by_n = {n: kind for kind, n, lean, where in all_items}
    seen = {}
    for kind, n, lean, where in all_items:
        if lean in seen:
            errors.append(f"{where}: {lean} already names the item at {seen[lean]}")
        seen[lean] = where
        if kind == "fact" and lean != "zorn_subset_nonempty":
            errors.append(f"{where}: a fact other than Zorn's lemma")

    for path in paths:
        in_code = False
        for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            if line.startswith("```"):
                in_code = not in_code
            if in_code:
                continue
            for word, n in REF.findall(line):
                where = f"{path.relative_to(ROOT)}:{lineno}"
                if n not in by_n:
                    errors.append(f"{where}: {word} {n} does not exist")
                elif KINDS[by_n[n]] != word:
                    errors.append(f"{where}: {word} {n} is a {KINDS[by_n[n]]}")

    for e in errors:
        print(e)
    print(f"{len(paths)} chapter file(s), {len(all_items)} numbered item(s), {len(errors)} error(s)")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
