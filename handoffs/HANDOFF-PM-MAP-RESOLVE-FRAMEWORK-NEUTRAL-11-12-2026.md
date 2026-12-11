# Handoff — PM map resolve pass: FRAMEWORK-NEUTRAL-FOUNDATION, rounds 4–5 settled — 11/12/2026

## Goal

Resolve every feature map, as far as feasible, **before** the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). Each map is
resolved on its own `pm/resolve-<map>` branch; a node no session can settle is parked and the pass
moves on.

## Done

**Nothing is pushed and nothing is merged**; push, PR and merge each wait on Sam's go-ahead.

- **Other branches, unchanged this session:** `pm/resolve-native-mobile-surface` (`2e11c9cc`),
  `pm/resolve-bun-topology` (`1904e67f`), `pm/resolve-instruction-delivery` (`06fd52cd`).
  This branch merged native-mobile locally (`c898b50a`), so **land the native-mobile PR first**.
- **`pm/resolve-framework-neutral-foundation`** — this session's commits, oldest first:
  - `9e9cc4ce` — round 4: N-005, N-006, N-009, N-021, N-055, N-056, N-058 settled (N-058's ingress
    default is Cloudflare Tunnel with edge and origin certificates on nginx; direct 443 takes a
    certificate-source question). New note `research/COPIER-COMPOSITION-AND-RUNTIME-SERVICES.md`
    (primary-source re-read; corrects `django-tasks-db` 0.13.0 as the pre-1.0 DB backend).
  - `f9f8058f` — N-034 measured on rootless Podman 6.2.1 (see its _Resolved decisions_ row).
  - `e66ae2f2` — D32 (dev ops runtime-neutral, mostly Rust, behaviour from Copier answers);
    N-060, N-061, N-062 opened.
  - `ff712d63` — D30/D32 amended: the installer is the only native shell tooling; N-052 narrowed
    (every host- or CI-run script becomes Rust; container entrypoints stay `sh`; `install.sh` is
    POSIX `sh`; `install.cmd` launches `install.ps1`).
  - `b008b17b` — round 5: N-017, N-019, N-038, N-060 settled; N-016 and N-039 narrowed; D33
    (the template can generate a deploy repository, one directory per distribution); N-063 opened.
- **Map state:** 38 open on the Frontier, 16 blocking, 25 resolved; scope D15–D33.

## In-flight

All anchors are in `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`.

- **Round 6 not yet asked.** Ready, blocking decisions: N-010 (`:282`), N-014 (`:285`, now carries
  D33), N-016 residue (`:287` — scope enforcement, root/raw-socket privilege, Copier mission shape,
  whether AI may read decrypted evidence, and the evidence-encryption tool on hosts without Nix — agenix needs Nix; plain `age`/`rage` or sops with age read the same `.age` format), N-018 (`:288`), N-020 (`:289`), N-037 (`:304`), N-039
  (`:305`, how `wagtail/` relates to `django/`), N-042 (`:307`, syntek-os directories).
- **Tryouts ready:** N-053 (`:314`, Rust CLI on Linux plus a Wine smoke test only; run
  `rustup target add x86_64-pc-windows-msvc` first; macOS, Windows and WSL need other hosts or CI),
  N-011 and N-012 (`:283`, `:284`).
- **Build work ready:** N-061 (`:317`) — runtime-neutral compose and nginx (nginx resolver, fully
  qualified images, no fixed subnet) and picking the Podman port pair (above 1024, clear of
  3080/3081).
- **Unverified input:** the nix-config session sent per-OS Rust CLI requirements for N-053/S-15
  (rustup, linkers, MSVC build tools, WSL filesystem, CI matrix). Only the MSVC part was
  doc-sourced; re-read from primary sources before citing. That session's socket has since closed.
- **Leftover scratch:** `/tmp/podman-probe-n034` (rendered project) and two `podprobe` images in
  rootless Podman storage; safe to remove.

## Next

Prepare and ask round 6 — N-010, N-014, N-016's residue, N-018, N-020, N-037, N-039 and N-042 —
in the grilling format, with settled lines first, then graduate the answers onto the map.

**After this map, the remaining P16 order:** MUTATION-TESTING; NATIVE-DESIGN-TIER (its N-007 with
DESIGN-HANDOFF N-014), then DESIGN-HANDOFF; SCRIPT-GUARDS, then SENTENCE-RULES; the three charting
maps (CLIENT-REQUIREMENTS-AND-FEEDBACK, PM-TOOL-NEUTRAL-SYNC, REPLIT-SURFACE); GENERATION-COVERAGE;
the P4 rounds; then the cut-plan update. `MAP-FORGE-MIGRATION` is charted after the pass.

**Cross-branch notes (unchanged):** `GAPS.md` gets appends from both the INSTRUCTION-DELIVERY and
BUN branches, so keep both sides when merging. `HANDOFF-PM-MAP-RESOLVE-INSTRUCTION-DELIVERY-11-12-2026.md`
lives only on `pm/resolve-instruction-delivery`; delete it in the merge to `dev`. Ask Sam before
removing `pm/framework-neutral-scope` (and its worktree `../syntek-base-pm-framework-neutral-scope`)
or `pm/replit-hive-compat`.

## Next skills

- **To resolve:** `wayfinder` (resolve mode), `grill-with-docs`, `grilling`.
- **For unknowns:** `research`, `prototype`.
- **For commits and PRs:** `git`.

## Artefacts

- **The map:** `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md` —
  _Scope re-pinned 11/12/2026_ (`:103`, D15–D33), _Resolved decisions_ (`:216`), _Frontier_
  (`:275`), _Session log_.
- **Research notes:** `research/COPIER-COMPOSITION-AND-RUNTIME-SERVICES.md`,
  `research/FRAMEWORK-NEUTRAL-FOUNDATION-INVENTORY.md`, `research/CMS-DATABASE-SUPPORT.md`.
- **Cut plan:** `project-management/src/02-STORIES/CUT-PLAN.md`, rows P14 to P16.
- **Wayfinder procedure:** `.claude/skills/wayfinder/SKILL.md`, `project-management/workflows/01-feature-map/`.
- **Commits:** `9e9cc4ce`, `f9f8058f`, `e66ae2f2`, `ff712d63`, `b008b17b`.
