# BUG: the pre-PR hook writes its blocked report to stdout, so Claude Code sees "No stderr output"

| Field            | Value                                             |
| ---------------- | ------------------------------------------------- |
| **Story**        | N/A — cross-cutting                               |
| **Story doc**    | N/A — cross-cutting                               |
| **Story plan**   | N/A — cross-cutting                               |
| **Severity**     | Medium                                            |
| **Date found**   | 24/11/2026                                        |
| **Last Updated** | 08/12/2026                                        |
| **Found during** | Debug session — the blocked `dev` → `testing` PR  |
| **Reporter**     | Claude (US014 closeout session; fixed 08/12/2026) |

**Status:** Fixed
**Status note:** Fixed on `dev` 08/12/2026; `Verified` once a blocked gate run shows its report to the model

---

## 1. Summary

`.claude/hooks/pre-pr-check.sh` sent all of its output through `tee` to stdout. Claude Code
shows only stderr to the model when a PreToolUse hook exits `2`, so a blocked PR arrived as
"No stderr output", with no failed check named.

## 2. Environment

| Aspect      | Value                           |
| ----------- | ------------------------------- |
| **Surface** | Claude Code PreToolUse hook     |
| **Route**   | N/A                             |
| **Env**     | local                           |
| **Build**   | `dev` at `2e35a8bf`, 24/11/2026 |

## 3. Reproduction steps

1. With any gate failing, ask Claude Code to run `gh pr create`.
2. The hook exits `2`.
3. Observe: the tool result reads "No stderr output"; the report exists only in the hook log
   and `~/.claude/pr-check-history/`.

## 4. Expected vs Actual

|              | Behaviour                                                   |
| ------------ | ----------------------------------------------------------- |
| **Expected** | The BLOCKED tally, details and actions reach the model      |
| **Actual**   | Nothing reaches the model; it cannot say which check failed |

## 5. Root-cause analysis

The log capture `exec > >(tee "$HOOK_LOG") 2>&1` folds stderr into stdout and `tee` writes the
copy to stdout — the stream Claude Code discards for a blocking hook.

| File                            | Lines | Issue                                 |
| ------------------------------- | ----- | ------------------------------------- |
| `.claude/hooks/pre-pr-check.sh` | 39    | `tee` copy goes to stdout, not stderr |

## 6. The fix

**Approach:** `exec > >(tee "$HOOK_LOG" >&2) 2>&1` — the log file is unchanged and the live
copy goes to stderr, so every message (the early-exit paths included) reaches the model. Nothing
reads the hook's stdout (searched: `.github/workflows/`, `.claude/hooks/`, `code/src/scripts/`).

**Files touched:**

- `.claude/hooks/pre-pr-check.sh` — the redirection and its comment

## 7. Regression test (write the failing test FIRST — TDD)

**No automated regression test.** A probe of the same redirection pattern stands in:

- **Red:** `exec > >(tee LOG) 2>&1; echo report` with stderr discarded — `report` appears on stdout.
- **Green:** `exec > >(tee LOG >&2) 2>&1; echo report` with stderr discarded — stdout empty,
  the log holds `report` (run 08/12/2026).

## 8. Impact & related stories

- **Impact:** every blocked PR attempt through Claude Code; it hid
  `BUG-PRE-PR-HOOK-AUDITS-RUN-WITHOUT-ARGUMENTS-23-11-2026.md` behind a silent block.

## 9. Verification

- The next blocked or passing gate run shows its report in the tool result.

**Sign-off:**

- [ ] Regression test written **first**, seen to fail, now passing — probe only; see section 7
- [x] Root cause identified (symptom fix rejected)
- [x] Fix on `dev`; **Status** `Fixed`

---

## Cross-references

- `.claude/hooks/CLAUDE.md` — hook operating rules
