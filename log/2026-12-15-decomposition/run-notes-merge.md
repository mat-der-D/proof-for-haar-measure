# 2026-12-15 — Reconciling the Haar decompositions

- **Target** — `decomposition.md`, the staged layer interfaces in `Haar/`, and `checks/CheckPolicy.lean`.
- **Who** — One Codex (GPT-6) reconciliation run. The interface did not report a reasoning-effort setting. The coordinator supplied the comparison of the two independent drafts.
- **Instruction** — Keep the nine-layer stack and the finite rectangle argument, adopt Zorn and the Borel measure adapters, and correct any mathematical or dependency mismatch.

The agent traced the consumers of the extension interface before narrowing it. The splitting proof compares outer values on arbitrary test sets, while compact finiteness, regularity and the Haar invariance field use bundled measure values only on Borel sets. The agent chose to centralize the adapters in the existing measure basics file and make Borel measurability of continuous preimages an explicit local dependency. The agent checked the direction of multiplication in the separation and section bounds by writing points of the same left translate as products with a common first factor.

The agent kept B's separation criterion and refinement inequality. Writing $k=gu$ and $\ell=gv$ gives $k^{-1}\ell=u^{-1}v$, and refining a cover by the reference compact gives a bound independent of the identity neighborhood. The local compactness definition now uses the compact-neighborhood basis already present in Lean. The rectangle calculation only uses one finite family of disjoint first sides, so the two-factor rectangle basis suffices. To fix the scalar for uniqueness, a compact neighborhood of the identity has finite positive mass for both measures by the same positivity lemma used in the comparison.

The first policy-check iteration used `Array Name` where the code needed `NameSet`. Lean caught the mismatch. The next run identified the newly used continuity, Borel and summation vocabulary. The agent reviewed those names and listed them explicitly. The completed audit rejected a temporary private proof referring to Mathlib's `IsCompact.isClosed`. The proof was removed and the checks were repeated.

## Offline verification

The prior decomposition run recorded that default Lake dependency validation launches Git. This run used the existing in-tree package copies without invoking Git or fetching dependencies. A temporary package manifest was made from the entries in `lake-manifest.json` by giving each entry type `path` and directory `.lake/packages/<name>`. Its path, `.lake/reconciliation/packages.json`, is used below. The temporary manifest and build log were removed after verification.

```sh
lake --no-cache --packages=.lake/reconciliation/packages.json build
lake --no-cache --packages=.lake/reconciliation/packages.json env lean checks/CheckImports.lean
lake --no-cache --packages=.lake/reconciliation/packages.json env lean checks/CheckPolicy.lean
lake --no-cache --packages=.lake/reconciliation/packages.json env lean checks/CheckTruth.lean
```

All four commands passed. The build emitted 25 warnings, each for a staged `sorry`. The import check inspected 3,515 modules and found none of the blocked Haar proof dependencies. The policy check audited 70 declarations with 25 staged proofs. The truth check independently discharged the two original theorem types and reported only the standard axioms. The staged declarations and definitions all have rows in the final decomposition.

These were iterations within one reconciliation run. The coordinator's three decisions apply as supplied. The prerequisites remain open for the human after measurement.
