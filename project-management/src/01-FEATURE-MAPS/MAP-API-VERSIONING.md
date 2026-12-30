# MAP-API-VERSIONING — Every API converts between versions, so old callers keep working

**Charted**: 30/12/2026 · **Charted by**: Claude (Opus) · **Workflow**: `01-feature-map`
**Status:** Charting
**Status note:** chart drawn 30/12/2026 from two read-only surveys (register triage and frontier); no node settled, research nodes N-001 and N-034 not yet run
**Frontier open**: 39 · **Blocking open**: 23

> A **low-resolution index**, not a storage vault — every resolved node links to the artefact it
> became. `FEATURE-MAPS-BOARD.md` is generated, so no index row is written by hand.

---

## Destination

Every API a generated project serves carries a dated version, and a caller on an older one keeps
working without changing anything: its requests are converted up to the newest version and the replies
converted back down. Done when that holds on the JSON API, outgoing webhooks and the MCP tools, a
breaking change with no conversion script cannot merge, and the FastMCP guidance describes the current
major, 4.x, instead of 3.x (S-04).

---

## Notes

| Field                    | Value                                                                                                               |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------- |
| Domain                   | API contract · CI gate · webhooks · MCP · guidance                                                                  |
| Skills to load           | `wayfinder` · `grill-with-docs` · `backend` · `stack-django` · `stack-fastmcp` · `security` · `cicd` · `doc-writer` |
| Standing preferences     | The seven decisions below                                                                                           |
| Umbrella ADRs            | None yet; each is authored by the story a slice becomes (`../15-DECISIONS/CLAUDE.md`)                               |
| Register entries triaged | 0 closes · 1 blocks · 98 unrelated (30/12/2026: 96 open in `GAPS.md`, 3 rows in `DEFERRED.md`)                      |

### Settled before charting

Sam, 30/12/2026, in MAP-NATIVE-MOBILE-SURFACE batch 6 (Q3 and Q17 to Q21). These bound the work and
are not nodes.

| #   | Decision                                                                                                                                                                                          |
| --- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1   | **Convert between versions, as Stripe does.** Handlers know only the newest version; each breaking change ships a conversion script that runs on every request. These are not database migrations |
| 2   | **A dated header**, for example `API-Version: 2026-12-30`, on plain `/api/` URLs with no `/v1/`                                                                                                   |
| 3   | **No header:** use the version pinned to the API key, otherwise refuse                                                                                                                            |
| 4   | **An old version works until deliberately retired:** only when use is low, with at least 12 months' notice, shortened for a security problem. This replaces the 6-month rule                      |
| 5   | **Scope: the JSON API, the webhooks we send, and `/mcp/`**, which needs its own adapter because it runs outside Django's middleware                                                               |
| 6   | **A new value in a fixed list is not a breaking change** (MAP-NATIVE-MOBILE-SURFACE N-025)                                                                                                        |
| 7   | **Its own map**, because the rule reaches projects with no app                                                                                                                                    |

### Facts measured, 30/12/2026

- **Nothing exists to convert yet:** no JSON API, MCP, webhook or API-key code ships at baseline, and
  no script or workflow backs the committed-schema rule.
- **Django Ninja has no equivalent.** Its documented versioning is one `NinjaAPI` per version, each at
  its own URL, against both decision 2 and the one-instance rule in `NINJA-CONVENTIONS.md`.
- **Ninja 1.8.0 order:** match the operation, authenticate, throttle, validate, run the handler, build
  the reply. A `405` bypasses the error envelope.
- **Cadwyn** (FastAPI only) converts requests up and replies down, with a document per version.
- **Stripe** describes the design in a 2017 post, mainly for replies
  (https://stripe.com/blog/api-versioning). An account default and a per-request header are current
  (https://docs.stripe.com/api/versioning). The pages read state no support window and no rule on new
  list values.
- **The guidance contradicts itself:** `REST-CONVENTIONS.md` requires `/api/v1/`, while the other guides
  use plain `/api/`.

### Guidance this map changes

The survey found 51 places on 30/12/2026. Each slice re-measures its own at the cut.

- **`code/docs/`** — `API-DESIGN.md`, all of `api-design/` bar `CLIENT-PATTERNS.md`, `URL-STRATEGY.md`,
  `MCP-SERVER.md` and `mcp-server/`, `testing/ADVANCED-TESTING.md`, `testing/API-TESTING.md`,
  `security/INPUT-AND-API.md`, `security/MONITORING-AND-INCIDENT.md`, `NEGATIVE-SPACE.md`,
  `data-structures/TYPES-EXCEPTIONS.md`, `architecture/FRONTEND-PATTERNS.md`,
  `rls/MIDDLEWARE-AND-NINJA.md`, `design-tokens/CASCADE.md`, `design-tokens/MOBILE.md`.
- **Skills** — `stack-django`, `stack-fastmcp`, `test-writer`, `backend`, `version`.
- **Code workflows** — `01-implement-story`, `04-api-design`, `05-mcp-server`.
- **PM layer** — workflows `13-api-design` and `20-api-code`, both `13-API-DESIGN` templates, the story,
  sprint and plan templates, `VERSIONING-GUIDE.md`, `git/COMMITS.md`.
- **Operator layer** — `PROJECT-PATHS.md`, `TEMPLATE-TOKENS.md`, `TEMPLATE-GUIDE/02-STACK.md`,
  `SERVER-ARCHITECTURE/EDGE-REQUIREMENTS.md`.

### Edges across maps

- **MAP-NATIVE-MOBILE-SURFACE** — its S-05 waits on S-01 here, and its S-03, S-04 and S-06 follow that.
  Its N-024 fixes each app release to one version, and its N-019 shares N-020, N-021 and N-030.
- **MAP-REPLIT-SURFACE** — its S-07 waits indirectly, through that S-05.
- **MAP-RETRY-AND-IDEMPOTENCY** — its S-03 replays a stored response, so a replay needs a version; its
  S-07 edits the same tables in `REST-CONVENTIONS.md`; its S-08 must also allow the `API-Version` header.
- **MAP-FRAMEWORK-NEUTRAL-FOUNDATION** — its N-020 makes the API a selected capability; N-024 here must
  fit it.
- **MAP-SUBDOMAIN-ROUTING** — consistent with plain `/api/` and `/mcp/`; its S-04 rewrites
  `URL-STRATEGY.md`, so the edits are sequenced.
- **MAP-CAP-POSTURE** — owns how throttles fail; N-006 keeps its settled posture.
- **MAP-ABSENCE** — a conversion script keeps an omitted field distinct from a null one.
- **MAP-GATE-PARITY** — S-02's gate is registered where that map says.
- **MAP-GENERATION-COVERAGE** — touched only if N-024 adds a generation question.

---

## Register claimed

| Register | Entry                                                                         | Verdict | Retired by  |
| -------- | ----------------------------------------------------------------------------- | ------- | ----------- |
| GAPS.md  | 11/11/2026 — the FastMCP doctrine describes 3.x, and 4.x is the current major | blocks  | N-033, S-04 |

**Carried from that entry:** FastMCP 4.0.0 shipped on 31/08/2026 and 4.1.6 was current at the 09/11/2026
sweep; the 30/12/2026 survey read 4.2.12 from a local cache, so S-04 looks up the current release at its cut. 4.x moves to MCP Python SDK v2, removes server-initiated sampling and roots and every 3.x
deprecation shim, makes model fields snake_case, and moves background tasks into a separate
`fastmcp-tasks` package. `fastmcp` is not a declared dependency and nothing imports it. Ruling D10
(09/11/2026) kept the docs on 3.x for that sweep. The rewrite lands before the first story that builds
the `/mcp/` surface, whichever map that story comes from.

---

## Resolved decisions

None yet. The decisions that bound this map sit under **Notes → Settled before charting**.

---

## Slices

| Slice | Story | Title                                             | Nodes                                                                                                                                                                                                                                                                                            | Acceptance                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | Flags                                                                                                                                                         | Carries                                     |
| ----- | ----- | ------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------- |
| S-01  | —     | Old versions keep working on the JSON API         | N-001 ⛔ · N-002 ⛔ · N-003 ⛔ · N-004 ⛔ · N-005 ⛔ · N-006 ⛔ · N-007 ⛔ · N-008 ○ · N-009 ⛔ · N-010 ⛔ · N-011 ⛔ · N-012 ⛔ · N-013 ⛔ · N-014 ⛔ · N-015 ○ · N-018 ⛔ · N-019 ⛔ · N-020 ⛔ · N-021 ⛔ · N-022 ⛔ · N-023 ○ · N-024 ⛔ · N-025 ⛔ · N-026 ○ · N-027 ○ · N-028 ⛔ · N-029 ○ | Handlers and services know only the newest version; a request naming an older one is converted up before validation and its reply converted back down; the version comes from the `API-Version` header, then the key's pin, and is otherwise refused with a stable error code; permission and ownership checks run on the converted request; a sample old version is proved end to end in this repository; each version has its own OpenAPI document; one guide owns the rule and the guidance in Notes agrees with it; the `README.md` _Influences_ row credits the design source in the same change. **MAP-NATIVE-MOBILE-SURFACE S-05 waits on this slice.** It is large: expect to split it once its blocking nodes settle | API: version header and refusals · DB: the pin · Security: auth order, limits · Logging: version per request · Docs: `api-design/` · QA: every sample version | F-03 (columns an old version still returns) |
| S-02  | —     | A breaking change without a script cannot merge   | N-016 ⛔ · N-017 ○ · N-030 ⛔                                                                                                                                                                                                                                                                    | A planted breaking change with no conversion script fails CI, and the same change with a working script passes; a project with no API reads as clean with a note, and a missing tool reads as not run                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         | Gates: a new audit, registered as MAP-GATE-PARITY requires · QA: planted-break fixtures                                                                       | —                                           |
| S-03  | —     | Webhooks arrive in the version the receiver chose | N-031 ○ · N-032 ○                                                                                                                                                                                                                                                                                | Each delivery is converted to the receiver's version before signing, and every retry sends the same body                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | API: outgoing webhooks · DB: subscription version · Security: signing order · GDPR: stored bodies · QA: retry after an upgrade                                | —                                           |
| S-04  | —     | The FastMCP guidance describes 4.x                | N-033 ○                                                                                                                                                                                                                                                                                          | Every document N-033 names describes the current major, read against FastMCP's own upgrade guide; `fastmcp` stays undeclared until a story builds the surface. Its own story, never folded into another change                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                | Docs: `mcp-server/`, `stack-fastmcp` · QA: audits                                                                                                             | —                                           |
| S-05  | —     | Old MCP callers keep working                      | N-034 ○ · N-035 ○ · N-036 ○ · N-037 ○                                                                                                                                                                                                                                                            | An agent pinned to an older version sees that version's tool list and results through the same conversion scripts, with no second copy of any tool. Built after S-01 and S-04                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | API: MCP tools · Security: outside Django middleware · QA: an old and a new client                                                                            | F-07 (long sessions, resources and prompts) |
| S-06  | —     | A version can be retired on evidence              | N-038 ○ · N-039 ○                                                                                                                                                                                                                                                                                | Use of each version is measured on all three surfaces; a version is retired only through the documented procedure, with at least 12 months' notice unless a security problem shortens it, and the procedure allows for a phone still holding a 30-day unsent change written in it (MAP-NATIVE-MOBILE-SURFACE N-027)                                                                                                                                                                                                                                                                                                                                                                                                           | DB: usage, as N-038 decides · GDPR: yes · Logging: retirement events · Docs: operator guide · QA: a retired version refused                                   | F-04 (legal removal of a field)             |

**Node state:** `✅` resolved · `○` open · `⛔` open **and** blocking.

**S-04, the FastMCP update, needs no decision settled first and can be built before the rest.** S-02, S-03 and S-06 follow S-01.

---

## Frontier

| Node  | Decision                                                                                                                                                                                                                                                                                                     | Type     | Blocked by          | Blocking a story? |
| ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -------- | ------------------- | ----------------- |
| N-001 | **Precedent facts.** Stripe's and Cadwyn's exact behaviour, limits and licences. Stripe's own pages were read on 30/12/2026 (Notes); Cadwyn's limits and both licences are unchecked                                                                                                                         | research | none                | yes               |
| N-002 | **Where conversion attaches in Ninja's request handling** — Django middleware, a wrapper on the Ninja mount, a custom parser and renderer, or a split. Spike on the locked Ninja with a renamed field, a renamed endpoint and an error reply. Ninja has no single hook between authentication and validation | tracer   | none                | yes               |
| N-003 | **Finding the key's pinned version when no header is sent** — look the key up early and reuse it, or convert only after authentication                                                                                                                                                                       | grilling | N-002, N-018        | yes               |
| N-004 | **What under `/api/` needs no version** (docs, `openapi.json`, CORS preflight, sign-in), and what session, first-party token and public callers do, since none has a key. `sendBeacon` cannot send a header at all                                                                                           | grilling | none                | yes               |
| N-005 | **The refusal contract** — status and `error.code` for a missing, malformed, unknown, future or retired version; exact date only, or the nearest earlier version                                                                                                                                             | grilling | N-004               | yes               |
| N-006 | **Security order** — throttle before or after conversion, body limits, and permission and ownership checks running on the converted request only                                                                                                                                                             | grilling | N-002               | yes               |
| N-007 | **Error replies to old callers** — whether codes, statuses and field names are converted back too                                                                                                                                                                                                            | grilling | N-002, N-005        | yes               |
| N-008 | **Caching and response headers** — `Vary`, echoing the version used, and whether a cache stores the newest shape or the converted one                                                                                                                                                                        | grilling | N-002               | no                |
| N-009 | **What a conversion may touch** — JSON bodies only, or also query, URL, headers, status, pagination, uploads and streams                                                                                                                                                                                     | grilling | N-002               | yes               |
| N-010 | **The conversion-script format** — typed old and new schemas or raw JSON edits (the types-over-dictionaries gate applies); per schema or per endpoint                                                                                                                                                        | grilling | N-001               | yes               |
| N-011 | **Where scripts and the version register live** — in each app, or one central package                                                                                                                                                                                                                        | grilling | N-010               | yes               |
| N-012 | **When a dated version is created** — per breaking change, per release or on a schedule; what the first one is; two branches choosing the same date                                                                                                                                                          | grilling | none                | yes               |
| N-013 | **A change that cannot be converted** (different side effects, removed data, a new required input) — a new endpoint, a named compatibility flag in the handler, or early retirement                                                                                                                          | grilling | N-001               | yes               |
| N-014 | **The full list of what counts as breaking**, with one owner for all three surfaces. `REST-CONVENTIONS.md` lists five breaking and three safe cases and leaves most real changes undecided                                                                                                                   | grilling | none                | yes               |
| N-015 | **A conversion script that fails at run time**, including a reply that fails to convert after the write has committed                                                                                                                                                                                        | grilling | N-002, N-010        | no                |
| N-016 | **How CI blocks a breaking change with no conversion script** — a schema comparison, a replay of recorded old requests and replies, or both. The spike must show a planted break failing                                                                                                                     | tracer   | N-010, N-014, N-030 | yes               |
| N-017 | **How that gate reports** on a project with no API, where it runs, and whether it has an override                                                                                                                                                                                                            | grilling | N-016               | no                |
| N-018 | **Where the pinned version is stored**, given no API-key model exists and no map owns one — build the key model here, specify the column only, or a separate table                                                                                                                                           | grilling | none                | yes               |
| N-019 | **The life of a pin** — its value at key creation, on rotation, who may change it, rollback, and a pin on a retired version                                                                                                                                                                                  | grilling | N-012, N-018        | yes               |
| N-020 | **An OpenAPI document per version** — frozen when each version is released, or generated by running the scripts backwards; where it is kept and served                                                                                                                                                       | grilling | N-010, N-012        | yes               |
| N-021 | **Generated clients** — which version's document each Kotlin and Swift client is built from, and how it moves to a newer one                                                                                                                                                                                 | grilling | N-020               | yes               |
| N-022 | **Testing old versions** — recorded examples, round-trip tests per script, or the endpoint suite at every version. Ninja's `TestClient` skips Django middleware                                                                                                                                              | grilling | N-002, N-010        | yes               |
| N-023 | **The cost of a long chain** — measured per step on large lists, and whether old steps are ever merged                                                                                                                                                                                                       | tracer   | N-002, N-010        | no                |
| N-024 | **What ships in every generated project** — working code with an empty version list, guidance only, or code added with the first endpoint                                                                                                                                                                    | grilling | N-002, N-018        | yes               |
| N-025 | **How the layer is proved here** with no endpoint — a test-only API with sample versions, or a rendered project in CI                                                                                                                                                                                        | grilling | N-024               | yes               |
| N-026 | **Projects already using `/api/v1/`**, as the shipped guide told them to — an alias or a clean break on `copier update`                                                                                                                                                                                      | grilling | N-024               | no                |
| N-027 | **Dated versions against semver** — whether a fully converted breaking change is still MAJOR, and what retiring a version is                                                                                                                                                                                 | grilling | N-014               | no                |
| N-028 | **The owning guide** — a new versioning guide the REST, webhook and MCP guides route to, or a longer section in `REST-CONVENTIONS.md`                                                                                                                                                                        | grilling | none                | yes               |
| N-029 | **Repair the shipped guidance** listed in Notes: the `/api/v1/` rule, the 6-month rule, `version="1.0.0"` examples and stale checklist lines, plus a doctrine-drift claim so they do not return                                                                                                              | build    | N-005, N-014, N-028 | no                |
| N-030 | **Which OpenAPI comparison tool**, or an in-repo one — rule coverage against N-014, licence, installation. MAP-NATIVE-MOBILE-SURFACE N-019 needs the same tool                                                                                                                                               | research | N-014               | yes               |
| N-031 | **Webhook version pinning** — per endpoint subscription, inherited from the key, or per account; and testing a newer version before switching                                                                                                                                                                | grilling | N-001, N-018        | no                |
| N-032 | **When an event is converted and what the delivery row keeps.** A retry must send the same body, and conversion comes before signing                                                                                                                                                                         | grilling | N-010, N-031        | no                |
| N-033 | **Move the FastMCP guidance from 3.x to 4.x** (_Register claimed_): `MCP-SERVER.md`, its `mcp-server/` sub-docs, the `stack-fastmcp` skill and the `REFERENCES.md` row, against FastMCP's own upgrade guide                                                                                                  | build    | none                | no                |
| N-034 | **What real MCP clients can send** — a custom header or a request `_meta` value, and whether any keeps an old tool list                                                                                                                                                                                      | research | none                | no                |
| N-035 | **How an MCP client declares a version** — the header, `_meta`, or the key's pin only; which wins; and how a refusal reads to an agent                                                                                                                                                                       | grilling | N-018, N-034        | no                |
| N-036 | **The MCP conversion adapter** — middleware sharing the same scripts, or FastMCP's per-tool versions, which register one function per version and so conflict with newest-only handlers                                                                                                                      | tracer   | N-010, N-033, N-035 | no                |
| N-037 | **What is versioned on a tool** — name, parameters and result, and whether the docstring counts, since it is the agent's prompt                                                                                                                                                                              | grilling | N-014               | no                |
| N-038 | **Measuring use of old versions** — what is counted, where, how long it is kept, and its GDPR standing; webhooks and MCP calls included                                                                                                                                                                      | grilling | N-002, N-018        | no                |
| N-039 | **The retirement procedure** — what "few callers" means, how notice reaches them, response headers, trial shut-offs, who approves, and deleting old scripts                                                                                                                                                  | grilling | N-005, N-038        | no                |

**Takeable now:** N-001, N-002, N-004, N-012, N-014, N-018, N-028, N-033 and N-034. **Suggested first
batch:** finish the N-001 research and run the N-002 spike, then settle N-004, N-012, N-014, N-018 and N-028
in one grilling pass, because almost everything else waits on those.

---

## Fog of war

- **F-01 — Upgrade help for API users** — a changelog, an upgrade guide per version, and a page where a
  key's owner sees and changes its version. No key-management screen exists to put it in.
- **F-02 — Several users behind one key** — OAuth clients, organisations with many keys, and third-party
  agents: whether a version belongs to the client, the key or the account.
- **F-05 — Exports and reports through the API** — whether their column layout is part of the versioned
  contract.
- **F-06 — A second backend or framework** — serving the same API, where the scripts would need a form
  that is not Python.

**F-03 → S-01, F-04 → S-06, F-07 → S-05 (route 3, 30/12/2026).**

---

## Out of scope

| Ruled out                                   | Why                                                                                      |
| ------------------------------------------- | ---------------------------------------------------------------------------------------- |
| Pages and HTMX fragments                    | The pages ship with their server, so they are not a separately released caller           |
| Webhooks we receive                         | The sender owns that contract (`WEBHOOKS.md`; Hive's belong to MAP-PM-TOOL-NEUTRAL-SYNC) |
| Database migrations                         | Unchanged: conversion happens per request. F-03 carries the one place the two meet       |
| The semver of the template and its packages | `VERSIONING-GUIDE.md` keeps it; N-027 settles only how the two relate                    |

---

## Session log

| Date       | Node settled | Outcome                                                                                 | Frontier redrawn |
| ---------- | ------------ | --------------------------------------------------------------------------------------- | ---------------- |
| 30/12/2026 | —            | Charted: 39 nodes, 6 slices, 7 fog items (3 carried by slices), register triaged 0/1/98 | [x]              |

---

## Gate to stories

- [ ] Destination and out-of-scope bounds confirmed
- [x] Every open `GAPS.md` / `DEFERRED.md` entry triaged — closes / blocks / unrelated
- [x] Every claimed entry names what will retire it, is carried here in substance, and is gone
      from `GAPS.md` / `DEFERRED.md` (`01-feature-map` Step 2)
- [x] Every knowable decision is a node or in fog of war; every fog item has an `F-NN`
- [x] Every fog item a cut must take is in its slice's **Carries** cell
- [x] Every node typed and blocker-wired
- [ ] **Every node marked "blocking a story" is resolved** — 23 open
- [ ] Every resolved node links to the artefact it became
- [x] **Every slice has a flag manifest** — every gate it needs, `N/A` omitted

**Stories may be cut in `workflows/02-story-creation/` once the boxes above are ticked.**
