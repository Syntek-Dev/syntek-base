# .claude/MEMORY.md — Project Memory

Read this at the start of every session. Write here instead of the global auto-memory system.

Sections: **Feedback** (<%DEVELOPER_NAME%>'s guidance on approach) · **Project Patterns** (conventions discovered
during work) · **Project State** (business/stack facts not derivable from the codebase)

To add an entry: append a subsection under the correct heading, titled
`### <what was learned> — DD/MM/YYYY`. Keep entries concise — one paragraph max. Update or
remove stale entries rather than appending contradictions.

**Do not write here:** active gaps, blockers, sprint dependencies → those go in `GAPS.md`.

> **This file is syntek-base's own, and copier excludes it.** A generated project is seeded a
> blank canvas from `.copier/MEMORY.md` instead, because Section 2.1 has every session read this file
> second and believe it — so the template's memory arriving as a project's own is read as
> authoritative. Write repo-specific state here freely; it never ships. Doctrine that every
> project needs is not memory and belongs in the `docs/` guide that owns it.
> Gate: `.github/scripts/shipped-memory.sh`. <!-- doc-references: template-only -->

---

## Feedback

### Take the manual guide's before-edit captures before the red phase — 05/11/2026

US004's walk failed nine rows because the `18-TESTS/MANUAL/` guide's _Recorded during the build_
slots were never filled before the first source edit; a missed capture is recorded as missed and
never reconstructed, so the deviation stood (Sam's ruling). When `/implement-story` starts, read
the story's manual guide for capture slots and take every one **before phase 2**, alongside the
`completion` status move.

### No AI tool ever reads a real env file — 15/11/2026

Sam: no AI tool — Claude, Codex, a subagent, a probe script — ever reads the live `.env.dev`,
`.env.test` / `.env.testing`, `.env.staging` or `.env.prod` / `.env.production`, by any route
(file tool, `cat`, `grep -r` over the folder, a script written to print it). The `.env.*.example`
files may be read. **Revised 15/11/2026: a script may _use_ a live `.env.*` and still be run by
the AI** — passing `--env-file` to `docker compose`, reading a key to build a command — **so long
as it never _prints_ a value from one.** A script that prints a live env value (directly, in a
URL or banner, or by giving open-ended access such as an interactive shell) is handed to Sam to
run as a single command block. Lint, format, typecheck, test and audit scripts must never print
an env value; one that does is a defect to fix, not a script to hand over. The classification of
each env-using script lives in `.claude/CLAUDE.md` Section 6 and the `.claude/settings.json` deny
list. A deny rule that blocks a read is the rule working; never work around it.

### Never share a checkout's node_modules, or any working-tree path, into a scratch copy — 17/11/2026

During US009's review (11:22, 17/11/2026) a workflow verifier symlinked the live `node_modules`
into a scratch copy to save an install; that copy's `pnpm install` rewrote the shared tree to
point into its own `/tmp` directory, which was then deleted, and lefthook and the lint legs broke
in the working tree until `install-frontend.sh --local` repaired it (SEC-06, QA-08; F-003 in
`project-management/src/20-FINDINGS/archive/FINDING-US009-HOOK-ARMING-17-11-2026.md`). A scratch copy is
made with `git archive HEAD | tar -x` into a `mktemp -d` directory and provisions its **own**
dependencies; nothing in it — `node_modules`, `.git`, `.venv`, a hooks directory — may be a
symlink, bind mount or shared path back into a checkout, and a subagent brief that creates scratch
copies says so in terms. `code/src/scripts/tests/hook-arming.sh` now carries a tripwire on the live
`node_modules`; other scratch-making procedures have none.

### Map first, then cut; a number is allocated only on save — 19/11/2026

During US010's re-cut a work item split off a story was cut straight into a new story (US021),
and the number was skipped past provisional rows. Sam: features are **mapped before a story is
cut** — new work goes onto a feature map through `wayfinder` and is cut from a slice — and
`02-STORIES/CUT-PLAN.md` allocates a number only when a `US###.md` is saved, every `Settled`-row
number being provisional, so the next free number is the lowest unsaved one. Check the cut plan's
pause rules (P14) before cutting anything.

### A status vocabulary is the completion skill's, never a template's — 19/11/2026

US010's re-cut took `Triaged` from `FINDING-US000-TEMPLATE.md` and presented it as settled; the
`completion` skill never owned it (Sam: "we don't have a triaged status"). Before a grilling round
lists a status value as settled, read it in `.claude/skills/completion/SKILL.md`; a value found
only in a template or an artefact is a question, not a fact.

### Gates run in three tiers: slim pre-commit, host-neutral pre-PR, forge-neutral CI — 11/12/2026

Sam, settling `MAP-INSTRUCTION-DELIVERY` N-010: **pre-commit stays slim and efficient**, checking
only what is staged. **The pre-PR gate runs the bigger checks**, and must be runnable from Claude,
another AI tool or a bare CLI command, never from one host's hook alone. **CI runs the checks
again on whichever forge the project uses** (GitHub, Forgejo, Gitea or another), so a gate never
assumes GitHub Actions. Place every new gate on these tiers.

### Design artefacts scope and agree the work; the implementation may differ from them — 21/12/2026

Sam, closing MAP-NATIVE-DESIGN-TIER batch 5: the design tier and the planning chain exist so the
implementation is **properly scoped and agreed**, not so it matches them exactly. An ERD may differ
from the models, SQL, tables and columns that ship; a wireframe from the built screen; the same for
flows, component sheets and plans. So a check comparing a design artefact with what was built
**reports differences as information**, never fails the build for them, and an approved design is
an agreement on scope, not a fidelity contract. Record a material divergence where its owner says
(a finding at workflow `22`) so the next story starts from the truth; do not bend the build to
the drawing, and do not quietly rewrite the drawing to match the build either.

### Shell an agent writes must work in the developer's own terminal — 30/12/2026

The terminal is a setting **per developer, never per project** (Sam): one team may mix bash, zsh,
PowerShell and Command Prompt across Linux, macOS, WSL 2 and Windows. Sam: shell written by agents respects bash, zsh and the other shells. The agent's terminal here is zsh,
and five checks run through an unquoted loop variable (`$c`) all failed with exit 127, because zsh does
not split it into words. Write one-off commands in the form bash and zsh read alike, or hand them to
`bash` explicitly; give any new script the `#!/usr/bin/env bash` first line. The feature is
`project-management/src/01-FEATURE-MAPS/MAP-SHELL-PORTABILITY.md`, S-04.

---

## Project Patterns

- **syntek-base may author ADRs of its own** (31/08/2026, `MAP-PROGRESSIVE-ENHANCEMENT` N-026), <!-- doc-references: template-only -->
  reversing the 16/08/2026 decline whose stated reason — that `15-DECISIONS/` ships into every
  generated project — was measured false. **The exclusion is the permission**: `copier.yml` <!-- doc-references: template-only -->
  excludes `/project-management/src/**` and re-includes only `**/CONTEXT.md`, `**/CLAUDE.md` and
  `**/*-TEMPLATE.*`, so an ADR written here is tracked, syncs across devices, and was proved by
  probe not to travel. Only this repo-specific permission stays here: the doctrine it rests on —
  an ADR needs a driving `US###`, and a map reaches one only through the slice that becomes a
  story — is in `project-management/src/15-DECISIONS/CLAUDE.md` and the wayfinder graduation
  table. There is no non-shipping doc that could hold the permission itself.
- **A forking skill inside parallel workflow agents collides in the working tree** (23/11/2026,
  US014 P1). `test-writer` (and every skill marked `context: fork`) runs as its own subagent in the
  same checkout, so two workflow agents that each loaded it put four writers on one set of files;
  they overwrote each other's `observability*.py` and the run was stopped and re-run. A Workflow
  script whose agents run concurrently tells each one, in terms, **not** to invoke a forking skill
  or spawn an agent — read the `SKILL.md` and apply it inline — and gives each a disjoint file set.
  Sequential stages may fork; concurrent ones may not.

---

## Project State

### Sam is syntek-base's client — 11/12/2026

syntek-base has no outside client: Sam is the client, so a decision that a generated project would put to a client is asked of Sam in the grilling round, and `/to-questionnaire` is never used here (Sam, 11/12/2026, `CUT-PLAN.md` P16). A node a session cannot settle goes to `/prototype` or `/research` instead.

### The NixOS deploy repositories, and which one is live — 13/12/2026

`Syntek-Dev/syntek-nixos-client-deployment` (private) is the NixOS server-management repository Sam
will turn into the template for future servers; the only deployed server is
`~/Repos/syntek/i-had-dad-deployment/` (host `arwyn-1`, Hetzner, real users). Read the deployed one
as evidence for deploy-repository decisions (MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-014, N-015, N-033):
nixos-anywhere + disko, `nixos-rebuild --target-host` behind a `Justfile`, the `syntek-ops` Rust
CLI, NixOS VM tests, Docker Compose per app with PostgreSQL, Valkey and MinIO as host services
(Sam, 13/12/2026).

### Never write the retired health-test name anywhere — 02/11/2026

TruffleHog 3.96.0's Lob detector "verifies" any `test_` + 35 word characters as a Lob key, and
the health suite's old test name was exactly that (renamed `test_status_equals_its_string`). The
scan reads **file contents and commit messages, across every commit in a PR's range**, so quoting
the old name in a changelog, a commit message or a PR body re-arms it, and a later fixing commit
cannot clear the PR. Describe it ("a 41-character `test_` name") instead. If a branch commit
already carries it, **never squash into `main` — reword or rewrite the offending commit on the
branch before merging** (Sam's ruling 21/11/2026; merge commits only, set 21/11/2026 — the
repository has squash and rebase off, and ruleset `20221742` allows merge only with strict checks
on `main`), so the literal never reaches `main`. A full-history scan (`workflow_dispatch`) still
fails on `47e84cf`, by design.

### The Playwright pin's value comes from this machine's Nix config — 18/09/2026

`audits/playwright-pin.sh` holds the eight in-repo declarations of the Playwright release in
step with each other, and deliberately never compares them to a host's browsers. On **this**
machine the browsers arrive as a Nix store bundle, so the release that matches it is reported by
`just check-playwright` in `~/Repos/personal/nix-config` (the `check-playwright` recipe in its `justfile`) — that command is where
the number on `PLAYWRIGHT_PIN` comes from when the bundle bumps. It lives here rather than in a
shipped file because a generated project has no nix-config: the shipped half states only that the
bundle's owner reports the value (`render-slop.sh`, `15-TROUBLESHOOTING.md`). A bundle bump is the
one change the gate cannot start — it can only confirm every site followed.

### argon2-cffi and cryptography wait for syntek-modules — 01/09/2026

`argon2-cffi` and `cryptography` are declared in `pyproject.toml` but deliberately unwired —
no `PASSWORD_HASHERS` in `base.py`, so runtime hashes with Django's PBKDF2 default (measured
01/09/2026, `MAP-UPSTREAM-TRACKING.md` N-017 sitting). Sam: the **syntek-modules authentication
module** owns wiring Argon2 and the crypto setup; projects may choose their own hashing/crypto,
and the docs recommend the secure default. Not a gap — staging for that module; do not re-raise
it as one.
