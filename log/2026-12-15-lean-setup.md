# 2026-12-15　Lean project setup

- **Target:** `lakefile.toml`, `lean-toolchain`, `lake-manifest.json`, `Haar.lean`, `Haar/Basic.lean`; the layout in `PROCESS.md` §2.
- **Who:** Claude (Claude Code, Opus 5.5), alone. No other model was run.

The human's instruction, at the start of the session: 「@STATUS.md の Next から作業開始してください。」 Step 1 there was to set up the Lean project and record its layout.

## What Claude decided, on its own

- **Mathlib commit `31ce06e` (2026-11-19), Lean `v4.37.0-rc1`.** A complete build of this commit was already on the machine, so its packages were copied in and nothing was fetched. Fetching a newer Mathlib would have meant downloading several thousand cache files from Mathlib's servers, a bulk fetch that `AGENTS.md` sends to the human; a commit less than a month old gives no reason to. Mathlib is moved only when the work needs something it lacks.
- **The project sits at the repository root,** next to the concept and the log, so that an editor opened on the repository finds it. The manuscript's layout is left until that work starts.
- **The module system.** The first build warned that this Mathlib is designed for the module system. Every file now starts with `module`, uses `public import`, and puts its declarations in `@[expose] public section`, so that definitions stay unfoldable in later files.
- **`Haar/Basic.lean` holds only a placeholder** that checks the setup; the statement of the theorem replaces it.

## Check

`lake build` completed without rebuilding Mathlib and without warnings.
