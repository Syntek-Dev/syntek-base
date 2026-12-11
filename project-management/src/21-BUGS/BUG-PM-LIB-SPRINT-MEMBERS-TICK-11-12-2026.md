# BUG: `pm-archive.sh SPRINT-##` refuses every sprint, because the completion tick hides its members

| Field            | Value                                                    |
| ---------------- | -------------------------------------------------------- |
| **Story**        | N/A — cross-cutting                                      |
| **Story doc**    | N/A — cross-cutting                                      |
| **Story plan**   | N/A — cross-cutting                                      |
| **Severity**     | Medium                                                   |
| **Date found**   | 10/12/2026                                               |
| **Last Updated** | 11/12/2026                                               |
| **Found during** | Archive-readiness measurement (`02-STORIES/CUT-PLAN.md`) |
| **Reporter**     | Claude (measured 10/12/2026; fixed 11/12/2026, P15 Q2)   |

**Status:** Verified
**Status note:** Verified 11/12/2026 — SPRINT-01 to SPRINT-08 archived through it, `pm-board.sh --check` clean

---

## 1. Summary

`pm-archive.sh SPRINT-##` refused all eight sprints with "no US### rows found in its ## Story
Summary table". Every row was there; the parser could not see them.

## 2. Environment

| Aspect      | Value                                      |
| ----------- | ------------------------------------------ |
| **Surface** | PM script (`pm-archive.sh`, `pm-board.sh`) |
| **Route**   | N/A                                        |
| **Env**     | local                                      |
| **Build**   | `dev` at `ed659e3c`, 11/12/2026            |

## 3. Reproduction steps

1. `bash project-management/src/00-ASSETS/scripts/pm-archive.sh SPRINT-01 --dry-run`
2. Observe: "no US### rows found in its ## Story Summary table", though the table lists US007
   and US001.

## 4. Expected vs Actual

|              | Behaviour                                                                   |
| ------------ | --------------------------------------------------------------------------- |
| **Expected** | The sprint's members are found and judged by status (`Closed` to archive)   |
| **Actual**   | No members found, for every sprint; the `pm-board.sh --warn` hint is silent |

## 5. Root-cause analysis

`sprint_members()` in `project-management/src/00-ASSETS/scripts/pm-lib.sh` (line 292 before the
fix) full-matched the ID cell against `US\d{3}`. The `completion` skill ticks a member when its
story completes, so the cell reads `US007 ✓`, and the full match fails on every completed row.
A sprint is archivable only once every member is `Closed`, which needs every member
`Completed` first — so the parser failed exactly when a sprint became eligible. The same function
feeds the "every story in it is Closed" warning in `warnings()`, which was silent for the same reason.

**Rejected:** stripping the ticks from the sprint records. The records are right, and the tick is
the `completion` skill's to write.

## 6. The fix

**Approach:** `sprint_members()` matches the cell against `(US\d{3})(?:\s*✓)?` and returns the
ID. A bare `US###` still matches; nothing else in the cell is accepted. `sprint_unread()` returns
any ID cell that names a `US###` in another shape (bold, a link, a strike, `✔`), and
`eligibility()` refuses the sprint naming each one, while the `--warn` hint stays silent for it —
an unread member is reported, never dropped.

**Files touched:**

- `project-management/src/00-ASSETS/scripts/pm-lib.sh` — `SPRINT_MEMBER`, `sprint_members()`,
  `sprint_unread()`, and its use in `eligibility()` and `warnings()`
- `code/src/scripts/tests/pm-boards.sh` — the `sprint tick` probe group

## 7. Regression test (write the failing test FIRST — TDD)

- **`probe_sprint_tick` (3 cases), on the synthetic fixture:** a sprint whose row reads
  `US040 ✓` is not refused for having no members; the refusal names the member as `Completed`,
  not `Closed`; and once `US040` is archived, the sprint's dry run passes.
- **Red:** 3 of 115 failed against the old parser; the other 112 passed.
- **Green:** 115/115.
- **Independent QA (11/12/2026):** no regression on the real tree — every row in SPRINT-01 to
  SPRINT-08 reads exactly `US0NN ✓`, and `US0071`, `US1234` and `US007 ✓ ✓` are rejected. One
  Medium latent finding, fixed: a row in another shape (`US014 ✔` in a scratch copy) was dropped,
  and the sprint read as eligible with that story still `Completed`. The fourth probe case — a
  `US041 ✔` row refuses the archive, naming the cell — went red with the guard disabled and passes
  with it: 116/116.
- **On the real tree:** `pm-archive.sh SPRINT-01 --dry-run` now names US007 and US001 as
  `Completed`, not `Closed` — the correct refusal before the stories archive.

## 8. Impact & related stories

- **Impact:** blocked archiving SPRINT-01 to SPRINT-08 (`02-STORIES/CUT-PLAN.md` P15).

## 9. Verification

- SPRINT-01 to SPRINT-08 archive through `pm-archive.sh` once their stories are `Closed`.

**Sign-off:**

- [x] Regression test written **first**, seen to fail, now passing
- [x] Root cause identified (symptom fix rejected)
- [x] Fix on `dev`; **Status** `Fixed`

---

## Cross-references

- `project-management/src/00-ASSETS/scripts/pm-archive.sh` — the archive command
- `.claude/skills/completion/SKILL.md` — writes the tick
