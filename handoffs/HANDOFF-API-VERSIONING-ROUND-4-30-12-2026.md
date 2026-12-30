# Handoff — MAP-API-VERSIONING corrections, then round 4 — 30/12/2026

## Goal

Finish resolving `MAP-API-VERSIONING`: one framework-neutral contract for how a project's API works,
converting between dated versions so older callers keep working. This continues the `CUT-PLAN.md` P16 pass,
where every map is resolved, as far as feasible, before any story is cut.

## Done this session

- **Research:** N-001, N-034 and N-047 settled, plus a note comparing the eight supported stacks. Four notes in
  `research/`, each checked and corrected.
- **Three grilling rounds, 36 questions:** N-004, N-012, N-014, N-018, N-028, N-040, N-048, N-050, N-051,
  N-052 and N-056 settled; N-053 to N-055 and slice S-11 opened; settled decisions 3 and 6 amended. The map
  has 42 open nodes, 19 blocking.
- **`MAP-SHELL-PORTABILITY` written, ready to cut:** six slices, no open decision. The terminal is a setting
  per developer, never per project.
- **`GAPS.md`:** the 05/11/2026 entry on absent and not-owned records is claimed by N-050.
- **`.claude/MEMORY.md`:** shell an agent writes must work in the developer's own terminal.
- **Not done:** the corrections below. Sam asked for them here, not on the maps. A second check found them
  after round 2; it did not see round 3 (N-051, N-052, N-056), which still needs comparing with other maps.

## In-flight

Line numbers are for `project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` unless a file is named.

### A. Wording to fix on the map, no decision needed

1. `:48` decision 3 says "any credential". N-018 (Q8) limits the pin to API keys and OAuth clients. Say so,
   and name N-004's exemptions (docs, schema, health, preflight, and the beacon's query parameter).
2. `:167` S-01: add the same exemptions, the API-key record's fields (N-018) and when a version is created
   (N-012). Its "in Django", "in this repository" and sample version presume N-041, N-024 and N-025: write
   "as those nodes decide".
3. `:141` "The rows below are facts" is true of N-001, N-034 and N-047 only.
4. `:155` N-048 says all 24 contradictions are settled. C-13 is still open, in N-006.
5. `:156` N-050, state its scope: the single error body covers what the application sends under `/api/`, not
   pages, an edge 413 or the Wagtail API; "every failed sign-in looks the same" covers presenting
   credentials, not an expired or revoked session, which MAP-NATIVE-MOBILE-SURFACE S-05 gives different codes.
6. `:168` S-02 and the Destination's gate: allow N-013's routes for a change that cannot be converted. S-02
   also answers part of N-017 (`:201`), so narrow that node to where the gate runs and its override.
7. `:173` S-07 is built before S-01, so it writes the proof cases and shows them failing on a planted bad
   example; real passes come in S-01. The conversion examples need N-009 and N-010. Add one page per framework.
8. `:171` S-05 assumes N-036 and N-037. Write "as those nodes decide".
9. `:193` N-007 and `:195` N-009: N-014 already makes status, code and page-size changes breaking, so ask how
   they convert, or which go to N-013, not whether.
10. `:216` N-035: header before pin is settled, so only `_meta` and the wording of a refusal are open. `:241`
    F-02: narrow to organisations with many keys and third-party agents.
11. N-029 and S-07 both own the `/api/v1/` and 6-month repairs. Give contract text to S-07 and leave N-029
    what depends on N-005, plus the doctrine-drift claim.
12. The inventory's L-3 to L-5 and its 17 drifted examples (`D-` rows) belong to no slice: add them to S-07.
    D-17, the CORS middleware order, goes to MAP-RETRY-AND-IDEMPOTENCY S-08.

### B. More places S-07 and S-11 must change

Add these to `research/API-CONTRACT-INVENTORY.md`; its Section 2.1 missed them.

- **403 for someone else's record:** `project-management/workflows/13-api-design/STEPS.md:143`; both audit
  templates under `project-management/src/10-SECURITY/AUDITS/` (planning `:85`, implementation `:76`).
- **422 for a malformed body:** `code/docs/testing/TAXONOMY.md:69` and `:79`,
  `code/docs/security/OWASP-AND-CHECKLIST.md:155`, `code/docs/testing/API-TESTING.md:149`.
- **`validation_error`:** `code/src/django/apps/core/tests/unit/test_errors.py:35`, so S-07 needs a code flag.
- **Old page shape:** the API implementation template `:117` and `:119`, the API plan template `:150-151`.
- **Limits by address only:** `OWASP-AND-CHECKLIST.md:74-75`, `code/docs/security/AUTH-AND-AUTHZ.md:161-163`
  (both S-11 too), `project-management/docs/SECURITY-GUIDE.md:240`, the story template `:269` and `:412`, and
  the API plan template `:199-200`, which also has the old 200 a minute.
- **How a machine signs in:** `code/workflows/04-api-design/STEPS.md:92-93`,
  `code/docs/api-design/AUTH-STRATEGY.md:52-69` (no OAuth row), the API plan template `:43`.
- **API docs with no sign-in:** `code/docs/logging/DJANGO-LOGGING.md:258`,
  `code/docs/api-design/NINJA-CONVENTIONS.md:265`, `:279` and `:285`, `API-DOCS.md:72`. The false CSRF option is
  also at `NINJA-CONVENTIONS.md:271`.
- **"The app never sets security headers":** `pyproject.toml:47-48`, `how-to/docs/FEATURE-DEPLOY.md:37-39`,
  `how-to/src/TEMPLATE-GUIDE/13-DEPLOYMENT.md:35-37` and `02-STACK.md:239` and `:257`,
  `how-to/src/SCALE-ARCHITECTURE/TOPOLOGY.md:20`, `code/docs/rls/MIDDLEWARE-AND-NINJA.md:94`,
  `code/src/django/config/settings/production.py:26-27`.
- **Health never under `/api/`:** `code/src/tests/api/health/CLAUDE.md:34-35`,
  `code/src/tests/api/CONTEXT.md:18` and `:43-44`, `code/src/tests/template-test.bru:41-42`.
- **Webhooks as an API caller:** `code/workflows/04-api-design/STEPS.md:86`.
- **Staff pages saving through the JSON API:** `how-to/src/SCALE-ARCHITECTURE/LOAD-PROFILES.md:107-109`.
- **Rust clients rejecting new fields:** `.claude/skills/stack-rust/SKILL.md:224-226`,
  `code/docs/data-structures/TYPES-RUST.md:224` and `:254`.
- **Old design path `API-US###-…`:** in `project-management/workflows/13-api-design/`, `CONTEXT.md:45`,
  `CLAUDE.md:13`, `:30` and `:53`, `CHECKLIST.md:80`; `20-api-code/CLAUDE.md:13`, `:25` and `:53`;
  `code/workflows/04-api-design/CONTEXT.md:43`; the user-flow idea template `:64`.

### C. Edge notes to add on other maps

- **MAP-CAP-POSTURE S-02:** sign-in and password-reset limits must fail closed, but Ninja's throttles fail
  open. Say whether the per-account count is the lockout counter. **S-03:** `degraded` answers 200 on both
  health routes.
- **MAP-ABSENCE S-02 and S-03:** S-02 edits the same error-mapping files as S-07; S-03 must answer someone
  else's record as it answers a missing one.
- **MAP-NATIVE-MOBILE-SURFACE N-024 and S-05:** sign-in needs a version, so "update required" must be readable
  before sign-in; and the scope of "failed sign-in" in A5.
- **MAP-REPLIT-SURFACE N-026:** limits by address are unproven there until it runs.
- **MAP-RETRY-AND-IDEMPOTENCY N-025:** it says Ninja ships no cursor paginator; 1.8.0 does (inventory L-3), in
  a different shape, so the agreed page shape still needs its own. Its health example must survive `/api/`.
- **MAP-FRAMEWORK-NEUTRAL-FOUNDATION:** framework pages live under `code/docs/<profile>/` (N-003, N-021); the
  shared HTTP tests need a place beside the per-package ones (N-063); "not implemented" must map to one of
  its four check results (N-022); an OIDC redirect cannot send a version header (N-020); say whether a
  headless CMS API is bound by this contract (N-065).
- **MAP-PERCEIVED-PERFORMANCE S-02:** cite the page shape in N-056 instead of defining one.
- **MAP-SUBDOMAIN-ROUTING F-02:** a versioned API no longer needs a second framework.
- **`GAPS.md`:** S-11 and N-050 need the trusted address that `TRUSTED_PROXIES` (22/12/2026) documents and no
  code supplies. The security-settings entry (09/09/2026) must follow N-050 on headers.

### D. N-030, the comparison tool: research done, note not corrected

`research/OPENAPI-COMPARISON-TOOLS.md` is committed **with known errors**. Its choice survives: **oasdiff 1.46.0**
in a thin wrapper with a severity file, beside a replay of recorded requests. The checker ran the released
tools on about 110 small planted pairs. Correct these, then move N-030 (`:212`) to resolved and unblock N-016:

1. **oasdiff exit codes:** 0 clean, 1 a break, **every other code not run** (100 bad flag, 102 not loaded, 103
   no match, 106 unreadable severity file, 122 unmergeable). The note says 101 to 103.
2. **It reads Swagger 2.0 and empty documents as clean,** so the wrapper first checks for `openapi: 3.x` and at
   least one path. It must also surface the notice printed when edits go unreported.
3. **Rules:** 815 (375 error, 24 warning, 416 information), not 636. Naming a rule in the severity file fixes
   its level everywhere, so list only rules whose level changes. Delete that question from the unknowns.
4. **Open lists:** `x-extensible-enum` must replace `enum`, not sit beside it, or an `anyOf` of the list and
   plain text is used. Moving a plain list to either form is itself reported as breaking once.
5. **oasdiff, changed type:** breaking for body fields and plain parameters; inside an object parameter,
   breaking if narrower and a warning if unrelated. **Also not checked:** a query parameter's `style`,
   `explode` and `allowReserved`, OAuth flows, and `unevaluatedProperties: false`.
6. **openapi-changes 0.6.0:** an optional parameter becoming required passes when the old document left
   `required` out. Sign-in newly required passes when `security` was absent, and is breaking when an empty
   alternative is removed. `schema.extensions` covers all extensions together. It also passes a new pattern,
   an added or removed default and a new scope, but catches callbacks, `content` parameters, `default` and
   `4XX` replies and removals after a sunset date, which oasdiff misses.
7. **openapi-diff 2.1.8:** higher `minLength` and new `minItems` or `maxItems` pass; `maxLength`, `minimum` and
   `maximum` are caught; a new scope is breaking; null and type changes are seen in 3.0 only; it refuses 3.2
   with exit 2. Of 981 cases in its 3.1 suite, 324 pass, 123 are bugs, 450 are not covered yet and 84 never will be.
8. **3.2:** oasdiff and openapi-changes both read it and catch a removed `query` operation.
9. **Generators:** Nitro 2.14.0 emits 3.1.0; utoipa 6.0.0 emits 3.1.0, or 3.2.0 by choice; Scramble 0.13.55
   emits 3.1.2, or 3.2.1 by choice; swag 1.16.6 emits Swagger 2.0, with 3.1 in its 2.0.0 candidates; Huma emits
   3.1 with a 3.0 copy.
10. **Add as considered:** Specmatic 2.58.3 (MIT, needs Java; misses tighter limits, defaults, new scopes and
    removed optional fields), Bump.sh CLI 2.12.0 (MIT; may send the document to a hosted service), the
    separate npm `openapi-diff` 0.24.1 (Apache-2.0), and Criteo's comparator 0.8.3 (no 3.1).
11. **Add two rows:** a value removed from a request list (all three call it breaking), and a pattern removed
    (openapi-diff wrongly calls it breaking).
12. **Replace "Nothing was installed or run"**, and add these sources to the API-versioning row in
    `THIRD-PARTY-NOTICES.md`, which still says four notes.

## Next

Apply sections A to D, starting with A, then put the Open Questions to Sam as round 4 with N-005, N-010, N-013
and N-019, after the N-002 spike (`:189`) on where conversion attaches in Django Ninja.

- S-11 and S-04 need no further decision, but P16 holds all cutting.
- Neither new map is in `CUT-PLAN.md` yet.

## Open Questions

1. **HSTS:** N-050 allows one setter per deployment, but MAP-SUBDOMAIN-ROUTING N-023 keeps an app backstop
   behind the edge. Is HSTS an exception?
2. **Replit headers:** does N-050 (no edge, so the app sets them) decide MAP-REPLIT-SURFACE N-004, which Sam
   parked until the new year?
3. **Admin bearer tokens:** MAP-CAP-POSTURE N-011 keeps them, while N-050 gives browsers a session. Do they stay?
4. **Other rate limits:** do 5 a minute for registration, 20 for search, 100 for webhooks and 30 for admin
   actions stand beside the four ruled in N-050?
5. **UUIDs:** the ids the API exposes, or primary keys too? `config/settings/base.py:201` defaults to whole numbers.
6. **Trailing slash** on API URLs: no rule exists (inventory D-02).
7. **List marker:** N-014 marks closed lists, but oasdiff treats a plain list as closed and wants open ones
   marked. Which is marked?
8. **404 on HTMX pages:** a missing record answers 200 with a partial until MAP-ABSENCE S-03 lands. Does S-07
   wait for it?
9. **Health under `/api/`:** what does it return? `/health/` answers plain text `ok`.

## Next skills

`wayfinder`, then `prototype` for N-002 and `grill-with-docs` / `grilling` for round 4. Add `stack-django`,
`backend` and `security` for the request-handling nodes.

## How this session ran

- **Framework neutral throughout** (Sam): a fact true of one library says so.
- **Sam answers by number and widens scope,** so restate what an answer changes.
- **Sam stopped the last workflow** and asked for these corrections to be written here instead.
- Do not write an open choice into a slice's acceptance. The check caught it five times.
- The terminal is zsh, which does not split an unquoted variable into words. Run the five documentation
  checks as separate parallel calls.

## Artefacts

- Maps: `MAP-API-VERSIONING.md` and `MAP-SHELL-PORTABILITY.md` in `project-management/src/01-FEATURE-MAPS/`
- Research: `API-CONTRACT-INVENTORY.md`, `API-VERSION-CONVERSION-PRECEDENTS.md`,
  `API-VERSION-CONVERSION-BY-FRAMEWORK.md`, `MCP-CLIENT-VERSION-SIGNALS.md` and `OPENAPI-COMPARISON-TOOLS.md` in
  `research/`
- Cut order and P16: `project-management/src/02-STORIES/CUT-PLAN.md`
- Branch: `pm/resolve-api-versioning`, cut from `dev` at `73e2b400`
