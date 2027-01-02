# API version conversion — how Stripe and Cadwyn do it, and where they stop

**Written**: 30/12/2026 · **Driver**: research node N-001 on
`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` · **Sources read**: 30/12/2026 ·
**Cadwyn version**: 9.2.3 (tag `9.2.3`, commit `321604c3`, uploaded to PyPI that day)

## Question

How exactly do Stripe's and Cadwyn's version-conversion designs behave, where do they stop, and what
do their licences permit us to derive?

## Verdict

**Both run one newest version and a chain of small, dated change modules.** Stripe has published
only the reply half: replies walk back from the newest version to the caller's. Cadwyn documents and
ships both halves: requests up, replies down, one version at a time.

**Where they stop.** Two cases, handled differently:

- **A change in behaviour** is not converted in either design. It becomes a named flag that business
  logic checks.
- **Data that cannot be derived:** Cadwyn uses no flag. It keeps the richer old data in a wider
  internal model, and says no framework solves the general case. Stripe's post does not discuss it.

Neither publishes a way to recover when a reply fails to convert after the write has happened.

**Licences.** Cadwyn is MIT, code and docs alike, so it may be adapted with its notice kept. Stripe's
blog and docs grant no reuse licence that we found, so this repository's own rule applies: take the
facts and ideas, never the text or the code samples. This is our reading, not legal advice (Section 6).

**No library here is the model for every stack.** Cadwyn is Python only. Section 9 separates the ideas
any stack could use from the behaviour that belongs to one library.

**Four facts the map does not have yet:**

1. **Cadwyn is no longer FastAPI only.** Since 9.1.0 its conversion engine ships separately as
   `cadwyn-core`, which needs Pydantic but not FastAPI or Starlette. It is still Python only.
2. **Stripe does publish a rule on new list values.** Each list (enum) is open or closed. A new value
   on an open list is compatible; Stripe says a closed list will not gain values. Two lists marked closed today
   did gain values, as breaking changes, and in one of them older versions still get the older value.
3. **Stripe now recommends unversioned "thin" webhooks**, which carry an ID instead of the object.
4. **Stripe no longer cuts a version per breaking change.** Breaking changes are batched twice a year.

## How to read this note

- **Stated** — the source says it. **Source** — read in Cadwyn's code at tag `9.2.3`.
  **Inferred** — our conclusion from what was read. **Unstated** — no source we read says.
- Cadwyn paths are relative to `https://github.com/zmievsa/cadwyn/blob/9.2.3/`. No code was run;
  behaviour comes from reading the code and its tests.

---

## 1. Stripe — current behaviour, against the 2017 post

### Choosing the version

| Claim                                                                                                                                                                                                                     | Status   | Primary source                                                                                               |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------ |
| The version comes from the `Stripe-Version` header, else the version pinned by the server SDK, else the account's default                                                                                                 | stated   | [How API versioning works][s-versions], _How versions are specified in requests_                             |
| The account default is set by the **first API request** and changed by the owner in the dashboard. This was so in 2017 and still is                                                                                       | stated   | [2017 post][s-2017], _API versioning schemes_ · [s-versions], _Default API version behavior_                 |
| The 2017 list also had the version of an authorised **OAuth application**. The current list omits it                                                                                                                      | stated   | [s-2017], _Versioning under the hood_ · [s-versions]                                                         |
| **Two callers get no default and must send the header:** organisation API keys, and every request under `/v2`                                                                                                             | stated   | [s-versions], _Organization API keys_ · [API v2 overview][s-v2], _Include Stripe-Version without SDK or CLI_ |
| Recent SDKs pin the version current at their release. Java, Go and .NET cannot target another                                                                                                                             | stated   | [Set a Stripe API version][s-set]                                                                            |
| Stripe advises naming the version in code and not relying on the account default                                                                                                                                          | stated   | [Upgrade your integration][s-upgrade], _Define the target version_                                           |
| What an **unknown, malformed, in-between or retired** date returns on the main API                                                                                                                                        | unstated | Not in any page read                                                                                         |
| One newer Stripe surface, custom objects, does document refusals: header missing is `400 version_required`, malformed is `400 invalid_version`, unknown is `404 not_found`. It uses its own header and semver, not a date | stated   | [Version your custom objects][s-custom], _Select a version_                                                  |
| The version also governs work **no request triggers**, such as Stripe raising an invoice for a new subscription period, and the objects Stripe.js returns                                                                 | stated   | [s-versions], _What API versions apply to_                                                                   |
| Which version that automatic work runs at when the account's default and its callers' versions differ                                                                                                                     | unstated | Not in any page read                                                                                         |
| Changelog pages say an account upgrade can be **rolled back for 72 hours**. The upgrade page they link to no longer has that section                                                                                      | stated   | [New Radar review values][s-radar], _Upgrade_ · [s-upgrade]                                                  |

### Naming and cadence — changed since 2017

| Claim                                                                                                                                                                                                                   | Status   | Primary source                                                                                        |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ----------------------------------------------------------------------------------------------------- |
| In 2017 a version was a bare date holding a small set of breaking changes                                                                                                                                               | stated   | [s-2017], _API versioning schemes_                                                                    |
| Since `2024-09-30.acacia` there is a **monthly** version with no breaking change, and a **twice-yearly** named major that may break. Identifiers are a date plus the major's name                                       | stated   | [s-versions], _API release model_, _Version identifiers_ · [Release process post, 01/10/2024][s-2024] |
| Majors so far: Acacia (09/2024), Basil (03/2025), Clover (09/2025), Dahlia (03/2026), Endive (09/2026). Current version: **`2026-12-16.endive`**                                                                        | stated   | [Changelog][s-changelog] · [s-versions]                                                               |
| Counted in the changelog: only those five generally available versions since Acacia hold rows marked breaking (4, 22, 18, 11 and 28). No monthly version between them does. Preview versions, a separate line, often do | inferred | Our count over [s-changelog], 30/12/2026                                                              |
| An out-of-cycle breaking change is possible, and would take a new major name                                                                                                                                            | stated   | [s-2024], footnote 1                                                                                  |

### What a conversion is

| Claim                                                                                                                                                                                                                     | Status   | Primary source                                                                                                                      |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| Each breaking change is one module: a description, a transformation, and the **resource types** it may alter. A master list assigns modules to dates                                                                      | stated   | [s-2017], _Versioning under the hood_                                                                                               |
| The reply is built at the newest version, then each module is applied going back in time until the target is reached. Newer changes are already undone when a module runs, so it only has to know its own step            | stated   | [s-2017], _Versioning under the hood_                                                                                               |
| The unit is the resource type, not the endpoint                                                                                                                                                                           | inferred | The post's description and its one full example                                                                                     |
| **Request conversion is not described.** The post says most breaking changes alter a reply, and its only transformation is on a reply                                                                                     | unstated | [s-2017], _Changes with side effects_                                                                                               |
| Request parameters **are** versioned today: a parameter was renamed and changed from a list to one value, another was removed and now gives `400`, and session defaults changed. How the old forms are served is not said | stated   | [Renamed filter][s-rename] · [Removed parameter][s-removed] · [Changed defaults][s-defaults]                                        |
| **Side effects:** the module carries a marker, its transformation does nothing, and code elsewhere asks whether the change is active. Stripe calls these harder to maintain and tries to avoid them                       | stated   | [s-2017], _Changes with side effects_                                                                                               |
| Errors, status codes, headers, streams, uploads, pagination, conversion failure, validation order, chain speed and tests of old versions                                                                                  | unstated | Not in any page read. The post gives no figures; it only warns that version checks scattered through the code cost speed and upkeep |
| Pagination differs between `/v1` and `/v2` by **namespace**, not by dated version                                                                                                                                         | stated   | [s-v2], _List pagination_                                                                                                           |
| The changelog is generated from the change modules, and the reference pages warned a signed-in reader about changes since their pinned version                                                                            | stated   | [s-2017], _Declarative changes_                                                                                                     |
| Stripe publishes OpenAPI files for the **latest** release and the latest preview. The README offers no folder per dated version                                                                                           | stated   | [stripe/openapi README][s-openapi]                                                                                                  |

### What Stripe counts as breaking

Stripe's list of **compatible** changes: new resources, new optional request parameters, new reply
properties, reordered properties, changed length or format of opaque strings (IDs and error messages
included), and new event types ([s-versions], _Compatible changes and breaking changes_). Renamed
fields, removed parameters and changed object shapes are its examples of breaking.

**New list values have their own rule: open or closed** ([API reference, Enums][s-enums]).

- **Closed:** Stripe says no value will be added or changed later.
- **Open:** Stripe may add values at any time as a compatible change, with no version upgrade. Callers
  are told to handle a value they do not recognise.
- **In requests**, even an open list accepts only the values supported at that moment.
- Stripe says each list's reference entry shows whether it is open.

**The changelog entries we read, checked against that rule.** None of the reference entries, read at the
version each change shipped in, shows an open or closed label. Stripe's OpenAPI file for SDK generation
does carry one ([`latest/openapi.spec3.sdk.json`][s-spec], field `x-stripeEnum.kind`, version
`2026-12-16.endive`): 936 uses are open and 387 closed (our count).

| List that gained a value                                  | Marked       | Reference entry                | SDK file today | Changelog entry |
| --------------------------------------------------------- | ------------ | ------------------------------ | -------------- | --------------- |
| Radar review `closed_reason`, two new values              | breaking     | [no label][s-ref-review]       | **closed**     | [s-radar]       |
| Accounts v2 capability `status`, new `rejected`           | breaking     | [no label][s-ref-account]      | **closed**     | [s-rejected]    |
| Identity verification `redaction.status`, new `validated` | non-breaking | [no label][s-ref-verification] | no kind given  | [s-redaction]   |

- Both breaking cases are marked closed today. Taken literally, the rule says such a list never grows,
  so these two cases depart from it, unless the label was different then. What they do show is that
  Stripe treated the growth as breaking and shipped it in a major version (inferred). The file gives
  today's label, not the label at the time.
- Whether the redaction list is open is **not established**.
- For `rejected`, Stripe states that earlier versions still receive `restricted`. This is the clearest
  current evidence of a reply being served in its older form.

Other changes marked breaking include more specific decline codes ([BLIK codes][s-blik]) and changed
defaults ([s-defaults]). `decline_code` is a plain string in Stripe's OpenAPI file, not a list, so it
carries no open or closed label.

### Webhooks

| Claim                                                                                                                                                                  | Status   | Primary source                                                              |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | --------------------------------------------------------------------------- |
| A **snapshot** event carries the object. Its version is the endpoint's own, else the account default. The version of the request that caused the event does not matter | stated   | [How events work][s-events], _Snapshot event versioning_, _API versioning_  |
| The version is **set at creation and cannot be changed**. Upgrading means a second endpoint, both receiving, then switching off the first                              | stated   | [s-upgrade], _Snapshot events_ · [Handle webhook versioning][s-webhooks]    |
| An event object is **fixed once created**. Reading it later with a newer version does not reshape it                                                                   | stated   | [s-events], _API versioning_                                                |
| An event **fetched through the API** has the shape of the account's **default version when the event occurred**                                                        | stated   | [s-versions], _Default API version behavior_ · [s-events], _API versioning_ |
| So the same event can have one shape when delivered and another when fetched                                                                                           | inferred | The row above, set beside an endpoint pinned to another version             |
| A **thin** event carries type, ID and a link, and is unversioned. The receiver fetches the object at its own version. Stripe recommends these for new work             | stated   | [s-events], _Comparison_, _Thin events_                                     |
| The trade-off: the fetched object is the latest state, not the state at the event, and costs another call                                                              | stated   | [Migrate to thin events][s-thin]                                            |
| Limits: 16 destinations per account, and up to three distinct non-default snapshot versions                                                                            | stated   | [s-events], _Event destination limits_                                      |
| When conversion runs relative to signing, and whether a retry resends stored bytes                                                                                     | unstated | Not in any page read                                                        |

### Retirement

In 2017 Stripe had kept every version since 2011 and expected to start retiring some eventually
([s-2017], _Minimizing change_). **No page read names a retired version, a support window or a notice
period** for the main API. The published support policy covers SDKs only ([SDK versioning][s-sdk]). Workbench shows an
owner which versions their requests used in the last week ([s-versions], _See which versions you use_).

### Custom objects — a second Stripe model, with no conversion chain

Custom objects are record types an app's author defines. They are in private preview and are versioned
differently from the main API. All of this is stated in [s-custom].

- **One stored record, many views.** A record is stored once, with no version. Each version declares
  which fields it can see. Publishing a version never changes stored records.
- **Reads:** the reply holds exactly the fields that version knows. An empty one comes back as `null`;
  anything stored under other versions is not shown.
- **Writes:** naming a field the version does not declare fails with `400 invalid_fields`. Updates are
  partial, so an old caller cannot change fields only other versions know.
- **The tool picks the number.** An upload compares the definitions with the last published version,
  labels each change patch, minor or major, and refuses the upload if any change is restricted.
- **Events** for these records have no version and carry no record data. The receiver fetches the
  record at the version it wants.
- **Retirement:** during private preview a version cannot be unpublished, deprecated or retired.

| Class                | Changes                                                                                                                                                                                                                                                                                                                                                                                    |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Patch                | Change a display name or description                                                                                                                                                                                                                                                                                                                                                       |
| Minor                | Add an optional field, a definition or **an enum value**; add or change a default; loosen validation, other than maximum lengths and counts                                                                                                                                                                                                                                                |
| Major                | Remove an optional field or a definition; remove a required field's default; **raise** a maximum length or item count                                                                                                                                                                                                                                                                      |
| Restricted (refused) | Any change that could invalidate existing records or callers: dropping an enum value; a new required field once the definition has been uploaded; dropping a required field; making a required field optional or the reverse; stricter validation; a different type, a different reference target, or moving between single value and list; giving a new field a name that was used before |

Dropping an optional field deletes nothing: the data stays on the record but the new version cannot see
it. An optional field's type therefore changes in stages: introduce a second field under a new name,
move the values across, and drop the first.

---

## 2. Cadwyn 9.2.3 — choosing the version

Default header `x-api-version`, ISO date (`cadwyn/applications.py:111-114`). A URL path version and
arbitrary strings are options.

| Request                                            | Result                                                                   | Status | Source                                                                                 |
| -------------------------------------------------- | ------------------------------------------------------------------------ | ------ | -------------------------------------------------------------------------------------- |
| No header, no default set                          | `404` for versioned routes; only unversioned routes answer               | source | `docs/concepts/api_version_parameter.md:65-67` · `cadwyn/routing.py:111-114`           |
| No header, default set                             | The default: a constant, or an async function of the request             | source | `docs/concepts/api_version_parameter.md:79-87` · `cadwyn/middleware.py:206-211`        |
| Date between two versions, or **after the newest** | The nearest **earlier** version. The reply header names the version used | source | `cadwyn/routing.py:85-94` · `cadwyn/middleware.py:219` · `tests/test_routing.py:65-72` |
| Date before the oldest                             | `404`                                                                    | source | `cadwyn/routing.py:86-89` · `tests/test_routing.py:75-79`                              |
| Malformed date                                     | `422`                                                                    | source | `tests/test_routing.py:99-132`                                                         |
| Path version that is not an exact match            | `404`; path versions never fall back                                     | stated | `docs/concepts/api_version_parameter.md:30`                                            |

There is **no built-in pin per account or key**. The async default could look one up from the request
(inferred from its signature; no example read does this). Falling back to an earlier date is described
as historical, kept because several services with different version lists sit behind one client
(`docs/concepts/api_version_parameter.md:55-63`).

## 3. Cadwyn 9.2.3 — what a conversion can and cannot do

**Order of one request** (`docs/theory/architecture.md`, _The path of a request_):

1. Read the version and pick that version's routes.
2. FastAPI validates against the **old** schema and runs dependencies.
3. Request conversions run, oldest to newest.
4. The result is validated against the newest internal schema, and dependencies run **again**.
5. The handler runs.
6. Reply conversions run, newest to oldest.
7. The reply is validated and serialised with the old schema.

| Topic                  | Behaviour                                                                                                                                                                                                                                                                                                                                 | Status   | Source                                                                                                                                                             |
| ---------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Unit of a change       | A class holding schema, enum and endpoint instructions plus conversion functions. A conversion is attached to a **schema** (preferred) or to a **path and method**                                                                                                                                                                        | stated   | `docs/concepts/version_changes.md:57-61`, `:158-166`                                                                                                               |
| Nested schemas         | A conversion runs only when its schema **is** the body or the reply model, or is the matching member of a union that is. If the member cannot be identified, it raises an error. Inside a wrapper such as a page of items it does not run; write one for the wrapper                                                                      | stated   | `docs/concepts/version_changes.md:137-138` and the note after it, _Unions of schemas_                                                                              |
| Request parts          | Body, headers, cookies, query parameters, and separately declared form fields including files                                                                                                                                                                                                                                             | stated   | `docs/concepts/version_changes.md:178-192`                                                                                                                         |
| Reply parts            | Body, status code, headers, cookies                                                                                                                                                                                                                                                                                                       | stated   | `docs/concepts/version_changes.md:194-200`                                                                                                                         |
| Path values            | Not offered to a conversion. A route may be renamed only if its path parameters keep the same names                                                                                                                                                                                                                                       | source   | `cadwyn-core/cadwyn_core/structure/data.py:33-80` · `cadwyn/route_generation.py:660-670`                                                                           |
| Errors                 | Not converted by default. A flag turns it on, and only `HTTPException` raised by the endpoint is caught                                                                                                                                                                                                                                   | source   | `docs/concepts/version_changes.md:168-176` · `cadwyn/structure/versions/_responses.py:69-85` · `cadwyn-core/cadwyn_core/structure/versions/_migrations.py:132-136` |
| Validation errors      | An old request failing its **own** schema is refused before the conversion wrapper runs, so conversions never see that `422`                                                                                                                                                                                                              | inferred | Order above                                                                                                                                                        |
| Streams and files out  | No direct support for converting the **body** of a streaming or file reply. Conversions still run with an empty body, so status and headers can be changed. The docs offer a workaround through a private attribute, `ResponseInfo._response`. Generator and server-sent-event endpoints do not work in versioned routes                  | source   | `docs/concepts/version_changes.md:264-266` · `cadwyn/structure/versions/_responses.py` (body set to `None`) · `docs/theory/design_decisions.md:84`                 |
| WebSockets             | Version selection and route changes work; messages are not converted                                                                                                                                                                                                                                                                      | stated   | `docs/theory/design_decisions.md:83`                                                                                                                               |
| WebSocket sign-in trap | Over HTTP, an old version's dependencies run and then the newest version's run too. **A WebSocket runs only the old version's.** Overriding a socket's dependency list for an old version replaces it, so **authentication must be listed again** or that version runs without it. Dependencies in the endpoint's own signature still run | stated   | `docs/concepts/endpoint_migrations.md:55-58`                                                                                                                       |
| Endpoints              | A route can be marked as not existing, as having existed, or as having had another path or other attributes. A removed endpoint's code stays in the newest app, marked for older versions only. Adding an endpoint is not breaking, so it should appear in **all** versions                                                               | stated   | `docs/concepts/endpoint_migrations.md:5-33` · `docs/how_to/change_endpoints/index.md:3-19`                                                                         |
| Behaviour flags        | A special change class exposes `is_applied`, true when the caller's version is at or after the change. **With no version it is true**, meaning new behaviour. The docs forbid comparing dates in business logic and advise against flags in general                                                                                       | source   | `docs/concepts/version_changes.md:326-355` · `cadwyn-core/cadwyn_core/structure/versions/_changes.py:193-214`                                                      |
| Underivable data       | Cadwyn says no framework solves it. Its workaround is a wider internal model: keep storing the old, richer data and let the newest public schema hide it                                                                                                                                                                                  | stated   | `docs/concepts/beware_of_data_versioning.md` · `docs/concepts/version_changes.md:202-230`                                                                          |
| New required input     | The internal model stays nullable, and only the newest public schema requires it                                                                                                                                                                                                                                                          | stated   | `docs/how_to/change_openapi_schemas/add_field.md`, _With incompatible default value_                                                                               |
| OpenAPI                | **One document per version**, generated on request from that version's generated routes, at `/openapi.json?version=...`. Unknown version: `404`. Not frozen files                                                                                                                                                                         | source   | `cadwyn/applications.py:430-487`                                                                                                                                   |
| Webhooks               | OpenAPI webhook entries are generated per version. Sending is the app's job: `migrate_response()` converts a payload to a receiver's version. Path conversions do not run there. No subscription pin, signing or retry                                                                                                                    | source   | `cadwyn/applications.py:453-469` · `docs/concepts/version_changes.md:232-260`                                                                                      |

### When a conversion fails

| Case                                                      | Result                                                                                                                                                                                    | Status   | Source                                                                                                        |
| --------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------- |
| Converted request does not fit the newest schema          | An exception, deliberately not a `422`, because the script is at fault. The handler does not run. **The exception text includes the request body**, so it can reach logs                  | source   | `cadwyn/structure/versions/_requests.py:214-216` · `cadwyn-core/cadwyn_core/exceptions.py:23-33`              |
| A reply conversion raises, or its result fails validation | A server error **after the handler has run**. Nothing catches it or undoes the write; that is left to the app's transactions                                                              | inferred | `cadwyn/structure/versions/_responses.py:69-76`, `:135-151`                                                   |
| A conversion is attached to a schema or path nothing uses | The app refuses to start. **Exception:** a schema conversion declared with `check_usage=False`, which schemas used only for webhooks or queues need. Path conversions have no such option | source   | `cadwyn/route_generation.py:381-438` · `docs/how_to/change_openapi_schemas/change_schema_without_endpoint.md` |

### Testing, speed, retirement, breaking changes

- **Testing:** keep one suite for the newest version. When cutting a version, copy only the tests that
  now fail into a folder for the previous version and make them pass with a conversion
  (`docs/concepts/testing.md:28-35`). No round-trip check is offered.
- **CI:** no gate was found that detects a breaking change with no conversion.
- **Speed:** the docs say extra versions cost business logic nothing (`version_changes.md:152`). The
  only measurement found is **startup**: 300 routes and 23 versions, 10.2 seconds down to 7.6
  (`CHANGELOG.md`, 9.2.0). **No per-request or chain-length figure was found**, and no merging of old
  steps. Double validation and double dependency runs are stated, accepted costs
  (`docs/theory/design_decisions.md:34`).
- **Retirement:** no sunset header, usage count or procedure was found. The nearest text is a worked
  example that suggests a 3 to 6 month warning before breaking older versions
  (`docs/how_to/change_openapi_schemas/changing_constraints.md:33`).
- **When to cut a version:** if and only if there is a breaking change (`docs/concepts/methodology.md:6`).
- **Breaking or not:** a new endpoint, a new reply field and a loosened limit are not breaking. A
  tightened request limit is. **A new enum member can be**, and Cadwyn recommends a new version for it
  (`docs/concepts/enum_migrations.md:5-9`).

## 4. Cadwyn's dependencies, and the part that does not need FastAPI

- `cadwyn` 9.2.3 needs Python 3.11, FastAPI 0.168.0, Starlette 0.30.0 and Pydantic 2.12.0, each or
  newer ([PyPI metadata][c-pypi]). It relies on FastAPI and Pydantic **internals**, and says an
  upstream minor release can break it (`docs/theory/design_decisions.md:36`).
- **`cadwyn-core`**, added in 9.1.0, needs only Pydantic and two typing packages
  (`cadwyn-core/pyproject.toml`). It holds the version list, change classes, generated old models, and
  `migrate_request()` and `migrate_response()`. The docs name APIs not built with FastAPI, webhooks
  and queues as uses (`docs/how_to/migrate_data_outside_of_routes.md`).
- **What it leaves out:** routing, version selection, path conversions, form data and OpenAPI. Headers
  and reply cookies need Starlette installed (same guide, line 70 · `version_changes.md:252-258`).
- **Versions must match exactly.** If `cadwyn` is installed as well, importing `cadwyn_core` raises an
  `ImportError` unless both are the same version, and `cadwyn` 9.2.3 requires `cadwyn-core==9.2.3`. A
  worker and an API sharing one environment must upgrade both together. `cadwyn-core` alone has no
  such check (`docs/how_to/migrate_data_outside_of_routes.md:68` ·
  `cadwyn-core/cadwyn_core/__init__.py:12-18` · `pyproject.toml:53`).
- It is **Python and Pydantic**, so it is neutral between Python web frameworks, not between languages.
  Nothing read shows it used with Django Ninja, whose schemas are Pydantic models. That pairing is
  **untested here**.

---

## 5. Three other precedents

### Kubernetes — conversion through one central form

- Every version converts to and from a single **internal** form, a star and not a chain
  ([API changes][k-changes], lines 68-80). Cost therefore does not grow with the number of versions
  (inferred).
- Conversion must **round-trip with no loss**. A field new in v2 needs a home in v1, if only as an
  annotation ([Deprecation policy][k-policy], rule 2). Random objects are converted there and back in
  tests ([k-changes], lines 1002-1020).
- For custom resources the converter may be a **separate web service**, so conversion is defined as
  messages and not as library calls. One request may carry several objects. A failure returns an
  explicit failed result, and the docs warn that it can block reads, updates and deletes
  ([CRD versions][k-crd], _Webhook conversion_, _Response_).
- A new enumerated value is **not** compatible, unless the field was documented as open-ended from the
  start ([k-changes], lines 470-477).
- Use of a deprecated version adds a `Warning` header, an audit note and a metric naming the removal
  release ([k-policy], _REST resources_).

### GitHub REST API — a dated header with published refusal and retirement rules

- `X-GitHub-Api-Version` takes a date. With no header the default is `2022-11-28`, **not the newest**.
  A retired version gives `410 Gone` ([API versions][g-versions]).
- **The default moves.** When the default version is retired, requests with no header go to the next
  oldest supported version, not to a `410`. GitHub warns that callers who send no header may see
  behaviour change (same page, _API version closing down_). `2022-11-28` is due to end on 10/03/2028.
- A version is supported for at least **24 months** after its successor. `Deprecation` and `Sunset`
  headers appear as the end nears. Security problems and very low use are named exceptions.
- Breaking includes removing an enum value, **adding a validation rule**, and changing authentication
  or authorisation. **Adding an enum value is additive.**
- The version of `2026-03-10` changed status codes and one `Content-Type` as well as bodies
  ([Breaking changes][g-breaking]). GitHub does not say how old versions are served.

### `djangorestframework-versioning` 2.1.0 — the same idea in Django

- Credits Stripe's design. A transform per change edits request data upwards and reply data downwards
  inside the serializer (`drf_versioning/serializers/versioned_serializer.py:29-57`, [repository][d-repo]).
- It converts the request **before** any validation, so an old request is never checked against its
  own old schema (same file, lines 50-57). Cadwyn does the opposite.
- With no version it uses a configured default, the **latest** unless changed
  (`drf_versioning/settings.py:9-13`). Views outside their version range give `404`.
- Django REST Framework only, not Ninja. Last release and last commit: 02/02/2023.

---

## 6. Licences — what we may derive

Our reading, not legal advice.

| Source                           | Licence                                                                                                                                                                                                                                                                                          | We may                                                                                     | We may not                                                                                  |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------- |
| Cadwyn and `cadwyn-core`         | **MIT**, one `LICENSE` at the root and one in `cadwyn-core/`. The docs sit in the same repository with no separate terms, so we read MIT as covering them                                                                                                                                        | Use, adapt and redistribute code and text, **keeping the copyright and permission notice** | Assume MIT covers the Stripe text that Cadwyn's docs quote                                  |
| Stripe blog and docs             | **No reuse licence found.** The services agreement (UK, 28/09/2026) reserves all rights not granted and bars copying the documentation or website **except as the law permits**; its definition of documentation includes **sample code** ([clauses 1.2(a)(vi) and 5.1, _Documentation_][s-ssa]) | Take facts and ideas, re-worded and cited                                                  | By this repository's rule: copy or closely adapt wording, tables or the post's Ruby samples |
| `stripe/openapi`                 | MIT                                                                                                                                                                                                                                                                                              | Use as MIT allows                                                                          | —                                                                                           |
| Kubernetes docs · community repo | CC BY 4.0 · Apache-2.0                                                                                                                                                                                                                                                                           | Adapt with attribution                                                                     | Drop the attribution or notices                                                             |
| GitHub docs                      | CC BY 4.0                                                                                                                                                                                                                                                                                        | Adapt with attribution                                                                     | Drop the attribution                                                                        |
| `djangorestframework-versioning` | MIT                                                                                                                                                                                                                                                                                              | As for Cadwyn                                                                              | —                                                                                           |

- The agreement binds Stripe's users. Whether it reaches a reader with no account is a legal question
  we did not settle, and so is how far the exception for what the law permits goes. Neither changes what
  we do: `research/CLAUDE.md` bars quoting any source that grants no licence, whatever the law allows.
- Conversion by dated change modules is an idea, and copyright generally protects expression and not
  ideas. **Patents were not searched.**
- This note paraphrases its sources. Only names, codes, header names and field
  names are repeated. Rules derived from it owe `README.md` its _Influences_ rows in the same change
  (`.claude/CLAUDE.md` Section 6).

---

## 7. What is not known

**Stripe, not published in any page read:**

- how requests are converted, if they are;
- the reply to an unknown, malformed or in-between date on the main API;
- whether error replies are converted, and what happens when a conversion fails;
- any retired version, support window or usage threshold;
- which version automatic work runs at when versions differ;
- whether the redaction list in Section 1 is open or closed;
- how old versions are tested, and what the chain costs;
- whether the 2017 internals are still how it works. Current docs confirm the outside behaviour only.

**Cadwyn, not verified here:**

- `cadwyn-core` with Django Ninja, or any per-request timing: no code was run;
- behaviour under a custom exception handler, which could change the server errors in Section 3.

**Not read:** LinkedIn's engineering post on the same approach answered `400` to our reader, so it is
not used. The Intercom post, also named by Cadwyn as a precedent, was not opened.

## 8. Which open nodes each fact bears on

Facts only; none of these is settled here.

| Fact                                                                                                                                                                                   | Nodes                      |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------- |
| `cadwyn-core` exists without FastAPI; conversion can be defined as messages (Kubernetes)                                                                                               | N-002, N-010, N-040, N-041 |
| Refusal codes: Stripe custom objects, GitHub `410`, Cadwyn `404` and `422`; fallback to an earlier date                                                                                | N-005                      |
| A caller with no version moves to a newer one when the default retires (GitHub)                                                                                                        | N-004, N-005, N-039        |
| The version also governs work no request triggers (Stripe)                                                                                                                             | N-004, N-018               |
| Dependencies run twice; validating the old schema first (Cadwyn) or not at all (Django REST Framework)                                                                                 | N-006                      |
| An old version of a WebSocket can lose its authentication (Cadwyn on FastAPI only)                                                                                                     | N-006                      |
| Errors converted only on request; own-schema failures never converted                                                                                                                  | N-007                      |
| What a conversion can reach, and that wrappers such as pages need their own                                                                                                            | N-009, N-010               |
| Batched majors (Stripe) against a version per breaking change (Cadwyn)                                                                                                                 | N-012                      |
| Named flags, the wider internal model, and the no-version default of a flag                                                                                                            | N-013, N-004               |
| New enum values: compatible (GitHub, Stripe custom objects); compatible on an open list only (Stripe); can be breaking (Cadwyn); breaking unless documented as open-ended (Kubernetes) | N-014, beside decision 6   |
| A published list of allowed and refused schema changes, classified by a tool (Stripe custom objects)                                                                                   | N-014, N-016               |
| One stored record with a view per version, and refusal of undeclared fields on write (Stripe custom objects)                                                                           | N-013, N-015, N-044        |
| Custom object versions cannot be retired during private preview (Stripe)                                                                                                               | N-039                      |
| No precedent recovers from a failed reply conversion; the exception text can hold the request body                                                                                     | N-015, N-038               |
| No breaking-change gate found in Cadwyn; Kubernetes' random round-trip tests                                                                                                           | N-016, N-022               |
| Account pin on first use, owner upgrade, 72-hour rollback                                                                                                                              | N-018, N-019               |
| Generated per-version documents (Cadwyn), latest only (Stripe)                                                                                                                         | N-020, N-021               |
| No published chain cost; a star in place of a chain                                                                                                                                    | N-023                      |
| Endpoint-level webhook version fixed at creation, immutable events, thin events; an event delivered and fetched in different shapes                                                    | N-031, N-032               |
| Keeping old data stored so an old reply can still be built (Cadwyn, Stripe custom objects)                                                                                             | N-044                      |
| 24-month window, `Deprecation` and `Sunset` headers, per-version usage metric                                                                                                          | N-038, N-039               |

## 9. Ideas any stack could use, and what belongs to one library

No precedent here was built for every stack. An idea is listed as portable when it is defined by data,
messages or HTTP and not by a library call (inferred throughout). That says nothing about how much work
it would be in Django, Go, Rust, Next, Nuxt, Angular SSR, Laravel or Rails.

**Ideas, tied to no language or framework:**

| Idea                                                                                                                                                                    | Seen in                                          |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------ |
| One newest version, with small ordered changes applied in turn (named by date in Stripe and, by default, Cadwyn; by version number in `djangorestframework-versioning`) | Stripe, Cadwyn, `djangorestframework-versioning` |
| Converting through one central form, a star in place of a chain                                                                                                         | Kubernetes                                       |
| Conversion as messages to a separate service, which can be in any language                                                                                              | Kubernetes                                       |
| One stored record, with each version a view of it                                                                                                                       | Stripe custom objects                            |
| A named flag for a behaviour change                                                                                                                                     | Stripe, Cadwyn                                   |
| Keeping richer old data so an old reply can still be built                                                                                                              | Cadwyn, Stripe custom objects                    |
| Declaring a list open or closed to new values                                                                                                                           | Stripe, Kubernetes                               |
| Published refusal codes                                                                                                                                                 | GitHub, Stripe custom objects                    |
| A published support window, with `Deprecation` and `Sunset` headers                                                                                                     | GitHub                                           |
| A version pinned per webhook endpoint, or events that carry only an ID                                                                                                  | Stripe                                           |
| Random there-and-back conversion tests                                                                                                                                  | Kubernetes                                       |

**Behaviour that belongs to one library or stack:**

| Belongs to                      | Behaviour                                                                                                                                                                                                                                                                                             |
| ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Cadwyn                          | Conversions run only when the schema is the body or reply model itself, or a member of a union that is, and never for a schema nested inside another; `check_usage`; `is_applied` true when there is no version; falling back to the nearest earlier date; the exact version match with `cadwyn-core` |
| Cadwyn on FastAPI and Starlette | Dependencies run twice over HTTP but once on a WebSocket; only `HTTPException` is converted; the streaming and file limits; one OpenAPI document per version generated on request; reliance on FastAPI internals                                                                                      |
| Python and Pydantic             | `cadwyn-core`: its generated old models, internal model and `migrate_request()` / `migrate_response()`                                                                                                                                                                                                |
| Django REST Framework           | `djangorestframework-versioning`: conversion inside the serializer, before validation                                                                                                                                                                                                                 |

This note did not look for equivalents in other languages. That is
`research/API-VERSION-CONVERSION-BY-FRAMEWORK.md`.

## Sources

All read 30/12/2026.

**Stripe — no reuse licence found, facts only:** [2017 versioning post][s-2017] (05/08/2017) ·
[2024 release process post][s-2024] (01/10/2024) · [How API versioning works][s-versions] ·
[API reference, Versioning](https://docs.stripe.com/api/versioning) · [API reference, Enums][s-enums] ·
reference entries for [reviews][s-ref-review], [accounts v2][s-ref-account] and
[verification sessions][s-ref-verification] · [Upgrade your integration][s-upgrade] ·
[Set an API version][s-set] · [SDK versioning][s-sdk] · [API v2 overview][s-v2] · [How events work][s-events] ·
[Webhook versioning][s-webhooks] · [Thin event migration][s-thin] · [Custom object versions][s-custom] ·
[Advanced error handling](https://docs.stripe.com/error-low-level.md) · [Changelog][s-changelog] and seven
of its entries linked above · [Services agreement][s-ssa]. **MIT:** [`stripe/openapi`][s-openapi],
its SDK file read at commit `c5e0ff9a`.

**Cadwyn — MIT:** [repository at `9.2.3`](https://github.com/zmievsa/cadwyn/tree/9.2.3): `LICENSE`,
`CHANGELOG.md`, `docs/`, and the source and tests cited · [PyPI metadata][c-pypi].

**Kubernetes — CC BY 4.0:** [CRD versions][k-crd] · [Deprecation policy][k-policy]. **Apache-2.0:**
[API changes][k-changes].

**GitHub docs — CC BY 4.0:** [API versions][g-versions] · [Breaking changes][g-breaking].

**`djangorestframework-versioning` — MIT:** [repository][d-repo], read at commit `91570a0`.

## Feeds

`MAP-API-VERSIONING.md` node **N-001**, which blocks N-010, N-013 and N-031, and the nodes in Section 8.
No ADR or story plan exists yet; the one that settles N-010 or N-013 links back here.

**Date**: 30/12/2026

[s-2017]: https://stripe.com/blog/api-versioning
[s-2024]: https://stripe.com/blog/introducing-stripes-new-api-release-process
[s-versions]: https://docs.stripe.com/api-versions.md
[s-upgrade]: https://docs.stripe.com/upgrades.md
[s-set]: https://docs.stripe.com/sdks/set-version.md
[s-sdk]: https://docs.stripe.com/sdks/versioning.md
[s-v2]: https://docs.stripe.com/api-v2-overview.md
[s-events]: https://docs.stripe.com/events/how-events-work.md
[s-webhooks]: https://docs.stripe.com/webhooks/versioning.md
[s-thin]: https://docs.stripe.com/webhooks/migrate-snapshot-to-thin-events.md
[s-custom]: https://docs.stripe.com/custom-objects/versioning.md
[s-changelog]: https://docs.stripe.com/changelog.md
[s-radar]: https://docs.stripe.com/changelog/clover/2025-09-30/radar-manual-review-enum.md
[s-redaction]: https://docs.stripe.com/changelog/dahlia/2026-06-24/redaction-status-enum-validated-status.md
[s-rejected]: https://docs.stripe.com/changelog/endive/2026-09-30/rejected-accounts-v2-capabilities.md
[s-blik]: https://docs.stripe.com/changelog/endive/2026-09-30/blik-granular-decline-codes.md
[s-rename]: https://docs.stripe.com/changelog/endive/2026-09-30/rename-financial-connections-countries-filter-to-country.md
[s-removed]: https://docs.stripe.com/changelog/endive/2026-09-30/remove-payment-method-types-checkout-sessions.md
[s-defaults]: https://docs.stripe.com/changelog/endive/2026-09-30/financial-connections-session-defaults.md
[s-ssa]: https://stripe.com/gb/legal/ssa
[s-enums]: https://docs.stripe.com/api/enums
[s-ref-review]: https://docs.stripe.com/api/radar/reviews/object?api-version=2025-09-30.clover
[s-ref-account]: https://docs.stripe.com/api/v2/core/accounts/object?api-version=2026-09-30.endive
[s-ref-verification]: https://docs.stripe.com/api/identity/verification_sessions/object?api-version=2026-06-24.dahlia
[s-spec]: https://github.com/stripe/openapi/blob/c5e0ff9a895ac37de637b4f97ff0c0df47c86a5a/latest/openapi.spec3.sdk.json
[s-openapi]: https://github.com/stripe/openapi
[c-pypi]: https://pypi.org/pypi/cadwyn/json
[k-crd]: https://kubernetes.io/docs/tasks/extend-kubernetes/custom-resources/custom-resource-definition-versioning/
[k-policy]: https://kubernetes.io/docs/reference/deprecation-policy/
[k-changes]: https://github.com/kubernetes/community/blob/main/contributors/devel/sig-architecture/api_changes.md
[g-versions]: https://docs.github.com/en/rest/about-the-rest-api/api-versions
[g-breaking]: https://docs.github.com/en/rest/about-the-rest-api/breaking-changes
[d-repo]: https://github.com/binnev/djangorestframework_versioning
