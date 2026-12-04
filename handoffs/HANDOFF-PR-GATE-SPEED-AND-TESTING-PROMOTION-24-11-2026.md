# Handoff — unblock the PR gate, speed up the checks, promote `dev` → `testing`

**Date:** 24/11/2026 · **Branch:** `dev` at `2e35a8bf` (clean, level with `origin/dev`)

## Goal

Open the `dev` → `testing` promotion PR (US012, US013, US014). It is blocked by the Claude
pre-PR hook, which fails every PR today. Fix that hook's defects and cut the gate's run time,
chiefly `doc-references.sh` (472 s → ~54 s, prototyped).

## Done (this session)

- **US014 shipped to `dev`:** PR #44 merged at `94db8f02`; workflow 22 and workflow 23 Steps 6–7
  complete (`462bdc94`); story **In Review** (`project-management/src/02-STORIES/US014.md`).
- **ADR:** `project-management/src/15-DECISIONS/ADR-US014-CITATION-GATE-FLAT-MUST-PASS-24-11-2026.md`
  (Accepted) — the citation gate is a flat must-pass; the two baseline-diff ADRs superseded and
  archived (`af66a920`, `2e35a8bf`).
- **Records:** review `project-management/src/19-REVIEWS/REVIEW-US014-STRUCTURED-JSON-LOGGING.md`;
  findings archived at `project-management/src/20-FINDINGS/archive/FINDING-US014-STRUCTURED-JSON-LOGGING-24-11-2026.md`;
  three test-record bugs `Fixed` in `project-management/src/21-BUGS/`.
- **Memory:** forking skills collide inside parallel workflow agents — `.claude/MEMORY.md` → _Project Patterns_.

## In-flight

- **The promotion PR is not open.** `gh pr create --base testing --head dev` was blocked by
  `.claude/hooks/pre-pr-check.sh` (exit 2). The PR body was drafted in the session (summary of
  US012/US013/US014, gate `CI on dev` + `peer review`, test plan); rewrite it from the merge log
  `git log --merges origin/testing..origin/dev`. Rule: `project-management/docs/git/PR-AND-REQUIRED-CHECKS.md:29`.
- **Hook defect 1 — two always-red audits.** `.claude/hooks/lib/check-audits.sh` runs every
  `.github/scripts/*.sh` bare; `template-integrity.sh` and `register-index-routes.sh` need
  arguments and exit 2 with usage. Registered: `GAPS.md:1637`. Fix: add both to `_INTEGRITY_SKIP`
  naming their real callers (`lefthook.yml`, `.github/workflows/audit-template.yml`), or pass the args.
- **Hook defect 2 — the blocked report goes to stdout.** `pre-pr-check.sh` has no `>&2`; Claude
  Code shows only stderr for a blocking PreToolUse hook, so the model saw "No stderr output".
  Fix: send the BLOCKED tally and early-exit messages to stderr.
- **Real lockfile drift (local only).** `.venv` lacks `django_cloudinary_storage==0.3.0` (the
  container has it; `uv.lock` is fine). Fix: `bash code/src/scripts/development/install-backend.sh --sync`.
- **`doc-references.sh` speed-up — prototyped, not ported.** Hot spot: two `sed -n` forks per token
  at `code/src/scripts/audits/doc-references.sh:1400-1401` and `:1910-1911` (~340 s); `is_seeded()`
  greps per call at `:739` (~35 s); `$(dirname "$file")` at `:1718`, `:1735`. Prototype (ephemeral,
  may be gone): `/tmp/docref-AoCG/proto/a/b/c/d/doc-references.sh`, diff `/tmp/docref-proto.patch`.
  Its changes: `mapfile -t _fl < "$file"` once per file, `${_fl[lineno-1]-}` and the previous line
  in place of the `sed` reads (line 1 falls back to itself), `$file_dir` for `dirname`, and a
  fork-free `is_seeded` that still re-reads `$SEEDED` each call (self-tests mutate it at `:2364`,
  `:2506`, `:2537`, `:3520`). Measured: 472 → 54 s full run, output byte-identical, self-test
  230/230. Its `DOCREF_ROOT` override at `:282` was for running the copy outside the repo — not part of the fix.

## Next

Fix the two hook defects and the `.venv` drift, then raise the `dev` → `testing` PR through the
hook; take the `doc-references.sh` port as its own bug-fix change with red/green timing evidence.

## Next skills

`bugfix` (the hook defects and the slow audit, each with a record in `project-management/src/21-BUGS/`),
`cicd` (hooks and pipeline), `git` + `pr` (the promotion PR), `grilling` for the open question below.

## Open questions

- Fix 2 shape: skip the two scripts in `check-audits.sh`, or call them with their real arguments?
- Follow-on speed-ups, not yet charted (house rule: map first, then cut — `.claude/MEMORY.md`):
  parallel pre-PR audits leg (~145 → ~55 s after the port); `code/src/scripts/tests/graph-update.sh`
  at pre-push (127 s of 131 s — sleeping stubs); parallel pre-commit detectors in
  `.github/scripts/template-integrity.sh` `pre_commit()` (14 → ~7 s). Scoping `doc-references` to
  changed files was rejected: renames break citations in untouched files.

## Artefacts

- `GAPS.md:1637` · `.claude/hooks/pre-pr-check.sh` · `.claude/hooks/lib/check-audits.sh` ·
  `.claude/settings.json` (hook timeout 900 s) · `~/.claude/pr-check-history/dev-failure.md` (last blocked run)
- `code/src/scripts/audits/doc-references.sh` · `lefthook.yml` · `.github/scripts/template-integrity.sh`
- US014 trail: `project-management/src/17-STORY-PLANS/14-STORY-PLAN-US014-STRUCTURED-JSON-LOGGING.md`,
  `project-management/src/18-TESTS/MANUAL/US014-MANUAL-TESTING.md`
