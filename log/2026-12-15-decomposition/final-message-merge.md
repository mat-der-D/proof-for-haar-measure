Reconciled both drafts into [decomposition.md](decomposition.md), revised the Lean interfaces and policy check, and removed `decomposition-b.md` and `alt/`. All three coordinator decisions hold.

- **Covering counts.** Checked that separation uses \(k^{-1}\ell=u^{-1}v\) and that refining through the fixed reference compact bounds the ratios uniformly.
- **Borel extension.** Checked that every later use of the bundled measure is on a Borel set, including inverse images under left translation.
- **Uniqueness.** Checked that the rectangle sections lie in \(yV\) and that the same neighborhood gives finite positive masses for cancellation.
- **Mathlib policy.** Scoped Zorn and the three measure adapters to their designated files. The audit rejected a temporary private proof using an unapproved topology theorem.

All four verification commands passed using the existing local packages with a temporary offline Lake override. The build reported only 25 expected `sorry` warnings. The import check inspected 3,515 modules, the policy check audited 70 declarations, and the independent truth check confirmed both original theorem types.

The proofs remain staged. The prerequisite cut stays open until the completed layers can be measured.