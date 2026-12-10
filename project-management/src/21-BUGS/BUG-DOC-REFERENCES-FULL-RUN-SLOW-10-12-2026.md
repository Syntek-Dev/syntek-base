# BUG: `doc-references.sh` takes nearly eight minutes for a full run, on forks per token

| Field            | Value                                                      |
| ---------------- | ---------------------------------------------------------- |
| **Story**        | N/A — cross-cutting                                        |
| **Story doc**    | N/A — cross-cutting                                        |
| **Story plan**   | N/A — cross-cutting                                        |
| **Severity**     | Medium                                                     |
| **Date found**   | 24/11/2026                                                 |
| **Last Updated** | 10/12/2026                                                 |
| **Found during** | Debug session — the blocked `dev` → `testing` promotion PR |
| **Reporter**     | Claude (profiled 24/11/2026; fixed 10/12/2026)             |

**Status:** Fixed
**Status note:** Fixed on `dev` 10/12/2026; `Verified` once the pre-PR gate's audits leg is timed on the next PR

---

## 1. Summary

A full `code/src/scripts/audits/doc-references.sh` run took 471 s, which was most of the pre-PR
gate's audits leg. The time went on process forks inside per-token loops, not on the checks.

## 2. Environment

| Aspect      | Value                                    |
| ----------- | ---------------------------------------- |
| **Surface** | Audit script (pre-PR hook, CI, lefthook) |
| **Route**   | N/A                                      |
| **Env**     | local                                    |
| **Build**   | `dev` at `59338393`, 10/12/2026          |

## 3. Reproduction steps

1. `bash code/src/scripts/audits/doc-references.sh` on a clean `dev`, timed.
2. Observe: 471 s wall-clock for 91 572 tokens across the tracked tree.

## 4. Expected vs Actual

|              | Behaviour                                          |
| ------------ | -------------------------------------------------- |
| **Expected** | A full run in about a minute, the same verdict     |
| **Actual**   | 471 s; the audits leg of the pre-PR gate is ~8 min |

## 5. Root-cause analysis

Profiled 24/11/2026. Every token forks processes the check itself does not need.

| File                                        | Lines (pre-fix) | Issue                                                             | Cost   |
| ------------------------------------------- | --------------- | ----------------------------------------------------------------- | ------ |
| `code/src/scripts/audits/doc-references.sh` | 1400-1401       | two `sed -n "Np"` forks per backticked token for the marker lines | ~340 s |
| `code/src/scripts/audits/doc-references.sh` | 1910-1911       | the same two forks per Markdown link target                       |        |
| `code/src/scripts/audits/doc-references.sh` | 739             | `is_seeded()` pipes to `grep` on every call                       | ~35 s  |
| `code/src/scripts/audits/doc-references.sh` | 1718, 1735      | `$(dirname "$file")` where `$file_dir` already holds it           | small  |

**Rejected:** scoping the run to changed files. A rename breaks citations in files the change
never touched, so the full tree is the only correct population.

## 6. The fix

**Approach:** `scan_files()` reads each scanned file once (`mapfile -t scan_lines`), and both
loops index that array for the token's line and the line above (line 1 still falls back to
itself). `is_seeded()` matches in-process with a newline-delimited `[[ … ]]`, keeping
`grep -qxF`'s whole-line literal semantics and still reading `$SEEDED` on every call, because the
self-tests reassign it. `$file_dir` replaces both `dirname` calls.

**Files touched:**

- `code/src/scripts/audits/doc-references.sh` — the three changes above, and the
  `st_seeded_match_probes` self-test group

## 7. Regression test (write the failing test FIRST — TDD)

- **Red (timing):** 471.3 s full run, 14.0 s self-test, at `59338393`.
- **Green (timing):** 54.7 s full run, 9.2 s self-test.
- **Behaviour unchanged:** the same verdict (Clean, exit 0) and the same 17 211 tokens tested as
  repo paths. The token count rises by 4, exactly the four backticked words in the fix's own
  comments (independent QA, both versions over one `git archive HEAD` tree: 91 539 → 91 543;
  an earlier in-session count of +3 predated the probe group's header). The 230 existing
  self-tests pass, with byte-identical output.
- **Independent QA (10/12/2026):** no Critical or High findings. Its one Low finding is fixed:
  `mapfile` on an unreadable file aborted under `set -e` with exit 1, the violations code, so it
  now dies with exit 2 and names the file (probed: `chmod 000` on a scanned file → exit 2). The
  old `sed … || true` read such a file as empty and reported it clean. Not acted on (not
  reachable in this tree): a NUL byte truncates a line under `mapfile`, and `is_seeded` differs
  from `grep -qxF` for an argument holding a newline, which no caller passes.
- **`st_seeded_match_probes` (9 cases):** pins whole-line literal matching. It went RED against a
  substring rewrite (3 failures) and an unquoted-glob rewrite (4 failures), and passes against
  the fix: 239/239.

## 8. Impact & related stories

- **Impact:** every pre-PR gate run, and every CI and lefthook leg that runs the audit.
- **Follow-on speed-ups**, not charted: `GAPS.md`, the 10/12/2026 entry on the remaining gate
  run time.

## 9. Verification

- The next pre-PR gate run's audits leg drops by roughly seven minutes.

**Sign-off:**

- [x] Regression test written **first**, seen to fail, now passing — timing red/green, and the
      probe group red against two wrong rewrites
- [x] Root cause identified (symptom fix rejected)
- [x] Fix on `dev`; **Status** `Fixed`

---

## Cross-references

- `code/src/scripts/audits/CONTEXT.md` — the audit roster
- `.claude/hooks/pre-pr-check.sh` — the gate that runs it
