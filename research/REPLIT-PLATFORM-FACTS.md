# Replit platform facts for the Replit surface

**Read**: 10/12/2026 · **Sources**: docs.replit.com (index `llms.txt` as served 10/12/2026) ·
`replit/nixmodules` at `3b8152b` (09/12/2026) · `replit/nixpkgs-replit` `main` · nixpkgs at the
`nixos-25.11` revision Replit pins (`fa56d7d`) · uv `main` docs · Neon, Azure and AWS version pages
(each last updated 09/12/2026 or later)

## Question

For MAP-REPLIT-SURFACE N-012: what do primary sources say, today, about six Replit platform facts
— Docker enablement, Valkey from Nix, the deployment proxy's forwarded headers, Agent's reading of
`AGENTS.md` and symlinked skills, PostgreSQL 18 on Neon, Azure and AWS, and Python 3.14?

## Verdict

**Four of the six are settled by a primary source; two are not.** Docker is a Replit-internal
compatibility module whose binaries are excluded from deployments, so Compose is not a deploy path
and is at best an undocumented workspace path. PostgreSQL 18 is generally available on all three
external providers. Replit's current coding agent reads `AGENTS.md` and `CLAUDE.md` with directory
scope, and discovers skills under both `.agents/skills` and `.claude/skills`. Valkey and Python 3.14
both exist in the nixpkgs revision Replit pins, but the default Python module blocks uv-managed
downloads, and nothing primary shows either running in a deployment.

**Unmeasured, not clean:** the proxy's handling of `X-Forwarded-Proto` and `X-Forwarded-For` is
undocumented anywhere Replit publishes; whether Agent follows a symlinked skill folder is
undocumented; and every runtime claim below (a process actually starting in a workspace or a
Reserved VM) was read, not executed. Each needs a spike in a real Replit account
(`code/docs/GATE-REPORTING.md`).

## Method

`context7` (`/websites/replit`, `/replit/nixmodules`, `/astral-sh/uv`) located the pages. The
Perplexity tier was **unavailable**: `perplexity_search` returned HTTP 401 (invalid API key) on
10/12/2026, so it was skipped. `WebSearch` and the docs' own `llms.txt` / `llms-full.txt` index
found the remaining pages, which were read through the scrapling `get` reader. The `nixmodules`
repository was shallow-cloned and read at the cited paths. **Nothing was run on Replit.**

**Every statement is re-authored.** Replit's documentation grants no licence, so nothing is quoted
(`research/CLAUDE.md` → _Never quote a source that grants no licence_); identifiers such as file
names and environment variables are facts, not prose.

---

## (a) Docker and Compose

- **The `docker` module exists but is not an active module.** It sits in a separate
  compatibility list that is excluded from `activeModules` and `activeDeploymentModules`; it is
  reachable only through the full `modules` set. [nm-default]
- **It is flagged `internal = true`**, which the module schema defines as being for Replit's
  internal use. [nm-docker] [nm-def]
- **It ships Moby 24.0.7, containerd 1.7.5, runc 1.1.9 and BuildKit 0.13.0-beta1, all patched**
  to run without privileges by handing the privileged part to a Replit helper, plus the Docker
  client and Compose. [nm-docker]
- **Every one of those binaries is in `replit.dev.packages`; `replit.packages` is empty.**
  [nm-docker] The deployment build of a module puts only `replit.packages` on `PATH`, dropping the
  `dev` set. [nm-def] **So a published app gets no Docker or Compose binaries from this module.**
- **Replit's documentation describes no user-facing Docker support.** Across the full docs dump
  the only Docker references are the Tunnels connector run on _your own_ host and the enterprise
  Image Exports option. [rp-byoc]
- **Image Exports is the one Docker-shaped path**: in early access for enterprise customers,
  Publish emits a Docker image, a Terraform file and an SBOM for the customer to run. [rp-byoc]
- **Unmeasured:** whether a user can list `docker` in `.replit` `modules` and get a working
  daemon in a workspace. The source permits the lookup; no doc sanctions it.

## (b) Valkey or Redis from Nix

- **`replit.nix` takes any nixpkgs package in `deps`**, and `.replit` `[nix]` selects the
  channel. [rp-config] [rp-deps]
- **Replit's overlay pins a `nixos-25.11` channel** at `fa56d7d`, alongside 21.11 to 25.05 and
  unstable. [nrp-sources]
- **That revision carries `valkey` 8.1.4**, built with TLS and `valkey-server` as its server
  binary. [np-valkey]
- **Multiple processes are supported in a run command**, by `&` or by adding `process-compose`
  from Nix. [rp-config]
- **A Reserved VM is one always-on dedicated VM**, configurable as a web server or a background
  worker; **Autoscale pauses the app between requests** and can stall queue workers and timers.
  [rp-types]
- **A published app's filesystem is not persistent and resets on every publish**, so a Valkey
  co-process would hold no durable state (an AOF or RDB file does not survive). [rp-trouble]
- **Unmeasured:** that the `nixos-25.11` overlay is selectable as a `.replit` channel name, that
  `replit.nix` `deps` (as opposed to module packages) reach the deployment image, and that
  `valkey-server` starts under a Reserved VM. No primary source states any of the three.

## (c) Forwarded headers at the deployment proxy

- **Replit's documentation does not mention `X-Forwarded-Proto` or `X-Forwarded-For` at all**
  (zero matches across `llms-full.txt`, 10/12/2026); the publishing guidance covers only binding to
  `0.0.0.0` and the port. [rp-trouble]
- **Unmeasured.** Nothing primary says whether the proxy sets, overwrites, appends to or strips
  either header. `SECURE_PROXY_SSL_HEADER` must not be configured on an assumption: the spike is a
  published echo endpoint, requested with a forged `X-Forwarded-Proto: http` and a forged
  `X-Forwarded-For`, recording what arrives.

## (d) Agent, `AGENTS.md` and skills

- **Replit's repository-backed coding flow reads `AGENTS.md` and `CLAUDE.md`**, each applying
  within its directory scope. [rp-code]
- **It discovers skills under `.agents/skills` and `.claude/skills`, including nested
  directories**, loading a skill's body only when relevant. [rp-code] [rp-skills]
- **The Agent Skills page names only `/.agents/skills`** as the project location, following the
  open Agent Skills specification. [rp-skills]
- **`replit.md` must sit in the project root**; Agent reads it automatically, may rewrite it, and
  ignores copies in subdirectories. [rp-replitmd]
- **The two pages describe different surfaces**: `AGENTS.md` support is stated on the newer
  "coding with Replit" repository flow; the `replit.md` page does not mention `AGENTS.md`. Whether
  the in-workspace Agent of a classic Replit App reads `AGENTS.md` is **unverified**.
- **Symlinks: unmeasured.** No page says whether skill discovery follows a symlinked folder. The
  only symlink rule in the docs is for publishing: by default the target file is copied, unless
  listed in `deployment.preservedSymlinks`. [rp-config]

## (e) PostgreSQL 18 on external managed providers

| Provider                             | PG 18                                      | Newest major            | Source     |
| ------------------------------------ | ------------------------------------------ | ----------------------- | ---------- |
| Neon                                 | Supported, **default for new projects**    | 19 (selectable)         | [neon-ver] |
| Azure Database for PostgreSQL (flex) | GA, minor 18.7; `io_uring` cannot be set   | 19 (preview, 5 regions) | [az-ver]   |
| AWS RDS for PostgreSQL               | Released 14/11/2025; 18.7 since 26/11/2026 | 18                      | [rds-cal]  |

- **Neon** supports majors 14 to 19, with 14 past community end of life. [neon-ver]
- **Azure** offers 14 to 19 plus 11 to 13 under extended support. [az-ver]
- **RDS** ends PG 18 standard support on 28/02/2031. [rds-cal]
- **Replit's own managed database (Helium) is PostgreSQL 16**, as was the legacy Neon one; the
  published app receives its own `DATABASE_URL`. [rp-db]

## (f) Python 3.14

- **Replit's Python modules stop at 3.13**: full modules for 3.10 to 3.12 and a `python-base`
  module for 3.11 to 3.13; no 3.14 module exists. [nm-default]
- **The full Python modules set `UV_PYTHON_DOWNLOADS=never` and
  `UV_PYTHON_PREFERENCE=only-system`**; the `python-base` modules set neither. [nm-python]
  [nm-pybase]
- **The `python-downloads` setting disables uv's Python downloads; `manual` allows them only
  through `uv python install`**, and uv's CPython builds come from `python-build-standalone`.
  [uv-pyver] So under the full module's `never`, a 3.14 install needs the variable overridden.
- **nixpkgs `python314` is 3.14.2 at the `nixos-25.11` revision Replit pins.** [np-python]
  [nrp-sources]
- **Unmeasured:** that overriding the uv variables (or using `python-base`) lets a
  `python-build-standalone` 3.14 run in a Replit workspace, and that either route survives into a
  deployment. This is the N-006 tracer, still owed.

---

## Feeds

**MAP-REPLIT-SURFACE N-012** (this note resolves it as research, with three spikes left owed), and
through it: **N-002** (Docker is no deploy path; Image Exports is an enterprise-only OCI route),
**N-004** (proxy trust unmeasured), **N-005** (PG 18 available on all three), **N-006** (no 3.14
module; nixpkgs and uv routes exist on paper), **N-008** (Valkey packaged; persistence and
deployment reach unmeasured), **N-010** (no Compose in deployments), **N-014** (`AGENTS.md` and
`.claude/skills` read on the repository flow). No ADR consumes it yet. 10/12/2026.

## Sources

[nm-default]: https://github.com/replit/nixmodules/blob/3b8152b37da39d9c7181b21dffdb74c0931f5139/pkgs/modules/default.nix
[nm-docker]: https://github.com/replit/nixmodules/blob/3b8152b37da39d9c7181b21dffdb74c0931f5139/pkgs/modules/docker/default.nix
[nm-def]: https://github.com/replit/nixmodules/blob/3b8152b37da39d9c7181b21dffdb74c0931f5139/pkgs/moduleit/module-definition.nix#L641-L755
[nm-python]: https://github.com/replit/nixmodules/blob/3b8152b37da39d9c7181b21dffdb74c0931f5139/pkgs/modules/python/default.nix#L105-L125
[nm-pybase]: https://github.com/replit/nixmodules/blob/3b8152b37da39d9c7181b21dffdb74c0931f5139/pkgs/modules/python-base/default.nix#L62-L72
[nrp-sources]: https://github.com/replit/nixpkgs-replit/blob/main/nix/sources.json
[np-valkey]: https://github.com/NixOS/nixpkgs/blob/fa56d7d6de78f5a7f997b0ea2bc6efd5868ad9e8/pkgs/by-name/va/valkey/package.nix
[np-python]: https://github.com/NixOS/nixpkgs/blob/fa56d7d6de78f5a7f997b0ea2bc6efd5868ad9e8/pkgs/development/interpreters/python/default.nix
[rp-config]: https://docs.replit.com/features/project-setup/configuration
[rp-deps]: https://docs.replit.com/features/project-setup/dependency-management
[rp-types]: https://docs.replit.com/features/publishing/deployment-types
[rp-trouble]: https://docs.replit.com/build/troubleshooting
[rp-code]: https://docs.replit.com/build/code/working-with-code
[rp-skills]: https://docs.replit.com/features/agent/skills
[rp-replitmd]: https://docs.replit.com/features/project-setup/replit-dot-md
[rp-db]: https://docs.replit.com/features/data-and-storage/development-and-production
[rp-byoc]: https://docs.replit.com/teams/bring-your-own-cloud
[uv-pyver]: https://github.com/astral-sh/uv/blob/main/docs/concepts/python-versions.md
[neon-ver]: https://neon.com/docs/postgresql/postgres-version-support
[az-ver]: https://learn.microsoft.com/en-us/azure/postgresql/configure-maintain/concepts-supported-versions
[rds-cal]: https://docs.aws.amazon.com/AmazonRDS/latest/PostgreSQLReleaseNotes/postgresql-release-calendar.html
