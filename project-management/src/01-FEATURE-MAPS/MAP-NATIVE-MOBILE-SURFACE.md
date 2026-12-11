# MAP-NATIVE-MOBILE-SURFACE — Retire React Native; the mobile surface becomes Kotlin and Swift

**Charted**: 20/09/2026 · **Charted by**: Claude (Opus) · **Workflow**: `01-feature-map`
**Status:** Resolving
**Status note:** chart drawn — every node typed and blocker-wired, none resolved yet (was `Charting`; normalised 31/10/2026); 15/11/2026 edges to MAP-FRAMEWORK-NEUTRAL-FOUNDATION recorded and F-03 sharpened there — no node moved; 11/12/2026 blocking count reconciled to the frontier column (11) and batch 1 settled — N-002, N-003, N-004, N-005 and N-008 resolved; N-001 resolved after its `/prototype` run; batch 2 settled N-009, N-010, N-012 and N-015 to N-019 and opened research node N-022; **standing preference 2 reopened 11/12/2026** (Sam: Replit projects use React Native); **S-01 held** — N-001 to N-003 back on the frontier, waiting on MAP-REPLIT-SURFACE N-022 (Sam, Q18)
**Frontier open**: 11 · **Blocking open**: 6

> A **low-resolution index**, not a storage vault — every resolved node links to the artefact it
> became. See **The index row, withheld** in `## Notes` below.

---

## Destination

The optional mobile surface is **two native surfaces** — Kotlin/Android and Swift/iOS — gated by
independent `INCLUDE_ANDROID` and `INCLUDE_IOS` answers, reached after the Expo/React Native
skeleton is deleted and the forge migration lands. Done when a project can generate either, both
or neither, and every gate each surface owns **reports rather than skips**
(`code/docs/GATE-REPORTING.md`).

---

## Notes

| Field                    | Value                                                                                                                                                                               |
| ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Domain                   | Template surface architecture · CI/CD · governance (skills, audits, docs, copier gating)                                                                                            |
| Skills to load           | `wayfinder` · `grill-with-docs` · `scaffold` · `cicd` · `doc-writer` · `version` · `code-reviewer`                                                                                  |
| Standing preferences     | See **Settled before charting** below — four decisions from the 20/09/2026 grilling that bound this map                                                                             |
| Umbrella ADRs            | Any ADR is `ADR-US###-…`, authored by the story each slice becomes, never by this map — rule: `../15-DECISIONS/CLAUDE.md`; `../15-DECISIONS/DECISIONS-BOARD.md` lists them by story |
| Register entries triaged | **0 closes · 1 blocks · 15 unrelated** (`GAPS.md`, 16 open entries; standing limitations `SL-1`–`SL-3` exempt). `DEFERRED.md` carries **no rows**                                   |

### Settled before charting

These came from a two-round grilling on 20/09/2026, **before** this map existed. They are
standing preferences that bound the work, not nodes this map resolved — the frontier below starts
downstream of them.

| #   | Decision                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| --- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1   | **Native Kotlin + Swift as two surfaces** — not React Native, not KMP/Compose Multiplatform                                                                                                                                                                                                                                                                                                                                                                           |
| 2   | **Delete the RN skeleton now** rather than freeze or carry it — nothing downstream consumes it. _**Amended 11/12/2026 (Sam, Q17):** Replit projects use React Native + TypeScript + StyleSheets, and future ones will, so React Native is offered **on Replit-targeted projects only**, charted on [MAP-REPLIT-SURFACE N-022](MAP-REPLIT-SURFACE.md#frontier); native stays the only mobile offer everywhere else. What S-01 does with the existing tree is reopened_ |
| 3   | **Native sequences after the forge migration**, so no CI plumbing is built on a forge already slated to go                                                                                                                                                                                                                                                                                                                                                            |
| 4   | **Two independent opt-ins**, `INCLUDE_ANDROID` and `INCLUDE_IOS` — Android-only needs no Apple hardware                                                                                                                                                                                                                                                                                                                                                               |

**The reasoning, recorded once so it is not re-litigated.** The "one codebase" argument for a
cross-platform framework was substantially a staffing and typing argument, and AI-assisted coding
erodes that specific cost. Two further points carried weight: `code/docs/accessibility/MOBILE.md`
concedes in its own text that RN's accessibility props are a **lossy mapping** onto the two
platform stacks ("neither is cross-platform on its own"), against WCAG 2.2 AA as a Section 8
non-negotiable; and `stack-react-native/SKILL.md` documents Expo's pins as a **matched set**
where one SDK bump moves five pins together.

**The counter-argument, kept on the map rather than buried.** A unified codebase makes behavioural
divergence _structurally impossible_; two codebases make it merely _cheap to fix_, and AI arguably
makes drift **easier** because each one-sided change is cheap to make. Nothing in this repository
gates that today. **N-019 owns it** — it is not settled by the decisions above.

### Edges across maps — recorded 15/11/2026

Sam widened MAP-FRAMEWORK-NEUTRAL-FOUNDATION on 15/11/2026 (this conversation, D1 and D2). Each
edge is an input; none changes a node here.

- **The standing preferences above stand.** FN D1 confirms native Kotlin and Swift and offers
  neither React Native nor Flutter; FN [N-017](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-017) consumes
  them rather than reopening them.
- **Native, no wrapper of any kind** (FN D2) is now template-wide for desktop and mobile apps. FN
  [N-035](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-035) owns the boundary cases; N-009 and N-010
  here choose between native toolkits only.
- **The two opt-ins may become profile selections.** FN
  [N-004](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-004) owns the composition vocabulary, so
  `INCLUDE_ANDROID` and `INCLUDE_IOS` may later be expressed as profile choices. An input to N-001
  and to S-03/S-04's Copier acceptance — they keep their current wording until FN N-004 settles.

### The index row, withheld

No row is added to `CONTEXT.md` → _Map index_, on the settled decision **N-010 on
`MAP-RULE-OWNERSHIP`** (28/08/2026) — not on a judgement taken here. A `MAP-<FEATURE>` row is a
per-project instance citation in a file that **ships**: `copier.yml:157-161` excludes
`/project-management/src/**` but re-includes every `CONTEXT.md` and `CLAUDE.md`, so this index
travels into every generated project. That is precisely the defect `audits/doc-references.sh`
exists to prevent.

N-010's resolution is **relocation, not exception** — the `## Map index` table leaves the shipped
`CONTEXT.md` for its own non-shipping file, after which both rules are obeyed and the row is
added. The register-wide case is claimed by `MAP-REGISTER-INDEXES.md`. Until that lands this map
declines the row exactly as the other **14** do, deliberately and on the record. The instruction
in this folder's `CLAUDE.md` to add one is itself covered by the open `GAPS.md` entry of
01/09/2026, _the `CONTEXT.md` index-row instruction survives in three shipped files no slice
repairs_.

---

## Register claimed

Every open `GAPS.md` entry has a verdict; the unrelated count is what makes the triage provably
exhaustive. **Claimed means gone** (`.claude/CLAUDE.md` Section 9): the **blocks** entry below left
`GAPS.md` on 01/11/2026, carried by `US002` and Node N-004.

| Register    | Entry                                                                                     | Verdict    | Retired by / note                                                                                                                                    |
| ----------- | ----------------------------------------------------------------------------------------- | ---------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| GAPS.md     | 17/09/2026 — the audits register's headroom is one line smaller than 19 artefacts believe | **blocks** | `code/src/scripts/audits/CONTEXT.md` sat at **299 of 300** counted lines on 17/09/2026. S-02 adds native token/type audit rows to it. **Node N-004** |
| GAPS.md     | 11/09/2026 — the Bun map's eight tracers have no Bun to run on                            | unrelated  | **But S-01 edits its provisioning list** — the "Expo Go device on the LAN" leg disappears, and "both `INCLUDE_MOBILE` render paths" is restated      |
| GAPS.md     | 18/09/2026 — Codex's instruction budget exceeded in 65 of 355 directories                 | unrelated  | All 65 are under `.claude/`; the mobile tree is not among them. S-01 removes 5 pairs, S-02/S-03 add more — re-measure, do not assume                 |
| GAPS.md     | 17/09/2026 — three feature maps assert things their own tables refute                     | unrelated  | A **caution for authoring this map**, not an interaction. Every count above is measured, not carried forward                                         |
| GAPS.md     | 17/09/2026 — the backlog register is five hand-maintained copies                          | unrelated  | A different register (`SPRINT-##.md`), untouched here                                                                                                |
| GAPS.md     | 31/08/2026 — the PE gate's markup half cannot see structure                               | unrelated  | Web surface only                                                                                                                                     |
| GAPS.md     | 31/08/2026 — htmx pinned at major 2                                                       | unrelated  | Web surface only                                                                                                                                     |
| GAPS.md     | 01/09/2026 — a RUSTSEC advisory against an unchanged `Cargo.lock` is invisible            | unrelated  | Rust surface — **but its shape recurs**: see N-018, the Gradle/SPM equivalent                                                                        |
| GAPS.md     | 01/09/2026 — staging and production have no mail backend                                  | unrelated  | Deployment                                                                                                                                           |
| GAPS.md     | 01/09/2026 — the story `**Status:**` header carries two competing vocabularies            | unrelated  | PM artefact vocabulary                                                                                                                               |
| GAPS.md     | 01/09/2026 — the `CONTEXT.md` index-row instruction survives in three shipped files       | unrelated  | Documentation doctrine — **adjacent to the index-row conflict noted below**                                                                          |
| GAPS.md     | 02/09/2026 — `doc-references.sh` applies its citation rule to a tree that never ships     | unrelated  | Audit scoping                                                                                                                                        |
| GAPS.md     | 09/09/2026 — the staging/production security-settings block ships twice                   | unrelated  | Django settings                                                                                                                                      |
| GAPS.md     | 09/09/2026 — a print-only `_migrations:` advisory is invisible in the preview             | unrelated  | **But N-001 depends on the same mechanism** — dropping a copier answer key may need a `_migrations:` entry                                           |
| GAPS.md     | 11/09/2026 — `install-frontend.sh --local` hands two stray arguments to `sudo rm -rf`     | unrelated  | Install script                                                                                                                                       |
| GAPS.md     | 16/09/2026 — MCP servers are declared twice                                               | unrelated  | MCP parity                                                                                                                                           |
| DEFERRED.md | _(no rows)_                                                                               | —          | The file carries its header only                                                                                                                     |

---

## Resolved decisions

The four decisions that bound this map predate it and sit under **Notes → Settled before
charting**. Batch 1 (11/12/2026, Sam, this conversation) settled the rows below; the research
legs were looked up first and put to Sam as `Settled` lines.

| Node  | Decision                                                                                                                                                                                                                                                                                                                                                                                                                               | Type     | Settled    | Became                                                                                                                              |
| ----- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ---------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| N-004 | Native audit rows go into the existing `audits/CONTEXT.md` table — **re-measured 11/12/2026 at 257 code lines**, not the 299 of 17/09/2026. S-02 re-measures; N-022's compression on MAP-PIN-DETECT-MOVE is the fallback only if the rows would cross the 270 ratchet                                                                                                                                                                  | grilling | 11/12/2026 | [S-02](#slices) flags                                                                                                               |
| N-005 | The forge migration is **its own `MAP-FORGE-MIGRATION`**, charted after this pass; until then a `GAPS.md` entry holds it                                                                                                                                                                                                                                                                                                               | grilling | 11/12/2026 | `GAPS.md` → _11/12/2026 — the forge migration has no map_                                                                           |
| N-008 | Language-named trees: **`code/src/kotlin/` + `code/src/swift/`**, matching FN D9 and the `code/src/rust/` precedent                                                                                                                                                                                                                                                                                                                    | grilling | 11/12/2026 | [S-03/S-04](#slices) acceptance; consumed by [N-038 on MAP-FRAMEWORK-NEUTRAL-FOUNDATION](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-038) |
| N-009 | **Jetpack Compose**, with `AndroidView` for an odd legacy View. One semantics tree feeds TalkBack and the UI tests; tokens emit as Kotlin `Color(0xAARRGGBB)` constants                                                                                                                                                                                                                                                                | grilling | 11/12/2026 | [S-03](#slices) acceptance                                                                                                          |
| N-010 | **SwiftUI**, with UIKit through representables where needed — the same declarative, semantics-led shape as Compose. The minimum iOS version is confirmed at S-04's cut (not verified 11/12/2026)                                                                                                                                                                                                                                       | grilling | 11/12/2026 | [S-04](#slices) acceptance                                                                                                          |
| N-012 | **Hybrid:** `negative-space.sh` gains Kotlin and Swift key-grep legs (~6 lines each, paid for by the removed TS leg; 654/750 on 11/12/2026) so `INVARIANTS.md` stays one reconciliation; the `assert` bans live in detekt and SwiftLint config, as ruff S101 does for Python                                                                                                                                                           | grilling | 11/12/2026 | [S-02](#slices) acceptance                                                                                                          |
| N-015 | **One guide, register split:** `discoverability/APP-STORE.md` stays one guide; `how-to/src/STORE-LISTING.md` splits into `STORE-LISTING-APPLE.md` (on `INCLUDE_IOS`) and `STORE-LISTING-PLAY.md` (on `INCLUDE_ANDROID`)                                                                                                                                                                                                                | grilling | 11/12/2026 | [S-03/S-04](#slices) acceptance                                                                                                     |
| N-016 | **Two skills**, `stack-kotlin-android` and `stack-swift-ios`, one flag each; shared docs name neither in `skills:`. **The node's premise was wrong:** stack skills are reached through `skills:` frontmatter, not description match (`how-to/docs/skill-authoring/CRAFT.md`); the real constraint is `audits/routing-skills.sh`'s one-skill-one-flag mapping, which cannot parse an OR-gate                                            | grilling | 11/12/2026 | [S-02](#slices) acceptance                                                                                                          |
| N-017 | **Independent sub-packages plus an audit:** `code/src/kotlin/` and `code/src/swift/` each carry their own semver and logs; the store build integer (`versionCode`, `CURRENT_PROJECT_VERSION`) is CI's or the store's, never the `version` skill's; an audit holds each manifest's version to its sub-package VERSION (the RN mirror rule had no checker)                                                                               | grilling | 11/12/2026 | [S-02](#slices) acceptance                                                                                                          |
| N-018 | **Both:** Gradle `verification-metadata.xml` and dependency locking as the integrity floor, plus `kotlin` and `swift` legs in `dependencies/audit.sh` (lockfile drift, OSV-Scanner advisories), `NOT RUN` when a tool is missing. The Swift advisory source is research node N-022                                                                                                                                                     | grilling | 11/12/2026 | [S-03/S-04](#slices) acceptance; [N-022](#frontier)                                                                                 |
| N-019 | **Layered:** an OpenAPI schema diff plus a generated client per platform; a Django-side parity test that `_kt()` and `_swift()` emit equivalent values for the same token rows; a per-platform parity column in each story's acceptance criteria; shared Maestro flows (one YAML, both platforms, ids via `testTag`/`accessibilityIdentifier`) once both trees exist. Golden screenshots out. Answers F-05: Bruno sees the server only | grilling | 11/12/2026 | [S-02](#slices) acceptance                                                                                                          |

---

## Slices

| Slice | Story | Title                                   | Nodes                                                                              | Acceptance                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       | Flags                                                                                                                                            | Carries |
| ----- | ----- | --------------------------------------- | ---------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------- |
| S-01  | —     | Retire the React Native surface         | N-001 ⛔ · N-002 ⛔ · N-003 ⛔ · N-005 ✅                                          | No `code/src/mobile/`, no `code/src/scripts/mobile/`, no `stack-react-native` skill, no `INCLUDE_MOBILE`, `MOBILE_APP_NAME` or `MOBILE_BUNDLE_ID` (each retired with a comment, as `CORE_APP` was; MAJOR). A `_stage: before` migration backs up a mobile-true project's modified and own files under the two trees before the update deletes them (N-001); `template-orphans.sh` scans the retired trees, and a fixture with a project-written `code/src/mobile/` file fails it. The N-002 delete and re-point sets applied; `pnpm-workspace.yaml` has no `code/src/*` glob (N-003). Both render paths generate clean; `template-orphans.sh`, `routing-skills.sh` and `doc-references.sh` green | Docs: 9 files · Gates: `template-orphans`, `routing-skills`, `doc-references`, `docs-pairing` · Copier: answer key removal                       | —       |
| S-02  | —     | The cross-native doctrine layer         | N-004 ✅ · N-011 ○ · N-012 ✅ · N-013 ○ · N-016 ✅ · N-017 ✅ · N-019 ✅ · N-020 ○ | Token emitters, error taxonomy, type discipline, accessibility, testing floors and skills specified for both native surfaces before either tree exists — two skills (N-016), the hybrid taxonomy gate (N-012), independent versioning with its audit (N-017), and the layered parity gates (N-019)                                                                                                                                                                                                                                                                                                                                                                                               | Docs: token/a11y/types/coding-principles families · Gates: new audit rows in `audits/CONTEXT.md` (257/270 on 11/12/2026; compress only past 270) | —       |
| S-03  | —     | The Android surface (`INCLUDE_ANDROID`) | N-007 ⛔ · N-008 ✅ · N-009 ✅ · N-014 ○ · N-015 ✅ · N-018 ✅ · N-021 ○           | A project answering `INCLUDE_ANDROID` true generates a building, linting, testing Kotlin tree at `code/src/kotlin/` in Jetpack Compose (N-009), with `STORE-LISTING-PLAY.md` (N-015) and Gradle verification, locking and an `audit.sh` leg (N-018); **Linux CI only** — no Apple hardware                                                                                                                                                                                                                                                                                                                                                                                                       | Copier: new bool · CI: Gradle on Linux · Gates: token, types, negative-space, a11y                                                               | —       |
| S-04  | —     | The iOS surface (`INCLUDE_IOS`)         | N-006 ⛔ · N-010 ✅ · N-014 ○ · N-015 ✅ · N-018 ✅ · N-021 ○ · N-022 ⛔           | A project answering `INCLUDE_IOS` true generates a building, linting, testing Swift tree at `code/src/swift/` in SwiftUI (N-010), with `STORE-LISTING-APPLE.md` (N-015) and an SPM `audit.sh` leg (N-018, N-022), on a macOS runner that **reports rather than skips**                                                                                                                                                                                                                                                                                                                                                                                                                           | Copier: new bool · CI: macOS runner · Gates: as S-03                                                                                             | —       |

**Node state:** `✅` resolved · `○` open · `⛔` open **and** blocking.

**S-01 is the only slice cuttable in the near term** — its nodes need no forge and no hardware.
S-02 is documentation and gates, so it can also proceed ahead of the forge; S-03 and S-04 are
gated on the forge migration per standing preference 3 — charted as its own map (**N-005**).

**S-03 before S-04, deliberately.** Gradle builds and tests on Linux, so the Android surface can
land with no Mac in the building. That is the whole reason standing preference 4 chose two bools
over one.

---

## Frontier

| Node  | Decision                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | Type                    | Blocked by                                                           | Blocking a story?                                       |
| ----- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------- | -------------------------------------------------------------------- | ------------------------------------------------------- |
| N-001 | Does dropping the `INCLUDE_MOBILE` answer key need a `copier.yml` `_migrations:` entry, or is deletion sufficient? _(Held 11/12/2026, Sam Q18: the answer reached earlier that day — retire the three keys, a `_stage: before` backup migration, `template-orphans.sh` extended to the retired trees — stands **provisionally**, as does the `/prototype` evidence behind it (a modified template file is deleted silently; the orphan audit is blind to `code/src/`). Re-decided once MAP-REPLIT-SURFACE N-022 says whether the RN tree is retired or re-gated)_ | research + `/prototype` | [N-022 on MAP-REPLIT-SURFACE](MAP-REPLIT-SURFACE.md#frontier)        | yes                                                     |
| N-002 | Which mobile-adjacent guides are deleted vs re-pointed? _(Held 11/12/2026, Sam Q18: the 11/12/2026 inventory — delete the RN trees, the `stack-react-native` skill, `TYPES-TYPESCRIPT.md`, `mobile-tokens.sh` and the RN legs; re-point the five platform-generic guides; rewrite `MOBILE-CODING-PRINCIPLES.md` — stands **provisionally**. A Replit RN surface would keep the TS and RN items)_                                                                                                                                                                  | research                | [N-022 on MAP-REPLIT-SURFACE](MAP-REPLIT-SURFACE.md#frontier)        | yes                                                     |
| N-003 | Does the `code/src/*` glob in `pnpm-workspace.yaml` stay for a future JS surface, or go with the tree? _(Held 11/12/2026, Sam Q18: "remove it" stands **provisionally**; a Replit RN surface is the JS surface the glob would serve)_                                                                                                                                                                                                                                                                                                                             | grilling                | N-002; [N-022 on MAP-REPLIT-SURFACE](MAP-REPLIT-SURFACE.md#frontier) | yes                                                     |
| N-006 | macOS runner — owned Apple hardware, or a hosted Mac-runner service? (Apple's licence forbids macOS virtualisation on non-Apple hardware)                                                                                                                                                                                                                                                                                                                                                                                                                         | grilling                | MAP-FORGE-MIGRATION (uncharted; N-005)                               | yes                                                     |
| N-007 | Android CI on Linux — does `INCLUDE_ANDROID` ship independently of any Mac decision?                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | grilling                | MAP-FORGE-MIGRATION (uncharted; N-005)                               | yes                                                     |
| N-011 | The token bridge — the emitted **colour form is per-platform, not shared** (see _Emission, measured_ below), and does `design-tokens/MOBILE.md` split in two?                                                                                                                                                                                                                                                                                                                                                                                                     | grilling                | N-009, N-010                                                         | no                                                      |
| N-013 | `TYPES-KOTLIN.md` / `TYPES-SWIFT.md` and two new `dict-discipline.sh` scanners — **note its `TS_SCOPE` is `code/src/mobile` alone**, so S-01 removes its TypeScript leg outright                                                                                                                                                                                                                                                                                                                                                                                  | grilling                | N-012                                                                | no                                                      |
| N-014 | Accessibility — `accessibility/MOBILE.md` splits into per-platform guides over UIAccessibility and Compose semantics                                                                                                                                                                                                                                                                                                                                                                                                                                              | grilling                | N-009, N-010                                                         | no                                                      |
| N-020 | Testing — JUnit/Espresso and XCTest against `code/docs/testing/COVERAGE.md`'s 75%/90% floors                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | grilling                | N-009, N-010                                                         | no here; blocks N-040 and N-042 on MAP-MUTATION-TESTING |
| N-021 | Does `MOBILE-CODING-PRINCIPLES.md` become two guides or one with two halves?                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | grilling                | N-016                                                                | no                                                      |
| N-022 | Which advisory source covers Swift `Package.resolved`? OSV-Scanner lists `gradle.lockfile` and `verification-metadata.xml` but not SPM (N-018, 11/12/2026). Settles S-04's `swift` advisory leg                                                                                                                                                                                                                                                                                                                                                                   | research                | none                                                                 | yes                                                     |

**Unblocked now:** N-011, N-013, N-014, N-020, N-021, N-022. N-006 and N-007 wait on `MAP-FORGE-MIGRATION`; N-001 to N-003 wait on MAP-REPLIT-SURFACE N-022.

**Types:** `research` (looked up, no human) · `tracer` · `grilling` (one `/grill-with-docs`
surface) · `build`. Manual unblocking work is not a node — provisioning the Mac is a `GAPS.md`
blocker once N-006 settles, not a decision.

### Emission, measured — the channel N-011 and N-019 argue inside

Added 20/09/2026. Recorded here because it bounds two nodes and is otherwise scattered across
three guides; the specification itself stays in `design-tokens/CASCADE.md` and `MOBILE.md`.

**The channel is a build-time emitter, not the API and not `/mcp/`.** Each surface gets a sibling
renderer over the same `DesignToken`/`DesignTokenValue` rows — `render_tokens_css()` (web),
`render_tokens_ts()` (RN today), and a `_kt()`/`_swift()` pair under this map — all Django-side
Python riding the existing provider-agnostic git write-back, so the generated module is committed
and compiled in. `MOBILE.md` rules the alternative out in terms: `GET /api/design-tokens/` is
"session authenticated and admin-only … an editor surface, not a public token API".

Three consequences the nodes inherit:

- **N-011 — the colour form does not generalise.** The `#rrggbbaa` choice is justified in
  `MOBILE.md` by _React Native_ parse compatibility. Compose takes `Color(0xAARRGGBB)` — **alpha
  first** — and SwiftUI takes float components. That is two emitters in substance, not one with
  two file extensions.
- **N-019 — `contrast` is the first real divergence case.** `MOBILE.md` rejected mapping that axis
  onto iOS-only APIs because it "would make the token system behave differently on iOS and Android
  for the same row". Two independent native surfaces weaken that symmetry argument rather than
  answering it, which is precisely what N-019 has to settle.
- **The no-rebuild promise stays web-only and now doubles.** A token change reaches an installed
  native app through a rebuild **and a store release** — two stores, two review queues.

**None of it is wired.** There is no `DesignToken` model and no `render_tokens_*` anywhere in
`code/src/django/` (measured 20/09/2026), so retargeting the emitters costs specification edits,
not a rewrite. This is why S-02 can run ahead of the forge.

---

## Fog of war

- **F-01 — A shared mobile doctrine layer** — Whether a shared "mobile" doctrine layer survives at all, or Android and iOS are fully
  independent surfaces down to the documentation. N-008 and N-016 will sharpen it.
- **F-02 — What two native clients need from the API** — Whether the API needs anything for two native clients that it does not need for one — token
  handling, offline behaviour, versioned response contracts.
- **F-03 → MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-035** (route 1, sharpened cross-map, 15/11/2026) — the desktop/Slint question now sits with the native-boundary node there.
- **F-04 — A forge migration deferred indefinitely** — What happens if the forge migration is deferred indefinitely. Standing preference 3 assumes it
  lands; it has no date.
- **F-05 → N-019** (route 1, 11/12/2026) — Bruno sees the server only; the layered gates replace it.

---

## Out of scope

| Ruled out                                     | Why                                                                                                                                                   |
| --------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| KMP / Compose Multiplatform                   | Ruled out 20/09/2026. If the Xcode tax is paid anyway, KMP's saving narrows to shared business logic while adding a third toolchain and Swift interop |
| React Native outside Replit-targeted projects | Standing preference 2 as amended 11/12/2026 (Sam, Q17): on a Replit target it is MAP-REPLIT-SURFACE N-022's; everywhere else native is the only offer |
| Flutter                                       | Sam, 15/11/2026 (MAP-FRAMEWORK-NEUTRAL-FOUNDATION D1, D2)                                                                                             |
| Building an actual mobile app                 | This is **template capability**. No generated project has opted into a mobile surface                                                                 |
| The forge migration itself                    | A prerequisite, not part of this feature — 37 workflows and GitHub-specific required-check semantics. N-005: its own `MAP-FORGE-MIGRATION`            |
| Changes to the Django, Rust or Slint surfaces | Untouched. Every doctrine statement scoped to "the web surface" stays scoped there                                                                    |

---

## Session log

| Date       | Node settled                                                  | Outcome                                                                                                                                                                                                                                                                                                                                                      | Frontier redrawn    |
| ---------- | ------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------- |
| 20/09/2026 | —                                                             | Charted: 21 nodes, 4 slices, register triaged 0/1/15                                                                                                                                                                                                                                                                                                         | [x]                 |
| 15/10/2026 | none (edge recorded)                                          | N-020's Blocking cell records the edge MAP-MUTATION-TESTING charted on 15/10/2026: N-020 blocks N-040 and N-042 on MAP-MUTATION-TESTING, the native mutation legs and their tools, which run on the test frameworks N-020 settles. Still non-blocking here; nothing else on this map changed                                                                 | n/a — no node moved |
| 16/10/2026 | none (edge recorded)                                          | N-004 pairs with N-022 on MAP-PIN-DETECT-MOVE, the same headroom question; recorded in N-004's Decision cell                                                                                                                                                                                                                                                 | n/a — no node moved |
| 15/11/2026 | none (edge recorded)                                          | MAP-FRAMEWORK-NEUTRAL-FOUNDATION widened (Sam, D1/D2): edges recorded under Notes; Flutter added to Out of scope; **F-03 sharpened** (route 1) into FN [N-035](MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md#n-035), the native boundary for desktop and mobile profiles, and left this map's fog                                                                      | n/a — no node moved |
| 24/11/2026 | none (edge recorded)                                          | MAP-FRAMEWORK-NEUTRAL-FOUNDATION D9 (Sam): `code/src/kotlin/` + `code/src/swift/` added to N-008 as a third layout candidate; FN N-038 consumes the answer. Nothing else changed                                                                                                                                                                             | n/a — no node moved |
| 11/12/2026 | N-002 · N-003 · N-004 · N-005 · N-008                         | Blocking count reconciled (Sam, Q1): the frontier column rules — 11, not the header's 9 or the slices' 13; N-005 `⛔` in S-01, N-011 to N-013 `○` in S-02. Batch 1 settled; N-001 decided, waiting on `/prototype`. N-006/N-007 re-wired onto `MAP-FORGE-MIGRATION`                                                                                          | [x]                 |
| 11/12/2026 | N-001                                                         | `/prototype` run: Copier deletes a modified template file silently, and the orphan audit is blind to `code/src/`. Sam re-decided Q2 → Q7 (a `before`-stage backup migration) and Q8 (S-01 extends the audit; GAPS holds the general case). All S-01 nodes resolved. Resolved-decisions rows for batch 1, dropped by an editing error in `9270fc71`, restored | [x]                 |
| 11/12/2026 | N-009 · N-010 · N-012 · N-015 · N-016 · N-017 · N-018 · N-019 | Batch 2 settled (Sam). N-016's premise corrected (skills are wired through `skills:`, not description match). N-022 opened (Swift advisory source). F-05 answered by N-019. **Sam: some Replit projects use React Native + TypeScript + StyleSheets, and future ones will — standing preference 2 and the RN out-of-scope row reopened; S-01 held**          | [x]                 |
| 11/12/2026 | none (Q17)                                                    | Sam: React Native is offered on Replit-targeted projects only, charted as MAP-REPLIT-SURFACE N-022 and S-06; standing preference 2 and the RN out-of-scope row amended; FN D1/D13 edges recorded. S-01 stays held                                                                                                                                            | n/a                 |
| 11/12/2026 | none (Q18)                                                    | Sam: S-01 held. N-001 to N-003 moved back from Resolved to the Frontier, blocked by MAP-REPLIT-SURFACE N-022; their 11/12/2026 answers and the `/prototype` evidence kept as provisional                                                                                                                                                                     | [x]                 |

---

## Gate to stories

- [x] Destination and out-of-scope bounds confirmed
- [x] Every open `GAPS.md` / `DEFERRED.md` entry triaged — closes / blocks / unrelated
- [x] Every claimed entry names what will retire it; **neither register file edited here**
- [x] Every knowable decision is a node or in fog of war
- [x] Every node typed and blocker-wired
- [ ] **Every node marked "blocking a story" is resolved** — 6 open (N-001, N-002, N-003, N-006, N-007, N-022)
- [x] Every resolved node links to the artefact it became — 11 resolved, each linked
- [x] **Every slice has a flag manifest**

**Stories may be cut in `workflows/02-story-creation/` once the boxes above are ticked.** S-01 is
closest, but **held** (11/12/2026, Sam Q18): N-001 to N-003 wait on MAP-REPLIT-SURFACE N-022, which decides whether the RN tree is retired or re-gated onto the Replit target.

<!-- UPDATED 03/11/2026 (US002 Step H): the GAPS.md row read "sits at **299 of 300** counted lines" and N-004 "at 299/300 lines?", undated, until then; each figure now carries the date it was measured. -->
