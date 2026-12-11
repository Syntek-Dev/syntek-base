# Handoff — PM map resolve pass: FRAMEWORK-NEUTRAL-FOUNDATION, round 4 asked — 11/12/2026

## Goal

Resolve every feature map, as far as feasible, **before** the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). Each map is
resolved on its own `pm/resolve-<map>` branch. A node no session can settle is parked, and the
pass moves on.

## Done

Four maps have been worked. **Nothing is pushed and nothing is merged**; push, PR and merge each
wait on Sam's go-ahead.

- **`pm/resolve-native-mobile-surface`** (head `2e11c9cc`) and **`pm/resolve-bun-topology`**
  (head `1904e67f`): unchanged since the previous handoff. Their summary is in
  `HANDOFF-PM-MAP-RESOLVE-INSTRUCTION-DELIVERY-11-12-2026.md` on the
  `pm/resolve-instruction-delivery` branch.
- **`pm/resolve-instruction-delivery`** (head `06fd52cd`, 4 commits on `dev`):
  - **The map:** `MAP-INSTRUCTION-DELIVERY.md` has an **empty frontier**, with all 28 nodes
    resolved. It stays `Blockers Clear` because fog F-02 to F-08 is open for the P4 round.
  - **Research note:** `research/AI-HOST-CONFIG-CONVENTIONS.md` gains a _Corrections_ section.
  - **`GAPS.md`:** a new defect. The Codex `workspace-no-env` profile drops the ancestor
    instruction chain.
  - **`.claude/MEMORY.md`:** gains the gate-tier preference. Pre-commit stays slim, pre-PR is
    host-neutral, and CI is forge-neutral.
- **`pm/resolve-framework-neutral-foundation`** (this branch, cut from `dev`):
  - **The merge:** it first merged `pm/resolve-native-mobile-surface` locally (`c898b50a`, Sam,
    Q9), so both branches edit one lineage. **Land the native-mobile PR first.**
  - **The map:** `MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md` was worked through three rounds plus two
    scope edges.
    - **Scope:** re-pinned as D15 to D31 (_Scope re-pinned 11/12/2026_).
    - **Resolved (13):** N-001, N-002, N-003, N-004, N-007, N-008, N-035, N-044 to N-047, N-050
      and N-057.
    - **New:** nodes N-044 to N-059, and slices S-12 to S-16.
  - **Research notes:** `research/FRAMEWORK-NEUTRAL-FOUNDATION-INVENTORY.md` and
    `research/CMS-DATABASE-SUPPORT.md` both gain a re-measured section.
  - **Commits:** `c6092c1c`, `57117d89`, `cac3d416` and `7b41bdc0`, plus this handoff's commit.

## In-flight

**Round 4 was asked and not answered.** Re-ask it unchanged unless Sam redirects. It covers
these nodes:

- N-005 and N-021 at `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`,
  in the Frontier table rows `n-005` and `n-021`.
- N-006, N-009, N-055, N-056 and N-058, in the rows of the same names.

The eight questions, with Claude's recommendation (➡️) on each:

- **Q1 — N-005, where profiles live:** all in this one template repository, with Copier
  excluding the unselected ones ➡️ 1. The alternative is separate templates per profile.
- **Q2 — N-021, how guidance reaches the hosts:** `code/docs/<profile>/` and `.ai/skills/`,
  dropped when unselected, with the INSTRUCTION-DELIVERY adapters rendering only what remains
  ➡️ 1.
- **Q3 — N-009, the dev environment:** the generation host needs only Copier and git, the front
  door is the installer (D30), and a Nix devShell is optional ➡️ 1. The alternative is devShell
  only.
- **Q4 — N-006, presets:** a recorded `preset` question that drives the later defaults, plus one
  data file per preset for the CI matrix ➡️ 1.
- **Q5 — N-006, multi-valued axes:**
  - multiselect for frontends, mobile and brokers;
  - per-choice validators that disable invalid options;
  - `when: false` computed values ➡️ 1.

  The alternative is one boolean per option.

- **Q6 — N-055, brokers and job libraries:**
  - a job-library question per stack, with brokers filtered by what each library supports;
  - Valkey as the default broker; a PostgreSQL-backed queue and RabbitMQ as opt-ins;
  - Kafka as an event-streaming add-on, not a job broker ➡️ 1.
- **Q7 — N-056, the cache:** a Copier question with Valkey as the default and Redis as the
  option, and the pin raised from `valkey:8` to `:9` ➡️ 1.
- **Q8 — N-058, server decisions:**
  - **become questions:** server OS, reverse proxy (nginx, Caddy or Traefik), ingress (Cloudflare
    Tunnel or 443 with ACME), backup tool (pgBackRest, Barman or WAL-G) and secrets tool (agenix,
    or sops with age);
  - **become contract requirements with no question:** firewall, SSH hardening, OS updates and
    time sync ➡️ 1.

**Facts behind round 4** were all read on 11/12/2026, and none is yet in a research note:

- **Copier 9.19.1,** probed:
  - Copier has no native presets.
  - Multiselect answers are stored as lists.
  - Per-choice validators disable an invalid option.
  - `update --defaults` records a new question's default without prompting.
- **Brokers and job libraries:**
  - Django's built-in `django.tasks` backends are for development and testing only.
  - `django-tasks-db` is pre-1.0.
  - Celery's stable brokers are RabbitMQ, Redis and SQS; its Kafka transport is experimental.
- **The cache:**
  - Valkey 9.2.2 is current.
  - Redis 8.12 is licensed AGPLv3, RSALv2 or SSPLv1; Valkey is BSD-3.
- **When round 4 graduates,** put these facts in a research note under `/research` before citing
  them anywhere durable.

**Parked nodes:**

- **N-034** (rootless Podman): Podman is not installed on the host. It waits on Sam adding it
  through nix-config.
- **N-053** (Rust CLI tracer): it needs macOS, Windows and WSL runs. Only its Linux leg can run
  here.

**Cross-branch notes:**

- **`GAPS.md`:** the INSTRUCTION-DELIVERY and BUN branches both append to the end of it. Keep
  both sides' entries when merging.
- **The previous handoff:** `HANDOFF-PM-MAP-RESOLVE-INSTRUCTION-DELIVERY-11-12-2026.md` lives
  only on `pm/resolve-instruction-delivery`. Delete it in the merge that brings it to `dev`,
  because this file supersedes it.
- **Ask Sam before removing these:** `pm/framework-neutral-scope` (and its worktree at
  `../syntek-base-pm-framework-neutral-scope`) and `pm/replit-hive-compat`.

## Next

Re-ask FRAMEWORK-NEUTRAL-FOUNDATION round 4 (Q1 to Q8 above) to Sam, then graduate the answers
onto the map.

**What follows round 4:**

1. **The interface batch:** N-016, N-017 and N-019.
2. **The layout nodes,** once N-005 settles: N-038, N-039, N-040, N-042 and N-043.
3. **Then:** N-010, N-020, N-022, N-033, N-037 and N-052.

**The remaining P16 order** after this map:

1. MUTATION-TESTING.
2. NATIVE-DESIGN-TIER, whose N-007 is decided jointly with DESIGN-HANDOFF N-014. Then
   DESIGN-HANDOFF.
3. SCRIPT-GUARDS, then SENTENCE-RULES.
4. The three charting maps: CLIENT-REQUIREMENTS-AND-FEEDBACK, PM-TOOL-NEUTRAL-SYNC and
   REPLIT-SURFACE.
5. GENERATION-COVERAGE.
6. The P4 rounds, then the cut-plan update.

`MAP-FORGE-MIGRATION` must be charted after the pass.

## Next skills

- **To resolve:** `wayfinder` (resolve mode), `grill-with-docs` and `grilling`.
- **For unknowns:** `research` and `prototype`.
- **For commits and PRs:** `git`.

## Artefacts

- **The maps:** `project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`,
  in particular the D15 to D31 table, _Resolved decisions_, _Slices_ (S-01 to S-16) and the
  _Frontier_. Also `MAP-INSTRUCTION-DELIVERY.md` on its own branch.
- **The research notes:** `research/FRAMEWORK-NEUTRAL-FOUNDATION-INVENTORY.md`,
  `research/CMS-DATABASE-SUPPORT.md` and `research/AI-HOST-CONFIG-CONVENTIONS.md` (the last on
  the INSTRUCTION-DELIVERY branch).
- **The cut plan:** `project-management/src/02-STORIES/CUT-PLAN.md`, rows P14 to P16.
- **Wayfinder's own procedure:** `.claude/skills/wayfinder/SKILL.md` and
  `project-management/workflows/01-feature-map/`.
- **Branch rule:** `project-management/docs/git/BRANCHES-AND-WORKTREES.md`, the `pm/` prefix.
