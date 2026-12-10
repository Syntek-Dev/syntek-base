# BUG: the pre-PR hook runs two integrity checks without their required arguments, so every PR is blocked

| Field            | Value                                                                  |
| ---------------- | ---------------------------------------------------------------------- |
| **Story**        | N/A — cross-cutting                                                    |
| **Story doc**    | N/A — cross-cutting                                                    |
| **Story plan**   | N/A — cross-cutting                                                    |
| **Severity**     | High                                                                   |
| **Date found**   | 23/11/2026                                                             |
| **Last Updated** | 08/12/2026                                                             |
| **Found during** | Review — US012's final QA pass; reproduced at the `dev` → `testing` PR |
| **Reporter**     | Claude (US012 QA; fixed in the 08/12/2026 `bugfix` session)            |

**Status:** Fixed
**Status note:** Fixed on `dev` 08/12/2026; `Verified` once the `dev` → `testing` PR passes the gate's `audits` leg

---

## 1. Summary

`.claude/hooks/lib/check-audits.sh` runs every `.github/scripts/*.sh` bare, minus `_INTEGRITY_SKIP`.
`template-integrity.sh` and `register-index-routes.sh` both require arguments, exit `2` with
their usage line, and are reported as failed — so the gate blocked every PR whatever it held.

## 2. Environment

| Aspect      | Value                                       |
| ----------- | ------------------------------------------- |
| **Surface** | Claude Code PreToolUse hook (template mode) |
| **Route**   | N/A                                         |
| **Env**     | local                                       |
| **Build**   | `dev` at `2e35a8bf`, 24/11/2026             |

## 3. Reproduction steps

1. On `dev` at `2e35a8bf`, ask Claude Code to run `gh pr create --base testing --head dev`.
2. The `pre-pr-check.sh` hook runs gate `[9/9]`.
3. Observe: `audits` fails with `2 failed: register-index-routes.sh,template-integrity.sh`
   (`~/.claude/pr-check-history/dev.json`, attempt 9).

## 4. Expected vs Actual

|              | Behaviour                                                                               |
| ------------ | --------------------------------------------------------------------------------------- |
| **Expected** | A script that needs arguments is either called with them or excluded, naming its runner |
| **Actual**   | Both run bare, exit `2` on usage, and block the PR                                      |

## 5. Root-cause analysis

The integrity scope was widened from an inclusion list to the whole directory on 16/08/2026.
Each new script that needs arguments has to be named in the exclusion list. `shipped-artefacts.sh`
was named; the two added later were not.

| File                                | Lines   | Issue                                                       |
| ----------------------------------- | ------- | ----------------------------------------------------------- |
| `.claude/hooks/lib/check-audits.sh` | 124-128 | `_INTEGRITY_SKIP` named one argument-taking script of three |

## 6. The fix

**Approach:** name both in `_INTEGRITY_SKIP`, with the owner that runs them with their arguments:
`lefthook.yml` (`--pre-commit`, `--pre-push`) for `template-integrity.sh`, and
`.github/workflows/audit-template.yml` (`--self-test` and generated roots) for
`register-index-routes.sh`. The existing guard fails the gate if either owner stops naming its script.
Chosen over passing arguments from the hook (Sam's ruling, 08/12/2026): both already run
where they belong, and duplicating them would slow the gate.

**Files touched:**

- `.claude/hooks/lib/check-audits.sh` — two entries in each of the three parallel arrays
- `.claude/hooks/CONTEXT.md` — the exclusion paragraph and the owner-guard sentence

## 7. Regression test (write the failing test FIRST — TDD)

**No automated regression test.** `lib/` files are sourced, not executed, and no probe harness
for them exists. Evidence instead:

- **Red:** the gate's attempt 9 on `2e35a8bf` (above) — both scripts reported failed.
- **Green:** sourcing the fixed file and running the owner guard reports `ok` for all three
  entries, with the three arrays of equal length (3/3/3); the full gate on the promotion PR is the end-to-end proof.

## 8. Impact & related stories

- **Impact:** every PR raised through Claude Code in syntek-base, from the date the second script landed.
- **Related records:** `GAPS.md` entry of 23/11/2026 (closed by this fix) ·
  `BUG-PRE-PR-HOOK-REPORT-ON-STDOUT-24-11-2026.md` (why the block was invisible).

## 9. Verification

- The pre-PR gate's `audits` leg green on the `dev` → `testing` PR.

**Sign-off:**

- [ ] Regression test written **first**, seen to fail, now passing — not possible; see section 7
- [ ] `bash code/src/scripts/tests/all.sh` green — covered by the gate's tests leg
- [x] Root cause identified (symptom fix rejected)
- [x] Fix on `dev`; **Status** `Fixed`

---

## Cross-references

- `.claude/hooks/CONTEXT.md` — _Template mode — nine checks, not eight_
- `code/docs/GATE-REPORTING.md` — why an exclusion is verified before it is honoured
