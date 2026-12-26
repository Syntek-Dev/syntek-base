# MAP-SCRIPT-GUARDS — Declared doctrine gains its script-layer enforcement

**Charted**: 31/08/2026 · **Charted by**: Sam Bailey · **Workflow**: `01-feature-map`
**Status:** Complete
**Status note:** fully charted, then extended — three slices, two cut; `S-01` → `US006` (05/09/2026); `S-02` → `US012` (21/09/2026); `S-03` appended 17/10/2026; **N-007 and N-008 settled 26/12/2026** (Sam, Q1 to Q3), S-03 reconciled with `US006`, the Destination extension confirmed — frontier and fog empty, S-03 cuttable
**Extended at**: `24b932a` (14/10/2026) — N-006 arrived resolved from the `MAP-SENTENCE-RULES`
grilling (Q3, Q8, Q12); its verification pass opened N-007 and N-008. N-001 to N-005 re-measured
and unchanged
**Reconcile (merge of `main` into `pm/story-creation`, 14/10/2026 — decided 17/10/2026)**: the
extension, charted on `main` against an uncut S-01, becomes the appended slice **`S-03`** — a new
slice, not an amendment to `US006` (Sam, cut-plan update, 17/10/2026). It merges after `US006`, on
`test-e2e.yml`'s Tear down step (`SPRINT-04.md:629`); its Destination wording and bounds await Sam.
**Frontier open**: 0 · **Blocking open**: 0

> A **low-resolution index**, not a storage vault — every resolved node links to the artefact it
> became. Charted off `GAPS.md` per its own rule that new items are recorded there first, then
> charted onto a map at the next pass; the two claimed entries were removed from the register in
> the same change, so there is one working copy rather than two that drift (the 13/08/2026
> precedent).

---

## Destination

The two doctrine-without-enforcement gaps in the script layer close: destructive dev scripts read
the deployment posture and refuse above `development` without an explicit override, and the
shipped-artefacts gate proves every seeded file **lands**, not merely that no seed leaked.
**Extended 14/10/2026 (N-006), confirmed 26/12/2026 (Sam, Q3):** at `development` too, the
dev-stack volume wipe asks before it runs, and the e2e suite owns its own CI stack, and deletes
nothing it did not create.

---

## Notes

| Field                    | Value                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Domain                   | Shell-script guards: `code/src/scripts/_lib/` + `.github/scripts/`                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Skills to load           | `cicd`, `security`, `global-workflow`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Standing preferences     | The refuse-loudly idiom — read config once, die at exit 2 rather than degrade (`audits/doc-references.sh:198` the helper, `:295-300` a scope it cannot resolve, `:831` a proof it cannot run — re-measured 05/09/2026, the charted `:340-352` and `:266-268` having drifted as that file grew to 990 lines); the house `--self-test` pattern all six `.github/scripts/` gates carry, five of them with a `probe()` helper — `shipped-readme.sh` has none — and two further implementations under `audits/` named `st_probe()` |
| Umbrella ADRs            | N-003's outcome takes the three-test ADR gate at its story; any ADR is authored by the story each slice becomes, never by this map — rule: `../15-DECISIONS/CLAUDE.md`; `../15-DECISIONS/DECISIONS-BOARD.md` lists them by story                                                                                                                                                                                                                                                                                              |
| Register entries triaged | 31/08/2026: 2 closes · 0 blocks · 1 unrelated. **Re-triaged 14/10/2026 for N-006: 0 new closes · 0 blocks · 7 unrelated** — the four dated entries and the three _Still open_ items. `DEFERRED.md` holds zero rows                                                                                                                                                                                                                                                                                                            |
| Index row                | Superseded 19/11/2026 — no `MAP-INDEX.md` is built; the map index is the generated `FEATURE-MAPS-BOARD.md`, which lists this map from its `**Status:**` line                                                                                                                                                                                                                                                                                                                                                                  |

---

## Register claimed

**Claimed means gone** (`.claude/CLAUDE.md` Section 9). The two claimed entries were removed from
`GAPS.md` on charting (13/08/2026 precedent — one working copy); their full prose is in git history
and their substance in the nodes below.

| Register | Entry                                                                                      | Verdict               | Retired by                                                                                                                                                            |
| -------- | ------------------------------------------------------------------------------------------ | --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| GAPS.md  | 31/08/2026 — the deployment posture binds Claude, but no script reads it                   | discharged 15/11/2026 | Slice **S-01** → `US006`: `code/src/scripts/_lib/posture-guard.sh`, wired into the six bound scripts                                                                  |
| GAPS.md  | 31/08/2026 — a seed that never arrives is silent; only the negated files checked           | discharged 22/11/2026 | Slice **S-02** → `US012`: check 4's `SEEDED` presence loop and its `--self-test` probe in `.github/scripts/shipped-artefacts.sh`                                      |
| GAPS.md  | 31/08/2026 — the PE gate's markup half cannot see structure / prefix set                   | unrelated             | Not this feature's to claim: half 1 waits on real templates (`MAP-PROGRESSIVE-ENHANCEMENT` S-04); half 2 on that map's S-02 and the first story writing component CSS |
| GAPS.md  | 31/08/2026 — htmx is pinned at major 2 (re-triage, 14/10/2026)                             | unrelated             | Its own charted feature, once both triggers fire                                                                                                                      |
| GAPS.md  | 01/09/2026 — a RUSTSEC advisory against an unchanged `Cargo.lock` is invisible (re-triage) | unrelated             | A cargo-deny leg in `audit-deps.yml`                                                                                                                                  |
| GAPS.md  | 01/09/2026 — staging and production have no mail backend (re-triage)                       | unrelated             | The story that picks the relay                                                                                                                                        |
| GAPS.md  | 16/08/2026 sitting, _Still open_ — three items (re-triage)                                 | unrelated             | None claimed here                                                                                                                                                     |

---

## Resolved decisions

| Node  | Decision                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | Type     | Settled    | Became                                                                                                                  |
| ----- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ---------- | ----------------------------------------------------------------------------------------------------------------------- |
| N-001 | **Four destructive scripts are unguarded; two further candidates are already guarded by other means.** Unguarded: `database/reset.sh` (DROP at `:107-110`, `--yes` bypasses the prompt), `database/restore.sh` (`:109-122`), `development/server.sh down --volumes` (`:176`), `tests/server.sh down --volumes` (`:137`). Guarded elsewhere: `development/template-update.sh` already refuses `--apply` without `--force-*` flags (`:253-262`); the three test-teardown `down --volumes` traps destroy test volumes **by design** on every run. `migrate.sh` is non-destructive (run/make/show/check/fake) but is named by the claimed entry — whether posture binds it is N-003's question                                                                                                                                                         | research | 31/08/2026 | this row                                                                                                                |
| N-002 | **The answers file is the only machine-parseable posture carrier, and reading it was anticipated.** `DEPLOYMENT_POSTURE` is asked at `copier.yml:408-419` with the stated rationale that the answer exists in `.copier-answers.yml` "from day one and a later gate can read it"; the file ships tracked in a generated project (not in `_exclude`) as plain YAML; `development/template-update.sh:108` already reads `_commit:` from it. In **this** repo the file is the unrendered template (a Jinja expression), so a guard must handle the no-answer case explicitly                                                                                                                                                                                                                                                                           | research | 31/08/2026 | this row                                                                                                                |
| N-003 | **The answers file is the carrier; the override is per-run and posture-named; four scripts hard-refuse, `migrate.sh` warns.** The guard reads `DEPLOYMENT_POSTURE` from `.copier-answers.yml` directly — the anticipated read (N-002), no second carrier. The override is `--force-posture=<posture>` and must name the **current** posture, so an override pasted from history dies when the posture has since risen (the house `--force-*` idiom of `development/template-update.sh:253-262`; the dated-annotation idiom rejected — a destructive run is a one-shot act, not a standing allowance). Bound: the four N-001 unguarded scripts hard-refuse above `development`; `migrate.sh` prints the posture and the expand-then-contract obligation, then proceeds — no override needed. Sanctions the posture read **only** (see Out of scope) | grilling | 01/09/2026 | Slice **S-01** → `US006` + `ADR-US006-POSTURE-CARRIER-FAILS-CLOSED-…` and `ADR-US006-OVERRIDE-NAMES-THE-LIVE-POSTURE-…` |
| N-004 | **The `_lib/` posture guard, specified into S-01** — deliverable (a `_lib/` helper wired into the four bound scripts plus the `migrate.sh` warn) and acceptance written into the slice row; the story builds it, never this map                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | build    | 01/09/2026 | Slice **S-01** → `US006`                                                                                                |
| N-005 | **The `SEEDED` presence loop and its probe, specified into S-02** — deliverable and acceptance were complete in the slice row at charting (`shipped-artefacts.sh:215-224` check-4 shape, probe shape `:277-280`); no open decision stood above it                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | build    | 01/09/2026 | Slice **S-02**                                                                                                          |
| N-006 | **The dev-stack wipe asks first, and the e2e suite owns its CI stack** (`MAP-SENTENCE-RULES` grilling: Q3→2, Q8→2, Q12→1). `development/server.sh down --volumes` (`:176`) gains a confirmation and a `--yes` bypass, modelled on `database/reset.sh:98-101`; `tests/server.sh` stays unprompted, its volumes rebuilt every run. `--yes` never satisfies the posture guard (a charting call). `e2e-py.sh --own-stack` starts the stack, waits for it, refuses if one is already up, and tears it down in a trap. `test-e2e.yml` replaces its Start (`:89-91`), Wait (`:97-108`) and Tear down (`:131-133`) steps with that one call (a charting call, following from Q12). What the trap may delete is N-007; what an aborted prompt exits with is N-008. Neither edit enforces posture in CI (see Out of scope)                                   | grilling | 14/10/2026 | Slice **S-03**                                                                                                          |
| N-007 | **Clean slate only** (Q1→1). `e2e-py.sh --own-stack` refuses when the `<slug>-dev` project (`docker-compose.dev.yml:9`) has any container, running or stopped, or either named volume, `postgres_dev_data` or `valkey_dev_data` (`:93-94`, re-measured 26/12/2026; the node named one). Its trap runs `down --volumes` only on a stack it started. Locally it refuses while dev data exists; the running stack is the local route                                                                                                                                                                                                                                                                                                                                                                                                                  | grilling | 26/12/2026 | Slice **S-03** acceptance                                                                                               |
| N-008 | **Split by cause** (Q2→3). A typed refusal exits 0; an empty read (no terminal, nothing piped) exits 1 at `development` and stays 4 above it (`posture_unconfirmed`, `US006`). `database/reset.sh` changes to match — its empty read at `development` exits 0 today (`reset.sh:130-135`)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | grilling | 26/12/2026 | Slice **S-03** acceptance                                                                                               |

---

## Slices

| Slice | Story   | Title                                                              | Nodes                          | Acceptance                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | Flags                                                                                                                                                                                                                                                                                                                                                                       | Carries |
| ----- | ------- | ------------------------------------------------------------------ | ------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------- |
| S-01  | `US006` | The posture guard                                                  | N-003 ✅ · N-004 ✅            | The `_lib/` guard reads `DEPLOYMENT_POSTURE` from `.copier-answers.yml` once; six scripts are bound and five of them refuse — `database/reset.sh`, `database/restore.sh`, `database/seed-dev.sh`, `development/server.sh` on `down --volumes` and `up --seed`, and `tests/server.sh down --volumes` — above `development` unless the run names the live posture with `--force-posture <posture>`; the sixth, `migrate.sh`, prints the posture and the expand-then-contract obligation and proceeds; the guard fails closed — an absent carrier, an absent `DEPLOYMENT_POSTURE` key, an unreadable carrier and an unrecognised value each refuse at exit 4 in the five refusing scripts, and nothing defaults to `development` (`migrate.sh` warns that the posture is unknown and still proceeds); the template repo itself runs unimpeded, proved by `copier.yml` at the repository root rather than by the absent answer | QA: guard self-test + template-repo case · Docs: `DEPLOYMENT-POSTURE.md`, `_lib/` pair, `CLI-TOOLING.md` · ADR: the carrier + override contract, three-test gate at the story                                                                                                                                                                                               | —       |
| S-02  | `US012` | The seed presence gate                                             | N-005 ✅                       | Check 4 loops `SEEDED` asserting each seeded file landed; `--self-test` gains a probe that deletes a seeded file and asserts the finding; the header's too-tight claim becomes true for seeded files                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       | QA: `shipped-artefacts.sh --self-test` · Docs: the script's own header contract                                                                                                                                                                                                                                                                                             | —       |
| S-03  | —       | The dev-stack wipe asks first, and the e2e suite owns its CI stack | N-006 ✅ · N-007 ✅ · N-008 ✅ | `development/server.sh down --volumes` asks for confirmation unless `--yes` is passed; `--yes` never satisfies the `US006` posture guard; a typed refusal exits 0, an empty read exits 1 at `development` and 4 above it (N-008), and `database/reset.sh`'s prompt is brought to the same rule; `tests/server.sh` stays unprompted; `e2e-py.sh --own-stack` refuses when the `<slug>-dev` project has any container, running or stopped, or either named volume, and otherwise starts, waits for and tears down the stack, its trap running `down --volumes` only on a stack it started (N-007); `test-e2e.yml` replaces its Start (`:93-95`), Wait (`:101-112`) and Tear down (`:142-144`) steps with that one call. The posture guard itself is `US006`'s and is not restated here                                                                                                                                       | QA: prompt typed-refusal, empty-read and `--yes` cases at `development` and above, for `server.sh` and `reset.sh`; `--own-stack` against a running stack, stopped containers and leftover volumes, and a trap that leaves a pre-existing volume untouched · Docs: `CLI-TOOLING.md`, `GIT-WORKTREES.md`, `development/`, `database/` and `tests/` pairs · CI: `test-e2e.yml` | —       |

**Node state:** `✅` resolved · `○` open · `⛔` open **and** blocking. **S-02 is cut (`US012`).**
`S-03` is cuttable: N-007 and N-008 settled and its row reconciled with `US006` on 26/12/2026.

**The `Story` column is back-filled by `02-story-creation`.** No number is reserved here.

**S-01's override re-spelled at `02-story-creation`, 05/09/2026.** N-003 settled the override as
`--force-posture=<posture>`. No `=`-form value flag is parsed under `code/src/scripts/**` —
`database/restore.sh:71`, `development/server.sh:92` and `database/migrate.sh:113-116` are all
space-separated, and the repository's one `=`-form parser sits outside that tree at
`project-management/src/00-ASSETS/scripts/export-pm-files.sh:97-105`, setting no idiom for a dev
script, and the house `--force-*` idiom the node cited
(`development/template-update.sh:253-262`) is boolean, so the analogy never carried the value.
The cell now reads `--force-posture <posture>`; the semantics N-003 settled — per-run, naming the
**current** posture — are untouched. The 01/09/2026 session-log row keeps the original spelling
because it was what was decided that day.

**S-01's refusal code moved from 2 to 4 at `02-story-creation`, 05/09/2026.** The cell as
charted said an unreadable carrier "dies at exit 2". Two things changed at grilling. The failure
set widened — fail-closed means an absent carrier, an absent key and an unrecognised value refuse
too, not only an unreadable one — and the code moved, because `audits/CONTEXT.md` → _Exit Codes_ defines 2 as
_bad arguments_ and a correct command refused on policy is not a bad argument. 4 is declared in
each guarded script's own header, on the precedent of the syntax family's 3. This is a divergence
settled at grilling, not a measurement error.
<!-- UPDATED 03/11/2026 (US002 Step H): cited "`audits/CONTEXT.md:275`" until then; a section name survives the next registering story, a line anchor does not. -->

**S-01 widened by one caller, same session.** `.github/workflows/test-e2e.yml:133` runs
`development/server.sh down --volumes || true`. It is a shipped caller of a guarded script,
inherited by every generated project, and `|| true` would hide a refusal entirely. The
_Out of scope_ row below rules out posture enforcement **in** CI; it does not dispose of a CI
**caller**, and `US006` carries the one line rather than shipping a guard that breaks a workflow
this template also ships.

**S-01's flag manifest gains Security, same session.** The manifest as charted names QA, Docs and
ADR, which maps to twelve `N/A` rows and QA on the story's 13-row table. The slice ships a
fail-closed control whose single failure mode is failing open, and this map's own _Skills to load_
cell names `security`. `US004` set the precedent for the divergence: a manifest written for one
kind of slice must not skip the only gate able to check what the story actually ships.

**The `_lib/` self-test question raised at slice selection is closed, not carried.** The concern
was that `code/src/scripts/_lib/CLAUDE.md:25` bans a `main`-style entry point and no helper
carries `--self-test`, which would price S-01 at 13. Both facts hold; the inference does not. The
harness lives in the **caller** — `audits/conflict-markers.sh` proves `_lib/conflict-markers.sh`,
and `audits/routing-skills.sh` proves `_lib/frontmatter-skills.sh` through a loop factored out at
`:224-226` for exactly that purpose, a pairing `CHANGELOG.md:469` records shipping as one change.
`US006` puts the `--self-test` on `database/migrate.sh`, the only one of the five callers that
destroys nothing.

---

## Frontier

_Empty — N-007 and N-008, opened 14/10/2026 by the `MAP-SENTENCE-RULES` verification pass, settled 26/12/2026._

---

## Fog of war

_Empty — the one item, `F-01` (a general answers-file-read sanction; ID assigned 01/11/2026), moved to Out of scope (route 2)
when N-003 settled the posture case without sharpening it into a node here._

---

## Out of scope

| Ruled out                                                               | Why                                                                                                                            |
| ----------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| The PE gate deferrals (`GAPS.md` 31/08/2026)                            | Wait-states blocked on real templates/CSS; retirement owned by `MAP-PROGRESSIVE-ENHANCEMENT` S-02 and the first real-CSS story |
| Guarding `template-update.sh` and the test-teardown `down --volumes`    | Already refuse without `--force-*` flags / destructive by design on every run (N-001)                                          |
| Posture enforcement beyond the script layer (Django settings, CI)       | Section 0 binds the model; the claimed entry names the script layer only. Widening it is a new entry, not scope creep here     |
| Folding S-02 into the register-index work                               | The claimed entry forbids it: `MAP-REGISTER-INDEXES` N-003 cites the seed gate as an **input** and must not be its owner       |
| F-01 — A **general** sanction for scripts reading `.copier-answers.yml` | N-003 sanctioned the posture read only (01/09/2026); other answers a gate might want are a new charting, not this feature's    |

---

## Session log

| Date       | Node settled          | Outcome                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | Frontier redrawn |
| ---------- | --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- |
| 31/08/2026 | N-001 · N-002         | Charted; both research legs dispatched and resolved into the rows above                                                                                                                                                                                                                                                                                                                                                                                                                                                           | [x]              |
| 01/09/2026 | N-003 · N-004 · N-005 | N-003 grilled (Sam: 1, 2, 2) — answers-file carrier, per-run posture-named `--force-posture=<posture>`, four hard-refuse + `migrate.sh` warn-only; N-004/N-005 specified into their slice rows; re-measure confirmed every N-001/N-002 claim (one path drift fixed: `template-update.sh` lives under `development/`)                                                                                                                                                                                                              | [x]              |
| 05/09/2026 | _none — cutting_      | `S-01` cut as `US006` at `02-story-creation` over three grilling rounds (Sam: 1,1,1,2,1,3,1,1,1,1 · 2,1,1,1,2,1,1 · 1,2). Carrier fails **closed** on every state but a `copier.yml`-proven template; override re-spelled space-separated; `--yes` inert above `development`; refusal exits **4**; `--self-test` on `migrate.sh`; one CI caller admitted; Security added to the manifest. Two Standing-preferences errors repaired — drifted `doc-references.sh` citations, and `probe()` in five of six gates, not all six       | [x]              |
| 14/10/2026 | N-006                 | Added resolved from the `MAP-SENTENCE-RULES` grilling (Sam: Q3→2 fold here, Q8→2 dev only, Q12→1 `--own-stack`) and folded into S-01. The verification pass corrected the CI steps `--own-stack` replaces, dropped a false analogy with N-001's test-stack traps, re-triaged the register, and opened N-007 and N-008. Re-measured `development/server.sh:176`, `tests/server.sh:137`, `reset.sh:98-102`, `test-e2e.yml:89-91,97-108,131-133`, `e2e-py.sh:11` and `docker-compose.dev.yml:7,18`                                   | [x]              |
| 17/10/2026 | _none — reconcile_    | The 14/10/2026 extension becomes the appended `S-03` (Sam, this conversation, 17/10/2026, cut-plan update, Q6=2): a new number, never a suffix (`MAP-GATE-PARITY.md:501`), and not an amendment to `US006`. Still blocked on N-007 and N-008; merges after `US006` on `test-e2e.yml`'s Tear down step (`SPRINT-04.md:629`, re-measured). Nodes, Flags and Acceptance kept verbatim; where they restate `US006`'s settled contract is a map fix owed when N-007 and N-008 resolve (_Gate to stories_). No node settled or reopened | [x]              |
| 26/12/2026 | N-007 · N-008         | Batch (Sam: 1, 3, 2): `--own-stack` runs on a clean slate only and deletes nothing it did not create; an empty read exits 1 at `development` (4 above, `US006`), a typed refusal 0, `reset.sh` aligned. S-03 reconciled with the shipped `US006`: its guard clauses, N-003/N-004 and the carrier ADR dropped. Destination extension confirmed with the clean-slate bound. Re-measured: two dev volumes, not one; `test-e2e.yml` steps at `:93-95`, `:101-112`, `:142-144`. Frontier and fog empty — **Complete**                  | [x]              |

---

## Gate to stories

- [x] Destination and out-of-scope bounds confirmed — 31/08/2026; the 14/10/2026 extension confirmed 26/12/2026
- [x] Every open `GAPS.md` / `DEFERRED.md` entry triaged — closes / blocks / unrelated
- [x] Every claimed entry names what will retire it
- [x] Every knowable decision is a node or in fog of war
- [x] Every node typed and blocker-wired
- [x] **N-003 (blocking) resolved** — 01/09/2026
- [x] N-006 resolved and folded into S-01 — 14/10/2026; carried to the appended `S-03` — 17/10/2026
- [x] **N-007 and N-008 (blocking S-03) resolved**, with `S-03`'s row reconciled with `US006` in the same sitting — 26/12/2026
- [x] Every resolved node links to the artefact it became
- [x] Every slice has a flag manifest — `N/A` omitted

**`S-01` is cut as `US006` (05/09/2026) and `S-02` as `US012` (21/09/2026). The 14/10/2026
extension — N-006, with N-007 and N-008 blocking — was charted against an uncut S-01 and became the
appended `S-03` on 17/10/2026: a new slice, not an amendment to `US006`. See _Status_.**

**Map fix discharged 26/12/2026.** `S-03`'s row had restated `S-01` as charted before the cut — `--force-posture=<posture>`, exit 2, the unrendered answers file. `US006` (`Closed`) owns that contract, so the row now drops the guard clauses, N-003 and N-004, and the carrier ADR, and carries only N-006 to N-008's work. `S-03` may be cut.
