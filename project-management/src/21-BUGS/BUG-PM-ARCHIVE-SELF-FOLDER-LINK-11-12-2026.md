# BUG: `pm-archive.sh` re-points a plan's link to its own folder as a bare `../`, which `--check` refuses

| Field            | Value                                                   |
| ---------------- | ------------------------------------------------------- |
| **Story**        | N/A — cross-cutting                                     |
| **Story doc**    | N/A — cross-cutting                                     |
| **Story plan**   | N/A — cross-cutting                                     |
| **Severity**     | Medium                                                  |
| **Date found**   | 11/12/2026                                              |
| **Last Updated** | 11/12/2026                                              |
| **Found during** | Archiving US001 to US014 (`02-STORIES/CUT-PLAN.md` P15) |
| **Reporter**     | Claude                                                  |

**Status:** Fixed
**Status note:** Fixed on `dev` 11/12/2026; `Verified` once the next archive containing such a link passes `--check` untouched

---

## 1. Summary

Archiving a story whose plan links to its own folder (`../17-STORY-PLANS/`) rewrote the link to
`../`. The target was right, but `pm-board.sh --check` refused the move as an edit, so the archive
could not be committed.

## 2. Environment

| Aspect      | Value                                      |
| ----------- | ------------------------------------------ |
| **Surface** | PM script (`pm-archive.sh`, `pm-board.sh`) |
| **Route**   | N/A                                        |
| **Env**     | local                                      |
| **Build**   | `dev` at `5542cfa9`, 11/12/2026            |

## 3. Reproduction steps

1. `bash project-management/src/00-ASSETS/scripts/pm-archive.sh US007`
2. `bash project-management/src/00-ASSETS/scripts/pm-board.sh --check`
3. Observe: `01-STORY-PLAN-US007-…md was changed as it was archived`. The same failure appeared on
   US008's and US013's plans, each from its _This plan_ row, which reads `../17-STORY-PLANS/`.

## 4. Expected vs Actual

|              | Behaviour                                                            |
| ------------ | -------------------------------------------------------------------- |
| **Expected** | The link is re-pointed one level deeper, `../../17-STORY-PLANS/`     |
| **Actual**   | `../`: the folder's name is lost, and the freeze check reads an edit |

## 5. Root-cause analysis

`fix_relative()` in `pm-archive.sh` returns `os.path.relpath(target, new_dir)`. When the target
is a folder that the moved file now sits inside, that relpath is only `..` segments, so the
folder's name disappears. `pm-board.sh`'s `move_norm()` erases a `../` run only where a named
folder follows it, so `../17-STORY-PLANS/` and `../` compare as different text. The two scripts
disagreed, and the checker's rule is the one documented (`src/CLAUDE.md`: a move changes depth
and folder, nothing else).

## 6. The fix

**Approach:** when the relpath is all `..`, `fix_relative()` climbs past the target folder and
names it. The result is `../../17-STORY-PLANS/`, the same folder with only the depth changed.

**Files touched:**

- `project-management/src/00-ASSETS/scripts/pm-archive.sh` — `fix_relative()`
- `code/src/scripts/tests/pm-boards.sh` — the `self folder` probe group

**The archive run that found it:** US007's, US008's and US013's plans had been moved by the
unfixed script. The three cells were set to the fixed form `../../17-STORY-PLANS/` before the
move was committed. A scan of all 26 moved files found no other bare `../` the run introduced, and
`--check` passes.

## 7. Regression test (write the failing test FIRST — TDD)

- **`probe_self_folder` (2 cases):** the archived plan reads `../../17-STORY-PLANS/`, and
  `--check` does not name it.
- **Red:** 2 of 118 failed against the unfixed script. **Green:** 118/118.

## 8. Impact & related stories

- **Impact:** any archive of a story or sprint whose plan links to its own folder.

## 9. Verification

- The 13-story archive commit passes `pm-board.sh --check` in CI.

**Sign-off:**

- [x] Regression test written **first**, seen to fail, now passing
- [x] Root cause identified (symptom fix rejected)
- [x] Fix on `dev`; **Status** `Fixed`

---

## Cross-references

- `project-management/src/00-ASSETS/scripts/pm-board.sh` — `move_norm()`, the freeze rule
- `BUG-PM-LIB-SPRINT-MEMBERS-TICK-11-12-2026.md` — the archive-readiness defect found before it
