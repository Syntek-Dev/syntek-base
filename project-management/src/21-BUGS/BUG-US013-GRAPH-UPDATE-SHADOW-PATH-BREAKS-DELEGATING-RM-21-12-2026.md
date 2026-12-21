# BUG: US013 — `graph-update.sh`'s shadow PATH breaks a stand-in that delegates to the next `rm`

| Field            | Value                                                                                     |
| ---------------- | ----------------------------------------------------------------------------------------- |
| **Story**        | US013 — the 09 debugging workflow runs through the scripts (its graphify hook and probes) |
| **Story doc**    | `../02-STORIES/archive/US013.md`                                                          |
| **Story plan**   | `../17-STORY-PLANS/archive/13-STORY-PLAN-US013-LOG-DEBUG-WORKFLOW-SEAM.md`                |
| **Target story** | N/A — fixed on `pm/resolve-native-design-tier`, where it blocked a push                   |
| **Severity**     | Medium                                                                                    |
| **Date found**   | 21/12/2026                                                                                |
| **Last Updated** | 21/12/2026                                                                                |
| **Found during** | debug session — the pre-push leg failed on a Markdown-only commit (`96b12338`)            |
| **Reporter**     | Claude, with Sam                                                                          |

**Status:** Fixed
**Status note:** fix merged to `dev` in PR #54 (21/12/2026), regression probes 199 passed; Verified once it reaches `main`

---

## 1. Summary

`code/src/scripts/tests/graph-update.sh` flattens PATH into one shadow directory of each
executable's first occurrence. When PATH starts with a stand-in that runs "the next `rm` on PATH"
(Claude Code puts an rm guard there in its shells), the fixture holds no next `rm`, every `rm` the
hook makes exits 127, and 30 of 199 probes fail. The pre-push leg then blocks every push made from
such a shell, whatever the change.

## 2. Environment

| Aspect      | Value                                                                                          |
| ----------- | ---------------------------------------------------------------------------------------------- |
| **Surface** | Test harness (`code/src/scripts/tests/`), run by the `template-integrity` pre-push leg and CI  |
| **Route**   | N/A                                                                                            |
| **Env**     | local — a Claude Code Bash session (`~/.claude/rm-guard/<id>/rm` first on PATH); CI unaffected |
| **Build**   | `pm/resolve-native-design-tier` at `96b12338`                                                  |

## 3. Reproduction steps

1. From a Claude Code Bash session, run `bash code/src/scripts/tests/graph-update.sh --probe success --keep`.
2. Observe: `the next call, after a successful run, is silent about graphify` fails.
3. In the kept scratch copy, `success/repo/.code-review-graph/graphify.running` still exists beside
   a `graphify.last` ending `exit=0`, and `sysbin/rm` links to the rm guard.
4. Run `rm` with the fixture's PATH: `env -i PATH=<scratch>/sysbin bash -c 'rm -f x'` prints
   `rm: command not found` and exits 127.

## 4. Expected vs Actual

|              | Behaviour                                                                                                 |
| ------------ | --------------------------------------------------------------------------------------------------------- |
| **Expected** | The fixture's PATH resolves every tool as the caller's PATH does, so the suite passes in any shell        |
| **Actual**   | `rm` is the stand-in with nothing to delegate to; the hook's run marker and temporaries outlive every run |

## 5. Root-cause analysis

The shadow bin kept only each name's **first** occurrence on PATH (`SEEN[$name]` skipped the
rest). A delegating stand-in is useless without the copy behind it. The hook's run mode clears
`graphify.running` with `rm -f` after moving the outcome into place
(`.claude/hooks/graph-update.sh`, the run block), so the marker survived and every later call read
"killed". That accounts for every failing group:

- **killed:** retries on an unchanged tree, and the `fp` and `content` "starts nothing" checks;
- **killed reported in place of the real outcome:** refused, failed, rc124, timeout and "silent
  after success";
- **`rm -f "$G_OUT".tmp.*`:** the stale-temporary checks.

**Ruled out:** graphify 0.9.91 → 0.9.128, from the same day's NixOS switch. Probes run against
stubs and hide the real tool. `tree_fp` is also stable on repeated calls. The rm guard dates from
20/12/2026 at the latest; yesterday's pushes passed, presumably because they were not made from a
guarded shell (unmeasured).

| File                                     | Lines   | Issue                                                      |
| ---------------------------------------- | ------- | ---------------------------------------------------------- |
| `code/src/scripts/tests/graph-update.sh` | 153-169 | PATH flattened to first occurrences; delegation impossible |

## 6. The fix

**Approach:** the shadow PATH is **layered**. Layer N holds each name's Nth occurrence on PATH,
and `SYSPATH` lists the layers in order, so PATH resolution inside the fixture matches the
caller's. `shadow_without` strips a name from every layer, and `probe_nolock` now uses it in place
of its own flattened copy. The hook is unchanged, and so is the rm guard.

**Files touched:**

- `code/src/scripts/tests/graph-update.sh` — layered shadow PATH; `shadow_without` across layers;
  `probe_nolock` through `shadow_without flock`

## 7. Regression test (write the failing test FIRST — TDD)

The suite itself is the reproduction. The fault depends on the caller's PATH, and a guarded shell
is what reproduces it.

| Test                              | Location                                 | Asserts                                              |
| --------------------------------- | ---------------------------------------- | ---------------------------------------------------- |
| `graph-update.sh` (all 27 probes) | `code/src/scripts/tests/graph-update.sh` | the hook's marker, outcome and fingerprint behaviour |

- **Red:** 169 passed, 30 failed, in a Claude Code shell, before the fix.
- **Green:** 199 passed, 0 failed, in the same shell, after it.
- **Not added:** a probe that plants a delegating stand-in on its own. That would mean building
  the shadow from a synthetic PATH, a refactor beyond a minimal fix; it is left for review to
  weigh.

## 8. Impact & related stories

- **Impact:** every push from a Claude Code session was blocked by the pre-push leg, whatever the
  change. CI and a plain terminal were unaffected.
- **Related stories:** US013 (the hook and these probes).
- **Related records:** `GAPS.md` 10/12/2026, _the PR gate's remaining run time_ (the same suite's
  2-minute cost at pre-push).

## 9. Verification

- `bash code/src/scripts/tests/graph-update.sh` — 199 passed, 0 failed.
- `shellcheck -x code/src/scripts/tests/graph-update.sh` — clean.

**Sign-off:**

- [x] Regression test seen to fail (the suite, red in a guarded shell), now passing
- [ ] `bash code/src/scripts/tests/all.sh` green — not run: the change is a host-side test script
      that no backend suite reads
- [x] Root cause identified (symptom fix rejected)
- [ ] Fix merged; **Status** flipped to `Fixed`, then `Verified` post-merge

---

## Cross-references

- `../02-STORIES/archive/US013.md` — the story this defect belongs to
- `../17-STORY-PLANS/archive/13-STORY-PLAN-US013-LOG-DEBUG-WORKFLOW-SEAM.md` — its plan
- `code/workflows/10-debug/` — the debug procedure
- `.claude/hooks/graph-update.sh` — the hook under test, unchanged
