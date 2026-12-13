# Handoff — PM map resolve pass: FRAMEWORK-NEUTRAL-FOUNDATION, rounds 6–12 settled — 13/12/2026

## Goal

Resolve every feature map, as far as feasible, **before** the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). Two sessions
pushed MAP-FRAMEWORK-NEUTRAL-FOUNDATION from 16 blocking nodes to 2; no grilling node is
takeable now.

## Done

**Nothing is pushed and nothing is merged**; push, PR and merge each wait on Sam's go-ahead.
Land the native-mobile PR first (this branch merged it locally, `c898b50a`). Other branches are
unchanged: `pm/resolve-native-mobile-surface`, `pm/resolve-bun-topology`,
`pm/resolve-instruction-delivery`.

On `pm/resolve-framework-neutral-foundation`, commits, oldest first:

- `f1072a80` round 6 — N-010, N-014, N-016, N-018, N-020, N-039 settled; N-064, N-065 opened.
- `2b6dad2a` round 7 — N-015, N-022, N-033, N-042, N-065 settled; **D34** (syntek-base is layout
  and AI tooling; code lives in `syntek-nixos-client-deployment`, `syntek-ops`, `syntek-cms`,
  `syntek-modules`); N-066 opened. `.claude/MEMORY.md` gained the live-deploy-repo entry.
- `ce7a7b27` round 8 — N-040 (Rust split by type under `code/src/`), N-043 (egui default, GPUI
  from git), N-064 (Java), N-066 (runnable skeletons) settled.
- `98e63038` round 9 — N-067 (a language subdirectory per type directory).
- `5a7ce0a7` — MinIO out, object store a full Copier choice (N-058 amended); **D35** (cloud targets
  use managed services in Terraform or OpenTofu); N-068 opened. New note
  `research/OBJECT-STORAGE-AND-IAC.md` (primary sources, adversarially re-read).
- `2624724e` — **N-053 tracer measured**: three docs gates as Rust subcommands match the shell on
  71/72 runs; Wine matches bar git-backed runs; CI steps pass locally.
- `cd9c2db3`, `2c713bd5`, `534047cc` — **N-052 settled**: syntek-ops is one CLI (dev ops + server
  ops) at `tools/syntek-ops/` outside the template; `dev-ops/` Rust, `ops-cli/{rust,python,go,java}/`
  (one per deploy repo), every backend from day one; plugins → `syntek inspect`; Claude hooks via a
  fail-closed `.claude/hooks/run` launcher; Copier migrations rewritten in Python; servers get a
  multiplexer question (tmux, zellij, screen).
- `d11f32a7` round 11 — **N-062 settled** (Sam: 3, 1, 4, 1, 1): the Copier answer sets the runtime,
  an untracked per-machine override, refusal and never fallback; every stack command checks the
  rootless stance; Kubernetes dev cluster a Copier choice of kind, minikube, k3d with no default;
  Kustomize manifests; `server.sh` made runtime-neutral now — **N-069** opened (S-10, after N-061).
  D32 amended; N-054 unblocked.
- `ec87c0b6`, `4852df8d` round 12 — **N-063 settled** (all as recommended): `docker/` becomes
  `containers/`; image files shared per package (`containers/django/`); orchestration in
  `containers/{compose,quadlet,kustomize}/` **at the top, stack-wide, never under a package**
  (Sam confirmed); Bruno `tests/api/<package>/`; `logs/<service>.log`. N-038 amended; N-041
  unblocked. The rename touches 145 tracked files — build work, not done.
- **Map state:** 24 open, 2 blocking (N-013, N-037), 45 resolved; scope D15–D35.

## In-flight

All anchors are in `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`.

- **No grilling node is takeable.** **N-013** (`:307`) waits on tracers N-011 (`:304`) and N-012
  (`:305`); **N-037** (`:318`) waits on MAP-BUN-TOPOLOGY's tracer run 3 (on
  `pm/resolve-bun-topology`); **N-068** (`:326`, cloud IaC, non-blocking) waits on
  MAP-REPLIT-SURFACE N-001/N-002.
- **Open, non-blocking:** N-023 (`:306`, configuration tracer), N-061 (`:325`, runtime-neutral
  compose and nginx), N-069 (`:327`, `server.sh` runtime-neutral, after N-061).
- **Offered, not answered:** adding the four shell-gate defects N-053 surfaced to `GAPS.md`
  (CRLF false positive in `docs-pairing.sh`; its exit 2 via `set -e`; non-ASCII paths quoted;
  `xargs dirname` on spaces) — recorded on the N-053 row only.
- **Unmeasured, said so on the map:** GPUI's AccessKit support (N-043); the env-open `strace` for
  the Rust CLI (blocked by permission rules; N-053); Azure-specific facts (Perplexity key 401 —
  not recorded on the map).
- **Leftover scratch, safe to remove with Sam's go-ahead:** `/tmp/n053` (clone, 12 fixture
  worktrees, harness), `~/.cache/cargo-target/n053`, `/tmp/podman-probe-n034` and its two
  `podprobe` Podman images, `/tmp/r6`.

## Next

Sam to choose: start **MAP-MUTATION-TESTING** (next in the P16 order), or run the **N-011/N-012
tracers** (`prototype`) to unblock N-013 on this map.

**After this map, the P16 order:** MUTATION-TESTING; NATIVE-DESIGN-TIER (its N-007 with
DESIGN-HANDOFF N-014), then DESIGN-HANDOFF; SCRIPT-GUARDS, then SENTENCE-RULES; the three charting
maps (CLIENT-REQUIREMENTS-AND-FEEDBACK, PM-TOOL-NEUTRAL-SYNC, REPLIT-SURFACE); GENERATION-COVERAGE;
the P4 rounds; then the cut-plan update. `MAP-FORGE-MIGRATION` is charted after the pass.

**Cross-branch notes:** `GAPS.md` gets appends from the INSTRUCTION-DELIVERY and BUN branches —
keep both sides when merging. `HANDOFF-PM-MAP-RESOLVE-INSTRUCTION-DELIVERY-11-12-2026.md` lives only
on `pm/resolve-instruction-delivery`; delete it in the merge to `dev`. Ask Sam before removing
`pm/framework-neutral-scope` (worktree `../syntek-base-pm-framework-neutral-scope`) or
`pm/replit-hive-compat`.

## Next skills

- **To resolve:** `wayfinder` (resolve mode), `grill-with-docs`, `grilling`; tracers via `prototype`.
- **For unknowns:** `research` (Perplexity is down — WebSearch plus `scrapling`), `prototype`.
- **For commits and PRs:** `git`.

## Artefacts

- **The map:** `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md` —
  _Scope re-pinned_ (`:103`, D15–D35), _Resolved decisions_ (`:218`; N-062 `:265`, N-063 `:266`),
  _Frontier_ (`:297`), _Session log_ (`:382`).
- **Research notes:** `research/OBJECT-STORAGE-AND-IAC.md`,
  `research/COPIER-COMPOSITION-AND-RUNTIME-SERVICES.md`, `research/RUST-DESKTOP-TOOLKIT-LICENSING.md`.
- **Evidence repos (read-only):** `~/Repos/syntek/i-had-dad-deployment/` (live `arwyn-1`),
  `~/Repos/personal/nix-config/`, `Syntek-Dev/syntek-nixos-client-deployment` (private) — see the
  `.claude/MEMORY.md` entry of 13/12/2026.
- **Edge written:** `project-management/src/01-FEATURE-MAPS/MAP-REPLIT-SURFACE.md` N-001 (D35).
- **Commits:** `f1072a80` … `4852df8d` on `pm/resolve-framework-neutral-foundation`.
