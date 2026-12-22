# MAP-BUN-TOPOLOGY — Bun replaces pnpm, and Node wherever Node is not needed

**Charted**: 11/09/2026 · **Charted by**: Sam · **Workflow**: `01-feature-map`
**Status:** Resolving
**Status note:** 14/12/2026 N-012 settled (Linux parity holds; call sites to S-02 via FN N-037's helper library) and N-015 settled (root `supply-chain/` TOML per ecosystem, structured rationale, policy-as-source with a drift gate, ignores fail once a fix is available) (Sam); earlier the same day N-012's run-3 evidence recorded as PARTIAL (Sam) with the call-site inventory, and the Bun-vs-Node speed sets recorded as N-016 input; 13/12/2026 tracer run 3 settled N-006 (with three S-01 conditions) and N-009's web half, and moved N-003's gate to a per-entry age check (Sam); research node N-001 resolved 11/09/2026; 15/11/2026 edges to MAP-NATIVE-MOBILE-SURFACE and MAP-FRAMEWORK-NEUTRAL-FOUNDATION recorded; package manager made a Copier choice with Bun the default (FN D8) — no node moved; 11/12/2026 batch 1 settled N-002 to N-005 and restated Q1's Node boundary (Sam); N-014 and N-019 settled (Q6, Q7); tracer run 1 recorded, re-run ordered against a destination-shaped spike (Q8); Expo legs held on MAP-REPLIT-SURFACE N-022 (Q9); run 2 settled N-008 and N-010, widened N-003 to six repo checks, and parked N-006, N-009 and N-012 for run 3 (Q11 to Q14)
**Frontier open**: 18 · **Blocking open**: 11 · **Resolved**: 12 · **Provisional slices**: 5

> **Committed here, never shipped.** This file is tracked, so it syncs across devices, and
> `copier.yml` `_exclude` empties the artefact trees at generation — this charts **syntek-base's
> own** toolchain, and a generated project inherits the decided toolchain, not the argument.
> **No row is added to `01-FEATURE-MAPS/CONTEXT.md`'s Map index**, on the interim decline
> `MAP-RULE-OWNERSHIP` N-010 settled on 28/08/2026: the index relocates to a seeded `MAP-INDEX.md`
> (`MAP-REGISTER-INDEXES` N-001, slice S-01, unbuilt), and until that lands this map declines the
> row deliberately, on the record.

---

## Destination

**Bun replaces pnpm as the package manager, and replaces Node as the runtime of the web
toolchain** — eslint, prettier, markdownlint-cli2, the Bruno CLI, lefthook and the `npx`-launched
MCP servers — in syntek-base and in every generated project, carried to existing projects by an
**acting** Copier migration in a major release. **Node stays a prerequisite only when
`INCLUDE_MOBILE` is set.** Every pnpm supply-chain control has a Bun equivalent, or the swap stops.

**The fallback is pre-agreed.** If the runtime tracers fail against N-002's criteria, the
destination degrades to **package manager only** — Node stays the tooling runtime — recorded as
an outcome at N-016, never re-grilled. S-01 is exactly that fallback; S-02 is cut only on a pass.

### Destination bounds — settled at charting, 11/09/2026 (round 1)

| #   | Question                    | Settled                                                                    |
| --- | --------------------------- | -------------------------------------------------------------------------- |
| Q1  | What "done" replaces        | pnpm **and** Node for the web toolchain; Node only with `INCLUDE_MOBILE`   |
| Q2  | Bun as a bundler            | **Out** — the web surface has no build step by doctrine; Metro stays       |
| Q3  | The mobile workspace member | Switches with the root, onto **one** `bun.lock`                            |
| Q4  | Generated projects          | Template-wide, **acting** `.copier/migrations/` script, major version bump |
| Q5  | Supply-chain parity         | **Hard gate** — a control with no Bun equivalent stops the swap            |

**Amended 15/11/2026 — Sam, this conversation (MAP-FRAMEWORK-NEUTRAL-FOUNDATION D8).** The package
manager becomes a **Copier choice**: Bun is the **default**, with pnpm and npm offered, and every
other language ecosystem gets the same treatment (Python: uv, pip or both). This **reverses** the
Out-of-scope ruling against a Copier `pnpm | bun` choice, and the Destination's "Bun replaces pnpm"
now reads "Bun is the default package manager". Q1's runtime aim, Q2, Q3 and Q5 stand for Bun. Q4's
acting migration now applies to projects that choose Bun. Which managers are offered, and how gates
serve each without forking, is FN N-037 (settled 14/12/2026; _Edges across maps_).

**Amended 11/12/2026 — Sam, this conversation (Q1).** Q1's "Node only when `INCLUDE_MOBILE` is set"
lost its subject: MAP-NATIVE-MOBILE-SURFACE makes the general mobile surface native Kotlin and
Swift, and keeps React Native only on Replit-targeted projects (MAP-REPLIT-SURFACE N-022). **Node
stays a prerequisite only for React Native on a Replit target**; the detail follows that node.
N-013, N-018 and N-028 are judged against this boundary.

**These graduate at S-01**: the story cut from it authors the ADR recording Q1–Q5 and the parity
table (N-024), per the graduation table — a map never authors an ADR direct.

---

## Notes

| Field                    | Value                                                                                                                                                                                                                                 |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Domain                   | The JS dev toolchain — manifests, lockfile, `code/src/scripts/`, `.claude/hooks/`, 7 CI workflows, `.mcp.json`, Copier migration, the docs that name pnpm                                                                             |
| Skills to load           | `cicd`, `planner`, `grill-with-docs`, `research`, `prototype`, `security`, `doc-writer`, `version`; `stack-react-native` for the mobile nodes                                                                                         |
| Standing preferences     | Q1–Q5 above. Tracers run in a throwaway worktree or scratch clone, **never this tree**. The pass/fail bar for a tracer is settled before it runs (N-002, N-003)                                                                       |
| Umbrella ADRs            | S-01's story authors the one ADR for Q1–Q5 and the parity table; any ADR is authored by the story each slice becomes, never by this map — rule: `../15-DECISIONS/CLAUDE.md`; `../15-DECISIONS/DECISIONS-BOARD.md` lists them by story |
| Register entries triaged | **14 open: 2 closes · 2 blocks · 10 unrelated.** `DEFERRED.md` is empty                                                                                                                                                               |
| Suggested first batch    | **A — grilling N-002 + N-003**: the two bars every tracer is judged against, settled before any spike runs. **B — tracers N-006 to N-010** once Bun exists somewhere                                                                  |

### What is load-bearing today — measured 11/09/2026 at `b6c5c25`

| Surface             | Load-bearing                                                                                                                                                                                                                                    |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Runtime images      | **None** — all four Dockerfiles are `python:3.14-slim`; Node is host and CI tooling only                                                                                                                                                        |
| Bundler             | **None on the web**; the only bundler that runs is Metro, via `expo export`                                                                                                                                                                     |
| Manifests           | `package.json` (`pnpm@11.25.0`, `engines.node >=24`) · `pnpm-workspace.yaml` (26 overrides, 1 patch, 4 audit ignores, 6 build denials, 13 age excludes) · `.npmrc` (4 keys) · `.nvmrc` (24) · `pnpm-lock.yaml` v9 (1,357 packages, 2 importers) |
| Scripts and hooks   | 14 of 82 scripts under `code/src/scripts/` plus `install.sh`; 6 `.claude/hooks` files; 4 lefthook legs                                                                                                                                          |
| CI                  | 7 of 35 workflows — 15 `pnpm/action-setup`, 15 `setup-node`, 12 store caches                                                                                                                                                                    |
| MCP                 | `context7` and `mcp-mermaid` via `npx -y` (`.mcp.json`)                                                                                                                                                                                         |
| Docs                | ~60 instructional files name pnpm; ~229 mentions across 101 files repo-wide (scout census)                                                                                                                                                      |
| Python-bundled Node | basedpyright (`nodejs-wheel` 24.16.0) and the Playwright driver carry their own — out of scope                                                                                                                                                  |

### Edges across maps — recorded 15/11/2026

Inputs only; each names the node here that weighs it. The package-manager reversal is recorded
beside the destination bounds above (FN D8).

- **React Native's retirement.** [MAP-NATIVE-MOBILE-SURFACE](MAP-NATIVE-MOBILE-SURFACE.md) S-01
  deletes `code/src/mobile/` and the `INCLUDE_MOBILE` answer, and Sam reconfirmed native Kotlin and
  Swift on 15/11/2026 (FN D1). If that slice lands first, Q1's and Q3's mobile conditions, S-03,
  N-009 (the Expo SDK set), N-011, N-013, N-018, N-028, F-09, S-01's and S-04's mobile render-path acceptance, and the Metro and Expo Out-of-scope rows lose their subject. An input to **N-004** (landing order) —
  whether they are cleared or built depends on which map's slice lands first.
- **The package manager is a choice (FN D8).** Bun stays the default and every slice here still
  builds it, but pnpm remains an offered manager. Inputs: **N-016** (the go/no-go now decides the
  default, not a removal), **N-020**, **N-021** and **N-029** (a v7.x project may keep pnpm rather
  than be migrated), **N-015** and **N-026** (supply-chain lists and gates must serve both), and
  **N-023** (the ban list names each offered manager). FN N-037 owns the offered set and the
  anti-fork rule.
- **FN N-037 settled, 14/12/2026 (Sam)** — recorded here 14/12/2026. JavaScript offers Bun (the
  default), **pnpm and npm**; npm qualifies on its native `min-release-age` and default-blocked
  install scripts, and shares this map's audit post-filter script (it has no ignore list). The
  supply-chain lists are **one manager-neutral policy file per ecosystem, translated into each
  manager's native config, with a drift gate** — **N-015 decides where that file lives** and how
  the ignore list is verified against it. Every script, hook and workflow calls a verb-based helper
  library that reads the N-019 pin, never a manager by name — the route by which S-02 and N-017
  retire the pnpm-bound call sites N-012 found. Also inputs to **N-021** (switching manager through
  `copier update` uses a guarded `before`-stage migration), **N-023** (docs name scripts, never the
  manager) and **N-026**.
- **JavaScript framework profiles** (Next, Nuxt, Angular, SvelteKit, Astro — FN, 15/11/2026)
  take their runtime and bundler from FN [N-009](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-009) and
  [N-018](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-018); Q2 ("no bundler") binds the Django profile.
- **A Nix devShell as the pin's home.** FN N-009 weighs a Nix devShell against `install.sh`. If
  chosen, it is a candidate home and enforcer for the Bun pin — an input to **N-019**.

---

## Register claimed

**Claimed means gone** (`.claude/CLAUDE.md` Section 9). Every row below has left `GAPS.md`; the
three this map carries are in the _Carried from `GAPS.md`_ frontier notes, and the 09/09/2026 entry
is carried by `US008`.

| Register | Entry                                                                                              | Verdict | Retired by                                                                                                                                                                                                                                                                                                                        |
| -------- | -------------------------------------------------------------------------------------------------- | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| GAPS.md  | 16/08/2026 sitting, _Still open_ — `pnpm-update.sh`'s header claims files it no longer updates     | closes  | N-026 / N-019 — the script retires or is replaced by the Bun pin mover _(Edge 16/10/2026: S-03 on MAP-PIN-DETECT-MOVE (S-01 until that map's Step 8a re-cut, same day) sets a 7-day cooldown for tool moves; the script's bare `pnpm self-update` takes pnpm's built-in one-day age, and whichever change lands second conforms)_ |
| GAPS.md  | 11/09/2026 — `install-frontend.sh --local` hands two stray arguments to `sudo rm -rf`              | closes  | **Conditional** — `bugfix` first; if still open, S-01 retires it when N-024 rewrites the file                                                                                                                                                                                                                                     |
| GAPS.md  | 09/09/2026 — a print-only `_migrations:` advisory is invisible in the `template-update.sh` preview | blocks  | Frontier **N-022**. An advisory half is certain even in an acting migration (N-021)                                                                                                                                                                                                                                               |
| GAPS.md  | 11/09/2026 — the Bun map's eight tracers have no Bun to run on                                     | blocks  | Manual provisioning, not a node — carried in the _N-006 to N-013 provisioning_ frontier note; blocks those tracers until an environment exists                                                                                                                                                                                    |

**Unrelated (10):** 31/08 PE-gate markup half and prefix set · 31/08 htmx pinned at major 2 ·
01/09 RUSTSEC advisory invisible (**adjacent** — N-026 edits the same `audit-deps.yml`; a
merge-order note only) · 01/09 no staging/production mail backend · 01/09 two `**Status:**`
vocabularies · 01/09 the `CONTEXT.md` index-row instruction · 02/09 `doc-references.sh` on a
never-shipping tree · 09/09 the security-settings block shipped twice · 16/08 _Still open_:
`COVERAGE.md`'s `-n auto` · 16/08 _Still open_: the `10.0.1.0/24` collision.

---

## Resolved decisions

The destination bounds above were settled at charting and graduate through S-01.

| Node  | Decision                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | Type     | Settled    | Became                                                                         |
| ----- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ---------- | ------------------------------------------------------------------------------ |
| N-001 | Bun's config discovery, manifest enforcement and CLI exit contracts — 12 legs from source, each re-checked by an independent refuter                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     | research | 11/09/2026 | `research/BUN-PACKAGE-MANAGER-CONTRACTS.md`                                    |
| N-002 | **All or nothing, on Linux** (CI and the development host): any tool whose verdict differs from Node's sends the whole map to the fallback — Bun as package manager only, Node the tooling runtime — and a CI job re-proves it on every Bun bump. The fallback is two changes: drop `[run] bun = true` and keep Node in `install.sh`, CI and the prerequisites (re-measured 11/12/2026)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | grilling | 11/12/2026 | [S-02](#slices) acceptance                                                     |
| N-003 | **Hybrid bar:** native Bun config wherever it exists — `trustedDependencies: []` (replaces the default list, which would run 4 of the 9 scripts pnpm denies), the age gate with exact-version excludes (now supported), audit ignores through a script — and a **repo-owned check only for the two gaps**: a blocked build script failing loudly, and the ignored-advisory count; each reports could-not-look when it cannot run. Under FN D8 the lists stay one source serving both managers (N-015). Bar decides whether Bun can be the **default**, not whether pnpm goes . **Widened 11/12/2026 (Sam, Q12) after tracer run 2** measured three frozen false passes on Bun 1.4.5 (no lock, a tampered lock edge, a root dependency already transitive): S-01 adds **four repo checks** — `bun.lock` present; no foreign lock (`pnpm-lock.yaml`, `package-lock.json`); a CI re-resolve of the lock in scratch, diffed against the shipped one; every required peer present after install (a gate-blocked peer is dropped silently at exit 0) — each reporting could-not-look. With the two original gaps that is six repo checks; the ADR records why. **Amended 13/12/2026 (Sam, after tracer run 3):** a lock that fully obeys the 7-day gate still differs from a fresh re-resolve whenever an in-range version matures (96 lines measured), so the **gate is a per-entry age check** — every `bun.lock` entry at least 7 days old against the registry's publish time — and the re-resolve diff stays as a **non-blocking notice** that the lock is stale or an edge was tampered with. Bun never re-checks entries already in a lock (a young lock passes `update`, frozen install and `bun ci` at exit 0; pnpm 12 refuses it), which is why the age check carries the gate. The peer-presence check can read `bun.lock`'s recorded peers offline | grilling | 11/12/2026 | [S-01](#slices) acceptance; S-01's story authors the ADR with the parity table |
| N-004 | **Bun lands after MAP-NATIVE-MOBILE-SURFACE S-01 and MAP-REPLIT-SURFACE N-022**, so it is modelled on the final mobile shape; the slices held on Bun (GATE-PARITY S-08/S-10, UPSTREAM-TRACKING S-01 to S-03, RULE-OWNERSHIP S-08, PROGRESSIVE-ENHANCEMENT S-02) are cut afterwards, Bun-shaped. Both swaps are MAJOR and may share v8.0.0. US008's v7.6.0 key concern is moot — it shipped as v7.10.0 (re-measured 11/12/2026)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | grilling | 11/12/2026 | The P16 cut-plan update (build order); [S-04](#slices)                         |
| N-005 | **A shared composite CI action** that sets up Bun and caches dependencies on `bun.lock`, replacing nine inline `pnpm/action-setup` + `setup-node` pairs; a local action carries across to MAP-FORGE-MIGRATION's Forgejo where `oven-sh/setup-bun` would need mirroring. `test-api.yml`'s path filter widens to the manifests and the lock                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                | grilling | 11/12/2026 | [S-01](#slices) acceptance                                                     |
| N-014 | **The cooldown is 7 days** — already decided by MAP-PIN-DETECT-MOVE (Destination and S-03, 16/10/2026): `minimumReleaseAge = 604800` in `bunfig.toml`, the same value for pnpm-choosing projects from the one list (N-003); the excludes are empty (0 on 11/12/2026), so none carry over. **Bun's gate bugs are measured, not assumed** (Sam, Q6): the tracers run on the **latest Bun** (1.4.5 on 11/12/2026; Sam adds it to nix-config), where #40031 (`bun ci` re-applying the gate to locked versions) and #22689 (frozen-lockfile false pass) are fixed; PR #38995 (peer inside the window) closed unmerged and #25305 (`update --latest` bypasses the gate transitively) closed not planned, so N-009 measures both. **CI installs sit outside the gate where Bun allows it** — a frozen install resolves nothing — and S-01's install path falls back to `bun install --frozen-lockfile` if `bun ci` still re-applies it                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | grilling | 11/12/2026 | [S-01](#slices) acceptance; N-009 tracer                                       |
| N-019 | **The pin is `packageManager` in `package.json`, exact** (`bun@x.y.z`), the field pnpm's pin already uses (`package.json:5`); Copier renders whichever manager the project chose (FN D8). Bun enforces neither `packageManager` nor `engines`, so **`install.sh` and the shared CI action (N-005) read and enforce it** (`setup-bun` can read the field). **The pin mover moves it** after MAP-PIN-DETECT-MOVE's 7-day cooldown, and `pnpm-update.sh` is retired (closing its stale-header GAPS claim). A Nix devShell chosen at FN N-009 would add enforcement, not move the pin                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        | grilling | 11/12/2026 | [S-01](#slices) acceptance                                                     |
| N-008 | **Override parity holds on the web graph** (tracer run 2, Bun 1.4.5 vs pnpm 12.18.0): under equal 7-day gates and with both gates off, every override target present resolves identically, 0 selector violations. The whole graph differs by 3 Bun dedupes to an older copy (gaxios, google-logging-utils, inherits), none an override target — **accepted as parity and recorded in S-01's ADR parity table** (Sam, Q11). Carried: the one `parent>child` rule never fires without the mobile graph (held, Q9); the migrate half is N-010/N-021's; patches are 0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        | tracer   | 11/12/2026 | [S-01](#slices) acceptance and ADR parity table                                |
| N-010 | **Web path, Bun present, Copier 9.19.1** (tracer run 2, a real v7.5.0 project updated to a tagged spike v8.0.0): the project's modified `pnpm-lock.yaml` and `pnpm-workspace.yaml` are **deleted silently**; its own dependencies survive only inside a `package.json` devDependencies conflict; the v8.0.0 versioned migration fires once at `after`; `dependency-drift.sh` reads neither `package.json` nor `bun.lock`; a frozen install is no safety net. **N-021's acting migration owns** carrying the project's pnpm dependencies and workspace edits across, re-deriving the lock with a non-frozen install, and the drift audit reading JavaScript (Sam, Q13). Not covered: the `bun`-absent leg (N-021/S-04), the mobile path (held), CI's unpinned `uvx copier`. A `v7.7.0-pm-boards` migration ran twice — `GAPS.md` 11/12/2026                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | tracer   | 11/12/2026 | [S-04](#slices) acceptance; N-021                                              |
| N-006 | **Audit parity holds** (tracer run 3, Bun 1.4.5 vs pnpm 12.18.0, skeptic-reviewed; Sam, 13/12/2026): both locks re-resolved 7 s apart from the same pins and 7-day gates give the **same 7 advisories** — GHSA ids, packages, numeric ids, severities, ranges and installed vulnerable versions. **Declared versus matched is computable from `bun audit --json` alone** (8 declared, 7 matched; the unmatched entry is mobile-graph-only): the ignore script post-filters by exact GHSA from `url`, because `--json` ignores `--ignore` while the exit code honours it and a short `--ignore` token over-matches by substring. **Path parity is not needed:** both managers match an ignore by advisory, not path; installed versions come back from `bun.lock` with `Bun.semver`, paths through `bun why`. **S-01 carries three conditions:** (1) a failing **scoped** registry makes Bun skip that scope's packages with only a stderr `warn:` and a "skipped" count in the text summary — exit 0 when the rest is clean or ignored, a measured false pass on a high finding (`--json` carries no skip marker) — so the audit script treats any skip as could-not-look; pnpm never consults scope registries for audit at all, so a private scope's names would go to the public endpoint; (2) the ignore-list check knows which graph it reads, since one shared list (N-015) leaves mobile-only entries unmatched on a web-only render; (3) the skip check runs **before** the stale-entry check, or a live high-severity ignore is reported stale. A default-registry failure exits 1 with empty `--json` stdout plus stderr (text mode prints a 30-byte banner). Unmeasured: a real private registry (auth failure, 5xx)                                                                                                                          | tracer   | 13/12/2026 | [S-01](#slices) acceptance; N-015, N-026                                       |
| N-012 | **The web toolchain runs on Bun's runtime with Node-identical verdicts on Linux** (tracer run 3, skeptic-reviewed, locally and on Ubuntu CI; Sam, 14/12/2026): Bruno against the real test stack, eslint, prettier, markdownlint-cli2, the lefthook verdicts, mermaid PNG/SVG (Debian containers) and the MCP startups all matched, so N-002's fallback is not tripped. Bruno's engine-specific error text appears only in the `developer` sandbox, which the repo never selects (the CLI defaults to `safe`; `tests/api.sh` passes no `--sandbox`); mermaid's NixOS failure hits both runtimes alike and sits in `GAPS.md`. **The pnpm- and node-bound call sites** (`lefthook.yml:8,29,79`, `tests/api.sh:179`, `install-hooks.sh`'s node shim, the `lint.sh`/`format.sh`/`api.sh` false fails, 18 scripts, 122 workflow lines, the two trees) **become S-02's acceptance**, met through FN N-037's verb-based helper library — hook arming through its `exec` verb, which writes a byte-identical hook. N-002's CI job re-proves parity on every Bun bump                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | tracer   | 14/12/2026 | [S-02](#slices) acceptance; N-017                                              |
| N-015 | **The supply-chain lists live in a root `supply-chain/` directory, one TOML file per selected ecosystem** (`javascript.toml` here), the shape FN N-037 fixed (Sam, 14/12/2026: 1, 1, 1, 1, 1). It holds the overrides, the build-script allowlist (`trustedDependencies: []`), the 7-day age gate and its exact-version excludes, the audit ignores and the allowed deprecations. **Every entry carries structured fields** — `reason` and `added`, and for an ignore a `recheck` trigger or an `expires` date — and the narrative history in today's 267 comment lines of `pnpm-workspace.yaml` moves to the commit log. **The policy file is the source:** a generator subcommand writes each manager's native config (`package.json`, `bunfig.toml`, or `pnpm-workspace.yaml` / `.npmrc` for the other managers) and the drift gate compares the output with the committed files. **An ignore is verified every run,** after N-006's skip check: it must match a live advisory in the graph it declares, must not be past `expires`, and **fails once a fix is available** — published at least 7 days ago and inside the declared range — which makes "ignore on availability, never on inertia" a check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | grilling | 14/12/2026 | [S-01](#slices) acceptance; N-026                                              |

### What N-001 settled, and where each finding lands

Pointers only — the claims and their citations are in the note.

- **N-003** — three of the four missing controls confirmed at source: audit ignores are CLI-only,
  matched by URL substring and silent when stale; `bun pm untrusted` exits 0 either way, so a
  fail-loud build-script gate must parse its stdout or the install summary; age excludes match
  names only (oven-sh/bun #28967, open). `allowedDeprecatedVersions` maps to nothing — Bun prints
  no deprecation warnings.
- **N-006** — the `bun audit` contract is known from source (both flag forms; `--json` unfiltered;
  the ignored count only on a clean run; exit 1 for findings **and** a registry failure). The
  tracer narrows to finding-by-finding parity with `pnpm audit`.
- **N-007** — the root `package.json` must gain `workspaces` before root `[install]` settings govern
  an install from `code/src/mobile`. A workspace pruned from disk passes a frozen install with a
  note, which suits web-only renders. The token root name is accepted per source; the run proves it.
- **N-009** — `bun outdated` exits 0 whatever it finds, so `update.sh --check` loses its contract;
  it defaults to the current workspace only, which may keep the Expo set out of a root check.
- **N-012 and N-017** — `bunx` reads no project `bunfig.toml`: `[run] bun = true` never reaches it
  (only `--bun`), and neither does the project's age gate or registry. `bun run` reads only the
  current directory's file, so a root `[run]` does not reach scripts run from `code/src/mobile`.
- **N-014** — the age gate touches new resolution only (documented); `bun ci` re-applying it to a
  locked version fails (#40031, open); a required peer inside the window fails the install (PR
  #38995, open).
- **N-019** — Bun enforces neither `engines` nor `packageManager`; the pin is enforced by
  `install.sh` and CI, or not at all.
- **N-020** — `bun.lock` records the root and member names, so a shipped lock carries the token;
  v3 is written only while scoped overrides exist and is unreadable by Bun before 1.4 and by
  Turborepo.
- **N-024** — a frozen install with no `bun.lock` passes and writes nothing; with `pnpm-lock.yaml`
  present it migrates and writes `bun.lock` even when frozen. The lockfile-existence guard is
  mandatory.
- **Release line** — 1.4.0 shipped 20/08/2026, 1.4.2 on 05/09/2026. No release fixes the
  frozen-lockfile false-pass class (#22689 open; PR #41931 open).

---

## Slices

**Provisional** — cut at charting from the build nodes, so every node has a route to a story.
Cuttable only when every node a slice names is `✅`. `Story` is back-filled by `02-story-creation`.

| Slice | Story | Title                                         | Nodes                                                                                                                                                                      | Acceptance                                                                                                                                                                                                                                                                                | Flags                                                                                                                                                                                                                                                                                                 | Carries |
| ----- | ----- | --------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------- |
| S-01  | —     | Bun is the only package manager               | N-001 ✅ · N-003 ✅ · N-004 ✅ · N-005 ✅ · N-006 ✅ · N-007 ⛔ · N-008 ✅ · N-009 ⛔ · N-011 ⛔ · N-014 ✅ · N-015 ✅ · N-016 ⛔ · N-019 ✅ · N-024 ○ · N-025 ○ · N-026 ○ | A clone installs, audits and updates with Bun alone on both render paths; every pnpm 11 control holds through the equivalent N-016 accepted; a missing or drifted `bun.lock` fails every frozen install; an absent `bun` reports could-not-look; no shipped doc cites a deleted pnpm path | Security: supply-chain parity (audit ignores, age gate, build scripts, overrides, patch), lockfile fail-open, `bunx` auto-fetch · QA: integration — both render paths, mobile importer on one lock; negative — absent lock, unreviewed build script, unmatched ignore, registry failure, absent `bun` | —       |
| S-02  | —     | Bun is the web tooling runtime                | N-002 ✅ · N-012 ✅ · N-017 ⛔ · N-027 ○                                                                                                                                   | On a host with no system Node, every web lint, format, markdown, Bruno, pre-commit and MCP leg runs on Bun and returns Node's verdicts on clean and seeded trees; no web CI job installs Node. **Cut only if N-016's Q1 half passes**                                                     | Security: MCP packages' lifecycle scripts stay suppressed; no unpinned `bunx` fetch; the project age gate reaches whatever `bunx` runs · QA: parity — Node vs Bun, clean and seeded; Node-free host; Bruno scripted assertions in both sandboxes                                                      | —       |
| S-03  | —     | Node only where the mobile surface needs it   | N-013 ⛔ · N-018 ⛔ · N-028 ○                                                                                                                                              | A web-only project needs no system Node anywhere; a mobile project needs Node only for the commands N-018 names, pinned in one place, and fails loudly without it; its Expo CI jobs stay green on the shared `bun.lock`                                                                   | QA: integration — mobile CI jobs, `expo export`, jest coverage; manual — Expo Go device loop; negative — Node absent on a mobile project                                                                                                                                                              | —       |
| S-04  | —     | v8.0.0 carries the swap to generated projects | N-010 ✅ · N-020 ⛔ · N-021 ⛔ · N-022 ⛔ · N-029 ○                                                                                                                        | `copier update` from 7.x to 8.0.0 leaves a project on Bun with no pnpm artefacts, whether or not `bun` is on PATH; every instruction the migration cannot act on is visible in the preview before `--apply`; CI exercises that update and a frozen install on both render paths           | Security: the migration never overwrites and always exits 0 · QA: integration — copy at v7.5.0, update to HEAD, both `INCLUDE_MOBILE` paths, `bun` present and absent; regression — preview shows advisory text; drift audit reports the swap truthfully                                              | —       |
| S-05  | —     | Doctrine names Bun                            | N-023 ⛔ · N-030 ○                                                                                                                                                         | No shipped instructional doc presents pnpm or `npx` as the toolchain; the raw-invocation rule has one owner naming Bun's binaries; the supply-chain rationale sits beside, or routes to, each control; every doc gate passes with no new length allowance                                 | QA: doc gates — `docs-length` (`audits/CONTEXT.md` not grown, as the gate measures it), `doc-references` (deleted paths, `bun.lock`), `doctrine-drift` banned rows, `docs-pairing`                                                                                                                    | —       |

**Node state:** `✅` resolved · `○` open · `⛔` open **and** blocking.

---

## Frontier

Dependency order, unblocked first. **Takeable now (14/12/2026): nothing** — N-012 and N-015 settled (Sam, 14/12/2026); every remaining grilling node waits on a tracer, and the tracers on MAP-REPLIT-SURFACE N-022. _Edge 22/12/2026: MAP-REPLIT-SURFACE N-022 settled 22/12/2026 (Sam): the RN tree is **re-gated, not retired** — `MOBILE_STACK` (none / react-native / native) replaces `INCLUDE_MOBILE`, react-native only with a Replit workspace, and EAS ships; the Expo legs now wait only on MAP-NATIVE-MOBILE-SURFACE S-01 (N-004's landing order)._ Tracer run 3 settled N-006 and N-009's web half (Sam, 13/12/2026). N-007's mobile half, N-011, N-013 and N-009's Expo leg wait on MAP-REPLIT-SURFACE N-022 (Q9).

| Node  | Decision                                                                                                                                                | Type     | Blocked by                                                           | Blocking a story? |
| ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | -------------------------------------------------------------------- | ----------------- |
| N-007 | Does Bun install the template's manifests as they are, on both render paths                                                                             | tracer   | MAP-REPLIT-SURFACE N-022 ✅ (mobile path; the web half is recorded)  | yes               |
| N-009 | Do root `bun update --latest` and `bun outdated` keep the **Expo SDK set** intact (the web/root half is recorded under _Tracer run 3_; Sam, 13/12/2026) | tracer   | MAP-REPLIT-SURFACE N-022 ✅ (the Expo leg; the web half is recorded) | yes               |
| N-011 | Do Metro and Jest resolve from Bun's isolated store, with Node still the runtime                                                                        | tracer   | N-007, MAP-REPLIT-SURFACE N-022 ✅                                   | yes               |
| N-013 | Does the mobile toolchain run on Bun's runtime, or does Node stay its runtime                                                                           | tracer   | N-002, N-011, MAP-REPLIT-SURFACE N-022 ✅                            | yes               |
| N-016 | **Go/no-go** — proceed, degrade to package manager only, or stop                                                                                        | grilling | N-003, N-006, N-007, N-008, N-009, N-011, N-014                      | yes               |
| N-017 | How the runtime is switched — root bunfig, per-call-site `--bun`, or a hybrid — and how the mobile scripts choose theirs                                | grilling | N-013                                                                | yes               |
| N-018 | The Node boundary, stated once, and where Node is pinned when it is mobile-only                                                                         | grilling | N-012, N-013, N-017                                                  | yes               |
| N-020 | Does `bun.lock` ship in the template, or is it excluded and regenerated per project                                                                     | grilling | N-007, N-010                                                         | yes               |
| N-021 | Which parts of the v8.0.0 migration act and which advise, and what it does with no `bun` on PATH                                                        | grilling | N-008, N-010, N-015, N-020                                           | yes               |
| N-022 | What the update preview must show for v8.0.0 — advisory text, and a toolchain swap `dependency-drift` reports truthfully                                | grilling | N-019, N-021                                                         | yes               |
| N-023 | Who owns the raw-invocation ban list, and which binaries it names after the swap                                                                        | grilling | N-018                                                                | yes               |
| N-024 | Build — Bun manifests, bunfig, lock and install path; syntek-base's own clones and worktrees switched                                                   | build    | N-003, N-014, N-015, N-016, N-019                                    | no                |
| N-025 | Build — every pnpm call site, hook and CI install moved to Bun, with could-not-look reporting                                                           | build    | N-005, N-007, N-011, N-016, N-019                                    | no                |
| N-026 | Build — the supply-chain gates re-pointed at Bun                                                                                                        | build    | N-006, N-007, N-009, N-015, N-016, N-019                             | no                |
| N-027 | Build — the web toolchain runs on Bun's runtime                                                                                                         | build    | N-002, N-012, N-017                                                  | no                |
| N-028 | Build — Node only where the mobile surface needs it                                                                                                     | build    | N-013, N-017, N-018                                                  | no                |
| N-029 | Build — v8.0.0 carries the swap to generated projects                                                                                                   | build    | N-004, N-020, N-021, N-022                                           | no                |
| N-030 | Build — doctrine and docs re-derived for Bun                                                                                                            | build    | N-015, N-018, N-019, N-023                                           | no                |

### Frontier notes — the evidence each node starts from

Pointers, not reasoning. **Re-measure before leaning on any of them** (RESOLVE Step 1). N-001's
findings are listed under _Resolved decisions_ and are not repeated here.

- **N-002** — `run.bun` is on by default whenever `node` is absent from PATH, so the fallback is
  two changes: drop the bunfig line **and** keep Node in `install.sh`, CI and the prerequisites.
  Open: all-or-nothing vs per-tool carve-out; which platforms must pass; proven once or re-proven
  per Bun bump.
- **N-003** — four controls have no native counterpart: `audit.ignore` is CLI-only in Bun (four
  call sites); `strictDepBuilds` fail-loud has none (Bun's default trusted list would run 4 of the 6
  scripts pnpm denies — esbuild, lefthook, msw, sharp); age excludes take names, not versions;
  MAP-GATE-PARITY N-024 reads an ignored count Bun prints only on a clean run.
- **N-004** — the swap is v8.0.0; Copier fires a key only when `to >= key > from`, so US008's
  v7.6.0 key must land first or be re-keyed. Cross-map slices still pnpm-shaped: MAP-GATE-PARITY
  S-08, S-10; MAP-UPSTREAM-TRACKING S-01 to S-03; MAP-RULE-OWNERSHIP Q19 / US006;
  MAP-PROGRESSIVE-ENHANCEMENT S-02 (`@eslint/css`).
- **N-006** — `check-security.sh:47-48` greps pnpm's "severity" wording, which Bun's summary lacks —
  a skip that reads as a pass. The `--json` output carries the GHSA id only inside `url`.
- **N-007** — the root manifest's name is the `<%PROJECT_SLUG%>` token; `code/src/*` holds
  directories with no `package.json`; `check-lockfiles.sh:145` uses a root `node_modules/` as its
  presence signal.
- **N-008** — 16 bare names, 7 `pkg@range` selectors, 3 `parent>child` rules; the Jest 29 pair
  depends on most-specific-wins. Scoped rules stamp `bun.lock` v3.
- **N-009** — today `update.sh` runs `pnpm update --latest` without `-r`, which never enters the
  mobile importer; Bun's root update also moves every workspace's transitive dependencies.
  oven-sh/bun #25305 (update bypasses the age gate transitively) was **closed not planned** (03/12/2026), so the gap stands and the tracer measures it, with PR #38995's peer-in-window case (closed unmerged).
- **N-010** — Copier 9.17.0's update order was read from source, not run; CI's `uvx copier` is
  unpinned.
- **N-011** — a pnpm migration gets `configVersion 1`, so the isolated linker; there is no
  `metro.config.*`. Bites under the fallback too, because Q3 puts mobile on the shared lock.
- **N-012** — lefthook's hook template has no bun branch and falls back to `index.js` (needs
  `node`); `mcp-mermaid`'s PNG output launches Chromium through Playwright.
- **N-013** — Expo's using-bun page names Node only for `create expo` and `expo prebuild`, and is
  **silent** on start, export, Metro and Jest — the boundary rests on silence, not a statement.
- **N-014** — pnpm 11 defaults `minimumReleaseAge` to 1440 minutes and the repo sets none; Bun's
  default is off, so bunfig needs `86400` just to stand still. All 13 excludes are inert today.
- **N-015** — overrides, patches and `trustedDependencies` move to root `package.json` (no
  comments); age gate and linker to `bunfig.toml`; ignores become CLI flags.
- **N-019** — candidate homes: `packageManager: bun@x`, `.bun-version`, `engines.bun`.
- **N-020** — `pnpm-lock.yaml` ships today because pnpm keys importers by path; `bun.lock` keys
  workspaces by name. The `uv.lock` precedent excludes and regenerates.
- **N-021** — a migration cannot install Bun; a non-zero exit aborts every later migration
  (outlawed at v2 and v7); deleting the pnpm artefacts turns Bun's auto-migration into a fresh,
  unpinned resolve.
- **N-022** — `dependency-drift.sh` keeps digits only, so `pnpm@11.25.0` → `bun@1.x` reads as a
  BLOCKING major move; it cannot see removed pins, a new `setup-bun`, `bun.lock` or `bunfig.toml`.
- **N-023** — 46 shipped non-record files restate the ban, with lists that disagree (three still
  ban `next`).
- **N-024 to N-030** — deliverables are named in each build node; S-01 is atomic because deleting
  the lock breaks every pnpm call site at once.

**Tracer run 1 — 11/12/2026, Bun 1.4.5, Copier 9.19.1, at `8b11ce4f`; an independent skeptic
downgraded every verdict to PARTIAL.** Run against **today's** template (pnpm lock shipped, mobile
tree present), which is a transition S-01 never ships, so **none settles its node**; Sam ruled
(Q8) that they re-run against a destination-shaped spike — `bun.lock` shipped, no pnpm files, no
mobile tree, equal age gates on both resolvers, the full graph pinned — with N-010 from a real
v7.5.0 base to a tagged spike and N-009's peer leg on a registry package. What run 1 still shows:

- **N-006** — same 8 GHSA ids from `bun audit` and `pnpm audit` on the mobile graph; declared vs
  matched ignores is computable from the unfiltered `--json` `url`s; Bun's `N ignored` prints only
  on a clean run; ignores match by **substring**, so a short id can hide more than intended.
- **N-007** — the web-only render's `pnpm-lock.yaml` carries an importer for the absent
  `code/src/mobile` (`pnpm-lock.yaml:225`); Bun refuses to migrate it and a plain `bun install`
  re-resolves silently with exit 0. A non-frozen install **rewrites `package.json`** (adds
  `workspaces` and the overrides). Its "frozen writes no `bun.lock`" contradicts N-001's source
  reading and is re-measured.
- **N-008** — **32 overrides = 10 bare · 21 `pkg@range` · 1 `parent>child`** (recounted at
  `9e682845`); no Jest 29 pair remains — the scoped js-yaml rule is the most-specific case, and it
  holds. `esbuild@<0.28.1` matches nothing in any graph.
- **N-009** — **#40031 fixed on 1.4.5**; the 7-day gate held on root and recursive updates;
  `bun outdated` exits 0 whatever it finds and needs `-r` to reach a workspace;
  `bun update --latest -r` breaks an SDK-coupled set.
- **N-010** — a project-modified `pnpm-lock.yaml` is **deleted silently** on update (as in
  MAP-NATIVE-MOBILE-SURFACE N-001's `/prototype`); `dependency-drift.sh` reported "no drift" while
  `package.json` was conflict-marked.
- **N-012** — eslint, prettier and markdownlint-cli2 gave Node-identical verdicts on Bun's runtime
  in a Node-free shell, on matched (not fully pinned) versions; the pre-commit hook failed because
  `lefthook.yml` calls `pnpm exec`; the three npx MCP servers started under `bunx` with no Node.

**Tracer run 2 — 11/12/2026, against a destination-shaped spike** (`bun.lock` shipped, no pnpm
files, no mobile tree, equal 7-day gates; tagged `v7.11.0`, `v7.99.0-pnpm`, `v8.0.0`; an
independent skeptic reviewed every verdict). N-008 and N-010 settled (Resolved). N-007's web half
is recorded on its row. **Parked (Sam, Q14), with the run-3 spec:**

- **N-006** — both locks re-resolved **in one sitting** from the same pins and gates (N-008's
  method) before auditing; the scoped-registry failure case; a ruling on path parity (Bun's `--json`
  carries no paths or installed versions). Run 2 found: identical ids, packages and versions on the
  graphs' intersection; `--json` ignores `--ignore` while the exit code honours it, so the ignore
  script post-filters by GHSA `url`; a registry failure and findings both exit 1, told apart by
  empty stdout plus stderr.
- **N-009** — a pnpm control for the unresolvable-peer case, a registry-package version of it, and
  a check that every package in the post-`update --latest` lock is at least 7 days old (#25305).
  Run 2 found: the gate holds for a resolvable peer; an unresolvable required peer is dropped at
  exit 0; `bun outdated` exits 0 with outdated rows; a tampered lock edge passes frozen.
- **N-012** — the Bruno suite against the test stack, a Node-leg pre-commit comparison, an Ubuntu
  CI leg (a throwaway branch push, on Sam's go-ahead), and mermaid PNG with naturally provisioned
  browsers. Run 2 found byte-identical eslint, prettier, markdownlint, lefthook and MCP results on
  Bun and Node from one install; `.mcp.json` and `.codex/config.toml` still launch servers with
  `npx`; the rendered tree fails its own prettier and markdownlint baselines on both runtimes.

**Tracer run 3 — 13/12/2026, Bun 1.4.5 against pnpm 12.18.0** (the repo pins pnpm 12 now; this
map's earlier text says pnpm 11), each leg re-run by an independent skeptic. N-006 settled (Resolved).

- **N-009, web/root half — settled (Sam, 13/12/2026); the Expo leg stays open on the row.** A
  gated `bun update --latest` left all 654 lock entries at least 7 days old against the registry's
  publish times; the skeptic's 10-day-baseline test moved 48 transitive packages, every one onto a
  version at least 7 days old, so the gate does filter re-resolution (#25305 as filed does not occur
  from a gated lock). **Bun never re-checks entries already in a lock**: a young lock passes
  `update`, `update --latest` (which also raises the `package.json` ranges to the young versions),
  frozen install and `bun ci` at exit 0, while pnpm 12 refuses it (`ERR_PNPM_MINIMUM_RELEASE_AGE_VIOLATION`)
  — N-003's per-entry age check is the gate for it. A required peer that cannot resolve is dropped
  at exit 0 (a registry parent warns once on stderr, on the resolving run only; frozen install and
  `bun ci` are silent), pnpm fails naming the peer; `bun outdated` exits 0 with outdated rows and
  shows the gated version as Latest; a tampered lock edge passes frozen install and `bun ci`.
  `pnpm update --latest` rewrites `packageManager` (12.18.0 to 12.27.0) even on a failed run — an
  input to N-019 for pnpm-choosing projects. The research note's "no warning even under
  `--verbose`" holds only for a `file:` parent. The repo sets no pnpm age gate today.
- **N-012 — PARTIAL (Sam, 13/12/2026); the node stays open.** **Every tool verdict matched on Bun
  and Node, locally and on the Ubuntu CI leg** (throwaway branch `pm/bun-run3-ci-probe`), so
  nothing measured trips N-002's fallback: Bruno against the real test stack (clean and seeded, safe
  and developer sandboxes), eslint, prettier, markdownlint-cli2 (whole tree and seeded files), the
  lefthook verdicts, mermaid PNG/SVG and the MCP server startups. Two narrowings from the skeptic:
  Bruno's error **text** differs between engines in the developer sandbox (V8 vs JavaScriptCore
  wording; the verdicts do not), and mermaid PNG parity is proven in Debian 13 containers only — on
  NixOS both runtimes fail alike (the `GAPS.md` entry of 13/12/2026). **PARTIAL, because the
  shipped call sites cannot run in a Bun project:** `lefthook.yml:8,29,79` and
  `code/src/scripts/tests/api.sh:179` call `pnpm exec` (exit 127 Node-free; pnpm 12 refuses with
  `ERR_PNPM_OTHER_PM_EXPECTED` in a `packageManager: bun@…` tree); `install-hooks.sh` cannot arm
  the hook without `node`, because `.bin/lefthook` is `index.js` under `#!/usr/bin/env node`
  (`bun --bun node_modules/.bin/lefthook install` writes a byte-identical hook); `syntax/lint.sh`,
  `format.sh` and `api.sh` report pnpm's refusal as a **false fail** (Node-free, `lint.sh` correctly
  reports could-not-look, exit 3); 18 scripts and 122 workflow lines (119 whole-word) call pnpm; and
  the `CONTEXT.md` and `.copier/README.md` trees list the pnpm files, so `sync-trees` and
  `template-integrity` fail a clean commit. That inventory is the work S-02 and N-017 must cover.
  Evidence kept outside the repo: `~/.local/share/syntek-base-evidence/13-12-2026/bun-run3/`.
- **Speed — input to N-016, never to N-012's verdict** (13/12/2026; Bun 1.4.5, pnpm 12.18.0,
  hyperfine; one install shared by both runtimes for the tool rows, exit codes matched). CI is
  `ubuntu-latest` run `49167231964`, Node 26.13.1; local is an i9-9900K (16 threads, 31 GiB), Node
  26.13.0, independently re-run by a skeptic at lighter load with every row confirmed.

  | Benchmark          | CI: Bun       | CI: Node/pnpm | Local: Bun       | Local: Node/pnpm | Local Bun ÷ other |
  | ------------------ | ------------- | ------------- | ---------------- | ---------------- | ----------------- |
  | Install, cold      | 0.88 s ± 0.34 | 2.29 s ± 0.57 | 1.217 s ± 0.037  | 2.178 s ± 0.370  | 0.56              |
  | Install, warm      | 208 ms ± 47   | 429 ms ± 8    | 166.3 ms ± 2.6   | 496.6 ms ± 21.7  | 0.33              |
  | eslint             | 397 ms        | 616 ms        | 275.6 ms ± 10.4  | 410.2 ms ± 7.3   | 0.67              |
  | prettier `--check` | 25.2 s        | 22.7 s        | 22.236 s ± 0.624 | 21.142 s ± 0.616 | 1.05              |
  | markdownlint-cli2  | 12.9 s        | 13.3 s        | 12.474 s ± 0.188 | 12.745 s ± 0.373 | 0.98              |
  | Startup `-e 0`     | 3.6 ms        | 23.8 ms       | 2.6 ms ± 0.2     | 23.6 ms ± 2.5    | 0.11              |

  **Reading:** the package manager is where Bun saves time — installs 2–3× faster, with far less
  memory (local peaks about 125–130 MiB cold and 19 MiB warm against pnpm's 570–860 MiB and
  240 MiB). The runtime does not speed up the two slowest jobs, prettier (5–11% slower) and
  markdownlint (even), which are about 35 of the ~37 measured tool seconds: they spend their time on
  the large Markdown (`CHANGELOG.md`, `RELEASES.md`), while eslint's small surface is dominated by
  start-up. **Evidence for N-016's "package manager only" option, not for switching the runtime.**
  "Cold" is a cold package cache, not a cold network or page cache; pnpm's cold times varied
  ±17–31% with the network. Unmeasured: macOS, Windows, WSL, aarch64, a quiet-machine local run.
  The method is the handoff guide of 13/12/2026; raw results in
  `~/.local/share/syntek-base-evidence/13-12-2026/speed-local/`.

**Carried from `GAPS.md` on 01/11/2026**, when a claimed entry left the register
(`.claude/CLAUDE.md` Section 9). Each was measured on the date it names; re-measure first.

- **N-006 to N-013 provisioning — manual work, not a node** (GAPS.md, 11/09/2026, "the Bun map's
  eight tracers have no Bun to run on"). On 11/09/2026 `command -v bun` was empty on the
  development host (Node v24.13.0, pnpm 11.25.0); the overrides set a floor of Bun 1.4.0. Every
  tracer runs in a throwaway worktree or scratch clone, **never this tree**, and between them they
  need: a Bun >= 1.4.0 binary (**the latest Bun, 1.4.5 on 11/12/2026** — Sam adds it to nix-config; the host had 1.4.4); scratch Copier renders on both `INCLUDE_MOBILE` paths at a pinned
  Copier version (CI's `uvx copier` is unpinned; the local copy is 9.17.0); a scratch project
  generated at `--vcs-ref=v7.5.0` with one added dependency committed, so its `pnpm-lock.yaml`
  diverges from the template's (N-010); a Node-free shell — a container, or a PATH scrubbed of
  `node`, `npx`, `pnpm` and `corepack` — with the test stack up for the Bruno leg (N-012, N-013);
  an Expo Go device on the LAN for the manual `server.sh` check; and a throwaway branch with a Bun
  job on ubuntu runners for CI parity, dispatched by hand because `test-api.yml`'s path filter skips
  a JS-only change unless N-005 widens it. Sam decides where Bun is installed. Retired when the
  first tracer has run.
- **N-024 / S-01 — `install-frontend.sh --local` hands two stray arguments to `sudo rm -rf`**
  (GAPS.md, 11/09/2026). `code/src/scripts/development/install-frontend.sh:79-81` ends the path
  line of its `sudo rm -rf` with a line continuation, so `log "Removed."` is parsed as two further
  arguments: `--local` (and `--clean`) runs `sudo rm -rf "$PROJECT_ROOT/node_modules" log Removed.`
  from the project root and never prints "Removed.". Latent, not live, on 11/09/2026 — neither
  `log` nor `Removed.` existed at the root — but anything later named `log` there is deleted as
  root, silently; root `install.sh:421` reaches it on every first-time setup. The step's premise is
  stale too: no image installs Node (`code/src/docker/django/CLAUDE.md`). Class **B**. It should
  not wait for this epic: fix through `bugfix` (drop the trailing `\`, and decide whether a `sudo`
  removal still has a reason to exist); if still open when N-024 rewrites the file, S-01 retires
  it. Retired when `--local` passes exactly one path to `rm`.
- **N-019 / N-026 — `pnpm-update.sh`'s header claims files it no longer updates** (GAPS.md,
  16/08/2026 sitting, _Still open_). Retired when the script is removed or replaced by the Bun pin
  mover and no header names a file the script does not touch.

---

## Fog of war

- **F-01 — Rollback after v8.0.0** — Copier cannot update a project back to 7.x; the escape route if a
  Bun release regresses a gate after release is undefined.
- **F-02 — Bun maturity** — nested overrides, transitive update and `bun.lock` v3 landed in 1.4 (PR
  merged 14/08/2026, released 20/08/2026), under a month before this chart.
- **F-03 — Copier `_tasks` on update** — whether the temp-dir renders also run ungated tasks (two or three
  lock resolves per update), and whether the existing `uv lock` task already merges `uv.lock`, a
  latent defect a `bun.lock` task would inherit.
- **F-04 — Project-authored config** — how many generated projects carry their own overrides, patches or
  ignores; this sizes the migration's advisory half.
- **F-05 — Scoped registries** with no advisory endpoint, which `bun audit` reports as skipped at exit 0.
- **F-06 — Editors** — Zed and VS Code run ESLint and Prettier on their own Node; nobody has asked whether
  "Bun runtime" reaches them.
- **F-07 — MCP process environment** — the cwd Claude Code gives MCP servers matters only if the switch
  relies on a local bunfig reaching `bunx`, which N-001 found it never does.
- **F-08 — `process.version`** under Bun against eslint's and markdownlint-cli2's engines floors.
- **F-09 — Mobile edges** — Bun's hoist fallback vs Expo's phantom dependencies (only if N-011 fails);
  Metro on a physical device; EAS finding the root `bun.lock` (only once EAS is adopted).
- **F-10 — Neighbouring records** — MAP-PROGRESSIVE-ENHANCEMENT (still Charting) cites pnpm three times;
  the story-plan template's raw-command exception; a Node row in `post-pr-comment.sh`'s table.

---

## Out of scope

| Ruled out                                                                        | Why                                                                                                                                                    |
| -------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Bun as a bundler; replacing Metro                                                | Q2 — the web surface has no build step by doctrine, and Metro stays for mobile                                                                         |
| Removing Node from a mobile project                                              | Expo still needs Node LTS for `create expo` and `expo prebuild`; the boundary itself is N-018                                                          |
| The Python (uv, pip-audit) and Rust (cargo-deny) supply chains                   | Unchanged by the swap                                                                                                                                  |
| Node bundled by basedpyright (`nodejs-wheel`) and the Playwright driver          | Each ships its own; no doc may therefore claim "no Node" outright                                                                                      |
| Authoring `renovate.json` and the Renovate setup                                 | MAP-UPSTREAM-TRACKING N-009 owns it; this map only moves its target to Bun's managers, via N-004                                                       |
| EAS Build adoption and `eas.json`                                                | None exists; paid cloud builds are out of scope per `02-STACK.md`                                                                                      |
| Rewriting CHANGELOG, RELEASES, VERSION-HISTORY and dated PM records              | Dated records of the tree at their time are never rewritten                                                                                            |
| The vendored `.agents/skills/cloudinary-react` text (`npm install`)              | Third-party, managed by `skills-lock.json`                                                                                                             |
| Pre-Bun gate defects found on the way                                            | Put to Sam as `GAPS.md` candidates, 11/09/2026 — this map's only where a slice rewrites the exact lines (N-025, N-029)                                 |
| Collapsing restated doctrines beyond the raw-invocation ban list                 | In scope only for that one rule, and only if N-023 chooses route-don't-restate                                                                         |
| Which managers each ecosystem offers; JavaScript framework runtimes and bundlers | MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-037, N-009 and N-018 (15/11/2026). The former row "A Copier `pnpm \| bun` choice" was reversed by FN D8 and removed |

---

## Session log

| Date       | Node settled                  | Outcome                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                | Frontier redrawn    |
| ---------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------- |
| 11/09/2026 | CHART                         | Destination pinned (Q1–Q5); 6 surface scouts + an independent critic drew 30 nodes and 5 slices; N-001 dispatched                                                                                                                                                                                                                                                                                                                                                                                                                                      | [x]                 |
| 11/09/2026 | N-001                         | 12 legs answered from Bun's source at `6b394bf`, each survived an independent refuter; 5 run-only legs folded into N-006, N-007, N-009, N-012                                                                                                                                                                                                                                                                                                                                                                                                          | [x]                 |
| 16/10/2026 | none (edge recorded)          | The `pnpm-update.sh` claim meets S-03 on MAP-PIN-DETECT-MOVE (a 7-day cooldown for tool moves; re-pointed from S-01 at that map's Step 8a, same day); recorded in the `pnpm-update.sh` Register claimed row's Retired-by cell                                                                                                                                                                                                                                                                                                                          | n/a — no node moved |
| 15/11/2026 | none (edge recorded)          | Three edges recorded under Notes — React Native's retirement (input to N-004), JavaScript framework profiles owned by MAP-FRAMEWORK-NEUTRAL-FOUNDATION (Q2/Q4 scoped, one Out-of-scope row), a Nix devShell as a candidate pin home (input to N-019)                                                                                                                                                                                                                                                                                                   | n/a — no node moved |
| 15/11/2026 | none (bounds amended)         | Sam made the package manager a Copier choice with Bun the default (FN D8): amendment recorded beside the destination bounds, the `pnpm \| bun` Out row removed, the package-manager edge names N-015, N-016, N-020, N-021, N-023, N-026 and N-029 as affected                                                                                                                                                                                                                                                                                          | n/a — no node moved |
| 11/12/2026 | N-002 · N-003 · N-004 · N-005 | Batch 1 (Sam, Q1 to Q5) after a re-measure: Bun 1.4.4 now on the host; counts drifted (32 overrides, 0 patches, 8 audit ignores, 9 build denials, 0 age excludes); Bun's age excludes now take versions; US008's v7.6.0 concern moot. Q1's Node boundary restated for React Native on Replit                                                                                                                                                                                                                                                           | [x]                 |
| 11/12/2026 | N-014                         | Cooldown taken from MAP-PIN-DETECT-MOVE (7 days). Bun issue states re-measured: #40031 and #22689 fixed; #38995 unmerged and #25305 not planned, so N-009 measures both. Tracers run on the latest Bun (1.4.5); Sam adds it to nix-config (Q6)                                                                                                                                                                                                                                                                                                         | [x]                 |
| 11/12/2026 | N-019                         | The Bun pin is `packageManager` in `package.json`, exact, enforced by `install.sh` and the shared CI action, moved by the pin mover after the 7-day cooldown; `pnpm-update.sh` retires (Sam, Q7). Every takeable node is now a tracer                                                                                                                                                                                                                                                                                                                  | [x]                 |
| 11/12/2026 | none (tracers)                | Run 1 of N-006 to N-010 and N-012 (Bun 1.4.5) plus an independent skeptic: every verdict PARTIAL, none settles a node (evidence under Frontier notes). Sam: re-run against a destination-shaped spike (Q8); N-011, N-013 and N-009's Expo leg wait on MAP-REPLIT-SURFACE N-022 (Q9); three template defects to `GAPS.md` (Q10)                                                                                                                                                                                                                         | [x]                 |
| 11/12/2026 | N-008 · N-010                 | Tracer run 2 against a destination-shaped spike, skeptic-reviewed. N-008 settled (dedupe drift accepted, Q11); N-010 settled for the web path, its migration duties handed to N-021 (Q13); N-003 widened to six repo checks after three measured frozen false passes (Q12); N-006, N-009, N-012 parked with a run-3 spec (Q14). Research note corrected (two rows refuted on 1.4.5)                                                                                                                                                                    | [x]                 |
| 13/12/2026 | N-006 · N-009 (web)           | Tracer run 3 (Bun 1.4.5 vs pnpm 12.18.0), skeptic-reviewed. N-006 settled with three S-01 conditions (scoped-registry skip is could-not-look; a graph-aware ignore check; the skip check first) (Sam, Q1); N-003's gate becomes a per-entry age check with the re-resolve diff as a notice (Sam, Q2); N-009's web half settled and the node narrowed to its Expo leg (Sam, Q3). N-012's evidence pending                                                                                                                                               | [x]                 |
| 14/12/2026 | none (evidence recorded)      | N-012 run 3 recorded as PARTIAL (Sam, 13/12/2026): tool verdicts identical on Bun and Node locally and on Ubuntu CI, but the shipped call sites are pnpm- and node-bound (inventory under _Tracer run 3_); the node stays open. Bun-vs-Node speed sets (CI and local, skeptic-confirmed) recorded as input to N-016 — installs 2–3× faster, the slow tool jobs not faster                                                                                                                                                                              | n/a — no node moved |
| 14/12/2026 | N-012 · N-015                 | Both settled as recommended (Sam: 1, 1, 1, 1, 1, 1). N-012: Linux parity holds; the call-site inventory becomes S-02 acceptance through FN N-037's helper library; Bruno's text difference is `developer`-sandbox only and unused. N-015: root `supply-chain/` directory, TOML per ecosystem, structured `reason`/`added`/`recheck`/`expires` fields, the policy file the source with a generator and drift gate, ignores verified live and failed once a fix is available (7-day-aged, in range). N-017 now waits on N-013 alone; nothing is takeable | [x]                 |

---

## Gate to stories

- [x] Destination and out-of-scope bounds confirmed (Sam, 11/09/2026)
- [x] Every open `GAPS.md` / `DEFERRED.md` entry triaged — 2 closes · 2 blocks · 10 unrelated
- [x] Every claimed entry names what will retire it; nothing closed here (two entries **appended**;
      claimed entries removed from the register 01/11/2026 under the claimed-means-gone rule)
- [x] Every knowable decision is a node or in fog of war
- [x] Every node typed and blocker-wired
- [ ] **Every node marked "blocking a story" is resolved** — 11 open
- [x] Every resolved node links to the artefact it became
- [x] Every slice has a flag manifest — provisional

**Stories may be cut in `workflows/02-story-creation/` once the boxes above are ticked.**

<!-- UPDATED 03/11/2026 (US002 Step H): S-05's QA cell read "`docs-length` (`audits/CONTEXT.md` at 298/300)" until then; a standing guard cites the gate, not a number, and the figure was 299 by 16/09/2026. -->
