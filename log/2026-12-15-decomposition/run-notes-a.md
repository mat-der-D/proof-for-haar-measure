# 2026-12-15 Proof decomposition

**Target.** The route and layer boundaries in `decomposition.md`, the interfaces under `Haar/`, and `checks/CheckLayerPolicy.lean`.

**Who.** Codex (GPT-6, API agent). The run did not expose a more specific model or effort setting.

**Instruction.** Choose and document a route that can be built below general topology and integration, estimate the manuscript and Lean sizes, give candidate prerequisite cuts, and elaborate the interfaces with placeholder proofs. The run was confined to the repository and used its vendored Mathlib.

**Agent decisions.** Use Weil-style covering ratios for existence and compact regularity for the extension. For uniqueness, compare sections of a finite union of rectangles using the two candidate measures. The same small symmetric neighborhood can be used around both compact sets under comparison, and its mass cancels. This replaces the integration and product-measure development that a Fubini proof would require. Isolate the bounded-coordinate cluster lemma and the Borel restriction so they can be measured or cut. Keep the theorem signatures intact and use a narrow adapter to package an already countably additive Borel function as a Mathlib measure. The prerequisite decision remains open until measurement.

**Build and audit.** Two interface build iterations exposed missing topology and real vocabulary. Lean also identified a deprecated real import, which was replaced. Lake's standard package validation tried to invoke Git. A local command guard prevented it and a temporary path override pointed Lake to the same vendored packages. The dependency audit found that the existing vocabulary imports made Mathlib's Carathéodory module available transitively. The audit therefore rejects declaration references to that module and checks the layer implementations as well as the import graph. Lean also identified an inferred scalar tower instance, which the audit allows by name.

**Runs.** One decomposition run with successive local Lean checks. The interfaces are placeholders. The estimates are for the future proofs and Japanese text.
