# Handoff — PM map resolve pass: FRAMEWORK-NEUTRAL-FOUNDATION rounds 13+, Bun run 3, speed probes — 13/12/2026

## Goal

Resolve every feature map, as far as feasible, **before** the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). This session
took MAP-FRAMEWORK-NEUTRAL-FOUNDATION from 2 blocking nodes to 1, ran Bun tracer run 3 on
MAP-BUN-TOPOLOGY, swept Replit's runtime versions, and measured Bun against Node for speed.

## Done

**Pushed:** `pm/resolve-framework-neutral-foundation` up to `f0d126cf` (later commits below are
local), `pm/resolve-bun-topology` at `6f813da7`. **Merged:** PR #49 (`deps/django-6.1.4`) into
`dev` (`8b84b5ac`) — Django 6.1.3 to 6.1.4 for seven CVEs, floor `django>=6.1.4`.

On `pm/resolve-framework-neutral-foundation` (first-parent, oldest first):

- `5b30416d` — **N-070** opened: the `docs-pairing.sh` defects (now five) as a build node in S-15.
- `6ac366b4` — **N-011** (standalone Rust CLI renders and updates with no Python, perl, uv or
  Docker; a template move needs a `before`-stage migration or Copier silently deletes the
  developer's edit) and **N-012** (Laravel slots in; gates and routing stay Django-bound) measured.
- `2cab0340` — **N-013 settled** (Sam: 3, 1, 2, 2, 1, 3): the whole D15 matrix maintained first,
  each profile admitted by proof; today's optional surfaces kept; `stack-` plus backend routing
  token; x86_64 and aarch64. Live tracer defects to `GAPS.md`; profile-only ones opened **N-071**.
- `42643810`, `db52df16` — **N-063 amended**: env files in `code/src/env/`, one per environment
  (`dev`, `test`, `staging`, `production`, each with `.example`); seed data stays in each package.
- `d944734e` — merged `chore/env-dir-move` (the env move, its Copier migration, every reference).
- `42c06ce4` — **N-023 measured** (NixOS and Debian/Ansible: validation and recovery provable in
  isolation, with conditions); `research/REPLIT-RUNTIME-VERSIONS.md`; MAP-REPLIT-SURFACE **N-023**
  (facts), **N-024** (package-manager spike), **N-025** (skills carry no model on Replit).
- `840a9379` — N-025 also blanks `context:` and `agent:` on a Replit target (Sam).
- `11d0075c` — merged `origin/dev` (Django 6.1.4); `f0d126cf` — a `GAPS.md` citation fixed.
- `2bc20fd7` — `GAPS.md`: project MCP config fetches three servers unpinned; mcp-mermaid fails on
  NixOS. **Not pushed yet.**

On `pm/resolve-bun-topology` (`6f813da7`): run 3 — **N-006 settled** with three S-01 conditions
(Sam Q1); **N-003's gate** is now a per-entry age check, the re-resolve diff a notice (Q2);
**N-009's web half settled**, the node narrowed to its Expo leg (Q3).

**Map state:** FN 22 open, **1 blocking (N-037)**, 49 resolved. Bun 20 open, 13 blocking.
**Housekeeping:** nix-config gained `ansible-lint`, `cloud-utils`, `hyperfine` (Sam, rebuilt).
Worktrees removed: `deps/django-6.1.4` (branch deleted locally and on origin),
`chore/env-dir-move` and `pm/framework-neutral-scope` (branches kept, by Sam's choice).

## In-flight

- **N-012 (Bun) — Sam ruled PARTIAL, not yet written.** Anchor
  `project-management/src/01-FEATURE-MAPS/MAP-BUN-TOPOLOGY.md:208` (row) and `:327` (_Tracer run
  3_ notes) in `../syntek-base-pm-resolve-bun-topology`. Record: tool verdicts identical on Bun and
  Node locally and on Ubuntu CI; PARTIAL because the call sites cannot run in a Bun project —
  `lefthook.yml:8,29,79` and `code/src/scripts/tests/api.sh:177` use `pnpm exec`;
  `install-hooks.sh` needs `node`; `lint.sh`, `format.sh` and `api.sh` report pnpm's refusal as a
  false fail; 18 scripts and 122 workflow lines call pnpm; the trees list pnpm files. Evidence:
  journal `~/.claude/projects/-home-sam-desktop-Repos-syntek-syntek-base/76fe82cc-1d2a-4089-bef2-dd1c8aec3d2a/subagents/workflows/wf_6acd04ac-60e/journal.jsonl`.
- **Speed results — record on the Bun map as input to N-016** (`MAP-BUN-TOPOLOGY.md:211`). Both
  sets are complete and agree: CI and local tables in the guide's section 5 below. The local run
  was skeptic-confirmed at lighter load; full output in
  `.../subagents/workflows/wf_8835641e-e2f/journal.jsonl`, raw JSON in
  `~/.local/share/syntek-base-evidence/13-12-2026/speed-local/` (results, skeptic results, run scripts).
- **N-037 is now takeable** (FN map `:318`): it waited on MAP-BUN-TOPOLOGY N-003/N-006, both now
  resolved. Grill it next on this map.
- **Open question (unanswered):** log in `GAPS.md` that `.claude/hooks/pre-pr-check.sh` takes its
  root from the session's directory, so a PR opened from a worktree is gated against the wrong
  branch? Also `gh`'s active account is `SamBailey6194` (not a collaborator); PR commands need
  `GH_TOKEN="$(gh auth token --user Syntek-Studio)"`.

## Next

Write N-012 (PARTIAL, with the call-site inventory) and the speed sets onto MAP-BUN-TOPOLOGY in
its worktree, commit and push both branches, then grill FN N-037.

**After this map, the P16 order:** MUTATION-TESTING; NATIVE-DESIGN-TIER (its N-007 with
DESIGN-HANDOFF N-014), then DESIGN-HANDOFF; SCRIPT-GUARDS, then SENTENCE-RULES; the three charting
maps (CLIENT-REQUIREMENTS-AND-FEEDBACK, PM-TOOL-NEUTRAL-SYNC, REPLIT-SURFACE); GENERATION-COVERAGE;
the P4 rounds; then the cut-plan update.

## Guide — running the Bun vs Node speed comparison properly

Speed is an **input to N-016** (go/no-go: proceed, package manager only, or stop) — never part of
N-012's verdict question. Measure on a quiet machine, and on a CI runner, because they disagree.

**1. Two trees from one commit.** `git -C ~/Repos/syntek/syntek-base archive dev | tar -x -C
<dir>` twice into a `mktemp -d` scratch; never symlink to a checkout. In both drop
`pnpm-lock.yaml`, `pnpm-workspace.yaml` and `code/src/mobile/`.
- **Bun tree:** the 32 overrides moved into `package.json`, `trustedDependencies: []`,
  `packageManager: bun@1.4.5`, `bunfig.toml` with `minimumReleaseAge = 604800`; `bun install`.
- **pnpm tree:** the same tree, `pnpm-workspace.yaml` with `minimumReleaseAge: 10080` (equal
  gates); `pnpm install --lockfile-only`.
- Resolve both locks **in one sitting** (N-008's method). The run-3 spikes are at
  saved at `~/.local/share/syntek-base-evidence/13-12-2026/bun-spikes/{bun,pnpm}/` (lock, manifest, gate config only); copy with `cp -a`, delete
  `node_modules`. Keep a trailing newline in `package.json` or prettier fails it.

**2. The benchmarks** (`hyperfine`, now installed; export each with `--export-markdown`):

| Set       | Command shape                                                                                                                                                                                   | Runs                         | Notes                                                                                           |
| --------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------- | ----------------------------------------------------------------------------------------------- |
| A tools   | `bun --bun node_modules/eslint/bin/eslint.js .` vs `node node_modules/eslint/bin/eslint.js .`; same for `prettier/bin/prettier.cjs --check .` and `markdownlint-cli2/markdownlint-cli2-bin.mjs` | `--warmup 1 --runs 10`, `-i` | **One install** for both runtimes; confirm the exit codes match                                 |
| B cold    | `bun install --frozen-lockfile --ignore-scripts` vs `pnpm install --frozen-lockfile --ignore-scripts --store-dir $T/pnpm-store`                                                                 | `--runs 5`                   | `--prepare "rm -rf node_modules <cache>"`; Bun's cache via `BUN_INSTALL_CACHE_DIR=$T/bun-cache` |
| B warm    | the same commands                                                                                                                                                                               | `--warmup 1 --runs 10`       | `--prepare "rm -rf node_modules"`, caches kept                                                  |
| C startup | `bun -e 0` vs `node -e 0`                                                                                                                                                                       | `--warmup 3 --runs 30 -N`    | `-N` skips the shell                                                                            |

**3. Fairness rules.**

- Record `nproc`, `free -h` and `uptime` before and after; run nothing else on the machine.
- Cold installs are network-bound: report the ± and min/max, and re-run an outlier.
- Runtime parity checks (not speed) use a **Node-free PATH**: a directory of symlinks without
  `node`, `npx`, `npm`, `pnpm`, `corepack`, `yarn`, run under `env -i`.
- Tool results only count if both runtimes give the same exit code and output.

**4. On CI (a throwaway branch — needs Sam's go-ahead each time).**

- `git worktree add -b pm/<probe-name> /tmp/<dir>/wt origin/dev`; put the spike files under
  `.github/bun-probe/{bun,pnpm}/` and copy them over each tree at run time, so other push-triggered
  workflows see a normal tree.
- Trigger on `push` to that branch only (`workflow_dispatch` needs the file on the default branch).
- List the workflow in `.copier/README.md`'s tree, or `shipped-readme.sh` blocks the commit.
- pnpm via `npm install -g pnpm@12.18.0`; `hyperfine` via `apt-get install hyperfine`.
- Watch with `GH_TOKEN="$(gh auth token --user Syntek-Studio)" gh run watch <id>`.
- Afterwards: `git push origin --delete <branch>`, remove the worktree, `git branch -D`. The push
  also starts "Audit — Template Integrity" (it runs on every branch).
- Both probe workflows are saved: `~/.local/share/syntek-base-evidence/13-12-2026/bun-speed-probe.yml` and `bun-run3-probe.yml`.

**5. Results so far — CI** (`ubuntu-latest`, run `49167231964`, Bun 1.4.5, Node 26.13.1, pnpm 12.18.0):

| Benchmark          | Bun           | Node / pnpm   | Faster          |
| ------------------ | ------------- | ------------- | --------------- |
| Install, cold      | 0.88 s ± 0.34 | 2.29 s ± 0.57 | Bun ~2.6×       |
| Install, warm      | 208 ms ± 47   | 429 ms ± 8    | Bun ~2.1×       |
| eslint             | 397 ms        | 616 ms        | Bun 1.55×       |
| prettier `--check` | 25.2 s        | 22.7 s        | **Node ~1.11×** |
| markdownlint-cli2  | 12.9 s        | 13.3 s        | even (1.03×)    |
| Startup            | 3.6 ms        | 23.8 ms       | Bun ~6.5×       |

**Local** (Intel i9-9900K, 16 threads, 31 GiB; Bun 1.4.5, Node 26.13.0, pnpm 12.18.0 via the
spike's `packageManager`; hyperfine 2.0.0; independently re-run by a skeptic, every row confirmed):

| Benchmark           | Bun              | Node / pnpm      | Bun ÷ other | Exit codes |
| ------------------- | ---------------- | ---------------- | ----------- | ---------- |
| Install, cold (5)   | 1.217 s ± 0.037  | 2.178 s ± 0.370  | 0.56        | —          |
| Install, warm (10)  | 166.3 ms ± 2.6   | 496.6 ms ± 21.7  | 0.33        | —          |
| eslint (10)         | 275.6 ms ± 10.4  | 410.2 ms ± 7.3   | 0.67        | 0 / 0      |
| prettier `--check`  | 22.236 s ± 0.624 | 21.142 s ± 0.616 | 1.05        | 1 / 1      |
| markdownlint-cli2   | 12.474 s ± 0.188 | 12.745 s ± 0.373 | 0.98        | 0 / 0      |
| Startup `-e 0` (50) | 2.6 ms ± 0.2     | 23.6 ms ± 2.5    | 0.11        | —          |

- **Memory:** `bun install` peaked at about 125–130 MiB cold and 19 MiB warm; pnpm at about
  570–860 MiB cold and 240 MiB warm (hyperfine may not count child processes). Startup: Bun
  21.3 MiB, Node 44.9 MiB.
- **Caches were really filled:** Bun 333 MB; pnpm store 314 MB plus 106 MB metadata.
- **Load:** the first run sat at load 6–15 (other agents, a browser, an RDP client); the repeat
  and the skeptic's run (load 2–5) gave the same ratios, so the ratios are stable even though
  the absolute times are a busy-desktop baseline.
- **prettier exits 1 on both runtimes** only because the spike's `package.json` lacks a trailing
  newline (an artefact of building the spike); timed with `-i`.
- **Why the slow jobs do not gain:** prettier and markdownlint spend their time on the template's
  large Markdown (`CHANGELOG.md` 499 KB, `RELEASES.md` 287 KB), so tool work dominates; eslint's
  lint surface is small, so start-up and module loading dominate and Bun wins.
- **Cold means a cold package cache**, not a cold network or page cache (dropping those needs
  root). pnpm's cold timings varied ±17–31% with the network; Bun's ±3% on the repeat.
- **The first local B run** survives only in `~/.local/share/syntek-base-evidence/13-12-2026/speed-local/results/BC.log` (the repeat
  overwrote `B-*.json`): cold 1.325 s vs 2.183 s, warm 171.9 ms vs 413.7 ms.

**Reading, on both machines:** the package manager is where Bun saves time — installs about 2–3×
faster with far less memory. Bun's runtime does not speed up the two slowest jobs (prettier ~5–11%
slower, markdownlint even), and they are about 35 of the ~37 measured tool seconds. This is
evidence for N-016's **"degrade to package manager only"** option, not for switching the runtime.
Not yet measured: macOS, Windows, WSL, aarch64, and a quiet-machine local run.

## Next skills

- **To resolve:** `wayfinder` (resolve), `grill-with-docs`, `grilling`; tracers via `prototype`.
- **For unknowns:** `research` (Perplexity is down — WebSearch plus `scrapling`), `prototype`.
- **For commits and PRs:** `git`.

## Artefacts

- **Maps:** `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`
  (_Resolved_ `:218`, _Frontier_ `:301`, _Session log_ `:384`); `MAP-REPLIT-SURFACE.md` (N-023 to
  N-025); `MAP-BUN-TOPOLOGY.md` on `pm/resolve-bun-topology` (worktree
  `../syntek-base-pm-resolve-bun-topology`).
- **Research:** `research/REPLIT-RUNTIME-VERSIONS.md`, `research/OBJECT-STORAGE-AND-IAC.md`,
  `research/COPIER-COMPOSITION-AND-RUNTIME-SERVICES.md`.
- **Registers:** `GAPS.md` entries of 13/12/2026 (fresh render fails its gates and generation
  needs perl; two guard hooks fail open without python3; unpinned MCP launches and mermaid on NixOS).
- **Evidence kept out of `/tmp`** (cleared at shutdown, 13/12/2026): `~/.local/share/syntek-base-evidence/13-12-2026/` — the Bun and pnpm
  spike files, run-3 tools (N-006 ignore verifier, N-009 age script, N-012 harness), both speed
  result sets with their scripts, the N-023 NixOS flake and Debian deploy repo (throwaway keys
  excluded), and both CI probe workflows. Not repo-tracked; everything else in `/tmp` is gone.
