# Replit runtime versions against syntek-base's pins

**Read**: 13/12/2026 · **Sources**: `replit/nixmodules` at `4387db0` (11/12/2026; two commits past
the `3b8152b` that [REPLIT-PLATFORM-FACTS.md](REPLIT-PLATFORM-FACTS.md) read, with the same
`flake.lock`) · `replit/nixpkgs-replit` at `896dd3a` (11/12/2026) · nixpkgs at every revision either
repository pins (`fa56d7d`, `ac055f3`, `650e572`, `ea30586`, `5873d3d`, `8c259fc`, `916fcf0`,
`4c8cdd5`, `70bdade`) and at today's branch heads (`d80303f`, `ff8c166`, `5845f98`) · fenix at
`f152653` · each framework's own manifest at its release tag · the npm and Packagist registries ·
docs.replit.com and docs.spring.io (both read 13/12/2026)

## Question

For every runtime in the D15 matrix, plus pnpm and Nix: what version does Replit offer by default,
what is the newest it offers at all, does it survive into a deployment, and how far is each from the
version syntek-base pins and the version the framework requires?

## Verdict

**Node, Go, Ruby and Deno are covered by Replit modules at or above every floor; Python, PHP 8.5,
PostgreSQL 18, Valkey, a current JDK, Kotlin and Rust at our MSRV are not, and pnpm 12 is not
reachable through Nix at all.** The `nodejs-26` module (26.15.0) meets `engines.node >=26`, but every
Node module bundles **pnpm 10.26.1**, Replit's channels stop at **10.28.0**, and the highest pnpm in
any nixpkgs revision today is **12.9.0** — below our `packageManager: pnpm@12.18.0` floor. The only
routes to 12.18.0 download at runtime (pnpm's self-switch, corepack, `npm i -g`), every one is
unmeasured on Replit, and Replit's Package Firewall sits in front of all three. **Replit's own Nix
binary version is unpublished**, flakes are undocumented, and the channel set is frozen at 25.11
plus an unstable pin from 15/02/2026.

**Unmeasured, not clean:** nothing below was run on Replit. Every "survives deployment" for a raw
nixpkgs attribute, every runtime-download route and the host Nix version needs a spike in a real
account (`code/docs/GATE-REPORTING.md`).

## Method

`replit/nixmodules` was shallow-cloned and read at the cited paths. Module versions come from local
`nix eval` and `nix derivation show` of `github:replit/nixmodules/4387db0...#activeModules` and
`#activeDeploymentModules`, which evaluate without building and name the exact store paths each
module pulls in. Raw nixpkgs versions come from `nix eval` of each attribute's `.version` against the
revision tarball. A second, independent pass re-opened every cited source, re-ran the evaluations,
and checked store paths against cache.nixos.org; claims it refuted are dropped and claims it
corrected appear in corrected form. Replit pages were read with the scrapling `get` reader;
`llms-full.txt` only located them. Perplexity was unavailable (HTTP 401) and not used.

**Labels.** **DEFAULT** — what an unversioned module ID resolves to through Replit's upgrade map.
**SELECTABLE** — a versioned module ID in the active set. **RAW-NIX** — reachable only as a nixpkgs
attribute through `replit.nix` `deps` or a channel. **Every one of the 52 active modules is in both
`activeModules` and `activeDeploymentModules`** [nm-reg], so "survives deployment" is **yes** for a
module's runtime; language servers and formatters live in `replit.dev` and drop out. For RAW-NIX it
is **UNMEASURED** throughout.

**Every statement is re-authored**; Replit's documentation grants no licence (`research/CLAUDE.md`).

---

## Replit's pinned revisions

- **The overlay's default channel is `nixpkgs-25.11`**, pinned to `fa56d7d` (16/02/2026).
  [nrp-default] [nrp-sources]
- **The other channels** are 21.11 to 25.05 (25.05 at `650e572`, 12/07/2025), `legacy`, and
  `nixpkgs-unstable` at `ac055f3` (15/02/2026). [nrp-sources]
- **No new channels will be published.** Commit `896dd3a` retired channel-tarball publishing (the
  last tarball dated 17/02/2026). It leaves an automated weekly unstable-bump PR in place, but the
  only open one dates from 13/01/2025, so the set is frozen in practice. [nrp-semaphore]
- **nixmodules builds its modules from separate locked inputs that are not channels:** `nixpkgs`
  `ea30586` (14/01/2026; most modules, including pnpm and Bun), `nixpkgs-nodejs` `5873d3d`
  (22/10/2026; Node 22/24/26, uv, Deno), `nixpkgs-php` `8c259fc` (21/10/2026), `nixpkgs-master`
  `916fcf0` (Node 20 only), `nixpkgs-25_05` `4c8cdd5` (PostgreSQL), `nixpkgs-23_05` `70bdade` (Java,
  Swift) and fenix `f152653` (17/07/2025; Rust). [nm-lock]
- **Nothing a module does not expose from those inputs is selectable.** They matter below only
  where they carry something newer than the channels (pnpm 12.9.0, PHP 8.5.12).

---

## Runtime tables

Columns: **pin** is syntek-base's; **floor** is the framework minimum at the cited release;
**default** and **newest** are Replit modules; **channels** are the RAW-NIX values at 25.11 `fa56d7d`
/ unstable `ac055f3`.

### Python

| Runtime | syntek-base pin                                                         | Framework minimum           | Replit default module | Newest Replit module                                                | Survives deployment? | Newest in Replit's pinned nixpkgs | Gap                                                                |
| ------- | ----------------------------------------------------------------------- | --------------------------- | --------------------- | ------------------------------------------------------------------- | -------------------- | --------------------------------- | ------------------------------------------------------------------ |
| Python  | **3.14** (`.python-version`; `pyproject.toml` `requires-python >=3.14`) | Django 6.1.3: `>=3.12` [dj] | none (no alias)       | `python-base-3.13` **3.13.11**; full `python-3.12` 3.12.12 [nm-reg] | yes (module)         | `python314` 3.14.2 / 3.14.2 (RAW) | **No 3.14 module.** Django's floor is met; our pin is RAW-NIX only |
| uv      | **0.13.7** (CI `UV_VERSION`; Docker `ghcr.io/astral-sh/uv:0.13.7`)      | n/a                         | bundled               | **0.13.4** in every Python module [nm-flake]                        | yes (module)         | 0.9.29 / 0.10.2 (RAW)             | Module is 3 patches below the pin; the channels are far older      |

- **Replit's runtime-image support policy lists `python-base-3.14` and `-3.15` as missing module
  IDs**, reviewed 29/10/2026 — the gap is known to Replit and unscheduled in source. [nm-ocipol]
- **The full `python-*` modules set `UV_PYTHON_DOWNLOADS=never` and
  `UV_PYTHON_PREFERENCE=only-system`; `python-base` sets neither**, so `uv python install 3.14` is
  blocked under one and open under the other. [nm-py] [nm-pybase]

### JavaScript: Node, pnpm, Bun, Deno

| Runtime  | syntek-base pin                                           | Framework minimum                                                                                                                                                                    | Replit default module                                                     | Newest Replit module                                                           | Survives deployment? | Newest in Replit's pinned nixpkgs                  | Gap                                                                                           |
| -------- | --------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------- | ------------------------------------------------------------------------------ | -------------------- | -------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Node.js  | **26** (`.nvmrc`; `package.json` `engines.node >=26`)     | Next 16.5.1 `>=20.9.0` [next] · Nuxt 4.7.1 and Angular 22.3.3 `^22.22.3 \|\| ^24.15.0 \|\| >=26.0.0` [nuxt] [ng] · SvelteKit 3.5.2 `>=22.17` [kit] · Astro 7.5.1 `>=22.23.4` [astro] | none (no `nodejs` alias; overlay `pkgs.nodejs` is 24) [nm-flake] [nm-upg] | `nodejs-26` **26.15.0** (also 20.20.0, 22.24.0, 24.24.0) [nm-flake]            | yes (module)         | 24.13.1 / 25.6.1; **no Node 26 in either** (RAW)   | Module meets pin and every floor. RAW 24.13.x fails Nuxt and Angular; RAW 22.22.0 fails Astro |
| pnpm     | **12.18.0** (`packageManager`; `engines.pnpm >=12.18.0`)  | Astro `pnpm >=7.1.0` [astro]                                                                                                                                                         | bundled, no pnpm module                                                   | **10.26.1** bundled in every Node module except `svelte-kit-node-24` [nm-node] | yes (module)         | 10.28.0 / 10.28.0; no `pnpm_11` or `pnpm_12` (RAW) | **Two majors behind.** No Nix route reaches 12.18.0 (see the pnpm section)                    |
| corepack | n/a                                                       | n/a                                                                                                                                                                                  | n/a                                                                       | in `nodejs-20`, `-22`, `-24`; **not in `nodejs-26`** [np-nodejs]               | yes (module)         | n/a                                                | Absent from the only module that meets our Node pin                                           |
| Bun      | none yet (MAP-BUN-TOPOLOGY N-019; tracers measured 1.4.5) | n/a                                                                                                                                                                                  | `bun` -> `bun-1.3` **1.3.6** [nm-upg] [nm-bun]                            | `bun-1.3` 1.3.6; also bundled in Node modules                                  | yes (module)         | 1.3.3 / 1.3.9 (RAW)                                | A 1.4 pin would be RAW-NIX only, and no Replit revision carries 1.4.5                         |
| Deno     | none                                                      | n/a                                                                                                                                                                                  | `deno-1` -> `deno-2` **2.9.8** [nm-upg] [nm-flake]                        | `deno-2` 2.9.8                                                                 | yes (module)         | 2.5.6 / 2.6.8 (RAW)                                | None                                                                                          |

- **The framework-preset modules carry older Node:** `angular-node-20` and `vue-node-20` ship Node
  20.20.0, which fails Angular 22 and Nuxt 4.7; `angular-node-24` and `svelte-kit-node-24` ship
  24.24.0, which passes. [nm-reg]
- **The nodejs-20 module's Node comes from a different input (`nixpkgs-master`) from 22/24/26
  (`nixpkgs-nodejs`, with a source override in `flake.nix`).** [nm-flake] [nm-lock]

### PHP

| Runtime  | syntek-base pin                   | Framework minimum                                                                | Replit default module           | Newest Replit module                        | Survives deployment? | Newest in Replit's pinned nixpkgs | Gap                                                                       |
| -------- | --------------------------------- | -------------------------------------------------------------------------------- | ------------------------------- | ------------------------------------------- | -------------------- | --------------------------------- | ------------------------------------------------------------------------- |
| PHP      | **8.5** (MAP-FN N-044, Drupal 12) | Laravel 13.46.0 `php ^8.3` [laravel] · Drupal 12.0.0 core `php >=8.5.0` [drupal] | none; `php-8.1` -> 8.2 [nm-upg] | `php-8.4` **8.4.27** (also 8.2.35) [nm-php] | yes (module)         | `php85` 8.5.3 / 8.5.3 (RAW)       | **No 8.5 module.** Laravel met by 8.4; Drupal 12 and our pin RAW-NIX only |
| Composer | none                              | n/a                                                                              | bundled                         | **2.10.3** (patched) [nm-php]               | yes (module)         | 2.8.12 / 2.9.5 (RAW)              | None                                                                      |

- **Drupal 12.0.0 is released**: tagged and published on 11/12/2026, and its `core/composer.json`
  at the tag still requires PHP 8.5. [drupal] [pkgist-drupal]
- **`nixpkgs-php` `8c259fc` carries PHP 8.5.12 but no module exposes it.** [nm-lock]

### Ruby

| Runtime | syntek-base pin                    | Framework minimum                                      | Replit default module            | Newest Replit module                       | Survives deployment? | Newest in Replit's pinned nixpkgs | Gap                                                           |
| ------- | ---------------------------------- | ------------------------------------------------------ | -------------------------------- | ------------------------------------------ | -------------------- | --------------------------------- | ------------------------------------------------------------- |
| Ruby    | **4.0 / Rails 8.1** (MAP-FN N-047) | Rails 8.1.4.1 `required_ruby_version >= 3.2.0` [rails] | none; `ruby-3.1` -> 3.2 [nm-upg] | `ruby-4.0` **4.0.0** (also 3.2.2) [nm-reg] | yes (module)         | `ruby_4_0` 4.0.1 / 4.0.1 (RAW)    | None for the major; module is 4.0.0, not the latest 4.0 patch |

### Go and Rust

| Runtime | syntek-base pin                                                                        | Framework minimum | Replit default module                  | Newest Replit module                                                                       | Survives deployment? | Newest in Replit's pinned nixpkgs | Gap                                                                              |
| ------- | -------------------------------------------------------------------------------------- | ----------------- | -------------------------------------- | ------------------------------------------------------------------------------------------ | -------------------- | --------------------------------- | -------------------------------------------------------------------------------- |
| Go      | none (matrix only)                                                                     | n/a               | `go` -> `go-1.26` **1.26.11** [nm-upg] | `go-1.26` 1.26.11 [nm-flake]                                                               | yes (module)         | `go_1_26` 1.26.0 / 1.26.0 (RAW)   | None                                                                             |
| Rust    | channel **1.97.1** (`code/src/rust/rust-toolchain.toml`); MSRV **1.92** (`Cargo.toml`) | n/a               | `rust` -> `rust-stable` [nm-upg]       | `rust-stable` = fenix **1.88.0** (26/06/2025); `rust-nightly` 17/07/2025 [nm-rust] [fenix] | yes (module)         | rustc 1.91.1 / **1.92.0** (RAW)   | **Module is below our MSRV.** Only unstable reaches 1.92; nothing reaches 1.97.1 |

- **The fenix input is locked at July 2025 and has not moved**, which is why the Rust module trails
  every nixpkgs revision Replit pins. [nm-lock] [fenix]
- **`rustup` 1.28.2 is in the channels as RAW-NIX**; whether it honours `rust-toolchain.toml` in a
  workspace and persists into a deployment is UNMEASURED.

### JVM: Java, Kotlin

| Runtime | syntek-base pin           | Framework minimum                                                                  | Replit default module | Newest Replit module                                                                     | Survives deployment? | Newest in Replit's pinned nixpkgs                       | Gap                                                                                            |
| ------- | ------------------------- | ---------------------------------------------------------------------------------- | --------------------- | ---------------------------------------------------------------------------------------- | -------------------- | ------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| Java    | none (Spring Boot in D15) | Spring Boot 4.2.0: Java 17, compatible to 27; GraalVM 25+ for native images [boot] | only one module       | `java-graalvm22.3` = GraalVM CE **22.3.1 on Java 19** + Maven 3.8.6 [nm-java] [np-graal] | yes (module)         | `jdk21` 21.0.10 / 21.0.9; `jdk25` 25.0.2 / 25.0.2 (RAW) | Java 17 floor nominally met by an end-of-life, non-LTS runtime; LTS and native images RAW only |
| Kotlin  | none                      | UNMEASURED (no Kotlin framework version pinned)                                    | no module             | no module [nm-reg]                                                                       | n/a                  | 2.2.21 / 2.3.10 (RAW)                                   | RAW-NIX only                                                                                   |

### Data services

| Runtime    | syntek-base pin               | Framework minimum | Replit default module                           | Newest Replit module                          | Survives deployment?  | Newest in Replit's pinned nixpkgs | Gap                                                    |
| ---------- | ----------------------------- | ----------------- | ----------------------------------------------- | --------------------------------------------- | --------------------- | --------------------------------- | ------------------------------------------------------ |
| PostgreSQL | **18** (`REFERENCES.md`; D15) | n/a               | none; managed Helium database is **16** [rp-db] | `postgresql-17` **17.6** (also 16.10) [nm-pg] | yes (module binaries) | `postgresql_18` 18.2 / 18.2 (RAW) | **No 18 module; managed database two majors behind**   |
| Valkey     | latest (unpinned)             | n/a               | no module                                       | no module [nm-reg]                            | n/a                   | 8.1.4 / 9.0.2 (RAW)               | RAW-NIX only; the default channel carries the 8.1 line |

- **The PostgreSQL modules come from `nixpkgs-25_05` `4c8cdd5`**, not from the 25.11 channel, so
  they trail what the channel itself carries (17.8, 18.2). [nm-lock] [nm-pg]

### Mobile: React Native and Expo

| Runtime   | syntek-base pin                                                       | Framework minimum                                                                | Replit default module | Newest Replit module | Survives deployment? | Newest in Replit's pinned nixpkgs | Gap                                              |
| --------- | --------------------------------------------------------------------- | -------------------------------------------------------------------------------- | --------------------- | -------------------- | -------------------- | --------------------------------- | ------------------------------------------------ |
| Expo / RN | expo `~58.0.23`, react-native 0.88.1 (`code/src/mobile/package.json`) | Expo 58.0.23: node `^22.13.0 \|\| ^24.3.0 \|\| ^26.0.0 \|\| >=27.0.0` [npm-expo] | not a Nix module      | not a Nix module     | n/a                  | `eas-cli` 16.23.1 / 16.32.0 (RAW) | **Expo SDK version Agent scaffolds: UNMEASURED** |

- **Replit Agent scaffolds Expo and React Native apps; previews run in Expo Go or a streamed iOS
  Simulator or Android Emulator.** [rp-mobile]
- **EAS CLI and EAS Build are not supported on Replit, and Google Play publishing is not yet
  supported.** [rp-mobile]
  - _Observed contrary, 22/12/2026 (Sam, first-hand, not a primary source): EAS CLI runs from
    Replit Agent and the Replit shell. MAP-REPLIT-SURFACE N-022 records EAS as working but
    unsupported on that basis; the docs claim above stands as what Replit commits to._
- **Every Node module meets Expo 58's Node range**, including `nodejs-26`. [nm-flake] [npm-expo]
- **npm `latest` for expo is 58.1.3** (13/12/2026), so our `~58.0.23` sits one minor behind
  upstream. [npm-expo]

---

## pnpm — every route

| Route                                    | Version reached      | Survives deployment?                                  | Reaches 12.18.0?             | Documented by Replit? |
| ---------------------------------------- | -------------------- | ----------------------------------------------------- | ---------------------------- | --------------------- |
| Bundled in the Node module               | **10.26.1**          | **yes** — in `replit.packages` [nm-node]              | no                           | no (source only)      |
| RAW-NIX `pnpm` at 25.11 or unstable      | **10.28.0**          | UNMEASURED                                            | no — no `pnpm_11`/`pnpm_12`  | no                    |
| nixmodules inputs `5873d3d` / `8c259fc`  | `pnpm_12` **12.9.0** | not exposed by any module                             | no                           | no                    |
| nixpkgs 26.05 / 26.11 / unstable HEAD    | `pnpm_12` **12.9.0** | not a Replit channel; `fetchTarball` route UNMEASURED | no — below the floor         | no                    |
| pnpm 10's `managePackageManagerVersions` | 12.18.0 (downloaded) | UNMEASURED                                            | **on paper**                 | no                    |
| corepack                                 | 12.18.0 (downloaded) | UNMEASURED                                            | on paper, **not on Node 26** | no                    |
| `npm i -g pnpm@12.18.0`                  | 12.18.0 (downloaded) | UNMEASURED                                            | on paper                     | no                    |

- **pnpm 12.9.0 is the highest pnpm in any nixpkgs revision today**, at nixos-26.05 `d80303f`
  (where the default `pnpm` is pnpm 11), nixos-26.11 `ff8c166` (default pnpm 12) and
  nixpkgs-unstable `5845f98`. [np-pnpm-2611] So **no Nix route reaches our 12.18.0 floor anywhere**,
  on Replit or off it.
- **The bundled pnpm is `pnpm_10` from nixmodules' main input `ea30586`.** [np-pnpm-ea3] [nm-node]
- **pnpm 10 defaults `managePackageManagerVersions` to true**, downloading and running the version
  named in `packageManager`. [pnpm10] So the bundled 10.26.1 should hand off to 12.18.0 given
  network access; the cross-major hand-off on Replit is UNMEASURED.
- **nixpkgs links corepack into Node only below 25**, so `nodejs-20`, `-22` and `-24` carry it and
  `nodejs-26` does not. [np-nodejs] [np-symlink] **Our Node pin selects the one module without
  corepack.**
- **The Node module sets `npm_config_prefix` to a directory under `$REPL_HOME/.config` and puts its
  `bin` on `PATH`**, in `replit.env`, which the deployment module definition carries. [nm-node]
  [nm-def] Whether that directory's contents reach the published image is UNMEASURED.
- **pnpm 12.18.0 declares `engines.node >=18`** and was published 05/11/2026; npm `latest` is
  **12.29.0** (10/12/2026). [npm-1218] [npm-pnpm]
- **Replit's Package Firewall intercepts npm, yarn and pnpm installs at the network level and is on
  by default.** [rp-firewall] Every download route above passes through it; whether it permits a
  package-manager self-download is UNMEASURED.
- **REFERENCES.md pins pnpm as `12.x`; `package.json` pins `12.18.0` exactly.** The exact pin, not
  the major, is what excludes nixpkgs' 12.9.0.

## Nix — workspace, deployment, flakes, channels

- **Replit's host Nix version, in workspaces and in deployment builds, is published nowhere.**
  nixmodules ships store paths, not a `nix` binary, and no Replit page names a version. The `nix`
  package in Replit's channels (2.31.2 at 25.11, 2.31.3 at unstable) is not evidence of the host.
  [nm-nixmod] [rp-config]
- **The `nix` module is the `nil` language server and `nixpkgs-fmt`, dev-only; its deployment
  module is empty.** [nm-nixmod]
- **`.replit` `[nix]` documents only `channel` and `packages`**, with examples still naming
  `stable-23_05` and `stable-23_11`. **`replit.nix` takes the `{ pkgs }: { deps = [ ... ]; }`
  shape.** [rp-config] Replit says only that Nix supplies system dependencies. [rp-deps]
- **The mapping from a `stable-XX_YY` channel name to the `nixpkgs-XX.YY` source is inferred, not
  documented**; nixmodules' own entrypoint imports `<nixpkgs-stable-24_11>`, which is consistent
  with it. [nm-entry] Whether `stable-25_11` and `unstable` are accepted names, and which channel a
  new Repl gets, is UNMEASURED.
- **Flakes are undocumented for users.** `llms-full.txt` (13/12/2026) has no Nix-flake match (its 59
  case-insensitive "flake" hits are all "Snowflake"). [rp-llms] Replit's 25/05/2023 post named flake
  support a goal [rp-blog-flakes], and the nixmodules README shows the modules consumed as a flake
  `mkShell` [nm-readme]; neither says a workspace or deployment honours a user `flake.nix`.
- **Module schema:** module JSON carries no schema version; the runtime OCI manifest's
  `schemaVersion = 2` is internal. [nm-oci]
- **syntek-base pins no Nix version and has no `flake.nix`, `shell.nix` or devShell**;
  `how-to/src/NIXOS-SETUP.md` points to the deploy repository and names none. A devShell is
  MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-009's.

---

## The D15 matrix on Replit

**At our pinned versions through a SELECTABLE module, documented route:**

- **Go** (`go-1.26`), **Nuxt, Angular SSR, SvelteKit, Astro, Next on Node** (`nodejs-26`, or
  `nodejs-22`/`-24`) — but only once pnpm is solved; the runtime itself is covered.
- **Rails 8.1 on Ruby 4.0** (`ruby-4.0`).
- **Laravel 13** (`php-8.4`), if the profile accepts PHP 8.4 rather than our 8.5 pin.

**Need an override route (RAW-NIX through `replit.nix` or a runtime download), every one
undocumented by Replit for deployments:**

- **Django** at Python 3.14 — `python314` RAW-NIX, or `uv python install` under `python-base`;
  Django itself runs on the 3.12/3.13 modules.
- **Rust** at MSRV 1.92 — unstable-channel rustc 1.92.0; at channel 1.97.1 only `rustup`.
- **Laravel and Drupal 12 at PHP 8.5** — `php85` RAW-NIX.
- **Next on Bun** at a 1.4 pin — no Replit revision carries Bun 1.4; 1.3 modules only.
- **Spring Boot** on an LTS JDK or with native images — `jdk21`/`jdk25` RAW-NIX.
- **Kotlin** — RAW-NIX only.
- **PostgreSQL 18** in a workspace — `postgresql_18` RAW-NIX; for the managed database, an external
  PG18 through `DATABASE_URL` (MAP-REPLIT-SURFACE N-005).
- **Valkey** — RAW-NIX only.
- **pnpm 12.18.0** for every JS row — runtime download only, behind Package Firewall.

**Cannot, on any route a primary source shows:**

- **pnpm 12.18.0 through Nix** — 12.9.0 is the ceiling everywhere.
- **The managed Replit database at PostgreSQL 18** — it is 16.
- **EAS Build for the React Native surface** — unsupported on Replit.

**Swift** has a 5.8 module from 2024 nixpkgs; no D15 Swift pin exists to compare against.

---

## Implications

Findings, not decisions.

**MAP-REPLIT-SURFACE**

- **N-006 (Python 3.14):** confirmed still open and unchanged by `4387db0`. Replit itself lists
  `python-base-3.14` as missing. The tracer stands: `uv python install 3.14` under `python-base`
  (downloads allowed) versus RAW `python314` 3.14.2, each in a workspace and a deployment. The
  module uv (0.13.4) is also below our 0.13.7 pin, so the tracer should record which uv runs.
- **N-005 (PostgreSQL 18):** the workspace has PG 16 and 17 binaries only; PG 18 is RAW-NIX.
- **N-008 (Valkey):** Valkey is RAW-NIX only, 8.1.4 at the default channel.
- **N-010 (dev operations without Docker):** any Replit script path must also carry a pnpm
  12.18.0 route, because the bundled pnpm is two majors behind and `engines.pnpm` refuses it.
- **N-017 (`.replit` and `replit.nix`):** the channel name to write is undocumented beyond
  `stable-23_11`, and the file cannot express a flake. Its `deps` reaching a deployment is
  UNMEASURED.
- **N-022 (React Native on Replit):** Agent scaffolds Expo itself, at an unmeasured SDK; EAS is
  unavailable, so a build path for store binaries lies off Replit.
- **A pnpm-on-Replit spike** (bundled 10.26.1 self-switching to 12.18.0 under Package Firewall,
  then surviving a publish) is owed by the map and has no node of its own today.

**MAP-FRAMEWORK-NEUTRAL-FOUNDATION**

- **N-013 (the maintained matrix):** its "each language at its latest stable release, or its active
  LTS" rule cannot be met from Replit modules for Python (3.13 max), PHP (8.4 max), Java (Java 19,
  EOL), Rust (1.88.0), PostgreSQL (17 max), Kotlin and Valkey (none). A profile targeting Replit
  would rely on RAW-NIX or runtime downloads, whose deployment survival is unmeasured. Node, Go,
  Ruby 4.0 and Deno meet it.
- **N-013's maintained platforms:** Replit's modules are evaluated for x86_64 Linux here; aarch64
  coverage on Replit was not measured.
- **N-068 (cloud IaC):** Replit is not an IaC target — nothing in its configuration surface is
  HCL — and its frozen channel set means version currency on Replit is bounded by Replit, not by
  the project. That bears on how N-068 places Replit beside the Azure and AWS targets, via
  MAP-REPLIT-SURFACE N-001/N-002.

---

## Unmeasured

- **Replit's host Nix version** in workspaces and deployment builds — no public source.
- **Whether a workspace or deployment honours a user flake.**
- **Whether `stable-25_11` and `unstable` are accepted `[nix] channel` names**, and the default
  channel of a new Repl.
- **Whether `replit.nix` deps (any RAW-NIX attribute) reach the deployment image.**
- **pnpm self-switch, corepack and `npm -g`**: the 10 -> 12 cross-major hand-off, persistence
  across a publish, and whether Package Firewall permits the download.
- **The Expo SDK version Agent scaffolds.** Expo Go previews imply an SDK Expo Go supports; that is
  inference, not read.
- **aarch64 module coverage** — only x86_64 derivations were evaluated.
- **Which module a new template selects** — source gives aliases, not a default for Python or Node.
- **Whether the Clojure module's transitive JDK is on `PATH`** (a possible second Java route).
- **The SvelteKit floor is against latest (3.5.2)**; the map pins no SvelteKit major.

---

## Feeds

**MAP-REPLIT-SURFACE N-005, N-006, N-008, N-010, N-017, N-022** and **MAP-FRAMEWORK-NEUTRAL-FOUNDATION
N-013, N-068**, extending [REPLIT-PLATFORM-FACTS.md](REPLIT-PLATFORM-FACTS.md). No ADR consumes it
yet. 13/12/2026.

## Sources

[nm-reg]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/default.nix
[nm-flake]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/flake.nix
[nm-lock]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/flake.lock
[nm-node]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/nodejs/default.nix#L104-L161
[nm-py]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/python/default.nix#L120-L122
[nm-pybase]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/python-base/default.nix
[nm-bun]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/bun/default.nix
[nm-php]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/php/default.nix
[nm-rust]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/rust/default.nix
[nm-java]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/java/default.nix
[nm-pg]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/postgresql/default.nix
[nm-nixmod]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/modules/nix/default.nix
[nm-upg]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/upgrade-map/default.nix
[nm-ocipol]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/runtime-oci/support-policy.json
[nm-oci]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/runtime-oci/default.nix
[nm-def]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/pkgs/moduleit/module-definition.nix
[nm-entry]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/entrypoint.nix#L3
[nm-readme]: https://github.com/replit/nixmodules/blob/4387db0bd81f5f2af72787e66c94d090c0ce2905/README.md#L84-L99
[fenix]: https://github.com/nix-community/fenix/blob/f1526533e3a59a666dbae99594c9d29b201f302d/data/stable.json
[nrp-sources]: https://github.com/replit/nixpkgs-replit/blob/896dd3a80642bd9637adc2167bf57aefd56a07a8/nix/sources.json
[nrp-default]: https://github.com/replit/nixpkgs-replit/blob/896dd3a80642bd9637adc2167bf57aefd56a07a8/default.nix#L2
[nrp-semaphore]: https://github.com/replit/nixpkgs-replit/commit/896dd3a80642bd9637adc2167bf57aefd56a07a8
[np-pnpm-ea3]: https://github.com/NixOS/nixpkgs/blob/ea30586ee015f37f38783006a9bc9e4aa64d7d61/pkgs/development/tools/pnpm/default.nix
[np-pnpm-2611]: https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/pkgs/development/tools/pnpm/default.nix
[np-nodejs]: https://github.com/NixOS/nixpkgs/blob/5873d3da531a3a8320c9e639e2147eccbe7f2d0d/pkgs/development/web/nodejs/nodejs.nix#L214
[np-symlink]: https://github.com/NixOS/nixpkgs/blob/5873d3da531a3a8320c9e639e2147eccbe7f2d0d/pkgs/development/web/nodejs/symlink.nix
[np-graal]: https://github.com/NixOS/nixpkgs/blob/70bdadeb94ffc8806c0570eb5c2695ad29f0e421/pkgs/development/compilers/graalvm/community-edition/default.nix#L172-L175
[dj]: https://github.com/django/django/blob/f16e25dcb9fe55734ba4ea2b00ac34405b7df74a/pyproject.toml
[next]: https://github.com/vercel/next.js/blob/22ab07987c4de8e903097dd651c3a8ee99816a2a/packages/next/package.json
[nuxt]: https://github.com/nuxt/nuxt/blob/da381c44540ad418531867068abdc872d22f0b78/packages/nuxt/package.json
[ng]: https://github.com/angular/angular/blob/82eacbd7a99dd4e93d9716ed21fceb4278b9eadd/packages/core/package.json
[kit]: https://github.com/sveltejs/kit/blob/cbf554bb42af8f9d1c8505b025ad0bfd51434695/packages/kit/package.json
[astro]: https://github.com/withastro/astro/blob/cba07cc288d7621a9d8f49050481e48208170f58/packages/astro/package.json
[laravel]: https://github.com/laravel/framework/blob/7129f8a374a0fa604800440050edb827a3d9113e/composer.json
[drupal]: https://github.com/drupal/drupal/blob/d9a0b989fdafb193900009e9e10f741b1822d5a1/core/composer.json
[pkgist-drupal]: https://packagist.org/packages/drupal/core "read 13/12/2026"
[rails]: https://github.com/rails/rails/blob/3f290b759c8e2ffe7c257951b1255740751355e4/rails.gemspec
[boot]: https://docs.spring.io/spring-boot/system-requirements.html "read 13/12/2026"
[npm-expo]: https://registry.npmjs.org/expo/58.0.23 "read 13/12/2026"
[npm-1218]: https://registry.npmjs.org/pnpm/12.18.0 "read 13/12/2026"
[npm-pnpm]: https://registry.npmjs.org/pnpm "read 13/12/2026"
[pnpm10]: https://pnpm.io/10.x/settings#managepackagemanagerversions "read 13/12/2026"
[rp-config]: https://docs.replit.com/features/project-setup/configuration "read 13/12/2026"
[rp-deps]: https://docs.replit.com/features/project-setup/dependency-management "read 13/12/2026"
[rp-mobile]: https://docs.replit.com/features/artifact-types/building-mobile-apps "read 13/12/2026"
[rp-db]: https://docs.replit.com/features/data-and-storage/development-and-production "read 10/12/2026"
[rp-firewall]: https://docs.replit.com/llms-full.txt "Package Firewall section, read 13/12/2026"
[rp-llms]: https://docs.replit.com/llms-full.txt "read 13/12/2026"
[rp-blog-flakes]: https://blog.replit.com/super-colliding-nix-stores "published 25/05/2023; read 13/12/2026"
