# BUG: `pm-board.sh --check` refuses `pm-archive.sh`'s rewrite of an elided path in a frozen file

| Field            | Value                                                |
| ---------------- | ---------------------------------------------------- |
| **Story**        | N/A — cross-cutting                                  |
| **Story doc**    | N/A — cross-cutting                                  |
| **Story plan**   | N/A — cross-cutting                                  |
| **Severity**     | Medium                                               |
| **Date found**   | 11/12/2026                                           |
| **Last Updated** | 11/12/2026                                           |
| **Found during** | Archiving SPRINT-01 to SPRINT-08 (`CUT-PLAN.md` P15) |
| **Reporter**     | Claude                                               |

**Status:** Fixed
**Status note:** Fixed on `dev` 11/12/2026; `Verified` once the sprint archive commit passes `--check` in CI

---

## 1. Summary

Archiving SPRINT-08 re-pointed `…/src/03-SPRINTS/SPRINT-08.md` to `…/src/03-SPRINTS/archive/SPRINT-08.md`
inside US014's archived story plan. `pm-board.sh --check` then refused the plan as edited after
it was frozen.

## 2. Environment

| Aspect      | Value                                      |
| ----------- | ------------------------------------------ |
| **Surface** | PM script (`pm-board.sh`, `pm-archive.sh`) |
| **Route**   | N/A                                        |
| **Env**     | local                                      |
| **Build**   | `dev` at `d3053a9f`, 11/12/2026            |

## 3. Reproduction steps

1. Archive US014 (`d3053a9f`), then `bash project-management/src/00-ASSETS/scripts/pm-archive.sh SPRINT-08`.
2. `bash project-management/src/00-ASSETS/scripts/pm-board.sh --check`
3. Observe: `14-STORY-PLAN-US014-…md has changed since it was archived`. The only difference left
   after normalising is the elided cell at the plan's step table, row 3.

## 4. Expected vs Actual

|              | Behaviour                                                                       |
| ------------ | ------------------------------------------------------------------------------- |
| **Expected** | An `archive/` segment added by `pm-archive.sh` to a path is admitted            |
| **Actual**   | Refused when the path follows `…/`, because the checker cannot see a path there |

## 5. Root-cause analysis

The two scripts start a path match in different places. `pm-archive.sh`'s `rewrite()` matches
a path after any character that is not `[\w.-]`, so the match can start after the `/` of `…/`.
`pm-board.sh`'s `norm()` also refused to start after a `/`. It could not read
`src/03-SPRINTS/SPRINT-08.md` there as a path, so the added `archive/` counted as an edit.

## 6. The fix

**Approach:** `norm()` may start a path after a `/` only when no path character comes before
that `/`, as in `…/src/…`. It still cannot start in the middle of a path (`a/b.md`). That matches
where `pm-archive.sh` rewrites. A bare `archive/` or `../` added to prose is still an edit, and
the existing `frozen` probes still pass.

**Files touched:**

- `project-management/src/00-ASSETS/scripts/pm-board.sh` — `norm()`
- `code/src/scripts/tests/pm-boards.sh` — the `elided path` probe group

## 7. Regression test (write the failing test FIRST — TDD)

- **`probe_elided_path` (2 cases):** archiving SPRINT-43 rewrites `…/src/03-SPRINTS/SPRINT-43.md`
  inside the frozen US043 plan, and `--check` does not name the plan.
- **Red:** 1 of 120 failed (the `--check` case). **Green:** 120/120. On the real tree, `--check`
  passes over the eight-sprint archive.

## 8. Impact & related stories

- **Impact:** any archive whose path is cited, elided, in an already-frozen file.

## 9. Verification

- The sprint archive commit passes `pm-board.sh --check` in CI.

**Sign-off:**

- [x] Regression test written **first**, seen to fail, now passing
- [x] Root cause identified (symptom fix rejected)
- [x] Fix on `dev`; **Status** `Fixed`

---

## Cross-references

- `BUG-PM-ARCHIVE-SELF-FOLDER-LINK-11-12-2026.md` — the other pm-archive / pm-board disagreement
  found during this archive
