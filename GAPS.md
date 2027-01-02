# GAPS.md — syntek-base's own open items

**Last Updated**: 31/12/2026 | **Maintained By**: Syntek Studio
**Language**: British English (en_GB)

Active gaps, blockers and standing limitations belonging to **`syntek-base` itself** — the
template repository, not any project generated from it.

> **Why the template's own items live here.** Until 22/08/2026 this file was a shipped empty
> stub and the template's items lived in a separate register under the template guide, because
> whatever this file contained was rendered into every generated project. Keeping it empty was
> a discipline rather than a mechanism, and it had already failed inside a published tag:
> `git show v6.0.0:GAPS.md` is 47 lines carrying the `main` entry below. `copier.yml` now <!-- doc-references: template-only -->
> **excludes** this file and seeds a blank one from `.copier/GAPS.md` instead — the same
> arrangement `.claude/MEMORY.md` has always had — so syntek-base can write to its own register
> freely. `.github/scripts/shipped-registers.sh` holds the seed empty. <!-- doc-references: template-only -->

**Read at the discovery gate.** `project-management/workflows/01-feature-map/` reads this file
and `DEFERRED.md` before charting a feature — to **suggest** candidate features from what has
accumulated, and to triage every open entry against the feature being charted (closes / blocks /
unrelated). **An entry a map claims, or a story is cut carrying, leaves this file in that change**
(rule: `.claude/CLAUDE.md` Section 9). **Standing limitations are exempt from that triage** — they
are accepted properties, not open entries, and can take none of the three verdicts.

---

## The active items were charted off this file

**Charted 13/08/2026.** The twenty-two actionable entries this file used to carry became
twenty-three decision nodes in five batches on a feature map, and were removed from here so
there was one working copy rather than two that drift. **That map has since been deleted** —
what survives of it is the standing limitations below, the release record in `CHANGELOG.md`,
and git history. The full prose of every entry it replaced is recoverable with:

```bash
git show e16b499:how-to/src/TEMPLATE-GUIDE/TEMPLATE-GAPS.md
```

> **A feature map is committed but never ships.** Since 17/08/2026 the feature maps are tracked,
> so they sync across devices; none of them reaches a generated project, because `copier.yml` <!-- doc-references: template-only -->
> `_exclude` empties every artefact tree at generation, gated by
> `.github/scripts/shipped-artefacts.sh`. The name is load-bearing: a map whose name ends <!-- doc-references: template-only -->
> `-TEMPLATE.md` matches the allowlist's `!*-TEMPLATE.*` negation and ships into every generated
> project — which is the defect this file exists to prevent. Until 7.8.0 the negation was a bare
> `*TEMPLATE*`, which matched the word anywhere and shipped one ADR that way.

The five batches were named as reusable **defect classes**, so a later map inherits the taxonomy
rather than inventing a grouping: **A** token blast radius · **B** false green · **C**
inheritance leak · **D** split doctrine · **E** declared, not built.

---

## Standing limitations

**Read these; do not try to finish them.** Each is an accepted property of developing a template
rather than a task, so neither belongs on a map. A new one is added here only when a gap is
closed as _accepted_ rather than _fixed_.

### SL-1 — A green suite here proves the template's own code, not your project's

**This entry replaces two, both deleted on 16/08/2026 as factually false.** They said the
suites never execute here and that no tool needing `uv` runs here. Both were true when
written and neither is true now, so keeping them would have made this file the thing it
exists to prevent: a register that is trusted and wrong.

What removed them, in order:

| Change                          | What it unblocked                                                         |
| ------------------------------- | ------------------------------------------------------------------------- |
| `24a5fb7`                       | Ruff, via `uvx --from` — the launcher never needed the manifest           |
| `7cd385d`                       | Everything else: `[project] name` became the house constant `syntek-base` |
| `uv.lock` committed, 16/08/2026 | The Django image builds here, so every suite and container gate can run   |

Verified on 16/08/2026, in this repository, not in a generated project: the dev stack comes
up with all four containers healthy; `backend-coverage.sh` reports **100% over 162
statements**; `basedpyright` reports **0 errors**; `pip-audit` reports **no known
vulnerabilities**. `basedpyright` and `pip-audit` are therefore legitimate evidence here, and
the instruction never to cite CI for them is withdrawn.

**The limitation that genuinely remains, and it is permanent.** The template ships two apps —
`apps.core` and `apps.health` — and no domain code. A green run here exercises the **harness
and those two apps**: the compose stack, the two-phase runner, the coverage accumulation, the
markers, and the endpoints `apps.health` owns. It says nothing about a generated project's
features, because there are none here to say anything about.

**The rule this leaves:** a green suite in syntek-base is evidence about **syntek-base**.
Read it as "the harness works and the shipped apps pass", never as "this template's projects
pass". A change to `code/src/django/`, the Dockerfiles or the compose files still wants the
generation smoke test in `audit-template.yml` behind it, because that is the only thing here
that exercises a project rather than a template.

**A second, narrower rule survives from the deleted SL-1 and is worth keeping:** a CI job
carrying a `services:` block is not covered by a step-level guard, whatever its steps say —
service containers initialise _before_ the first step, so the job dies at
`Initialize containers` with its guard sitting unreachable below. That cost `[7/8] Tests`
every run from 03/08/2026 to 14/08/2026.

**One preference also survives.** Where template-level tooling needs a dependency but not the
project's own environment, prefer `uvx --from` or `uv run --no-project --with <dep>` over
`uv run`. That is now an efficiency argument rather than a workaround — it skips building the
project environment for a tool that does not need it.

### SL-2 — The template ships no deployment scripts, because it ships no deployment

**Added 21/08/2026, closing a charted node as _accepted_ rather than _fixed_.**
`code/src/scripts/deployment/` holds its documentation pair and a `reports/` folder and no
scripts. `deploy.sh`, `rollback.sh` and `health-check.sh` are named as planned in six sites
across five files, and all six agree — that consistency is the only thing asserted.

**Why it is accepted and not scheduled.** All three wait on the same absent thing, and the
charting rule is that _a task is an unwritten artefact with a **named owner**_:

| Script            | What it waits on                                                                                                     |
| ----------------- | -------------------------------------------------------------------------------------------------------------------- |
| `deploy.sh`       | No workflow **publishes** an image, while `docker-compose.prod.yml:17` pulls one from GHCR with no `build:` fallback |
| `rollback.sh`     | No contract row anywhere in `SERVER-ARCHITECTURE/`; waits on `/scale-planning`                                       |
| `health-check.sh` | Nothing to check the health **of** — it is the caller of a deploy that does not run                                  |

A three-way split was proposed on 16/08/2026 on the premise that `health-check.sh` _"now needs
only an owner"_. **That was settled by finding that nothing in this repository creates these
three scripts** — the blocker was confirmed, not cleared — so the split's premise is
spent and it is refused here. `how-to/src/PROJECT-PATHS.md` correctly carries no entry for any
of them: `code/docs/FORWARD-VOICE.md` Section 3 admits a path to that register only with the
thing that creates it, and an entry that cannot name its creator is a wish.

**Reopens when** any workflow **publishes** an image to a registry. That is the single trigger
for all three: it gives `deploy.sh` its subject and `health-check.sh` its caller.

**Say _publishes_, not _builds_ — measured 21/08/2026 across all 35 workflow files.** One
already builds: `test-api.yml:75` runs `docker compose … build django-test`. What none does is
push — no `docker push`, no `docker/login-action`, no `build-push-action`, and no `ghcr.io`
reference anywhere in `.github/workflows/`. A trigger worded _builds an image_ would read as
already met and reopen this entry against a test image that never leaves the runner. The same
slip was recorded in the other direction on 16/08/2026, when a `grep 'docker build'` could not
match `docker compose … build`; one grep dialect is not a population.

### SL-3 — Three of the four security runbooks have no subject a template can rehearse against

**Added 23/08/2026, closing a charted node as _accepted_ rather than _fixed_.**
`code/docs/security/MONITORING-AND-INCIDENT.md` names four security-specific recoveries as
unwritten: account compromise via `admin_db`, audit-log tampering, emergency key rotation, and
Valkey cache compromise. The node's own gate was that **each is performed once against
non-production before it is written down**, and three of them have nothing to perform against.

**Measured 23/08/2026, in this repository:**

| Runbook                           | Subject here                                                                                            |
| --------------------------------- | ------------------------------------------------------------------------------------------------------- |
| Account compromise via `admin_db` | **Absent** — `config/settings/base.py` declares a single `default` alias; there is no second connection |
| Audit-log tampering               | **Absent** — no audit model, no migration, and the string `audit` in no `.py` under `code/src/django/`  |
| Emergency key rotation            | **Absent** — `apps.core.encryption` does not exist and `cryptography` is declared but imported nowhere  |
| Valkey cache compromise           | **Present** — `CACHES` is wired at `base.py:140`, with a `cache` service in the dev and test stacks     |

**Why accepted and not scheduled.** All three absent subjects are things a **generated project
builds**, not things this template withholds. A runbook written here would be written against an
imagined implementation — the concrete shell commands for revoking a token in a connection that
does not exist — which is `Batch E` by its own definition: a shipped document routing to
something that is not there. It would also be unrehearsable, failing the node's own criterion in
the same breath.

**The fourth was not split off, and that is deliberate.** Valkey has a subject and its runbook
could be written. It is held with the other three because `MONITORING-AND-INCIDENT.md` names the
four in one paragraph as one gap: shipping one of four would leave that paragraph three-quarters
true, which reads worse than a paragraph that is honestly none. The practice they sit under —
declare, hand over, stand down, postmortem — **does** ship, at
`how-to/docs/INCIDENT-PRACTICE.md`, and that file says in terms that it is the general practice
and not these four runbooks.

**Reopens when** an application layer gives any of the three a subject: a second database
connection, an audit model, or a field-encryption module. Each reopens only its own row — the
first project to build one writes that runbook against the thing it built, which is the only
order in which it can be rehearsed.

---

## The 16/08/2026 sitting — settled and built

The sitting that closed both entries above. Fifteen decisions were taken across three grilling
rounds and carried out in one sitting; they are recorded here because a decision that lives
only in a session transcript is not a decision anyone can act on later.

| #   | Decision                                                                                    | Where it landed                                                                          |
| --- | ------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| Q1  | Commit `uv.lock`, gated on a proven compose healthcheck and a real `/health/` first         | `uv.lock`, root `CONTEXT.md`                                                             |
| Q2  | Settle the three non-lock blockers here rather than folding them in silently                | this table, Q4/Q8/Q9                                                                     |
| Q3  | Fix the live false green; chart `claude.yml`'s unevidenced "Verified green" separately      | `test.yml`, `pre-pr-check.sh`                                                            |
| Q4  | `audits/security.sh` gains `--frozen` so it can never manufacture the lockfile              | `code/src/scripts/audits/security.sh`                                                    |
| Q5  | New **`apps.health`**, scaffolded via `new-django-app.sh` — not folded into `apps.core`     | `code/src/django/apps/health/`                                                           |
| Q6  | Liveness + readiness over the dependencies that exist; API and pages arm as they land       | `apps/health/checks.py` — `Component` has two members                                    |
| Q7  | Cover the template to 75%: the health app plus the four uncovered `core` modules            | 100% over 162 statements                                                                 |
| Q8  | The 90% auth leg is re-pointed and prints its denominator                                   | `backend-coverage.sh` owns it; `test.yml` now calls it                                   |
| Q9  | Explicit `--group test` at test call sites; `test-e2e.yml` gains the `uv sync` it never had | `e2e-py.sh`, `test-e2e.yml` (`uv sync --locked`)                                         |
| Q10 | Dependency pruning is charted as its own node, not settled here                             | still open — charted separately                                                          |
| Q11 | One sitting, all of it, on this branch; the PR to `main` is gated on it being green         | this branch                                                                              |
| Q12 | Toolchain and all three lockfiles to latest first, then lock                                | uv 0.12.5, pnpm 11.22.0, `Cargo.lock`                                                    |
| Q13 | `uv.lock` added to copier `_exclude` — never travels, no `copier update` conflict           | `copier.yml` `_exclude` + the `uv lock` post-task <!-- doc-references: template-only --> |
| Q14 | Both standing limitations deleted; one true limitation replaces them                        | SL-1 above                                                                               |
| Q15 | Forced the charted subset only, then re-chart it against the remeasured file list           | done; still open                                                                         |

**`uv run` re-locks silently by default.** `--locked` asserts the lockfile is unchanged and
exits non-zero if it is not; `--frozen` uses it as-is without checking. In CI the first is
almost always what is wanted, because a bare `uv run` turns a stale lock into a green run
against versions nobody committed. Verified against uv's own CLI definitions, 16/08/2026.

### What the sitting found because the guards came off

Each of these was invisible while a guard reported "not applicable", and each was reachable
in a **generated project** — so the template was shipping them:

| Defect                                                                                                                                                                                                                                                                                                                                                                                                          | Class |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| `pre-pr-check.sh` `_dc`/`_tc` passed no `--env-file`, so every container check failed                                                                                                                                                                                                                                                                                                                           | B     |
| `dev_running`/`test_running` grepped `backend`/`backend-test` — services that do not exist here (they are `django`/`django-test`), so the gate would `exit 2` on every run in a project                                                                                                                                                                                                                         | B     |
| Four scripts read `.env` files with `set -a; source`, which aborts on `POSTGRES_USER=` followed by an unrendered project-slug token: `pre-pr-check.sh` reported the whole container half n/a, `server.sh up` exited 2 with the stack already running (no DB password re-sync, no URL banner), `seed-dev.sh` injected empty credentials, and `e2e-py.sh` gave pytest-django a settings module with no SECRET_KEY | A     |
| `shipped-readme.sh` globbed the working directory, so a generated gitignored file failed an audit a fresh clone passed                                                                                                                                                                                                                                                                                          | B     |
| `test.yml`'s auth gate measured `apps/users/*`, an app that does not exist                                                                                                                                                                                                                                                                                                                                      | B     |

### Still open, found on the way

- **`COVERAGE.md`** documents `-n auto` and two other pytest flags that are not in
  `addopts`, and `pytest-xdist` is not a declared dependency.
- **The dev stack and every generated project both claim `10.0.1.0/24`**, so they cannot run
  concurrently on one host. Only the base pair collides; worktrees offset by story number.
- **Added 15/10/2026, found by the mutation-testing research.** `code/docs/testing/TAXONOMY.md:189`
  also advertises `backend.sh -n auto`. The Testcontainers lines (`BACKEND-TESTING.md:114-115`,
  `TAXONOMY.md:22`) contradict `BACKEND-TESTING.md:84-85`, which puts integration tests on the
  Compose-managed `postgres:18` test database (Alpine dropped 11/11/2026).

---

## Format

New items are recorded here first, in the format below, then charted onto a feature map at the
next pass — and removed from here in the change that charts them. The blank seed at
`.copier/GAPS.md` carries the same format, so an entry reads
identically in a generated project:

```text
## DD/MM/YYYY — <title>

**Type:** <Infrastructure gap | Planned feature | Active gap>
**Summary:** …
**Blocked by / Action:** …
```

---

## 31/08/2026 — the PE gate's markup half cannot see structure, and the prefix set cannot be measured

Two deferrals from `MAP-PROGRESSIVE-ENHANCEMENT.md`'s final resolve sitting (batches C and E,
31/08/2026). **Neither is a `DEFERRED.md` row**, though N-021's reads like one: that file's own
rule targets a named future `US###` and is written from an implementation doc, and no story has
been cut from this map yet. A row targeting "the first story that writes real CSS" would be a
target no sprint planner can look up.

**1 — A line-oriented PE gate cannot decide the clauses that matter most.** N-013 settled the PE
markup gate as `awk`/grep only, because no HTML or Django-template AST
exists in this repository and Opengrep's template rules are `generic` + `pattern-regex`. That
decides the presence clauses (`hx-boost`, `x-cloak` without its rule, `historyCacheSize: 0`) and
**cannot** decide the structural ones: a `<form>` with no `action`, an `hx-*` attribute with no
server-side fallback route, an interaction placed on the wrong rung. A tag-accumulating scanner
would be the repo's first, against zero templates.

**Blocked by / Action:** Nothing blocks it; it is deliberately not built. Revisit when
`code/src/django/templates/` holds real pages — the gate's own header must say what it does not
check, so a green run is never read as structural proof (`code/docs/GATE-REPORTING.md`).

**2 — N-021's prefix set cannot be re-measured inside this epic's bounds.** The measurement is
**9 properties and 5 values** (not the "nine" the map said in three places), recorded nowhere but the feature map that
measured it. `autoprefixer` is absent from `node_modules/` and has zero
occurrences in `pnpm-lock.yaml`, and the epic declines it twice as a **tool** — it was only ever a
measuring instrument. The only tracked `.css` file in the repo is a PM wireframe artefact, which
carries the repo's single vendor prefix (`-webkit-text-size-adjust`).

**Blocked by / Action:** Blocked on real CSS existing. `S-02` ships the `@eslint/css` half — which
**is** the support policy — and explicitly omits the prefixes. Retire this half when the first
story writing component CSS re-measures the set and states where it lives.

---

## 01/09/2026 — a RUSTSEC advisory against an unchanged `Cargo.lock` is invisible

**Type:** Active gap
**Summary:** `audit-deps.yml` — the only scheduled workflow of 35 — sweeps JS and Python CVEs
daily but has **no cargo step**. `cargo deny check advisories` runs only via `syntax-rust.yml`
→ `rust/audit.sh:51`, and that workflow is path-filtered to `code/src/rust/**` with no
schedule, so an advisory published against an unchanged `Cargo.lock` goes unseen until
somebody edits a Rust file — the exact continuous-drift failure `audit-deps.yml` was written
to close for the other two lockfile ecosystems. Re-verified 01/09/2026. Routed here from
`MAP-UPSTREAM-TRACKING.md` N-021 (Sam, `Q6→2`, 28/08/2026) — corrected on the map, fix
deliberately not adopted there.
**Blocked by / Action:** Nothing blocks it. Add a cargo-deny advisories leg to
`audit-deps.yml` (or an advisories-only scheduled entry for the Rust gate), reporting into the
same aggregated tracking issue the existing legs use.

---

## 09/09/2026 — the staging/production security-settings block ships twice and has already drifted

**Type:** Active gap
**Summary:** The fenced Python block under `code/docs/security/AUTH-AND-AUTHZ.md`'s _Django
Security Settings (staging and production)_ heading and the one under
`code/docs/security/OWASP-AND-CHECKLIST.md`'s _Django Stack_ heading, led in by "Security
settings that must be enabled in staging and production", carry the same settings. Measured
09/09/2026: a `diff` of the two settings bodies — OWASP's `# settings/production.py` first line
excluded — returns exactly one hunk,
`8a9 > SECURE_BROWSER_XSS_FILTER = True`, so the eight shared settings are byte-identical and in
identical order — and the copies already differ in two respects, the ninth setting
`SECURE_BROWSER_XSS_FILTER`, last in the OWASP fence, and the `# settings/production.py` comment
on that fence's first line, neither of which the `AUTH-AND-AUTHZ.md` copy carries. Line anchors
are deliberately omitted here: US008 edits both fences and both settings modules below, and an
anchor into a file the same story edits goes stale on landing. The ninth is dead: the Django 6.1 that `uv.lock` pins and `.venv` holds declares twelve
`SECURE_*` names in its `global_settings.py` and `SECURE_BROWSER_XSS_FILTER` is not among them,
with zero hits across its `conf` and `middleware` packages, so the OWASP copy ships a line
Django no longer reads. Nor does either copy describe what runs:
`code/src/django/config/settings/production.py` assigns six of the shared eight —
`X_FRAME_OPTIONS` and `SECURE_CONTENT_TYPE_NOSNIFF` are not assigned there, though both hold as
Django's defaults — plus `SECURE_PROXY_SSL_HEADER`, which neither guide lists; and
`code/src/django/config/settings/staging.py` is further off again, assigning only three of the
eight (`SECURE_SSL_REDIRECT`, `SESSION_COOKIE_SECURE`, `CSRF_COOKIE_SECURE`) and no HSTS setting
at all, while both fences are headed _staging and production_. Class **D**, split doctrine — one
rule, two homes, neither routing to the other. US008 (the cookie doctrine,
`project-management/src/01-FEATURE-MAPS/MAP-SUBDOMAIN-ROUTING.md` <!-- doc-references: template-only --> S-02)
adds `CSRF_COOKIE_HTTPONLY = True` beside `CSRF_COOKIE_SECURE` in **both** blocks rather than
collapsing them: a story landing the cookie doctrine is not the change in which two security
guides swap ownership of a block, so the paste keeps the copies in step and this row holds the
collapse.
**Blocked by / Action:** Nothing blocks it. One block becomes canonical and the other routes to
it in a sentence; `SECURE_BROWSER_XSS_FILTER` goes; the survivor is reconciled with **both**
`code/src/django/config/settings/production.py` and `staging.py`, which are what actually run,
and says which of its lines are Django defaults rather than assignments and which hold in only
one of the two environments. **Extended 31/12/2026:** on headers the collapse follows N-050 on
MAP-API-VERSIONING, one setter per deployment: the edge where there is one, the app where there is
not. So the surviving block says which header settings apply only where no edge sets them. S-07
there edits the same two guides, so whichever lands second rebases on the first. HSTS is the one
exception (Sam, 31/12/2026, N-057 there): the app keeps matching values as a backstop, as
MAP-SUBDOMAIN-ROUTING N-023 settled. Retire when `SECURE_SSL_REDIRECT` appears in exactly one guide under `code/docs/security/`.

---

## 17/09/2026 — `MAP-UPSTREAM-TRACKING.md` asserts things about itself that its own table refutes

<!-- Retitled 01/11/2026. Filed 17/09/2026 as "three feature maps assert things about themselves
     that their own tables refute"; items 1-2 (MAP-RULE-OWNERSHIP) were repaired at US013's cut on
     31/10/2026 and left this entry, so only the MAP-UPSTREAM-TRACKING item remains. -->

**Type:** Active gap
**Summary:** Map prose was not re-measured when the slice tables beneath it changed, and the prose
then stated something falsifiable by the same file:
`MAP-UPSTREAM-TRACKING.md:541` reads "**This is a template-development map, so there are no
stories to cut.**" It carries four slice rows, US002's _Dependencies_ (the slice-row table) names
its `S-01` among the slices it unblocks, and four other template-development maps have already
produced `US001`, `US004`, `US006` and `US008`. Its `:544` also says "the remaining open nodes
refine them without gating them" while `:6` records zero open nodes. Surfaced 17/09/2026 during
`02-story-creation`'s Step 0 sweep across all thirteen maps. <!-- UPDATED 03/11/2026 (US002): citation repoint only; read "US002.md:112" until then, a line anchor the story's growth had moved. -->
**Blocked by / Action:** Nothing blocks it, and none of it is a node — this is prose maintenance,
not a decision. `MAP-UPSTREAM-TRACKING.md`'s next RESOLVE sitting should re-read its own Slices
preamble against its table and either delete the claim or make it true. Retires when a re-measure
pass has cleared it.

---

## 17/09/2026 — the backlog register is a set of hand-maintained copies with no gate behind it

<!-- HEADING DE-NUMBERED 20/09/2026. It read "is **five** hand-maintained copies" from
     17/09/2026 until that day, when SPRINT-06 and SPRINT-07 took the register to seven and the
     count in the heading went stale — the exact defect the same change stripped out of seven sprint
     records and `project-management/src/03-SPRINTS/CLAUDE.md`. De-numbered rather than re-numbered,
     so the eighth record does not buy it a third time. The count lives in the register table.
     `project-management/src/01-FEATURE-MAPS/MAP-INSTRUCTION-DELIVERY.md` quotes this title and is
     left to the session that owns `01-FEATURE-MAPS/`. -->

**Type:** Active gap
**Summary:** Every `SPRINT-##.md` under `project-management/src/03-SPRINTS/` now carries the same
backlog register — one row per live record, its members in build order, its capacity and its
specify posture — and every copy is meant to be identical. <!-- 20/09/2026: read "and the five
     copies" until the register reached seven. --> **Nothing checks that they are.** `code/src/scripts/audits/doctrine-drift.sh` is the audit built for exactly this defect
class, "a rule restated in two guides is not redundancy, it is a fork", and it cannot see these
tables on two independent counts: it reads **fenced code blocks only** by design ("Prose is free;
examples are the contract"), and a markdown table in prose is not fenced; and its `SCAN_DIRS` is
`code/docs`, `.claude/skills`, `code/workflows`, `project-management/workflows` and
`how-to/workflows` — `project-management/src/` is not among them. No other audit reads a sprint
record. So the day two copies disagree, every gate stays green and both are believed. The shape is
the one `doctrine-drift.sh`'s own header describes: "every individual file was internally
consistent and every citation resolved".
**Blocked by / Action:** Nothing blocks it, and the cost was accepted knowingly —
<%DEVELOPER_NAME%> settled the five-copy register at `03-sprint-planning` on 17/09/2026 (Q6 and
Q11) over a single-canonical-table alternative, with the drift risk stated before the call. Two
repairs are available and the second is the cheaper one to reach for first: (1) widen
`doctrine-drift.sh` — add `project-management/src/` to `SCAN_DIRS` and teach it a prose-table
mode, which is a change to the scanner's core assumption and should not be undertaken lightly;
(2) a new single-purpose "sprint-register.sh" audit (proposed, not built) that extracts the register
from every `SPRINT-##.md` and fails when any two differ — no new doctrine, one comparison, and it
needs nothing from the existing gate. The obligation to hand-update **every** copy is written in
`project-management/src/03-SPRINTS/CLAUDE.md` and the rule in
`project-management/docs/planning/SPRINTS.md`; both are instructions to a reader, not enforcement.
<!-- UPDATED 05/11/2026 (US004 P5): this entry and the one below backticked the proposed audit
     at its intended path under code/src/scripts/audits/ until then. Nothing builds it and no story
     owns it, so the citation gate read it as a dead path; it is named in prose as a proposal
     instead (US004 build grilling round 4 Q2). -->

<!-- 20/09/2026: this sentence read "The obligation to hand-update **all five**", which by that
     date attributed to `project-management/src/03-SPRINTS/CLAUDE.md` a five-copy obligation the
     same change had just deleted from it — that file now reads "Every live record carries the same
     backlog register". A gap entry citing a claim its own change removed is the drift this entry
     exists to catch, turned on itself. -->

This entry retires when a gate fails on a divergent register, or when the register collapses to
one canonical copy the other records cite.

**It fired on 20/09/2026, three days after it was filed — and on an axis neither proposed repair
can see.** `SPRINT-06` and `SPRINT-07` were opened at `03-sprint-planning`, which meant editing
the register in every copy, and the `SPRINT-05` row was found stale in **all five**: it read
"US009 (`Should`, 3, stretch)" and "11 / 11 — at capacity, closed" while
`project-management/src/03-SPRINTS/archive/SPRINT-05.md`'s own capacity line read **13 / 11 at the grace
ceiling**. US009's re-estimate from 3 to 5 SP on 17/09/2026 moved that record's header, Story
Summary and Total in the same change that first wrote the five-copy register, and never reached
the register itself.

**The five copies were byte-identical to one another throughout.** The divergence was
register-versus-**record**, not copy-versus-copy — so proposed repair (2) above, "a new
single-purpose "sprint-register.sh" audit (proposed, not built) that extracts the register from every
`SPRINT-##.md` and fails when any two differ", **would have stayed green through this**. It is
still the cheaper repair and is still worth writing, but it is not sufficient on its own: whatever
gate lands has to compare each row against the capacity line and Story Summary of the record it
names, which is the harder half. Recorded here rather than only in the sprint records, because the
proposal it qualifies lives in this entry.

Repaired in the same change, along with a second finding of the same class in the same file: four
further sites in `project-management/src/03-SPRINTS/archive/SPRINT-05.md` carried the pre-re-estimate
figures, and a fifth denied the existence of
`project-management/src/16-SPRINT-PLANS/archive/05-SPRINT-PLAN-05.md`, which had been written later the
same day. **The register's prose also lost its hardcoded count of five**, which this change would
have made seven; `project-management/docs/planning/SPRINTS.md`'s own rule was already count-free
and the records had added a count it never had. The register now stands at **seven copies**, and
the count lives only in the table.

---

## 16/10/2026 — the nightly sweep publishes advisory detail in a public issue that never closes

**Type:** Active gap
**Summary:** The tracking-issue step at `.github/workflows/audit-deps.yml:190-224` writes each
failing night's audit output into one issue, creating it once and commenting on it after that. In
syntek-base that is issue #14, open since 03/09/2026 with 41 comments, in a public repository
(16/10/2026). No step closes it after a run passes (the file, `:190-230`, has none), so the green
runs on 15/10/2026 and 16/10/2026 left it open. Its comments list vulnerable package names and version
ranges. The template ships the same workflow, so a generated project whose repository is public
publishes the same detail; once a surface is live, part of that detail (the runtime Python
packages, and the prod image once an images leg reports here) describes what is deployed.
`code/docs/security/MONITORING-AND-INCIDENT.md:88-89` says not to discuss a vulnerability in public
channels, GitHub issues included, until it is resolved. The advisories themselves are public; what
the issue adds is which of them this repository has not yet fixed. Found while charting
`project-management/src/01-FEATURE-MAPS/MAP-PIN-DETECT-MOVE.md` (N-008, Sam's Q8), whose S-07 adds <!-- doc-references: template-only -->
an images leg that reports into the same issue.
**Blocked by / Action:** Nothing blocks it. Sam decides what the issue may carry (the full output,
counts and a link to the run, or nothing, with a private advisory channel instead) and whether it
closes when a run passes. A posture-dependent answer is a documented rule tied to
`.claude/CLAUDE.md` Section 0, as N-008 chose for the scan, unless the decision is explicitly to
make the workflow the first CI reader of the posture. The answer binds every leg of the nightly,
not only images. Graduated from N-008 on `MAP-PIN-DETECT-MOVE.md`, which triages it as unrelated
(it constrains S-07's issue section without blocking it) and names it in Out of scope; no map
claims it yet. This entry retires when the workflow does what that decision says.

---

## 01/11/2026 — no django-component declares its rung, because none exists

**Type:** Planned feature
**Summary:** Fog item `F-06` on `MAP-PROGRESSIVE-ENHANCEMENT.md`, handed here on 01/11/2026
because its trigger is an event, not a slice cut. The open question is whether a django-component
carries a machine-checkable declaration of the progressive-enhancement rung it sits on, which
the unbuilt "audits/progressive-enhancement.sh" can correlate, or whether placement is judged at review
against `THE-LADDER.md` alone. Deciding now would be a decision made on nothing: at the map's
re-measure (01/09/2026) the tree held one template (`500.html`), zero django-components, zero
`hx-*` and zero `x-data`, and `code/src/django/templates/` still holds only `500.html`.
**Blocked by / Action:** Waits on its trigger — **the first django-component ships**, in the first
story running PM `21-frontend-code` that creates one. By then `THE-LADDER.md` (the map's `S-03`)
names the rungs and the `S-04` gate exists to correlate against. That story's plan answers the
question above. No map claims this entry, because a claim would remove it before the trigger
fires; it retires when the answer is written.

---

## 01/11/2026 — which sections of a shipped guide a project owns is stated in prose, two ways

**Type:** Active gap
**Summary:** Fog item `F-05` on `MAP-RULE-OWNERSHIP.md`, handed here on 01/11/2026 because its
trigger is an event, not a slice cut. `how-to/src/BRAND-VOICE.md:13` puts its portable core at
"Sections 1, 2 and 4 to 7" and `:237` at "Section 1 … and Section 4"; both yield the
same action and nothing measures which sections a project owns. A sweep on 01/09/2026 found
exactly two guides stating such a split, both self-consistent (`code/docs/VISUAL-DESIGN.md` is
the other), so there is no drift to fix yet.
**Blocked by / Action:** Waits on its trigger — **a third guide states its own section split a
third way**. The map proposed making the trigger checkable at the birth path: one line in
`how-to/workflows/09-write-operator-guide/CHECKLIST.md` asking whether a guide shipping with
fillable sections states which sections a project owns. That line does not exist yet (re-measured
01/11/2026); adding it is the cheap first action. When the trigger fires, one owner states where a
guide's section split lives. No map claims this entry.

---

## 01/11/2026 — the moderate six registers have no index, and only a measured trigger reopens that

**Type:** Planned feature
**Summary:** Fog item `F-03` on `MAP-REGISTER-INDEXES.md`, handed here on 01/11/2026 because its
trigger is an event, not a slice cut. Q36 settled the index scope at the strong seven registers
**now**, not permanently. The moderate six measured 01/09/2026: `04-DATABASE` 0, `05-USER-FLOW` 0,
`09-GDPR` 6, `10-SECURITY` 0, `18-TESTS` 2, `22-REFACTORING` 0. `09-GDPR` is excluded outright,
because Q35 rules its files register facts, not instances.
**Blocked by / Action:** Waits on either arm of its trigger: (a) a moderate register other than
`09-GDPR` reaches **ten** instances, counting a `.md` file that names a real `US###` and excluding
`CONTEXT.md`, `CLAUDE.md`, any `US000-` name and any file opening with the `_Template —_` marker;
or (b) **a drift incident** — a session states a moderate register's contents wrongly and the
error traces to the absence of an index. Arm (b) is the observable one. Only the developer
reopens Q36, so the trigger raises the question rather than building an index. No map claims
this entry.

---

## 01/11/2026 — no client-delegated subdomain exists to classify

**Type:** Planned feature
**Summary:** Fog item `F-01` on `MAP-SUBDOMAIN-ROUTING.md`, handed here on 01/11/2026 because its
trigger is an event, not a slice cut. `email.`, `chat.` and `video.` motivated the host register,
but a vendor CNAME, a proxied third-party app and a Django-served surface have three different
security answers, and the map's three-kind taxonomy rests on zero worked examples. N-005 settles
the cookie half only. One kind has an in-tree anchor: `how-to/docs/FEATURE-DEPLOY.md:64-65`
contemplates a private Cloudinary delivery CNAME as a CSP obligation.
**Blocked by / Action:** Waits on its trigger — a candidate row for a **non-Django-served host**
is proposed for "how-to/src/HOSTS.md" (unbuilt; the map's `S-01` creates it), **or** a Cloudinary private
delivery CNAME is activated. Either brings a real host to classify; the classification then lands
in the host register and its rule. "A generated project asks for one" is deliberately not a
trigger: nothing reports a downstream request back here. No map claims this entry.

---

## 01/11/2026 — presence has a posture but no feature definition

**Type:** Planned feature
**Summary:** Fog item `F-05` on `MAP-CAP-POSTURE.md`, handed here on 01/11/2026 because its
trigger is an event, not a slice cut. N-016 settled presence's **posture** — soft state on the
pub/sub plane, lost on outage, rebuilt by the next heartbeat — but nothing defines the
**feature**: no visibility rules, no staleness window, no owner, and zero presence code (measured
01/09/2026). `code/docs/DESIGN-TOKENS.md` already ships a three-state vocabulary as colour tokens
— `--presence-online`, `--presence-unavailable`, `--presence-offline` — which constrains the
feature without defining it.
**Blocked by / Action:** Waits on its trigger — **the first story that needs presence as a
user-facing capability**. Its `05-user-flow-design` pass defines the state semantics, visibility
rules and staleness window, and must reconcile its state names with the shipped token vocabulary.
No map claims this entry.

---

## 01/11/2026 — multi-node Valkey has no posture until its ADR or envelope exists

**Type:** Planned feature
**Summary:** Fog item `F-02` on `MAP-CAP-POSTURE.md`, handed here on 01/11/2026 because its
trigger is an event, not a slice cut. Quorum, replication and split-brain behaviour for Valkey are
unwritten. `how-to/src/SCALE-ARCHITECTURE/TOPOLOGY.md:57` and `:88` defer them to a cache-posture
ADR that does not exist, which is legal under the Template-skeleton banner N-020's sanction
covers, provided `cache-posture` enters the closed eight-name set the map's `S-07` writes.
Provisioning is ruled out by the map's anti-forecast bound, and quorum doctrine for an instance
count of one would be a decision made on nothing.
**Blocked by / Action:** Waits on its trigger — the ADR stops being phantom: **a story authors
`ADR-US###-*CACHE-POSTURE*`**, or **a `/scale-planning` run regenerates `TOPOLOGY.md` with Valkey
HA inside the sized envelope**. The posture then lands as a row in the dependency-posture
register MAP-CAP-POSTURE `S-01` creates. No map claims this entry, because a claim would remove
it before the trigger fires.

---

## 03/11/2026 — the Playwright install instruction is an operating rule held in the audits register by a pin gate

**Type:** Active gap
**Summary:** `code/src/scripts/audits/CONTEXT.md` → _Dependencies_ still tells the reader to run
the Playwright Chromium install command — an operating rule in the orientation half, which
US002's HP-04 requires moved to `code/src/scripts/audits/CLAUDE.md`. US002 kept it because
`code/src/scripts/audits/playwright-pin.sh` reads that file as one of its eight pin sites (its
`SITES` list names "audits/CONTEXT.md install instruction"): moving the text alone would
half-remove the pin and redden the gate. No recorded decision licenses the keep, so the walk
failed row OPS-01. Finding F-001 in
"project-management/src/20-FINDINGS/archive/FINDING-US002-AUDITS-REGISTER-HEADROOM-03-11-2026.md"; review
L5b raised it first.
**Blocked by / Action:** Decided for US002: Sam kept the instruction where it stands and accepted
OPS-01 as a known Fail for merge, 03/11/2026 in session. The move remains open work — move it to
`code/src/scripts/audits/CLAUDE.md` and, in the same change, repoint `playwright-pin.sh`'s site,
its header and its `--self-test` fixtures so the eight-site parity holds. No map or story claims
this entry.

---

## 03/11/2026 — workflow 23 requires GDPR and Security implementation records that workflow 22 makes conditional

**Type:** Active gap
**Summary:** `project-management/workflows/23-pr-and-review/STEPS.md` Step 6's verify table marks
the GDPR review and the Security record **Always**, and its `CHECKLIST.md` lists both as
unconditional items. `project-management/workflows/22-implementation-documentation/STEPS.md`
Step 1, which writes those records, makes each conditional — GDPR when the story processes
personal data, Security when it ships a security surface. A story with neither flag, such as
US002, owes neither record under 22 yet fails 23's verify as written. Finding F-017 in
"project-management/src/20-FINDINGS/archive/FINDING-US002-AUDITS-REGISTER-HEADROOM-03-11-2026.md"
(workflow 23 final passes, S6-02).
**Blocked by / Action:** Nothing blocks it. A template-maintenance fix: restate 23's two rows and
two checklist items as conditional, routing to 22 Step 1's _Applies when_ column rather than
restating it. No map or story claims this entry.

---

## 05/11/2026 — the citation gate's self-test cannot pass in a generated project

✅ CLOSED 06/11/2026 — fixed in the US004 review round on Sam's instruction (finding F-022 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md"): the
probes needing the copier contract are named as not run and `--self-test` exits 2 downstream.

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` and its fixtures ship, but `copier.yml`
does not, so in a generated project the derived excluded-path set and the seeded list are both
empty and `--self-test` exits 1 rather than reporting that it could not look. Measured 05/11/2026
in a clone with `copier.yml` removed: the "broken/direction-b.md" probe and the "anchored entry is
in the set" probe fail, as they did before US004, and US004's P2 untracked-population probe and its
R4 unseeded-citer guard join them (US004 phase 9, finding QA-US004-05). Under
`code/docs/GATE-REPORTING.md` an unrunnable proof must say so and exit 2, never fail as if the
detector were wrong, nor pass having measured nothing.
**Blocked by / Action:** Nothing blocks it. Deferred from US004 by <%DEVELOPER_NAME%> on 05/11/2026
because it predates that story and the shape of a shipped self-test deserves its own grilling:
which probes need `copier.yml`, whether they skip with a printed list and exit 2, and whether the
rest still run. Cut as a story through `02-story-creation`.

---

## 06/11/2026 — the citation gate reads any token holding `NN` as a placeholder

✅ CLOSED 06/11/2026 — fixed in US004 on Sam's ruling of 06/11/2026 (findings F-021 and F-054 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md"): a run
of two or more `N` is a placeholder only with no A-Z capital on either side, so `PLANNING/` paths
and `MAP-SCALE-PLANNING.md` are tested; the whole tree keeps the same 28 survivors, and the one
false positive the narrowing exposed was fixed in the detector.

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` treats a token containing the letters
`NN` anywhere as a naming placeholder and never tests it, so every `PLANNING/` path and names
such as `MAP-SCALE-PLANNING.md` pass unexamined — 213 distinct path tokens in tracked Markdown and
shell on 06/11/2026. Found in the US004 review round (finding F-021 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md").
**Blocked by / Action:** Nothing blocks it. Narrow the arm to `NN` as a placeholder segment, then
triage what the gate reports. Not fixed in US004 because it changes the verdict on tokens outside
the review's findings; cut as a story through `02-story-creation`.

---

## 06/11/2026 — a project generated with the default answers fails its own citation gate

✅ CLOSED 09/11/2026 — fixed in US004 on Sam's ruling (findings F-051 and F-069 to F-074 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md"): each
templated `copier.yml` `_exclude` entry is parsed into a `gated FLAG path` row of the shipping
facts, and in a generated project the gate reads `.copier-answers.yml`, passing an absent target
under a declined surface and counting it per flag in its verdict; a missing or unreadable answers
file exempts nothing. The default render exits 0 (121 passed unjudged); the template keeps its 28.

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh`, whole tree, exits 1 inside a project
rendered with the default answers: 119 findings (98 `[dangling path]`, 21 `[dangling link]`),
each a shipped file citing an optional-surface file the defaults leave out — `code/docs/WAGTAIL*`,
`code/docs/rust/*`, `code/docs/accessibility/MOBILE.md` and the like. The all-surfaces render is
clean. `.github/workflows/audit-doc-references.yml` ships and runs that gate, so every
default-answer project starts with a red CI job. It is the unenforced half of
`code/docs/FORWARD-VOICE.md` Section 5, the surface-gated citations. Finding F-051 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** Sam's disposition: fix in US004, or name a later story. Either teach the
gate the surface flags from the project's answers file or reword the citations; never markers.

---

## 06/11/2026 — the citation gate never tests a path whose only placeholder is one `NN` segment

**Type:** Active gap
**Summary:** `no-such-root/NN-FOO/CONTEXT.md` passes untested, where a `DD-MM-YYYY` placeholder
already has its concrete leading folders tested. Predates the F-021 narrowing. Finding F-052 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Extend the folder route to that token shape, with a
fixture. No map or story claims this entry.

---

## 06/11/2026 — a project generated with the default answers fails `sync-trees.sh`

**Type:** Active gap
**Summary:** `code/src/scripts/development/sync-trees.sh` reports 13 tree drift findings in a fresh
default render: surface-gated rows left unannotated (`stack-wagtail/`, `WAGTAIL.md`,
`design-tokens/MOBILE.md`), the root tree's template-only rows (`.copier/`, `LICENSE`,
`SECURITY.md`, `CONTRIBUTING.md`, `copier.yml`), and four `WALK-N010-COLD-31-08-2026*` rows.
Finding F-053 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Annotate each row with its surface or `template-only`,
which the check now reads, and decide whether the WALK rows ship. No map or story claims this
entry.

---

## 09/11/2026 — the citation gate reports an unreadable `copier.yml` as read

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` decides it has the copier contract with
`has_contract()`, which tests that `copier.yml` exists, not that it can be read. With the file
present but unreadable, the run still prints "shipping facts read from the contract", yet the
excluded set drops to 0, the seeded and gated sets are empty and re-included files fall back to
exempt, so Check 3 and re-include policing switch off silently. A check that could not look is
reported as one that looked, against `code/docs/GATE-REPORTING.md`. Found by the independent QA
sign-off of US004, 09/11/2026 (QA-SO-01, Low); not fixed in US004. Finding F-076 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Test readability in `has_contract()` and fail closed,
naming the contract as unread, with a self-test probe. No map or story claims this entry.

---

## 09/11/2026 — the template's own ClickUp client exports ship into every default-answer project

✅ CLOSED 12/11/2026 — fixed on the US005 branch at Sam's request (finding F-023 in
"project-management/src/20-FINDINGS/archive/FINDING-US005-RETRY-OWNERSHIP-AND-BUDGETS-12-11-2026.md"):
`copier.yml:118-121` excludes the folder unconditionally and negates its README and pair back in,
and `.github/scripts/shipped-artefacts.sh` check 6 fails on any other file there. Check 6's
self-test needs a generated project and was read, not run, so the fix is verified statically
only. The README's presence is not asserted; that residue is the 12/11/2026 sweep entry below.

**Type:** Active gap
**Summary:** `project-management/export/clickup/US001-CLIENT.md` to `US014-CLIENT.md` are this
template's own stories exported for ClickUp, yet they ship into every project generated with the
default `INCLUDE_CLICKUP=true`: `copier.yml` excludes the folder only when the flag is declined.
Their basenames match the instance-citer rule, so `doc-references.sh` Check 2 does not police them
downstream either. It looks like a copier `_exclude` gap. Pre-existing and outside US004; found by
its independent QA sign-off, 09/11/2026 (QA-SO-03, Info). Finding F-077 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Confirm the exports are template-only, then exclude
them unconditionally, keeping the folder's README, with a render check that none ships. No map or
story claims this entry.

---

## 05/11/2026 — the citation baseline-diff regime outlives US004, and two ADRs now state a stale premise

**Type:** Active gap
**Summary:** US004 repaired every class it owns, but `code/src/scripts/audits/doc-references.sh`
still exits 1 on 28 forward references owned by US005, US006, US010 and US014 (re-measured
15/11/2026 on `us006/posture-guard`: 18, owned by US005 (9), US014 (7) and US011 (2); US006
now owns none). The baseline-diff
regime of
`project-management/src/15-DECISIONS/archive/ADR-US003-CITATION-GATE-BASELINE-DIFF-AFTER-TESTS-SPLIT-30-09-2026.md`
retires only when `S-06` lands **and** the gate goes green, so it stays in force, and so does
`project-management/src/15-DECISIONS/archive/ADR-US008-SCOPED-CITATION-BASELINE-09-09-2026.md`, whose
trigger is the same. Separately,
`project-management/src/15-DECISIONS/ADR-US001-INSTANCE-CITATION-UNVERIFIED-02-09-2026.md` still
says no gate verifies a PM `src/` citation, which Check 1 now does for the path form. Findings
F-004 and F-005 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** The retirement is blocked by the 28 survivors: each clears when its owner
builds the path. Until then every story captures a baseline before its first edit. The story that
clears the last survivor writes one superseding ADR retiring the regime and ADR-US008-SCOPED by
full filename on both. The ADR-US001 supersession is blocked by nothing and needs a driving story;
no map or story claims either.
**Update 24/11/2026:** both retirement conditions now hold. `S-06` landed as US004 (Completed,
7.9.0), and US014 cleared the last survivors: `doc-references.sh` exits 0 on `dev` at the PR #44
merge `94db8f02` ("Clean — every citation resolves"). US014 therefore owed the superseding ADR, and wrote it the same day:
`project-management/src/15-DECISIONS/ADR-US014-CITATION-GATE-FLAT-MUST-PASS-24-11-2026.md`
(Accepted) supersedes ADR-US003 and ADR-US008-SCOPED, so **the regime half of this entry is
closed** — the gate is a flat must-pass. **Still open:** the ADR-US001 supersession, which needs a
driving story; no map or story claims it.

---

## 05/11/2026 — the `.copier/` seed bodies a generated project receives are read by no citation clause

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` exempts `.copier/` outright, and since
US004 a seeded citer — the root `GAPS.md`, `DEFERRED.md`, `README.md`, the boards, the cut plan —
is non-shipping for Checks 2 and 3, because the seed replaces it. The seed text that does reach a
generated project is therefore read by no clause: a dead path or an instance citation in it ships
unreported. Measured in US004 phase 9 by copying a seed outside the exempt tree (four findings,
none a defect on reading). The exemption predates US004; finding F-013 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Read each `.copier/` seed as a shipping citer under its
seeded destination's path, with fixtures. No map or story claims it.

---

## 05/11/2026 — US003's findings for the absence map's remaining slices wait on stories nobody has cut

**Type:** Planned feature
**Summary:** US003 shipped `code/docs/ABSENCE.md` as slice `S-01` of "MAP-ABSENCE". Its closeout
found work that belongs to four later slices, none of which `02-story-creation` has cut yet, so the
findings have no story to carry them. Held here, slice by slice, from "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md":
`S-02` — F-012 (state the `ServiceError` subclass-to-status table once, in
`code/docs/api-design/AUTH-AND-ERRORS.md`) and F-013 (the `OrderOut | None` exemplar in
`code/docs/api-design/NINJA-CONVENTIONS.md`, already in the slice's acceptance). `S-03` — F-004
(`code/docs/ABSENCE.md` is a seventh 5xx-only artefact: its Expected miss × HTMX and Failure × HTMX
cells and its HTMX note, found by the phrase "when that listener gains a 4xx leg", move with the
listener's 4xx leg) and F-005 (the HTMX-facing exemplar in
`code/docs/rendering/PITFALLS-AND-EXAMPLES.md` answers a miss 404 through `get_object_or_404` and
reads `request.POST["body"]` unparsed). `S-04` — F-014 (the mobile client maps a single-object 404
to a not-found member at its parse boundary, with the crib back-link). `S-05` — F-015 (widen the
`absence-enum` regex in `code/src/scripts/audits/doctrine-drift.sh` to the other Python, Rust and
TypeScript spellings and `~~~` fences, a broken fixture each) and F-016 (settle `[gate: prose]`'s
meaning against `code/docs/VISUAL-DESIGN.md` Section 6 before the per-surface clauses are marked).
Across `S-02` to `S-04` — F-024 (check each per-surface crib cell against its owner guide and the
library's documentation before review).
**Blocked by / Action:** Blocked on the slices being cut. The story `02-story-creation` cuts from a
slice carries that slice's lines into its acceptance, and they leave this entry in that change; the
entry goes when the last slice's lines have gone.

---

## 05/11/2026 — `SCHEMA-DESIGN.md` passes `check=` to `CheckConstraint`, which Django 6 removed

**Type:** Active gap
**Summary:** A live defect in a shipped guide. `code/docs/data-structures/SCHEMA-DESIGN.md` →
_Foreign Keys and Constraints_ (`:151`) and _Polymorphic Relationships_ (`:262`) build
`models.CheckConstraint(check=…)`. Django 6 removed the `check` keyword (its replacement,
`condition`, arrived in 5.1), so on this stack (`django>=6.1`) both examples raise `TypeError` as
written. `code/docs/ABSENCE.md`'s not-applicable route sends readers to _Polymorphic
Relationships_. The same section shows only an XOR of two nullable foreign keys, with no
kind-discriminated constraint for the not-applicable pattern. Findings F-010 and F-011 in "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Rename `check=` to `condition=` in both examples; add
one kind-discriminated example, such as
`CheckConstraint(condition=Q(kind=INDIVIDUAL, vat_number__isnull=True) | Q(kind=COMPANY))`. No map
or story claims this entry.

---

## 05/11/2026 — `TYPES-BROWSER.md`'s sanctioned Alpine component fetches, and `RENDERING.md` keeps Alpine off the network

**Type:** Active gap
**Summary:** `code/docs/data-structures/TYPES-BROWSER.md` → _An Alpine component is a contract, not
a bag of keys_ teaches `searchPanel`, a component that fetches on `@input.debounce` and reads
`.json()` without checking `response.ok`, so a 404 or 5xx body parses as data.
`code/docs/RENDERING.md` → _The doctrine (the decision rule)_ and
`code/docs/FRONTEND-CODING-PRINCIPLES.md` → _HTMX & Alpine_ keep Alpine off the network. US003's
decision D2 (Sam, 05/11/2026) followed RENDERING and kept the conflict out of the crib. Finding F-008
in "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Rewrite the example to the server-rendered form
RENDERING sanctions, or record a sanctioned exception in RENDERING with the `response.ok` branch.
No map or story claims this entry.

---

## 05/11/2026 — `doc-references.sh` does not test file-relative Markdown link targets

✅ CLOSED 06/11/2026 — fixed in US004's workflow 23 fix rounds (findings F-035 and F-037 to F-040 in
"project-management/src/20-FINDINGS/archive/FINDING-US004-CITATION-GATE-GIT-INDEX-05-11-2026.md"): every
`[text](target)` is resolved against its citing file and a dead one reports `[dangling link]`, and a
bare token whose leading folder sits beside the citer is tested there. The reproduction, a
`code/docs/` file citing a missing `data-structures/` file both ways, now reports both.

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` catches a dangling repo-rooted citation
(`code/docs/…`) but not a file-relative one — the form `code/docs/ABSENCE.md` writes every
citation in. A crib cell linking `data-structures/` plus a nonexistent file exits 0, so US003's
ES-05 and BITE-05 bite only for the repo-rooted form. Finding F-017 in "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md" (QA round 1 F-003).
**Blocked by / Action:** Nothing blocks it. Resolve `](relative)` link targets and backticked
file-relative tokens against the citing file's directory, with a broken fixture. No map or story
claims this entry.

---

## 05/11/2026 — `skill-conformance.sh` clause 14 accepts a back-citation inside an HTML comment

**Type:** Active gap
**Summary:** `code/src/scripts/audits/skill-conformance.sh` clause 14, which requires a skill named
in a guide's routing frontmatter to cite the guide back, is satisfied by a citation inside
`<!-- … -->`, which no agent reads as routing. Reproduced in a throwaway worktree during US003's QA
pass: moving `refactor/SKILL.md`'s citation of `code/docs/ABSENCE.md` into a comment left exit 0.
Pre-existing. Finding F-018 in "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Ignore matches inside HTML comments and fenced code in
clause 14, with a fixture. No map or story claims this entry.

---

## 05/11/2026 — the seeded README omits three _Influences_ rows the template's own README carries

**Type:** Active gap
**Summary:** `README.md` → _Influences and attribution_ credits TigerStyle, Semantic Versioning and
Conventional Commits; `.copier/README.md`, which a generated project receives, carries none of the
three, so their doctrine ships uncredited. US003's Harper row reaches both. Pre-existing. Finding
F-019 in "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md" (QA round 1 F-008).
**Blocked by / Action:** Decide that doctrine credits must reach generated projects, then add the
three rows to `.copier/README.md`, licence column included. No map or story claims this entry.

---

## 05/11/2026 — nine body lines still say "boundary" where the scoped ban asks for "seam"

**Type:** Active gap
**Summary:** `.claude/skills/codebase-design/SKILL.md` scopes its "boundary (for seam)" ban to
architectural contexts. A body-line sweep at US003's `23-pr-and-review` found nine lines still
naming a seam "boundary": `.claude/skills/backend/SKILL.md:158`,
`.claude/skills/code-reviewer/SKILL.md:214`, `.claude/skills/planner/SKILL.md:127`,
`.claude/skills/setup/SKILL.md:113`, `.claude/skills/stack-django/SKILL.md:5` and `:212`,
`.claude/skills/stack-htmx-templates/SKILL.md:216`,
`code/docs/coding-principles/DESIGN-PRINCIPLES.md:90` and `code/docs/desktop/CLAUDE.md:33`. Ten
more are borderline, the service layer named as a test surface or a data crossing; the list is in
finding F-023 in "project-management/src/20-FINDINGS/archive/FINDING-US003-ABSENCE-GUIDE-05-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Reword the nine to "seam", decide the ten against the
scope, and inventory body lines rather than headings when doing so. No map or story claims this
entry.

---

## 11/11/2026 — `django-ratelimit` has had no release since 2023

**Type:** Active gap
**Summary:** The 09/11/2026 dependency sweep flagged three dependencies whose latest release is
years old (ruling D12). Release dates are from the PyPI JSON API, read on 11/11/2026. Two are
already dealt with (see the note below). One remains: **`django-ratelimit` 4.1.0**, released
24/07/2023, declared in `pyproject.toml` and unwired.
**Blocked by / Action:** Nothing blocks it. Replace it, keep it with a stated reason, or move it
into the "deliberately NOT declared" register with the trigger that would bring it back. No map
or story claims this entry.

**Resolved 11/11/2026, recorded rather than removed so the sweep's trail stays whole:**

- **`axe-core-python` 0.1.0** (01/09/2022, bundling axe-core 4.4.3, which predates axe's first
  WCAG 2.2 rule) was replaced by `axe-playwright-python` 0.1.8 (24/07/2026, axe-core 4.12.1).
  Its licence is MIT for the wrapper, with the bundled axe-core under MPL-2.0; neither file is
  redistributed by this template. 4.12.1 (10/06/2026) trails the current axe-core, 4.14.0
  (05/10/2026), by two minors.
  The same change found that `a11y_config.AXE_TAGS` held only `wcag2aa` and `wcag22aa`. The
  bundled axe tags 62 rules `wcag2a` against 3 `wcag2aa`, so the gate had run no Level A rule.
  The tags are now `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa` and `wcag22aa`. axe has no
  `wcag22a` tag: WCAG 2.2's two new Level A criteria (3.2.6, 3.3.7) cannot be machine-tested
  and stay manual QA.
- **`django-cloudinary-storage` 0.3.0** (23/08/2020; its only fork, `dj3-cloudinary-storage`,
  stopped at 0.0.6 on 20/10/2021) was dropped on Sam's ruling, and the official `cloudinary` SDK
  stays. The SDK ships no Django `Storage` class, so Cloudinary as `STORAGES["default"]` will be a
  thin in-house adapter over it. `code/docs/logging/CLOUDINARY.md` now says so. **Still to build:**
  that adapter, with its tests, when the first thing needs public media. Nothing is wired at
  baseline.

---

## 11/11/2026 — upgrades held at the 09/11/2026 sweep, each with its trigger

**Type:** Active gap
**Summary:** The sweep (rulings D1 to D12, 09/11/2026) held the items below rather than taking
them. Each one is held until its trigger fires, and none is in progress. Until 11/11/2026 the
table also lacked the Wagtail floor and three of the D11 cooldown holds recorded in `997a325`; a
hold found later is added here as a row, not assumed to be absent.

| Held                            | At       | Moves when                                                                                                                                                               |
| ------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Python 3.15                     | 3.14     | djc-core ships a cp315 wheel (django-components #1737) and celery declares 3.15 support (soft target v5.7.1, celery PR #10636)                                           |
| PostgreSQL 19                   | 18       | 19 reaches GA and the deploy repo records it as the server major                                                                                                         |
| TypeScript 7                    | ~6.0.3   | Expo and typescript-eslint both allow 7                                                                                                                                  |
| Mobile ESLint 10                | 9        | `eslint-plugin-react` and `eslint-plugin-import` lift their `^9` peer caps                                                                                               |
| django-prometheus               | 2.4.0    | a release allows Django 6.1 (2.5.0 declares `Django<6.1`)                                                                                                                |
| django-valkey                   | 0.4.1    | 0.5.x has been reviewed against the cache settings block (0.5.0 shipped on the sweep's day)                                                                              |
| Rust toolchain                  | 1.97.1   | 1.100 is released (expected around 12/11/2026)                                                                                                                           |
| Valkey 9                        | 8.1      | the deploy repo records its Valkey major in `SERVER-ARCHITECTURE/COMPUTE-ALLOCATION.md`                                                                                  |
| PIN S-01 hardening              | unpinned | that story runs: image digest pins, the nginx tag, the four tag-pinned actions (its uv version pins landed 11/11/2026)                                                   |
| Wagtail floor (cms-only)        | 8.0      | 8.1's release notes (02/11/2026) are read in full and its deprecations run out, one feature release at a time (`code/docs/wagtail/FUNDAMENTALS.md`, "The version floor") |
| `trufflesecurity/trufflehog`    | v3.99.8  | v3.99.9 (12/11/2026) clears the 7-day cooldown (D11) on 19/11/2026                                                                                                       |
| `anthropics/claude-code-action` | v1.0.269 | the newest release past the 7-day cooldown (D11); v1.0.270 (09/11/2026) clears it on 16/11/2026                                                                          |

**Blocked by / Action:** Each row is blocked on its trigger. When one fires, move that item as
its own commit under `how-to/workflows/07-dependency-updates/` and delete its row. Delete this
entry with the last row. No map or story claims this entry.

---

## 11/11/2026 — `update.sh --check` calls the Python graph current when it only proved the lock in step

**Type:** Active gap
**Summary:** In a project with a `uv.lock`, `code/src/scripts/dependencies/update.sh --check`'s
Python leg runs only `uv lock --check`, which proves the lock agrees with `pyproject.toml`. It
does not compare anything against PyPI. On 09/11/2026 it printed "Everything is current" while
the lock was behind on more than thirty packages (Django 6.1.2 against 6.1.3 among them). Its
`CONTEXT.md` says `--check` reports the registry's latest, which is true of the JavaScript leg
only. This is a false green (`code/docs/GATE-REPORTING.md`).
**Blocked by / Action:** Nothing blocks it. Make the Python `--check` leg report resolved
versions against the registry (for example a `uv lock --upgrade --dry-run` diff, or the PyPI
JSON comparison that the no-lock branch already runs), or have it say plainly that it checked
lock agreement only. No map or story claims this entry.

---

## 11/11/2026 — `03-PREREQUISITES.md` says `install.sh` checks version floors it never checks

**Type:** Active gap
**Heading updated 23/11/2026:** was "two small doc and lint defects found during the Node 26
move" (11/11/2026). US013 claimed the lint half, so it has left this entry.
**Summary:** `how-to/src/TEMPLATE-GUIDE/03-PREREQUISITES.md` says the floors in its table "are the
ones `install.sh` actually checks ... it refuses rather than warning". `install.sh` compares no
version of any tool. It checks that git, openssl, uv, pnpm and the Docker Compose v2 plugin are on
`PATH` and prints their versions; it does not check Python or Node at all. So the sentence is false
for every row of the table: Docker 24+, uv 0.13+, Python 3.14+, Node 26+ and pnpm 12.18.0+ (pnpm's
floor is enforced, but by `package.json` `packageManager` and `engines`, not by `install.sh`). Found
for Node while moving the floor to 26, and widened on 11/11/2026; the header and `--help` of
`install.sh`, which also implied floors, now say presence only.

**Blocked by / Action:** Nothing blocks it. Add real floor checks to `install.sh` for uv,
Python, Node and Docker, read from the same sources `audits/toolchain-pins.sh` uses, or narrow the
guide's sentence to "presence only". No map or story claims this entry.

---

## 12/11/2026 — three shipped lines restate retry or idempotency without the reliability family's route

**Type:** Active gap
**Summary:** US005 shipped the retry doctrine. Its closeout found three lines outside the family
that it did not repair. None is owned by a map slice: `S-04`'s acceptance names the job table's
columns and the bad examples, not these lines.

- `code/docs/performance/API-AND-MONITORING.md:119` — "Background jobs are idempotent with retries
  and back-off" implies every job retries, while the shipped retention purge deliberately does not
  (F-014; security audit F-003).
- `code/docs/architecture/SERVICE-AND-MIDDLEWARE.md:268` — "Failed jobs must be monitored"
  duplicates the failed-job visibility `performance/API-AND-MONITORING.md` owns. It was deferred
  to US005 (US001 F-005), and US005 did not retire it (F-015).
- `project-management/docs/gdpr/COMPLIANCE.md:118` — "Tasks must be idempotent" has no route.
  This is the unretired half of the US001 F-012 deferral; US005 retired the sample half (F-016).

Findings in "project-management/src/20-FINDINGS/archive/FINDING-US005-RETRY-OWNERSHIP-AND-BUDGETS-12-11-2026.md".
**Blocked by / Action:** Nothing blocks it. One docs pass: reword `:119` to "retried only as the
reliability family decides", reduce `:268` to a route, and route `:118` to
`code/docs/reliability/IDEMPOTENCY.md`. No map or story claims this entry.

---

## 12/11/2026 — whether `Task.retry` carries the first message's `expires` forward is unverified

**Type:** Active gap
**Summary:** `code/docs/reliability/RETRIES.md:137-139` requires a counted-down attempt to be
scheduled with `expires = first_attempt_at + T - t`, so a late start is exhausted rather than run.
The worked example (`:166-183`) shows only the task body. Nobody has verified whether Celery's
`Task.retry` copies the original message's `expires` into the retry message: context7's Celery
5.6.3 docs are silent, and the source was not read. If it does not, the example as written runs a
late attempt past `T`. Finding F-013 in "project-management/src/20-FINDINGS/archive/FINDING-US005-RETRY-OWNERSHIP-AND-BUDGETS-12-11-2026.md" (security audit F-002, INFO).
**Blocked by / Action:** Nothing blocks it. Read `Task.retry` in Celery's source at the pinned
version. If `expires` does not carry forward, show it in the example's `self.retry` call. No map
or story claims this entry.

---

## 12/11/2026 — the manual-guide rule has no form for a row corrected during the build

**Type:** Active gap
**Summary:** `project-management/src/18-TESTS/MANUAL/CLAUDE.md` Section _Changing a row after
authoring_ names two moments: _Corrected at consolidation_ before code, and _Amended_ at the walk,
which carries a finding. US005 corrected ten rows **during the build, before the walk**, using a
third, unwritten form with no finding ID. The walk therefore reported "0 amended" against ten
departed rows, and the findings step had to rebuild their findings by hand. Finding F-012 in "project-management/src/20-FINDINGS/archive/FINDING-US005-RETRY-OWNERSHIP-AND-BUDGETS-12-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Name the build-time correction as a third form,
carrying the same trail plus `finding: F-0NN`, recorded at `22-implementation-documentation`
Step 5 like a walk amendment. No map or story claims this entry.

---

## 12/11/2026 — residue of the template-only reference sweep

**Type:** Active gap
**Summary:** US005's branch removed template-only references from every shipped file and closed
the ClickUp export leak. It left four items, each outside a docs sweep or found after it:

- `code/src/scripts/audits/doc-references.sh` ships story-derived internal identifiers: the
  `st_f051_probes` function (`:2726`, `:3557`) and a `us004-p2-probe` temp-file prefix under
  `research/` (`:3215`, `:3230-3231`). They were left because renaming them is a code change
  (F-024).
- `.github/scripts/shipped-artefacts.sh` asserts that nothing but the README and pair ships from
  `project-management/export/clickup/` (check 6). No check asserts that the README does ship,
  because check 4's presence list covers `project-management/src/` only (F-025).
- `copier.yml` does not say that a `/**` entry with `!` negations is the artefact-tree allowlist
  shape, so a new tree can still be written as a bare directory entry (F-026).
- `how-to/src/TEMPLATE-GUIDE/CLAUDE.md:54-59` and `how-to/src/TEMPLATE-GUIDE/CONTEXT.md:11-12`
  ship (`copier.yml:128`) but narrate syntek-base's own register history (F-027).

Findings in "project-management/src/20-FINDINGS/archive/FINDING-US005-RETRY-OWNERSHIP-AND-BUDGETS-12-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Rename the identifiers and re-run `--self-test`. Add
a presence assertion and probe for the export README. Add a comment above the first artefact-tree
entry. Reword the template-guide pair to the general `_exclude` rule; that pair is a protected
path (`.claude/hooks/CONTEXT.md`). No map or story claims this entry.

---

## 16/11/2026 — the audits register has no entry for `_lib/negative-space-cookies.sh`, and its `negative-space.sh` row predates the split

✅ CLOSED 16/11/2026 — fixed in US008 once Sam lifted the Q3 hold (US002 done, 16/11/2026 in
session): the tree carries `_lib/`, the `negative-space.sh` row lists fifteen clauses and the
split. Measured first: 247 code lines before, 253 after, under the 270 ratchet.

**Type:** Active gap
**Summary:** US008 moved the three cookie clauses, their helpers and their self-test out of
`code/src/scripts/audits/negative-space.sh` into `code/src/scripts/audits/_lib/negative-space-cookies.sh`
(sourced by the gate). `code/src/scripts/audits/CONTEXT.md` was not updated: its tree carries no
`_lib/` entry, and its `negative-space.sh` row still lists twelve `[gate: fail]` clauses with no
cookie clause and no mention of the split. Story decision Q3 forbade editing that file inside
US008, because US002 owns its headroom. Finding F-028 (round 2 review F5) in
"project-management/src/20-FINDINGS/archive/FINDING-US008-HOST-ONLY-COOKIES-16-11-2026.md".
**Blocked by / Action:** Blocked by the Q3 hold on `code/src/scripts/audits/CONTEXT.md`. When it
lifts, add the `_lib/` entry to the tree and refresh the `negative-space.sh` row (the cookie
clauses, and where they now live), measuring the file with `audits/docs-length.sh` first. No map
or story claims this entry.

---

## 16/11/2026 — the template guide's migrations register lacks rows for three declared migrations

**Type:** Active gap
**Summary:** `how-to/src/TEMPLATE-GUIDE/06-GENERATION.md` → _Migrations — what runs on `update`
instead_ is the operator's register of every `_migrations` entry. `copier.yml` declares
`split-18-tests.sh`, `v7.7.0-pm-boards.sh` and `v7.8.0-leaked-adr.sh`, and the register has no row
for any of them. This is separate from the `shared-ai-symlinks.sh` gap in the next entry. Finding
F-029 in "project-management/src/20-FINDINGS/archive/FINDING-US008-HOST-ONLY-COOKIES-16-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Add one row per declared migration, in declaration
order, each saying whether it acts or advises. The file is a protected path
(`.claude/hooks/CONTEXT.md`), so the edit goes through that rule. No map or story claims this
entry.
**Re-measured 21/12/2026 (MAP-DESIGN-HANDOFF N-010):** wider than recorded. `copier.yml` declares
13 migration scripts; `env-dir-move.sh`, `cookie-domain-conflict.sh` and
`v7.10.0-host-only-cookies.sh` are also absent from the register, beside the three above.

---

## 16/11/2026 — the migrations register has no row for `shared-ai-symlinks.sh`

**Type:** Active gap
**Summary:** The same register in `how-to/src/TEMPLATE-GUIDE/06-GENERATION.md` has no row for the
`shared-ai-symlinks.sh` migration `copier.yml` declares. The row has been owed since 17/09/2026, the
date `project-management/src/15-DECISIONS/archive/ADR-US008-MIGRATION-KEY-DUAL-GATED-17-09-2026.md` claims
it; US008's story places this entry on its `22-implementation-documentation` pass (story Script
Tasks, last row). It is recorded here on 16/11/2026, not backdated. It is not US008's repair.
Finding F-030 in "project-management/src/20-FINDINGS/archive/FINDING-US008-HOST-ONLY-COOKIES-16-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Add the row in declaration order, alongside the three
in the previous entry, through the protected-path rule. No map or story claims this entry.

---

## 17/11/2026 — twelve `pnpm install` invocations still run dependency lifecycle scripts

**Type:** Active gap
**Summary:** US009 removed `package.json`'s `prepare` script, so no `pnpm install` arms the git
hooks any more ("project-management/src/15-DECISIONS/ADR-US009-INSTALL-IS-THE-SOLE-ARMING-PATH-17-09-2026.md").
The ADR declined its Option D, `--ignore-scripts` on every other invocation, and left the surface
open: TM-02 in "project-management/src/10-SECURITY/THREAT-MODEL/PLANNING/THREAT-MODEL-PLAN-US009-HOOK-ARMING.md",
whose assessment Section 7.2 required this register entry as its second limb. The ADR's follow-on
said this file carried it from 17/09/2026; it did not until today (measured 18/09, 28/09, 30/09
and 17/11/2026). **The sweep re-measured 17/11/2026: 18 executable `pnpm install` invocations,
6 carrying `--ignore-scripts`, 12 not.** The suppressed six are `install-frontend.sh` (3),
`code/src/scripts/mobile/install.sh` (2, mobile-only) and `code/src/scripts/dependencies/audit.sh`
(1). The unsuppressed twelve are `.claude/hooks/lib/check-lockfiles.sh` (1),
`.github/workflows/claude.yml` (5), `syntax-js-ts.yml` (2), `syntax-markdown.yml` (1),
`audit-deps.yml` (1), `test-api.yml` (1) and US009's own `audit-hook-arming.yml` (1, its CI
setup step, which the story plan named in advance). Each runs every dependency's lifecycle scripts. They
arm nothing now, but the surface is open for the next lifecycle script anyone adds. The probe runner's
fixture install (`hook-arming.sh`) runs unsuppressed on purpose in a disposable clone and is not
counted. Finding
F-026 (with F-025 on the ADR's stale counts) in
"project-management/src/20-FINDINGS/archive/FINDING-US009-HOOK-ARMING-17-11-2026.md".
**Blocked by / Action:** Nothing blocks it. A later story decides per invocation whether to add
`--ignore-scripts` or to record why that invocation needs lifecycle scripts, and re-runs the sweep
first by quoted text rather than by these line counts. The root `package.json` `postinstall`
(the `--notice` line) is the one lifecycle script this repository now relies on, so suppressing
it on a developer-facing channel removes the notice there. No map or story claims this entry.

## 17/11/2026 — `doc-references.sh` does not read shipped YAML or JSON files

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` scans only `*.md` and `*.sh` files
(`candidates()` filters `repo_files` on `\.(md|sh)$`), so a shipped `*.yaml`, `*.yml` or `*.json`
file is never read. A template-only citation in a shipped config therefore passes unchecked and
dies in every generated project. Found as review `CR-01` on US009 at `23-pr-and-review`
(17/11/2026): the `allowBuilds` comment in `pnpm-workspace.yaml` named US009's ADR, a decision
record copier excludes, and the gate stayed green. Story: "project-management/src/02-STORIES/archive/US009.md".
**Blocked by / Action:** Nothing blocks it. The next story touching `doc-references.sh` decides
whether the scan widens to comment lines in shipped `*.yaml` / `*.yml` (JSON carries no comments,
so only its string values could cite) and adds a fixture for a dead citation in each, or records
why config files stay out of scope. No map or story claims this entry.

---

## 21/11/2026 — US010's walk has no blocking Fails; REMEDY-01 stays open, not blocking, under F-016

✅ CLOSED 22/11/2026 — gate 23's verification re-run (third run, 22/11/2026) passed with no
blockers, closing F-006, and US010 moved to `Accepted` at `2d7e5370` (finding F-006 in
"project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md"). Nothing
this entry tracked is left open: REMEDY-01 stays open, not blocking, in its own entry "the
09/10/2026 build-start remediation never reached the procedures" (F-016), which this closure does
not touch.

**Type:** Active gap
**Heading updated 22/11/2026:** was "US010's walk has thirteen blocking Fails and one unwalked
row, each waiting on a ruling" (21/11/2026). The heading now states the current state.
**Update 22/11/2026 (sign-offs):** Sam countersigned the walk and went with the recommendations
22/11/2026. **No blocking Fail remains** (61 Pass, 1 Fail, 92 retired stubs). REMEDY-01 is
accepted open at `Accepted`, not blocking, as a shared-procedure gap outside US010's write set
(ruling R-007); it is tracked in the entry "the 09/10/2026 build-start remediation never reached
the procedures" (F-016). Sam signed off the three security implementation records (R-008), the
journey-area box (R-006) and PA-04 as demonstration only (F-042). Still open here: gate 23's
verification re-run (F-006). The earlier updates follow, as they stood.
**Update 22/11/2026 (second re-walk):** Sam's rulings 1 to 3 of 22/11/2026 (on the re-walk and on
gate 23's returned items) were applied, and a second, independent re-walk the same day passes
BOARDGATE-03, REMEDY-02 and LEGIBLE-02. **No manual row blocks US010 now** (61 Pass, 1 Fail,
92 retired stubs). What remains:

- REMEDY-01 fails without blocking, routed to the 21/11/2026 entry "the 09/10/2026 build-start
  remediation never reached the procedures" (F-016).
- Sam's countersignature of the walk is pending; he reviewed LEGIBLE-02's reader sessions
  22/11/2026 (ruling 2).
- Gate 23's verification is re-run (F-006), including whether REMEDY-01 may stand open at
  `Accepted` (R-007).

US010 cannot move to `Completed` until those are done. No map or story claims this entry. The
earlier 22/11/2026 update follows, as it stood.

**Update 22/11/2026:** Sam ruled on the walk 22/11/2026, every point "as recommended" (rulings A
to D), and an independent re-walk of the fifteen affected rows followed. **US010 now has one
blocking Fail and one row awaiting Sam's review** (58 Pass, 3 Fail, 1 unmarked, 92 retired
stubs):

- **BOARDGATE-03 fails** on its 22/11/2026 amendment, whose last clause names an R4 probe that
  fix round 3 (`7e724e73`) replaced under a different label; the successor passes (F-044). Sam
  rules that the successor counts, or the row is re-amended with a trail, then re-walked.
- **LEGIBLE-02 awaits Sam's review** of the three reader sessions taken 22/11/2026 (none opened a
  file; 19 titles flagged, F-045 to F-063). Its `Result` stays blank until he has reviewed them.
- REMEDY-01 and REMEDY-02 fail without blocking. REMEDY-01 is routed to the 21/11/2026 entry "the
  09/10/2026 build-start remediation never reached the procedures" (ruling D); REMEDY-02 still
  fails after ruling D's fix (F-017, same entry).
- The other fourteen former Fails pass: the CI and rebase rows against the slots entered late
  under ruling A, the eight amended rows under rulings B and C, and SUPERSEDE-03.

Then gate 23's verification is re-run (F-006). US010 cannot move to `Completed` until BOARDGATE-03
passes or is ruled on and LEGIBLE-02 is marked. No map or story claims this entry. The 21/11/2026
text follows, as it stood.

**Summary (21/11/2026): The walk of 21/11/2026 ("project-management/src/18-TESTS/MANUAL/US010-MANUAL-TESTING.md",
at `7d54df26`) recorded 44 Pass, 17 Fail and 1 unwalked. Thirteen of the Fails block the story,
and so does LEGIBLE-02, which is unwalked. They come from four causes:

1. Five _Recorded during the build_ slots are blank and were never recorded as missed (F-001).
   These are the landing run, the rebase state, the clean landing HEAD and base, the export
   provenance, and the legibility readings. CI-03, CI-06, CI-07, CI-08, SEEDED-05 and SITES-05
   depend on them; the CI substance is green in runs `44949084218` and `44950192371`.
2. R4's red was taken locally only and landed with its check at `3d136347` (F-002: REDFIRST-01,
   REDFIRST-02, BOARDGATE-03). R1's green commit edited a probe, and two reds are under-recorded
   (F-003: REDFIRST-02, REDFIRST-03).
3. The reach (F-004: REACH-01, REACH-02, REACH-04) shows paths outside ST05 that no path-by-path
   ruling covers, plus the regenerated US005, US006 and US009 exports.
4. LEGIBLE-02 has not been walked (F-005).

Findings F-001 to F-005 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Sam's rulings:

- whether entering a durable CI run ID now counts as reconstructing a capture;
- whether R4's local red stands;
- the reach paths that no ruling covers.

Then the three fresh legibility sessions run and Sam reviews them, and gate 23's verification is
re-run (F-006). US010 cannot move to `Completed` until each blocking row passes or is ruled on.
No map or story claims this entry.

---

## 21/11/2026 — TM-10: `S-03` has nothing left to assert once the boards are gated — its disposal is the map owner's

**Type:** Active gap
**Summary:** TM-10, absorbed from US011 into US010 (re-cut 19/11/2026, round 2 Q1), named a
window in which four indexes read as complete with no gate, running until
`MAP-REGISTER-INDEXES.md` `S-03` (N-003, N-004) was cut. US010 made every register index a
generated board ("project-management/src/15-DECISIONS/ADR-US010-REGISTER-INDEXES-ARE-GENERATED-BOARDS-19-11-2026.md").
`pm-board.sh --check` fails a stale board in required `[1/4]` (`audit-template.yml:84`), and
`shipped-boards.sh` gates the seeds. So the window does not open. N-003's presence, symmetry and
status clauses are satisfied by construction for every boarded register. The story states that
`S-03` has nothing left to assert that those two do not ("project-management/src/02-STORIES/archive/US010.md",
Dependencies, re-cut). That is the story's claim; this gate did not measure it clause by clause.
TM-10 stays LOW. The map's `:421-422` sentence ("may run once S-02 has landed") still contradicts
N-003's presence clause. Finding F-019 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. The map owner's next sitting on
`project-management/src/01-FEATURE-MAPS/MAP-REGISTER-INDEXES.md` decides `S-03`'s disposal:
withdraw it, or re-scope it to whatever it still asserts, such as N-004's template duty and the
compatibility-surface header. The same sitting settles `:421-422`. No map or story claims this
entry.

---

## 21/11/2026 — a project generated before the boards receives the routes on update but never the files

**Type:** Active gap
**Summary:** TM-14 (assessment Section 7.14). The decisions, findings and bugs boards are seeded
by the copy-gated task, and no migration writes them. A project generated before they existed
receives on update the guides that route to them, the generator and the check, but not the
three board files. It must run `pm-board.sh --write` and put its ADR, finding and bug status
lines into the plain shape by hand. US010 documented this in
`how-to/src/TEMPLATE-GUIDE/14-UPDATING.md:48-59` and fixed nothing (settled 27/09/2026, US010
grilling round 3 Q15). The complete fix is a seed-if-absent update migration, which is a second
`copier.yml` decision. The cost grows with every project generated in the meantime. Finding F-020
(the record's one expensive-to-retrofit row) in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. A story decides the migration, idempotent and
refusing to overwrite, on the `.copier/migrations/` precedent, and proves it against a project
generated before the boards. No map or story claims this entry.

---

## 21/11/2026 — `copier recopy` moves every blank seed over the project's own file

**Type:** Active gap
**Summary:** TM-18 (assessment Section 7.15). `copier recopy`, or `copier copy` into an existing
project, runs as a copy, so the copy-gated task moves every blank seed over the project's own
file with no prompt: the README, version state, memory, registers, cut plan and boards. An
uncommitted edit to any of them is lost outright. US010 documented this in
`how-to/src/TEMPLATE-GUIDE/14-UPDATING.md:61-65`, and the template ships no guard (settled
27/09/2026, US010 grilling round 3 Q15). Finding F-021 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. A story decides a guard that refuses an existing
target, reconciled with ST08's one-line task form. No map or story claims this entry.

---

## 21/11/2026 — the memory-survival probe never changes the memory seed between its tags

**Type:** Active gap
**Summary:** `.github/scripts/shipped-ai.py`'s update probe changes the template's
`.claude/MEMORY.md` between its two tags (`:258-259`), but never the seed `.copier/MEMORY.md`.
The probe would therefore pass with the memory seed task ungated: an update that re-seeded
memory over the project's own copy would move an unchanged seed and go unseen. US010 closed this
blind case for every board seed (`:262-265` change each between tags, and `:270-278` assert
byte-identity) but not for memory (settled 27/09/2026, US010 grilling round 3 Q16; TM-01, TM-04;
plan Section 8 item 4). Finding F-022 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Append to `.copier/MEMORY.md` between the tags as
the board seeds are, assert that the project's memory is byte-identical after the update, and
record the mutation's red first. No map or story claims this entry.

---

## 21/11/2026 — the prerequisites a sprint plan checks do not state the gates as settled

**Type:** Active gap
**Summary:** Routed to US010's gate 22 by the `16-sprint-plans` grilling (settled 28/09/2026,
round 1 Q2, the GDPR half by the call recorded that day; the third defect settled 30/09/2026,
round 3 Q9, and routed by round 5 Q16). Three defects, re-measured 21/11/2026:

1. **The Security prerequisite is flag-blind.**
   `project-management/workflows/16-sprint-plans/STEPS.md:56`,
   `project-management/workflows/16-sprint-plans/CHECKLIST.md:22` and
   `project-management/docs/planning/CADENCE.md:139` each demand the security gate's artefacts
   with no flag condition.
2. **The GDPR prerequisite is flag-blind** at `CADENCE.md:138`, where the GDPR lines of that
   Step 1 and that checklist already read the flag.
3. **No rule says gate 11 closes only on a `Signed off` QA plan.** Neither
   `project-management/workflows/11-qa-checks/STEPS.md` nor its `CHECKLIST.md` has a sign-off
   step. The Execution Checklist's "QA documents exist" and `CADENCE.md:140` ("no unresolved
   `AC-GAP` entries") are each met by a plan reading only `Reviewed`.

Each contradicts `CADENCE.md:96`, "A downstream checklist reads the flag". Until the fix lands,
each line is read by its flag. Finding F-023 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. One fix pass over those files: each Security and
GDPR line reads its flag, and `11-qa-checks` gains a `Signed off` step that the QA lines
require. No map or story claims this entry.

---

## 21/11/2026 — the 09/10/2026 build-start remediation never reached the procedures

**Type:** Active gap — ✅ CLOSED 10/12/2026: the US012 branch merged (PR #42 to `dev`, carried to `staging` by PR #46); promotion: none due, the fix lives in the procedures it names
**Update 23/11/2026 (US012):** Sam ruled to fix the remedies inside US012. On branch
`us012/seed-presence-gate`, the transition moved from _Prerequisites_ to the end of
`code/workflows/01-implement-story/STEPS.md` Step 1: after the due captures, before the first
source edit, with no board or credentials needed. The documentation-only N/A sentence and the
board-adapter sentence were added there and in `CHECKLIST.md`, and the skill's _Start the clock_
in `.claude/skills/implement-story/SKILL.md` was changed to match. `.claude/skills/completion/SKILL.md`
_Recording a story transition_ states that an enabled board adapter writes no status of its own
(US012 F-008). **The mirror question is answered: dropped** (Sam, 23/11/2026). A plan carries
no status (`project-management/src/16-SPRINT-PLANS/CLAUDE.md`), so the _Story Plans_ Status
column was removed from sprint plans 01 to 07 (US012 F-009). **Nothing remains open; this entry
closes when that branch merges.**
**Update 22/11/2026:** Sam's ruling D routes REMEDY-01 here; it stays a Fail. REMEDY-02's cells were
re-mirrored 22/11/2026 in sprint plans 01, 02, 04, 05 and 06, and no live `Not started` cell
survives, but the re-walk still fails it: the cells copy each plan's stale Status row rather than
the status the plan shows (its story's), and only US010 and US011 match the board (F-017). The
mirror decision below stands.
**Update 22/11/2026 (second):** Sam's ruling 3 reads the mirror as the story's status on
`STORY-PLANS-BOARD.md`; 12 live cells were re-mirrored, and REMEDY-02 passes at the second
re-walk of 22/11/2026. REMEDY-01 still fails. Still open here: the transition move with its N/A
and adapter sentences, and whether the sprint-plan mirror is generated, gated or dropped.
**Summary:** The remediation approved on 09/10/2026 (grill-with-docs, Q1) is quoted in
US010's manual guide _Preconditions_. It required that, after US007, the
`Open` → `In Progress` transition is recorded after the due pre-edit captures and before the
first source edit. US007 has landed, but the transition still sits in
`code/workflows/01-implement-story/` Prerequisites, ahead of the captures. There is no rule for
a documentation-only story (code phases N/A) and no statement that a board adapter publishes the
committed transition without becoming a second status authority (REMEDY-01). Separately, the
sprint-plan _Story Plans_ Status cells do not mirror their plans (US010 reads `Open` against
In Review), live `Not started` placeholders remain in sprint plans 01, 02 and 06, and nothing
generates or checks the mirror (REMEDY-02). Findings F-016 and F-017 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Update 22/11/2026 (sign-offs):** Sam accepts REMEDY-01 open at `Accepted` (ruling R-007): a
shared-procedure gap outside US010's write set, the `01-implement-story` build-start remediation
US007 should have carried. This entry is where it is tracked; it no longer bears on US010.
**Blocked by / Action:** Nothing blocks it. One change moves the transition and adds the N/A and
adapter sentences. A decision follows on whether the sprint-plan mirror is generated, gated or
dropped. No map or story claims this entry.

---

## 22/11/2026 — ten board titles a fresh reader could not use sit in frozen archive records

**Type:** Active gap
**Summary:** US010's LEGIBLE-02 reader sessions (22/11/2026) flagged nineteen board titles as
illegible or restating their filename. Ten belong to records under `*/archive/`, which is
frozen, so their titles cannot be edited: seven superseded ADRs (F-053 to F-059) and three
resolved findings (F-060 to F-062). The other nine are live and carried to the next story. Findings F-053 to F-062 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md",
Section 2.10; the readers' reasons are quoted in "project-management/src/18-TESTS/MANUAL/US010-MANUAL-TESTING.md".
**Update 22/11/2026:** Sam reviewed the reader sessions 22/11/2026 (ruling 2), and LEGIBLE-02
passes at the second re-walk; the per-title decision below is what remains.
**Blocked by / Action:** Sam reviews the reader sessions first (LEGIBLE-02). For each frozen title
he accepts as flagged, he decides whether it stands as frozen history or the board gains another
way to show it; nothing under `archive/` is edited by hand. No map or story claims this entry.

---

## 21/11/2026 — only `main` is protected, and the merge-only settings no gate re-reads

**Type:** Active gap
**Summary:** US010's security audit, 21/11/2026, findings 2, 6 and 7:

- **Only `main` is protected.** A red or weakened tip can be pushed directly to `testing`,
  `dev` or `staging`, hooks can be skipped, and a commit can edit the workflow or
  `SELF_TESTS` that judges it.
- **The settings live outside the tree.** The merge-only settings Sam set on 21/11/2026 (squash
  and rebase off; ruleset `20221742` merge-only with strict checks) are not in the repository,
  and no gate re-reads them. A settings change would silently re-open the squash lock on
  `pm-board.sh --check`.
- **One check stands in the way of a squash.** A squashed archive move pushed directly to an
  unprotected branch is stopped only by CI's `--check`.
- **One effect is unmeasured.** Whether `allow_rebase_merge=false` hides "Update with rebase"
  has not been measured.

The admin bypass actor (RepositoryRole 5, `always`) is accepted by Sam (R7-3) and is not part
of this entry. Finding F-025 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it, and every option is Sam's because each touches
GitHub settings. One option is a scheduled, read-only settings check running the `gh api`
read-back in `project-management/docs/git/PR-AND-REQUIRED-CHECKS.md`. The other is a recorded
decision that the unprotected branches stay unprotected. No map or story claims this entry.

---

## 21/11/2026 — three things US010 shipped that nothing measures

**Type:** Active gap
**Summary:** Three things, from US010's security audit findings 11 and 15:

1. **actionlint has never run.** It was not run in any of US010's rounds: it is not installed
   here, and no `code/src/scripts/**` script runs it. The workflow edits of rounds 6 to 9 are
   unmeasured by it.
2. **The Copier version is unnamed.** CI's `[3/4]` calls an unpinned
   `uvx --offline --from copier` (`.github/scripts/shipped-ai.sh:35`) and prints no version.
3. **A task count has no gate.** The quickstart's "the four at the bottom of `copier.yml`"
   counts tasks. That is true at `7d54df26` (`copier.yml:1138`, `:1188`, `:1195`, `:1199`),
   but nothing holds it (the TM-13 residual).

Findings F-030 and F-031 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Print `copier --version` in `[3/4]`. Add an
actionlint leg, or record why there is none. Name the tasks rather than count them, as the
seed-count sites now do. No map or story claims this entry.

---

## 21/11/2026 — the test record cannot see a Bash-only story's suite

**Type:** Active gap
**Summary:** `code/src/scripts/tests/test-record.sh` and `code/src/scripts/audits/story-markers.sh`
read only pytest, Bruno, axe and coverage artefacts. A story whose proof is gate self-tests and
probe runners therefore generates an empty table, and its record is hand-written in the free
sections. US009 was the first such story (its F-029 named a second Bash-only story as this
entry's trigger), and US010 is the second: its record lists 0 attributed tests against nine
self-tests, `pm-boards.sh`, `template-hooks.sh` and `hook-arming.sh`. Finding F-033 in "project-management/src/20-FINDINGS/archive/FINDING-US010-SEEDED-REGISTER-INDEXES-21-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Teach the generator a Bash probe-report format (each
runner already prints a pass/fail summary), or record Bash suites as out of its scope in
`code/docs/TESTING.md`. No map or story claims this entry.

---

## 22/11/2026 — `cookie-preview-fixture.sh` cannot run against a ref at or after v7.10.0

**Type:** Active gap
**Summary:** The 7.10.0 release switched US008's cutover notice on: `copier.yml` now keys it
`version: v7.10.0` and runs `.copier/migrations/v7.10.0-host-only-cookies.sh` with no
`when: false`. `code/src/scripts/tests/cookie-preview-fixture.sh` (template-only) still assumes
the pending entry. `make_fixture_release()` (`:266`) looks for a `- command:` line naming
`host-only-cookies` followed by `when: false`, and stops with "no 'when: false'" when it finds
none. So `release-crossing` and `subsequent-update` fail against `v7.10.0` or later, and
`pending-key` (`:49`) asserts a state that no longer exists. The case table in
`code/src/scripts/tests/CONTEXT.md` (`pending-key`, `release-crossing`, `subsequent-update`
rows) still describes the pending state. The fixture still proves the preview against the US008
commit, which is the proof `CHANGELOG.md` 7.10.0 cites. Found by the independent review of the
7.10.0 release, 22/11/2026.
**Blocked by / Action:** Nothing blocks it. Either teach the fixture to detect an
already-activated entry and report those three cases as unmeasured (exit 3, "proved at a
pre-v7.10.0 ref"), or document that it runs only with a pre-release `--story-ref` and update the
CONTEXT.md case table to match. No map or story claims this entry.

---

## 23/11/2026 — the story-plan template gives a `hosts-story-add.sh` form that exits 1

**Type:** Active gap
**Summary:** `project-management/src/17-STORY-PLANS/00-STORY-PLAN-US000-TEMPLATE.md:503` and
`:707` give `bash code/src/scripts/development/hosts-story-add.sh us###`. The script accepts only
a numeric story number and exits 1 on anything else ("Story number must be numeric",
`hosts-story-add.sh:26`). `how-to/workflows/02-worktree-setup/STEPS.md:79` has the working numeric
form. The template's form was copied into the US006, US007 and US010 plans (the US012, US013 and US014 plans have the numeric form), so a
plan written from the template gives its builder a command that fails. Still the case on
23/11/2026. Finding F-007 in "project-management/src/20-FINDINGS/archive/FINDING-US012-SEED-PRESENCE-GATE-22-11-2026.md".
**Blocked by / Action:** Nothing blocks it. Correct the two template lines to
`hosts-story-add.sh ###` at the next `17-story-plans` pass. Filed plans stay as written. No map
or story claims this entry.

---

## 23/11/2026 — the pre-PR hook calls two audits without the arguments they require

✅ CLOSED 08/12/2026 — both named in `_INTEGRITY_SKIP` with their owners (`lefthook.yml`,
`audit-template.yml`), on Sam's ruling of 08/12/2026. Record:
"project-management/src/21-BUGS/BUG-PRE-PR-HOOK-AUDITS-RUN-WITHOUT-ARGUMENTS-23-11-2026.md".

**Type:** Active gap
**Summary:** `.claude/hooks/lib/check-audits.sh` runs every integrity check in `.github/scripts/`
as `bash "$script"` with no arguments (`:200`), excluding only the scripts named in
`_INTEGRITY_SKIP`. `.github/scripts/register-index-routes.sh` needs `ROOT...` and
`.github/scripts/template-integrity.sh` needs `--pre-commit`, `--pre-push` or `--self-tests`, so
both exit 2 with their usage line and the gate reports them as failed, not as unrun. Every PR through
`.claude/hooks/pre-pr-check.sh` is therefore blocked whatever the branch holds. Found by US012's
final QA pass, 23/11/2026; neither the hook nor either script is changed on that branch.
**Blocked by / Action:** Nothing blocks it. Name both in `_INTEGRITY_SKIP` with the owner that runs
them with their arguments, as `shipped-artefacts.sh` already is (the guard then checks that owner
still invokes them), or give the leg the arguments. No map or story claims this entry.

## 23/11/2026 — four US013 deferrals no slice owns

**Type:** Active gap
**Summary:** US013's closeout deferred these, and no story or uncut slice of any feature map
owns them — the one fitting slice, `S-04` of `MAP-RULE-OWNERSHIP`, took the three that concern
09's workflow shape (`DEFERRED.md`, the US013 entry). Recorded from
"project-management/src/20-FINDINGS/archive/FINDING-US013-LOG-DEBUG-WORKFLOW-SEAM-23-11-2026.md"
(<%DEVELOPER_NAME%>'s routing, 23/11/2026).

- **GlitchTip and Loki literals outside US013's six files.** Re-measured 23/11/2026 at `79a22cb7`,
  case-insensitive, outside the 09 folder's four files, the `code/src/logs/` pair and
  `project-management/src/`: **53 lines, 69 occurrences, 20 files** (the story's "about 58 lines in
  21 files" does not reproduce; F-016). Occurrences by file: `code/docs/logging/DJANGO-LOGGING.md`
  9; `.copier/README.md` 6; `code/docs/security/AUDIT-TRAIL.md` 6;
  `code/docs/architecture/PROVIDER-NEUTRALITY.md` 5; `code/workflows/CONTEXT.md` 5;
  `code/docs/BACKEND-CODING-PRINCIPLES.md` 4; `code/docs/logging/FRONTEND-LOGGING.md` 4;
  `code/docs/logging/HEALTH-CONTRACT.md` 4; `code/docs/performance/API-AND-MONITORING.md` 4;
  `copier.yml` 4; `how-to/src/SERVER-ARCHITECTURE/NIXOS-HANDOFF.md` 3; `code/CONTEXT.md` 2;
  `code/docs/PERFORMANCE.md` 2; `how-to/src/TEMPLATE-GUIDE/05-ANSWERS.md` 2;
  `how-to/src/TEMPLATE-GUIDE/13-DEPLOYMENT.md` 2; `how-to/src/TEMPLATE-TOKENS.md` 2; `RELEASES.md`
  2; `code/docs/FRONTEND-CODING-PRINCIPLES.md` 1; `code/docs/logging/CLOUDINARY.md` 1;
  `code/docs/security/MONITORING-AND-INCIDENT.md` 1. The `copier.yml`, `TEMPLATE-TOKENS.md` and
  `05-ANSWERS.md` hits name the answers themselves and `RELEASES.md` is history, so not every hit is
  a defect; each is triaged at the pass that takes them (F-016)
- **Two "proven alternates" lists still name Alloy as a log destination.**
  `code/docs/logging/OBSERVABILITY.md` "Proven alternates: Vector · Fluent Bit · Alloy · CloudWatch
  Logs" (`:104` at `79a22cb7`, cited `:100` in the plan) and `how-to/src/PLATFORM-PROVIDERS.md`
  _Logs_ row (`:38`). Alloy is a shipper, the reason Q16/Q18 dropped it from `LOG_AGGREGATOR`'s help
  (11-qa round 4, Q17)
- **`LOG_AGGREGATOR` offers pure shippers, so five rendered sentences are false.**
  `TEMPLATE-TOKENS.md` defines the token as where logs are "shipped and queried", but `copier.yml`
  offers Vector and Fluent Bit. On a Fluent Bit render: 09 `STEPS.md` "query `<%LOG_AGGREGATOR%>`
  next" (Step 3), "no frontend log stream in" and "the Django exception in" (Step 4);
  `code/src/logs/CONTEXT.md` "captures and ships to"; `code/src/logs/CLAUDE.md` "Grafana Alloy →".
  Narrow the answer list or reword the five sites; a decision, not an edit. US014 edits the two
  `code/src/logs/` files and reads this row before touching those lines (F-003)
- **The "Prometheus + Grafana dashboards" cell** in 09 `CONTEXT.md`'s matrix stays literal under the
  marker (N-012, Q11). A candidate for `<%OBSERVABILITY_STACK%>`, which is cell-shaped and would
  fit; a later decision

**Blocked by / Action:** Nothing blocks them. Each needs a feature map to claim it; the first three
are one provider-neutrality slice in waiting. No map or story claims this entry.

---

## 23/11/2026 — `doc-references.sh` does not test a `bash <path>` token for a template-only citation

**Type:** Active gap
**Summary:** `code/src/scripts/audits/doc-references.sh` flags a bare backticked path to a
copier-excluded file as a `[template-only citation]`, but not the same path written as a
backticked command, `bash <path>`. Proof, in a `git archive HEAD` scratch copy at `5b622651`:
`code/src/scripts/tests/CONTEXT.md:215` opened with the unmarked `bash` form of the excluded
`graph-update.sh` suite and `--path` on that file reported "Clean"; with the token cut to the bare
path, the same run reported `code/src/scripts/tests/CONTEXT.md:215 [template-only citation]`. So a
shipped guide can promise a generated project a command whose script never travels, and the gate
stays green. Found by US013's QA pass (Q9); that line now carries the marker by hand.
**Blocked by / Action:** Nothing blocks it. Extract the path operand of a backticked `bash <path>`
(and `sh`, `./<path>`) token and test it as the bare path is tested, with a fixture that fails
without the fix. No map or story claims this entry.

---

## 23/11/2026 — two graphify-hook defects left open by the hung-run fix

**Type:** Active gap
**Summary:** The `bugfix` run behind
"project-management/src/21-BUGS/archive/BUG-US013-GRAPHIFY-HOOK-HUNG-RUN-SILENT-23-11-2026.md" closed
its Medium and two Lows; its second, independent QA pass found two further Lows in
`.claude/hooks/graph-update.sh`, recorded rather than fixed (<%DEVELOPER_NAME%>, 23/11/2026;
findings F-018 and F-019 of the US013 record). Neither can report `ok` for a run that did not
finish, which is the defect the fix exists for.

- **graphify can forge the timeout marker.** The reader takes a penultimate line
  `timeout=<digits>` as the bound having fired without checking the exit code beside it. A
  graphify whose own output ends `timeout=30`, exiting 1, is reported "timed out after 30 s",
  and a refusal printed in the same run is masked. Still unmeasured, never `ok`. Smallest fix:
  accept the marker only when the trailer is `exit=124` or `exit=137`, with a probe for each case
- **The `mktemp`-failure branch writes `graphify.last` in place.** Every other outcome lands by
  rename; this one truncates and rewrites, so a reader landing in that instant reads no outcome
  and reports "no graphify update recorded yet" for one call, against the header's single-rename
  claim. Smallest fix: write a sibling path and rename it, or say so in the header

**Blocked by / Action:** Nothing blocks them. One small `bugfix` pass on the hook, red probes
first. No map or story claims this entry.

---

## 23/11/2026 — the graphify notice can repeat where it should be said once

**Type:** Active gap
**Summary:** `.claude/hooks/graph-update.sh` reports a graphify state change once by keeping the
last state in `.code-review-graph/.graphify-notice`. Two paths repeat it. Both are noise only: no
outcome is misreported. Recorded from findings F-028 and F-029 of
"project-management/src/20-FINDINGS/archive/FINDING-US013-LOG-DEBUG-WORKFLOW-SEAM-23-11-2026.md", which
gave neither a register home before this entry.

- **A read-only state directory (QA 8).** The state is written with its error discarded, so where
  `.code-review-graph/` is not writable the previous state always reads empty and the same
  unmeasured notice is emitted on every Edit, Write and Bash call. Found by the hostile QA pass over
  US013's graphify change and deferred at `933df1e8` as unusual host state. Smallest fix: detect an
  unwritable state directory once and say so, or fall back to a per-session path, with a probe that
  makes the directory read-only
- **Two hooks at once (review n3, Nit).** Two hook runs firing together can both read the previous
  state and both emit the same notice; the untracked-file notice already behaves so. `5b622651`'s
  subject names n1-n4 but its body acts on n1, n2 and n4 only. Smallest fix: read and write the
  state under the hook's existing lock, or accept the duplicate in the header

**Blocked by / Action:** Nothing blocks them. One small `bugfix` pass on the hook, red probes in
`code/src/scripts/tests/graph-update.sh` first. No map or story claims this entry.

---

## 23/11/2026 — `test-writer` and `qa-tester` fork when loaded inside a dispatched agent

**Type:** Active gap
**Summary:** Both are task skills that fork. Loaded inside an agent a session has already
dispatched to do that skill's job, each started a second agent instead of guiding the first:
`test-writer` returned only a request for a brief, so the dispatched test-writer worked without the
skill (US013's `bugfix` red loop 2); `qa-tester` ran a walk of its own that marked GRAPH-06 `Pass`
and missed the `README.md`:246 reason the dispatched walker caught. The dispatch's independence held
only because each agent ignored its fork's result. Recorded from findings F-036 and F-037 of
"project-management/src/20-FINDINGS/archive/FINDING-US013-LOG-DEBUG-WORKFLOW-SEAM-23-11-2026.md"
(<%DEVELOPER_NAME%>'s routing, 23/11/2026).
**Blocked by / Action:** Nothing blocks it. Through skill authoring
(`how-to/docs/SKILL-AUTHORING.md`): an inline entry point for an agent already dispatched for the
skill's job, or a rule that a dispatch names the skill's procedure rather than loading the skill.
Until then a dispatch brief says not to load the forking skill. No map or story claims this entry.

---

## 24/11/2026 — `test-record.sh` has no regression probe, so two of its US014 fixes are pinned by nothing

**Type:** Active gap
**Summary:** US014 fixed two defects in `code/src/scripts/tests/test-record.sh`'s inline Python:
escaped pipes split a table cell (`1d35ae29`) and the written record was not Prettier-stable
(`2a849997`). Both merged into `dev` at `94db8f02` with only a red-then-green reproduction
command. The generator's Python is a heredoc that nothing can import, and no probe script for
`test-record.sh` exists. So a regression would surface only as a failing lint or format on the
next story's regenerated record. Recorded at `23-pr-and-review` Step 6 from section 7 of
"project-management/src/21-BUGS/BUG-US014-TEST-RECORD-ESCAPED-PIPE-SPLITS-CELL-24-11-2026.md" and
"project-management/src/21-BUGS/BUG-US014-TEST-RECORD-OUTPUT-NOT-PRETTIER-STABLE-24-11-2026.md".
Both records are `Fixed`, not `Verified`.
**Blocked by / Action:** Nothing blocks it. Add a `pm-boards.sh`-style probe that runs the
generator against a fixture `--reports` directory holding an escaped pipe and RST markup, then
format-checks and lints the result. Moving the heredoc into an importable module is the larger
alternative, and it would make both defects unit-testable. No map or story claims this entry.

## 08/12/2026 — dependency audits leave five surfaces unscanned, and the local cargo-deny is unpinned

**Type:** Active gap
**Summary:** The 08/12/2026 dependency sweep made all six legs of
`code/src/scripts/dependencies/audit.sh` clean on `dev`, but its CI-parity pass found what no
audit reads. (1) **Docker base images**: no image or OS-package CVE scan exists; images are
pinned by tag, not digest (`python:3.14-slim` ×4, `postgres:18`, `valkey/valkey:8`,
`nginx:mainline`), and the `apt-get install` packages in `Dockerfile.prod`/`.staging` are
unpinned. (2) **GitHub Actions**: SHA-pinned, but nothing checks them for advisories or updates.
(3) **maturin**: `code/src/rust/crates/nativecore/pyproject.toml` declares it, installed by
`uv tool install`, in no lockfile. (4) **Mobile native dependencies**: CocoaPods and Gradle
exist only after prebuild. (5) **Host binaries** (Opengrep, Playwright browsers, node, pnpm,
uv): pinned, never scanned. Separately, local `audit.sh` runs whatever `cargo-deny` is on PATH
(0.22.2 on this host) while CI pins 0.20.2 (`code/src/rust/.cargo-deny-version`), so a local
Rust verdict is not guaranteed to match CI's; `claude.yml`'s per-PR security gate also has no
Rust leg. The scheduled `audit-deps.yml` sweep audits `main` only, so it stays red (issue #14)
until the fix reaches `main` through the promotion chain.
**Blocked by / Action:** Nothing blocks it. Chart through `wayfinder` before cutting (house
rule): an image-scan leg, an Actions update/advisory check, a cargo-deny version guard in
`need_tool`, and a Rust leg in the per-PR gate. No map or story claims this entry.

---

## 10/12/2026 — the PR gate's remaining run time, three speed-ups not yet charted

**Type:** Active gap
**Summary:** `doc-references.sh` went from 471 s to 55 s
("project-management/src/21-BUGS/BUG-DOC-REFERENCES-FULL-RUN-SLOW-10-12-2026.md"). Three more
cuts were measured on 24/11/2026 and none is built:
(1) **The pre-PR audits leg runs serially.** `.claude/hooks/lib/check-audits.sh` runs one audit
at a time. Running them in parallel was estimated at ~145 → ~55 s once the port above landed.
(2) **`code/src/scripts/tests/graph-update.sh` at pre-push** spends 127 s of its 131 s in sleeping stubs.
(3) **`pre_commit()` in `.github/scripts/template-integrity.sh`** runs its detectors serially, 14 s,
an estimated ~7 s if run in parallel. Each estimate dates from 24/11/2026 and needs re-measuring.
Scoping `doc-references.sh` to changed files was rejected: a rename breaks citations in untouched files.
**Blocked by / Action:** Nothing blocks it. Chart through `wayfinder` before cutting (house
rule: map first, then cut). A parallel leg has to keep each audit's output whole and its exit
status attributed. No map or story claims this entry.

---

## 11/12/2026 — Codex drops the ancestor instruction chain under this repository's permission profile

**Type:** Active gap (defect)
**Summary:** `.codex/config.toml` sets `default_permissions = "workspace-no-env"`, whose filesystem
table holds the deny globs that keep live `.env` files unreadable (`.claude/CLAUDE.md` Section 6).
Under Codex 0.176.0 that profile makes Codex load **only the working directory's own instruction
file**. Started anywhere below the root, it drops the root `AGENTS.md` and every intermediate
`CLAUDE.md` fallback, so a session in `project-management/` sees only
`project-management/CLAUDE.md` and never the shared rules. This was bisected in scratch: the same
profile without a deny glob loads the full chain, and one dummy deny glob is enough to drop it.
Measured with `codex debug prompt-input`, which makes no model call, on 11/12/2026
(`research/AI-HOST-CONFIG-CONVENTIONS.md` → _Corrections_). Not yet confirmed in a live session.
The env read-deny must not be weakened to fix it: the deny is the non-negotiable, and the
instruction chain is what is broken.
**Blocked by / Action:** Nothing blocks it. Fix through `bugfix` when Sam asks: confirm it in a
live session, then find a profile shape that keeps the deny and the chain. **Re-measured 02/01/2027:**
still present on Codex 0.180.0, and `https://github.com/openai/codex/issues/54110` looks like the same
fault, open with no fix announced. Until then, start Codex at the repository root.
`MAP-INSTRUCTION-DELIVERY` S-02 carries a note, because its Codex leg cannot pass until the
chain loads. No map or story claims this entry.

---

## 11/12/2026 — a web-only render ships a `pnpm-lock.yaml` with an importer for the absent mobile tree

**Type:** Active gap
**Summary:** `pnpm-lock.yaml:225` lists the `code/src/mobile` importer, and Copier excludes the
tree but not its lock entry, so every default-answer project carries an importer for a directory it
does not have. pnpm 12 tolerates it; `bun pm migrate` refuses it (`InvalidLockfile`) and a plain
`bun install` then re-resolves silently with exit 0 (MAP-BUN-TOPOLOGY tracer run 1, 11/12/2026).
**Blocked by / Action:** MAP-BUN-TOPOLOGY S-01 deletes `pnpm-lock.yaml` and decides how the shipped
lock is produced per render (N-020); until then the defect stands. No map claims it yet.

---

## 11/12/2026 — `dependency-drift.sh` reports "no drift" when it cannot parse `package.json`

**Type:** Active gap
**Summary:** In a `copier update` preview whose `package.json` came out conflict-marked, the audit
read the incoming side without `package.json` and printed "No dependency drift" — while the
`packageManager` pin was changing (MAP-BUN-TOPOLOGY tracer run 1, N-010, 11/12/2026). An unreadable
manifest reported as clean is the false clean `code/docs/GATE-REPORTING.md` forbids, and it affects
every preview `template-update.sh` runs today, not only a Bun swap.
**Blocked by / Action:** Nothing blocks it. Fix through `bugfix`: an unparseable manifest reports
could-not-read and a non-zero exit. MAP-BUN-TOPOLOGY N-022 also needs it. No map claims it.

---

## 11/12/2026 — `check-security.sh`'s severity grep matches nothing on pnpm 12

**Type:** Active gap
**Summary:** `.claude/hooks/lib/check-security.sh:50` greps `[0-9]+ (low|moderate|high|critical)
severity`, which matches **0** lines of pnpm 12.18's audit output (`Severity: 1 low | 6 moderate |
1 high`) and of Bun's (MAP-BUN-TOPOLOGY tracer run 1, N-006, 11/12/2026). The leg fails only because
pnpm exits 1 on findings, so the grep is dead code and the leg's stated mechanism is not the one
working.
**Blocked by / Action:** Nothing blocks it. Fix through `bugfix`: gate on the exit code and parse
structured output, or remove the grep. MAP-BUN-TOPOLOGY N-026 re-points the gate later. No map
claims it.

---

## 11/12/2026 — the `v7.7.0-pm-boards` migration ran twice in one update

**Type:** Active gap
**Summary:** Updating a real v7.5.0 project to a tagged spike v8.0.0 with Copier 9.19.1
(MAP-BUN-TOPOLOGY tracer run 2, N-010, 11/12/2026), the `v7.7.0-pm-boards` migration ran twice in
the one update. The cause is not known: a duplicated `_migrations` entry, a `when:` that matches both
stages, or Copier re-running the before and after passes. A migration that is not idempotent would
act twice on a real project.
**Blocked by / Action:** Nothing blocks it. Diagnose through `bugfix` against a pinned Copier, with
`copier.yml`'s `_migrations` block and the stage conditions read first. No map claims it.
**Re-measured 21/12/2026 (MAP-DESIGN-HANDOFF N-010):** the cause is in the template, not Copier.
`copier.yml:1057-1068` declares the script twice on purpose, keyed v7.7.0 and v7.8.0, and Copier
runs a migration whose key is above the old version and at or below the new, so an update crossing
both runs it twice. The comment states every step is idempotent. Closing this entry is workflow
`22`'s.

---

## 11/12/2026 — the forge migration has no map

**Type:** Planned feature
**Summary:** The move off GitHub (Forgejo is the named target, `MAP-RULE-OWNERSHIP.md`) touches
44 workflows (measured 30/12/2026; this entry said 37, the count at 20/09/2026) and GitHub-specific
required-check semantics, and no map holds it. MAP-NATIVE-MOBILE-SURFACE N-005 (Sam, 11/12/2026)
settled that it is charted as its own `MAP-FORGE-MIGRATION`. **Native mobile no longer waits on it**
(Sam, 30/12/2026): Forgejo is a while off, so that map's standing preference 3 became a portability
rule. MAP-FRAMEWORK-NEUTRAL-FOUNDATION F-08 still cites this migration.
**Input for the map:** Forgejo Runner has no official macOS support — it is tested on Linux only
(read 30/12/2026) — so the iOS job needs its own answer at the move.
**Blocked by / Action:** Nothing blocks the charting. Chart `MAP-FORGE-MIGRATION` through
`wayfinder` after the P16 resolve pass; that map claims this entry and removes it.

---

## 11/12/2026 — the orphan audit cannot see `code/src/`

**Type:** Active gap
**Summary:** `template-orphans.sh` scans `project-management/src/` alone (`SCAN_ROOTS`). A
`/prototype` run for MAP-NATIVE-MOBILE-SURFACE N-001 (11/12/2026, Copier 9.19.1) updated a
mobile-true project to a template that retires the surface: the project's own
`code/src/mobile/app/profile.tsx` was left behind and `template-update.sh` reported "No orphans
predicted". Every optional surface (`mobile/`, `rust/`, `rust/crates/desktop/`) and any future
retired or renamed tree under `code/src/` has the same blind spot. The same run showed a
**modified** template file is deleted silently, with no conflict or `.rej`.
**Blocked by / Action:** MAP-NATIVE-MOBILE-SURFACE S-01 was to extend the scan to the trees it
retired; it dissolved on 26/12/2026 (the React Native tree is kept, so nothing is retired), and
this entry now holds the whole case. Chart through `wayfinder` before cutting. No map claims it.

---

## 13/12/2026 — a freshly generated project fails its own gates, and generation needs perl

**Type:** Active gap
**Summary:** The MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-011 and N-012 tracers (13/12/2026, Copier
9.19.1, each re-run by an independent verifier) measured four defects in today's default
generation. **`doc-references.sh` is red at HEAD**, in the template and in a fresh render:
`code/src/scripts/tests/pm-boards.sh:63` and `:606` cite `../17-STORY-PLANS/`, and
`project-management/src/00-ASSETS/scripts/pm-lib.sh:296` is an instance citation (fe9f423e); a
fresh render adds four citations of the gitignored `code/src/scripts/tests/reports/`. **A fresh
render fails markdownlint and Prettier** (224 errors over 32 files; 36 files) though the
unrendered template is clean: 200 MD060 where a rendered token un-aligns a padded table (e.g.
`.copier/VERSION-HISTORY.md` aligned on `<%DATE%>`), 24 MD012 where a false conditional block
leaves blank lines. **Generation hard-requires perl** (the `perl -0777` pyproject task), against
N-009's "Copier and git only". **The `uv lock` task prints `uv not found`** whenever `uv lock`
fails, uv installed or not (`A && B || C`).
**Blocked by / Action:** Nothing blocks. Fix in a story of its own; a regression probe that renders
the template and runs the docs gates over the result would keep it fixed. No map claims it.

---

## 13/12/2026 — two Claude guard hooks fail open without python3

**Type:** Active gap
**Summary:** `.claude/hooks/pre-pr-check.sh:32` and `template-docs-readonly.sh` parse the hook's
JSON with `python3`. With python3 absent each exits 0 with no output and blocks nothing — the PR
gate and the `TEMPLATE-GUIDE` read-only guard both fail open (MAP-FRAMEWORK-NEUTRAL-FOUNDATION
N-011, verifier re-run, 13/12/2026). `post-pr-comment.sh` also calls python3. A guard that cannot
look must block, not pass (`code/docs/GATE-REPORTING.md`). `context-threshold-handoff.sh` likewise
exits 0 silently without `jq`.
**Blocked by / Action:** Nothing blocks a shell fix now (fail closed when the parser is missing).
MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-052 later moves the hooks behind the fail-closed
hook launcher, which does not exist yet; this entry is the interim defect. No map claims it.

---

## 13/12/2026 — the project MCP config fetches three servers unpinned, and mcp-mermaid cannot render on NixOS

**Type:** Active gap
**Summary:** `.mcp.json` (lines 14, 19, 26) and `.codex/config.toml` (lines 53, 58, 71) launch
context7 and mcp-mermaid (and, until 22/12/2026, perplexity) with `npx -y` and no version, so every session fetches
whatever is latest — a supply-chain exposure no age gate or lock covers. On NixOS the mcp-mermaid
route also fails: its Playwright 1.66 downloads its own Chromium, which lacks `libglib-2.0`,
`libnss3`, `libX11` and more, so rendering fails on Node and on Bun alike (MAP-BUN-TOPOLOGY tracer
run 3, N-012 local half, re-run by an independent skeptic, 13/12/2026). It works in Claude on the
maintainer's machine only because a user-level install pinned to the nixpkgs Playwright browser
bundle shadows the project entry; Codex has no such override, and a generated project on NixOS
inherits the broken route.
**Blocked by / Action:** Nothing blocks. Pin each server's version in both files (held in step by
`audits/mcp-parity.sh`) and document the NixOS browser route — point Playwright at a provided
browser bundle rather than letting it download one. MAP-BUN-TOPOLOGY S-02's "no unpinned `bunx`
fetch" acceptance covers the launcher after a Bun switch; this entry holds today's `npx` launches
and the NixOS rendering failure. No map claims it.

---

## 14/12/2026 — the pre-PR gate checks the session's checkout, not the PR's branch, and fires on text

**Type:** Active gap
**Summary:** Two defects in how the `PreToolUse` hook (`.claude/settings.json`) reaches
`.claude/hooks/pre-pr-check.sh`. **Wrong tree:** the hook finds the script through
`git rev-parse --show-toplevel` in the hook's working directory — the session's checkout — and the
script takes `PROJECT_ROOT` from its own location (`:45-46`) and the branch and commit from there
(`:124-125`). A PR raised for a worktree's branch (a leading `cd <worktree>`, or `--head <branch>`
from the main checkout) is gated against whatever the main checkout has checked out; the PR's own
branch is never examined, and the report names the wrong branch. Found by reading, not exercised.
Worktrees are the documented route for parallel stories (`how-to/workflows/02-worktree-setup/`),
so this is the normal path. **False trigger:** the fast-path guard (`:35`) greps the whole command
string for the PR-create pattern, so any command merely containing that text — a heredoc writing
this very entry, on 14/12/2026 — runs the full gate (it built and started the test stack) and is
blocked.
**Blocked by / Action:** Nothing blocks. Resolve the root from the command itself (a leading `cd`,
`git -C`, or `--head` mapped to its worktree via `git worktree list`) and fail closed with a message
when it cannot be resolved; match the PR-create command only in command position (first word of a
pipeline segment), not inside quoted or heredoc text. A probe raising a dry-run PR from a worktree,
and one echoing the pattern inside a heredoc, would pin both fixes. No map claims it.

---

## 14/12/2026 — `shipped-readme.sh` counts a directory holding only ignored files as shipping source

**Type:** Active gap
**Summary:** Check 12 (`.github/scripts/shipped-readme.sh:346-348`) globs `code/src/*/` on disk and
skips a directory only when `is_generated` (`:155-157`) says `git check-ignore` matches it. A
directory whose **contents** are ignored, but not the directory itself, passes that test, so it is
treated as shipping source and must appear in `.copier/README.md`'s Project Tree. Measured
14/12/2026: after switching from a branch carrying the env move to one without it, `code/src/env/`
stayed on disk holding only the gitignored live env files (`git check-ignore code/src/env` exits 1
with or without the trailing slash; `git status --ignored` lists it `!!`), and the pre-commit hook
blocked an unrelated map commit with "Project Tree omits source directory: code/src/env". The
script's own comment (`:145-150`) names this class — "whether the audit is red became a property of
the developer's disk rather than of the repository" — but the directory case slips past its fix.
**Blocked by / Action:** Nothing blocks. Treat a directory as shipping only when git tracks
something under it (`git ls-files -- "$d" | head -1` non-empty, outside copier's `_exclude`), keeping
`check-ignore` for files; a self-test case with a directory of ignored files only would pin it. No
map claims it.

---

## 14/12/2026 — an AI tracer cannot bring a scratch test stack up through `server.sh`

**Type:** Active gap
**Summary:** `code/src/scripts/tests/server.sh:29,123` requires the live test env file
(`code/src/env/` plus the test name) and dies without it; it has no fallback to the `.example` twin
and no `--env-file` override. In a `git archive` scratch copy that file is absent by design, and
creating it is denied: the `.claude/settings.json` deny rules match any shell command whose text
ends in or contains the live env filename, so even copying the `.example` twin into place inside a
throwaway directory is refused (MAP-MUTATION-TESTING N-015 tracer and its skeptic, 14/12/2026). The
tracers ran their stacks on the compose file's own fake defaults through a spike script instead,
so the project's script — the one every dev operation must go through (`.claude/CLAUDE.md`
Section 6) — was bypassed for exactly the runs meant to prove it. The deny rules are working as
intended; the script is what leaves no compliant route.
**Blocked by / Action:** Nothing blocks. Give `server.sh` (and its siblings that read the same
file) a fallback to the `.example` twin when the live file is absent, as `.claude/hooks/pre-pr-check.sh:98-101`
already does, reporting which file it used; the deny rules stay as they are. No map claims it.

---

## 17/12/2026 — the first page added to `OVERFLOW_PAGES` breaks e2e collection

**Type:** Active gap
**Summary:** `code/src/django/tests/e2e/test_e2e_marketing_overflow.py:52-53` builds a test id with
`viewport['width']`, but the `VIEWPORTS` values it is given are `Viewport` dataclass instances
(`code/src/django/tests/e2e/browser_types.py:44`). The table ships empty, so nothing fails here and
all 6 e2e tests skip; a project that adds a row the way the file's own comment shows gets
`TypeError: 'Viewport' object is not subscriptable` and pytest exits 2 at collection (reproduced
twice in scratch, MAP-MUTATION-TESTING N-051 tracer and its skeptic, 17/12/2026). Line 76 also
passes the dataclass straight to `set_viewport_size`, which expects the mapping
`Viewport.to_playwright()` returns.
**Blocked by / Action:** Nothing blocks. Read `viewport.width`, pass `viewport.to_playwright()`, and
correct the `dict[str, int]` annotations; a self-test that collects the module with one row would
pin it. No map claims it.

---

## 21/12/2026 — `export-pm-files.sh` hard-codes Chrome paths and carries a fourth token copy

**Type:** Active gap
**Summary:** `project-management/src/00-ASSETS/scripts/export-pm-files.sh` prints PDFs through
hard-coded Chrome or Chromium paths absent on NixOS (research `NATIVE-DESIGN-TIER-TOOLING.md`
N-001.7), and its inline CSS carries 18 literal hex colours (e.g. `:627`), in effect a fourth copy of
the design tokens. `00-ASSETS/scripts/CONTEXT.md:14`, `:43` also say it produces a delivery zip; it
produces a PDF (`:2`). Nothing in a script, workflow or CI job calls it (re-measured 21/12/2026).
**Blocked by / Action:** Nothing blocks. MAP-NATIVE-DESIGN-TIER N-014 (S-03) removes its `database`
and `user-flow` types; this entry holds its other types (stories, GDPR and the rest): find the
browser the way `render-slop.sh` does or print through `syntek design`, read colours from the token
layer, and correct the `CONTEXT.md` wording. MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-052 ports
`00-ASSETS/scripts/` to syntek-cli, so a fix may land as that port. No map claims it.

---

## 21/12/2026 — the human's `gh` token and SSH keys are in every agent's reach

**Type:** Active gap
**Summary:** Agents run as the same OS user as the developer, so `gh auth token --user Syntek-Studio`
returns the human's token and the SSH agent socket (`/run/user/1000/ssh-agent`, mode 600, owned by
that user) signs and pushes with every loaded key (re-measured 21/12/2026; research
`NATIVE-DESIGN-TIER-TOOLING.md` N-005.9). MAP-NATIVE-DESIGN-TIER N-017 makes design approval a
security-key signature with touch and PIN, which an agent cannot produce; everything else the token
and keys can do, an agent can.
**Blocked by / Action:** Nothing blocks; host and GitHub settings are Sam's call (`GAPS.md`
21/11/2026). Options: a separate `gh` profile or keyring for agent sessions, a fine-grained token
for agents, or keys loaded only on demand. No map claims it.

---

## 21/12/2026 — the design tier cannot compare a DB-IMPL ERD with the models, because no model exists

**Type:** Active gap
**Summary:** MAP-NATIVE-DESIGN-TIER F-01. The design tier's ERD source is the column and FK tables in the `04` stage files (N-009); comparing a shipped story's DB-IMPL record with the Django models or the migration state needs a model to compare with, and the template has none. The comparison **reports differences as information, never failing**: a design scopes and agrees the work, and the build may legitimately differ (Sam, 21/12/2026).
**Blocked by / Action:** Trigger: the first Django model lands in syntek-base (likely the `design_tokens` app, MAP-NATIVE-DESIGN-TIER N-010/N-029). syntek-cli's `design/` folder is Rust (N-030), so the check needs the migration state or a Python leg. No map claims it.

---

## 21/12/2026 — no gallery of the real django-components, because none exists

**Type:** Active gap
**Summary:** MAP-NATIVE-DESIGN-TIER F-02. A gallery of the real django-components is a code-layer surface outside the design tier's `04`-`08`; the design-side component sheet is S-03 there (N-014). The template ships zero components.
**Blocked by / Action:** Trigger: the first django-component ships (the same trigger as the 01/11/2026 entry on component rungs). No map claims it.

---

## 21/12/2026 — design apps over MCP wait for a need the CLI cannot meet

**Type:** Active gap
**Summary:** MAP-NATIVE-DESIGN-TIER F-07. VectorCraft (asset inspection, the palette check through `color.used`) or FigCraft (token-bound exploration) over their stdio MCP, confined to read and write roots, as a per-developer set-up and never a copier-written `.mcp.json` entry (N-019). The CLI route (N-008) needs no MCP today.
**Blocked by / Action:** Trigger: N-008's re-evaluation (VectorCraft 1.0 with a stable native format or token-bound fills; FigCraft once MAP-DESIGN-HANDOFF N-020 emits DTCG) or N-019 Q12's (an agent needs structured design reads the CLI cannot give), whichever fires first. No map claims it.

---

## 21/12/2026 — no check runs at the 360 px minimum width

**Type:** Active gap
**Summary:** `code/docs/responsive/BREAKPOINTS.md:36-55` makes 360 the smallest supported width, but the e2e suite tests 375/768/1280 (`code/src/django/tests/e2e/conftest.py:41-45`), `render-slop.sh` reuses 1280, and MAP-NATIVE-DESIGN-TIER N-027 keeps the design tier on the same set, so 360 to 374 px is never measured (re-measured 21/12/2026).
**Blocked by / Action:** Nothing blocks. Add 360 to the e2e viewport set, or record why 375 stands for it. No map claims it.

---

## 21/12/2026 — `how-to/src/` says `copier.yml` excludes nothing there

**Type:** Active gap
**Summary:** `how-to/src/CLAUDE.md:40` and `:65` and `how-to/src/CONTEXT.md:39` say `copier.yml`
excludes nothing in `how-to/src/`. That has been false since `STORE-LISTING.md` was gated on
`INCLUDE_MOBILE` (`copier.yml:266`), and MAP-DESIGN-HANDOFF N-012 (21/12/2026) adds a second gated
folder, the per-tool guide folder its S-02 will create under `how-to/src/`. Found by that node's
re-measure.
**Blocked by / Action:** Nothing blocks it. Correct the three lines; MAP-DESIGN-HANDOFF S-01 or S-02
touches the same files and may carry it. No map claims it.

---

## 21/12/2026 — `INCLUDE_CLICKUP`'s reason for defaulting true may not hold on Copier 9.19.1

**Type:** Active gap
**Summary:** `copier.yml:328-331` says defaulting `INCLUDE_CLICKUP` to false "would delete a working
workflow out of every existing project on its next `copier update`". On update Copier 9.19.1
renders the old copy from the old answers against the new template's exclude patterns
(`copier/_main.py:1418-1427`); an answer the old copy never recorded is undefined there, so falsy,
and `not INCLUDE_CLICKUP` would then exclude the workflow from both copies, deleting nothing.
Inference from the source, not measured (MAP-DESIGN-HANDOFF N-010 re-measure, 21/12/2026).
**Blocked by / Action:** Nothing blocks it. A generate-then-update probe against a pinned Copier
settles it; correct the comment either way. No map claims it.

---

## 22/12/2026 — Copier 9.19.1 cannot update a SHA-256 repository, so `shipped-ai` pins its fixtures to SHA-1

**Type:** Active gap
**Summary:** On a conflicted update Copier 9.19.1 stages the conflict with a 40-zero null object ID
(`copier/_main.py:1682`), which only a SHA-1 index accepts; a SHA-256 repository fails with
`fatal: malformed index info`. Any host whose `init.defaultObjectFormat` is `sha256` hit it in
`.github/scripts/shipped-ai.sh --self-test` (the `ungated-seed-task` case), and so will any
generated project kept in a SHA-256 repository on its first conflicted `copier update`. Upstream
fixed both halves on `master` — `e02798b27` (11/12/2026, updating SHA-256 repositories) and
`1fa8cf268` (#2963, 15/12/2026, the null object ID) — neither in a release yet. Interim:
`shipped-ai.py` sets `GIT_DEFAULT_HASH=sha1` for its fixture repositories (in `os.environ` and
plumbum's `local.env`, which copies the environment at import); the developer's own repositories
stay SHA-256. Workaround for a generated project: `how-to/src/TEMPLATE-GUIDE/15-TROUBLESHOOTING.md`.
**Blocked by / Action:** Blocked by a Copier release carrying #2963. Then raise the Copier floor
to it, remove the pin, run the fixtures under SHA-256 as well as SHA-1, and delete the
troubleshooting entry. No map claims it.

## 22/12/2026 — no document says migrations run once per release, and every container migrates at boot

**Type:** Active gap
**Summary:** Each `code/src/docker/django/entrypoint.*.sh` runs `migrate` at container start
(`entrypoint.prod.sh:6-7`), and its `exec "$@"` hook (`:12-18`), kept so a worker or one-off task
container can reuse the image, runs only after it — so every web replica, worker and scheduler
built from it migrates too, unserialised. No guide states that a migration runs once per
release and never per instance or from a worker (`code/docs/DATABASE.md`,
`code/docs/data-structures/SCHEMA-MIGRATIONS.md` and `MIGRATION-GATES.md` all assume a single
step). Found re-measuring MAP-REPLIT-SURFACE N-007 (22/12/2026); it binds every target — a
multi-replica OCI deploy (Azure Container Apps, Kubernetes) needs a release job, not boot-time
migration.
**Blocked by / Action:** Nothing blocks it. State the rule in `DATABASE.md`, give the image a
release mode (or a separate release command) so only that step migrates, and keep workers and
schedulers from migrating. No map claims it.

## 26/12/2026 — three documents say `_tasks` never run on update, and Copier runs them

**Type:** Active gap
**Summary:** `how-to/src/TEMPLATE-GUIDE/06-GENERATION.md:22` ("no `_tasks` at all") and its
`rm -rf .copier` row (`:210`), and the header of `.copier/migrations/v6.0.0-rename-feature-surfaces.sh`
(`:33-34`), say Copier runs no `_tasks` on update. Copier's documentation, `copier.yml:84-87` and
`:1117-1120`, `06-GENERATION.md:146` and `14-UPDATING.md:33-35` say it runs them on copy and update,
which is why the template copy-gates some tasks and leaves `uv lock` ungated. The same guide's
migrations table (`:200-211`) also omits v7.7.0, v7.8.0, `env-dir-move`, `split-18-tests` and
`shared-ai-symlinks`, and lists v6.0.0 as advisory where the script acts on directories and
citations. Found by MAP-BUN-TOPOLOGY's N-021 research (26/12/2026), which cleared its F-03.
**Blocked by / Action:** Nothing blocks it. Correct the three statements and the migrations table
(`06-GENERATION.md` is a protected template guide, edited as template work). No map claims it.

## 26/12/2026 — a Hive webhook waits for a deployed HTTP-serving package

**Type:** Active gap (event-triggered)
**Summary:** MAP-PM-TOOL-NEUTRAL-SYNC N-005 settled Hive's inbound path as a nightly CI poll that
opens one rolling bot PR, because Hive documents a closed trigger list with no delete or comment
trigger (v1 Webhook Object) and a fresh project has no deployed receiver. A webhook would cut the
delay from a night to seconds for action inserts and updates. It is deferred, not ruled out. When
built it implements the sync seam's Receiver interface (that map's N-003, later syntek-cli's
`pm/`) in whichever HTTP-serving package the project has, of any framework profile
(MAP-FRAMEWORK-NEUTRAL-FOUNDATION) — a plain Django view is only the Django profile's form of it
(`code/docs/api-design/WEBHOOKS.md:15-32`). The poll stays as the fallback for deletes, comments
and missed deliveries.
**Blocked by / Action:** **Trigger: the project has a deployed HTTP-serving package** (posture above
`development` on a web or API surface, `how-to/src/DEPLOYMENT-POSTURE.md`). Then decide
authenticity with security sign-off (that map's N-006): Hive signs nothing and offers only a static
`additionalHeaders` secret, which any workspace admin can read back through the GraphQL `webhooks`
query, so `WEBHOOKS.md`'s HMAC and signed-timestamp steps (`:105-133`) need a recorded exception or
an amendment, as does `.claude/skills/pm-tool-sync/SKILL.md:121`; re-fetching the action by ID
(`WEBHOOKS.md` step 6) stays. Webhook drift is detectable only with an admin credential. The
receiver also follows MAP-API-VERSIONING N-043 and N-080: a register row and adapter for the sender, and
an event that cannot be read is kept encrypted for 30 days by default. Not claimed by a map — it waits for its
trigger.

## 26/12/2026 — a lone small item has two routes into a story

**Type:** Active gap
**Summary:** `.claude/skills/wayfinder/SKILL.md:286-287` routes a single small gap "to
`02-story-creation`" rather than charting a map, and several entries here say "cut as a story
through `02-story-creation`". That workflow accepts only a resolved map's Slices row
(`project-management/workflows/02-story-creation/STEPS.md:28-41`, `CHECKLIST.md:21-22`), runs as a
batch per map, and fills the story's FLAGS from the slice manifest (`US000-TEMPLATE.md:36-37`).
`docs/planning/STORIES.md:90-91` adds a third source — a change after `Completed` is "cut as a new
story" — with no route named. Found re-measuring MAP-PM-TOOL-NEUTRAL-SYNC N-002 (26/12/2026), which
sends a new Hive item through a `REQ-###` and a map instead.
**Blocked by / Action:** Nothing blocks it. Decide whether `02-story-creation` gains a single-item
entry (and where its flags come from) or wayfinder and the register entries route a lone item
through a one-slice map; then align the three sites. No map claims it.

---

## 26/12/2026 — the Antislop slop lists claim MIT but their repository carries no licence

**Type:** Active gap
**Summary:** The Antislop paper (arXiv 2510.15061, CC BY 4.0) says its code and slop lists are MIT,
but its repository carries no licence file, so the lists are unlicensed and give facts only: no
adapted wording and no list text (`research/AI-SLOP-TELLS.md` Section 8). Handed off by
MAP-SLOP-GATING F-06 (route 5).
**Blocked by / Action:** Trigger: the repository gains a licence file, or its owner states one there.
Then re-check; if permissive, the lists may be adapted with a `README.md` Influences row in the
same change.

---

## 26/12/2026 — measured first-view timing gates wait for the first real page or screen

**Type:** Planned feature
**Summary:** Lighthouse, throttled-Playwright and platform-tracing gates for both moments (first
useful view, fully usable) on every surface are in scope (Sam, 26/12/2026), but nothing can be
measured yet: no `base.html`, no component, no mobile or desktop screen beyond the baseline. Until
then `code/docs/PERFORMANCE.md` rule 4's "enforced in CI" has no gate behind it. Handed off by
MAP-PERCEIVED-PERFORMANCE F-01 (route 5).
**Blocked by / Action:** Trigger: the first real page or screen exists. Then build the gate per
surface against the budgets the map settles.

---

## 26/12/2026 — field measurement of the two moments waits for a deployed surface

**Type:** Planned feature
**Summary:** Real-user Web Vitals and startup telemetry for the first useful view and the fully
usable moment, and the consent and PECR question they raise. Handed off by
MAP-PERCEIVED-PERFORMANCE F-02 (route 5).
**Blocked by / Action:** Trigger: a surface's posture leaves `development`
(`how-to/src/DEPLOYMENT-POSTURE.md`).

---

## 26/12/2026 — grill-with-docs routes decisions into story-plan sections that do not exist

**Type:** Active gap
**Summary:** `.claude/skills/grill-with-docs/SKILL.md:21` records a scope or requirement decision
in "the `### Requirements` / `### Open Questions` sections of the story plan", but
`project-management/src/17-STORY-PLANS/00-STORY-PLAN-US000-TEMPLATE.md` has neither heading
(`rg -c 'Open Questions'` returns 0; the nearest are Problem Statement, Key Decisions and
Dependencies), so the route points nowhere. Found while re-measuring
`MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md` N-003, 26/12/2026; unrelated to that map.
**Blocked by / Action:** Nothing blocks it. Repoint the skill's row at the template's real
sections, or add the two headings to the template. Decide which, then edit the other in the same change.

---

## 26/12/2026 — syntek-base adopts its own requirements register once the intake slice ships

**Type:** Planned feature
**Summary:** `MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md` N-008 (Sam, Q11 → 2 "for now") leaves
syntek-base's own `REQUIREMENTS-REGISTER.md` empty while S-02 (the requirements intake) is built.
Once it ships, Sam, as syntek-base's client (`.claude/MEMORY.md`, 11/12/2026), adopts the register
and enters his own requirements through `intake`. syntek-base's copy never travels, because
`copier.yml` excludes `project-management/src/**` and the generated register comes from the blank
`.copier/` seed. <!-- doc-references: template-only -->
**Blocked by / Action:** Blocked on S-02's story reaching `Completed`. Then run
`01-client-requirements` against Sam's sources, and update the MEMORY entry that says
`/to-questionnaire` is never used here if adoption changes that.

---

## 29/12/2026 — a local-model redaction script waits for an engagement that needs one

**Type:** Planned feature
**Summary:** `MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md` N-011 (Sam, Q2, Q10 → 3) lets the
developer redact client material by hand **or** with a local model running offline with no network
call, so unredacted client data reaches no AI service and no new processor. The owning guide
(S-05) states that constraint only; no runtime is named and no script ships, so the template has
no runtime to track. Handed off by the map as an event-triggered outcome.
**Blocked by / Action:** Trigger: the first engagement whose source volume makes hand redaction
the bottleneck. Then build an optional drafting script that uses a locally installed runtime,
reports "could not look" when none is present, never calls a network endpoint, and leaves the
developer's confirmation as the gate.

---

## 30/12/2026 — no Mac exists for the self-hosted iOS runner

**Type:** Blocker
**Summary:** MAP-NATIVE-MOBILE-SURFACE N-006 (Sam, 30/12/2026) runs iOS CI in generated projects on
an owned Mac, one fresh macOS virtual machine per job, and Sam owns no Mac. Until one exists, a
generated project's iOS job reports as not run. S-04 is not held: this public repository proves the
iOS tree on a GitHub-hosted macOS runner. The virtual-machine tooling is unchecked. Apple's licence
allows two macOS virtual machines per Mac for development and testing (macOS 27 licence, Section
2B(iii)).
**Blocked by / Action:** Blocked on buying a Mac. Then choose and prove the per-job virtual-machine
tooling, register the runner for private repositories only, and write the operator guide through
`how-to/workflows/09-write-operator-guide/`. Re-check GitHub's self-hosted runner charge first: a fee
for private repositories was postponed, not withdrawn.

---

## 30/12/2026 — the template guides say a binary breaks generation, and Copier copies it unchanged

**Type:** Active gap
**Summary:** `11-CUSTOMISING.md` (_Binaries and `_templates_suffix`_), `02-STACK.md` (_Why Expo rather
than bare React Native_, constraint 1), `12-EXTENDING.md` and the comment above `*.pdf` in
`copier.yml` say a binary must be excluded or generation fails. Measured 30/12/2026 on Copier 9.19.3 <!-- doc-references: template-only -->
with an empty `_templates_suffix`: a 60 KB random-byte JAR and a small PNG were copied
byte-for-byte, exit 0. An exclusion entry would instead stop the file reaching the project, which
matters to the Gradle wrapper in MAP-NATIVE-MOBILE-SURFACE S-03. Not tested: the template's minimum
Copier version, and a binary that happens to decode as UTF-8, which would still go through Jinja.
**Blocked by / Action:** Nothing blocks it. Test the minimum supported Copier version, then correct
all four places. `02-STACK.md` calls this the deciding reason for Expo, so restate that reasoning
rather than only deleting the line. No map claims it.

---

## 30/12/2026 — the required-checks guide says a skipped job never reports, and GitHub says it reports success

**Type:** Active gap
**Summary:** `project-management/docs/git/PR-AND-REQUIRED-CHECKS.md` (_The guard's level matters_) says
a job-level surface guard makes the job skip "rather than report, and the check never arrives".
GitHub's _Troubleshooting required status checks_ page (read 30/12/2026) says a job skipped by a
conditional reports "Success"; only a workflow skipped by path, branch or commit-message filtering
stays pending. The step-level rule may still stand on the reason `test.yml` gives, that "never ran" is
not "nothing to run", but its stated mechanism is wrong. The same guide says 20 of 26 audits are
path-filtered; its own command gives 26 of 34 on 30/12/2026.
**Blocked by / Action:** Nothing blocks it. Correct the mechanism, decide whether the step-level rule
stands on the remaining reason, and replace the count. No map claims it.

---

## 31/12/2026 — the page for a key's API version waits for a key-management screen

**Type:** Active gap (event-triggered)
**Summary:** MAP-API-VERSIONING N-083 settled that the owner of an API key or OAuth client gets a page
showing its pinned API version and letting them change it, built with the first key-management screen.
No such screen is designed or planned. Until then the owner moves the version through an API endpoint or
a management command (that map's N-064).
**Blocked by / Action:** **Trigger: a map or story first plans a key-management screen.** That work then
carries this page: the current version, the versions it may move to (N-019) and, in a project with
organisations, the screen for the administrator's list that S-06 on that map builds (N-084). Not claimed
by a map — it waits for its trigger.

---

## 02/01/2027 — the htmx request with no indicator has no check until a page exists

**Type:** Active gap
**Summary:** MAP-PERCEIVED-PERFORMANCE N-026 (Sam, 02/01/2027). Every non-instant htmx request must carry
an indicator and a disabled control (that map's N-015), and nothing checks it. A check built today would
pass having read no request, and a line-by-line search cannot tell which indicator belongs to which
request, the same limit the 31/08/2026 entry on the PE gate's markup half records.
**Blocked by / Action:** **Trigger: the first page that loads htmx.** Build the check with that page, over
parsed or rendered HTML and not by line, in the htmx version that page vendors, with fixtures at both
poles. Until then the rule is checked at review. Not claimed by a map; it waits for its trigger.

---

## 02/01/2027 — `wizard.sh` reads `NO_COLOUR`, so the standard `NO_COLOR` setting is ignored

**Type:** Active gap
**Summary:** `code/src/scripts/_lib/wizard.sh:32` turns colour off only when `NO_COLOUR` is set. The
convention command-line tools share is spelt `NO_COLOR`, so a developer who sets it still gets colour from
every wizard. Found while settling MAP-PERCEIVED-PERFORMANCE N-021; MAP-FRAMEWORK-NEUTRAL-FOUNDATION
N-019 requires `NO_COLOR` on every CLI, and this script is one.
**Blocked by / Action:** Nothing blocks it. Read `NO_COLOR` instead, with a test that sets it on a
terminal and finds no escape codes. It is an identifier, so the British-spelling rule does not apply. Not
claimed by a map.

---

## 02/01/2027 — a Slint app built on NixOS does not start until it can find the Wayland libraries

**Type:** Active gap
**Summary:** Measured on a throwaway Slint 1.18.1 build for MAP-PERCEIVED-PERFORMANCE N-022: built with plain
`cargo` on NixOS, the app exits at start because it cannot load the Wayland library. Slint's last line
reads "No backends configured", which hides the real one above it. With the Wayland, xkbcommon, EGL and
fontconfig libraries on `LD_LIBRARY_PATH` it opened. `how-to/src/NIXOS-SETUP.md` and the desktop guides say
nothing about it. **The template's own desktop app was not run**; the same failure is expected, not seen.
**Blocked by / Action:** Nothing blocks it. Run `code/src/scripts/desktop/run.sh` on NixOS first. If it
fails the same way, document the libraries in `NIXOS-SETUP.md`, supply them through the development shell
or the script, and quote the misleading message so a search finds it. Desktop projects only. Not claimed
by a map.

---

## 02/01/2027 — `CUT-PLAN.md` omits MAP-PERCEIVED-PERFORMANCE, and its MAP-ABSENCE line references are stale

**Type:** Active gap
**Summary:** Two faults in `project-management/src/02-STORIES/CUT-PLAN.md`. **1:** it has no section for
MAP-PERCEIVED-PERFORMANCE, `Complete` with nine slices since 02/01/2027, so a cut in plan order would miss
them. **2:** its bare references into `MAP-ABSENCE.md`, such as `:746`, `:619-621`, `:615` and `:484-488`,
no longer land on what they cite. They had drifted already and the 02/01/2027 htmx edits moved them again.
No gate reads a bare line reference.
**Blocked by / Action:** P16 in that file holds cutting until the map pass ends. Do both when the plan is
next updated and before any story is cut: add the map with its order and dependencies, and cite
MAP-ABSENCE by heading or node instead of by line. Not claimed by a map.

---

## 02/01/2027 — the Base to Engine budget contract is undecided

**Type:** Deferred decision
**Summary:** MAP-INSTRUCTION-DELIVERY S-01 declares each host's instruction budget in `.ai/settings.toml`. How
Syntek AI Engine will read it, through a versioned interface or as a plain file, is not decided.
**Blocked by / Action:** Waits on its trigger: the Engine repository exists. Decide it there, with Engine as
the consumer. From that map's F-08; not claimed by a map.

---

## 02/01/2027 — the ClickUp export hook reports success when it failed to stage the export

**Type:** Active gap
**Summary:** `project-management/src/00-ASSETS/scripts/precommit-clickup.sh` regenerates the client exports and
then runs `git add … 2>/dev/null || true`. Reproduced in a throwaway clone: with git's index lock held by
another process, the hook printed its success line and exited 0 with the export left unstaged, so a commit
carries the story without its export. Lefthook runs its hooks in parallel and `sync-trees` also stages files,
which is the likely source of the clash; that part is inferred, not reproduced.
**Blocked by / Action:** Nothing blocks it. Fix through `bugfix`: retry while the index is locked, then fail
with a message. Until then, run `export-clickup-stories.sh` and stage `project-management/export/clickup/`
before committing a story. Not claimed by a map.

---

## 02/01/2027 — the audit-trail and GDPR guides still disagree in two places

**Type:** Active gap
**Summary:** `code/docs/security/AUDIT-TRAIL.md` owns the audit trail. **1:** its passage _Where this guide
overrules the GDPR sub-document_ says the `gdpr_erase` example in
`project-management/docs/gdpr/DATA-RIGHTS.md` uses `AuditEntry` and is the thing to correct; that example now
uses `AuditLog`, so the passage describes a fault that is gone. **2:** the _GDPR Audit Logging_ example in
`project-management/docs/gdpr/COMPLIANCE.md` writes the actions `gdpr_erasure` and `gdpr_sar_export`, which
are not in the registered `DOMAIN.SUBJECT.VERB` form the owner requires.
**Blocked by / Action:** Nothing blocks it. Read the passage's four points against `DATA-RIGHTS.md`, remove
what no longer holds, and correct the two action names. Not claimed by a map.
