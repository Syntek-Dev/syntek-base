# API version conversion by framework — where one contract can attach

**Written and all sources read**: 30/12/2026; **Method**: read-only; official documentation and
tagged source, nothing installed or run at that date. **Seven of the stacks were
run on 31/12/2026** (see _Django Ninja, run_, _The other six, run_, _The cost of a long chain, run_ and _MCP tools on FastMCP, run_); where a run and a reading differ, the run holds; **Labels**: _stated_ (the cited source says it),
_inferred_ (follows from the cited source, not said there), _not stated_ (not found in what was read)

Bracketed codes such as [DJ1] point to the list under **Sources**.

## Question

In each server stack this template supports, where can one framework-neutral version contract
attach, and which parts of it are not portable?

The contract is the one already settled in `MAP-API-VERSIONING`: handlers know only the newest
version, a dated `API-Version` header, then the key's pin, then refusal, with the request converted
up before validation and the reply converted down.

## Verdict

**The behaviour is portable; the attachment point is not.** Every stack can convert a buffered JSON
body between authentication and validation, but, as read, four different shapes of hook do it.
**The runs of 31/12/2026 narrow this:** one hook was not enough in any stack run. Django
Ninja, Go, Axum, Laravel and Express catch the reply and the request in two different places; Nuxt adds an error
handler to its last middleware; Next uses one wrapper on every route file, with rewrites and a catch-all route
(_The other six, run_). As read:

- **One hook around the handler:** Go, Axum, Laravel, and Express under Angular SSR.
- **A callback inside the controller:** Rails.
- **Two separate hooks, one each way:** Django Ninja (parser and renderer), Nuxt on Nitro v2
  (server middleware and `beforeResponse`).
- **No shared hook, so handlers are wrapped or share one function:** Next, and plain Django where a
  view does its own authentication. Next documents one handler shared by several methods and paths.

**Errors the framework makes itself are the least portable part.** In six of the nine rows below some
framework errors (such as 404, 405 or body-too-large) miss the natural hook, and the same bad request
does not get the same status in every stack. Errors made by the HTTP server beneath the framework reach
no hook at all (stated in Go's source, inferred for the rest).

**No data-only format read here is shown to cover every case in every language.** JSON Patch reaches
all six languages but cannot loop or compute. JSONata can do nearly all of it and CEL part of it; each
has an implementation in all six languages, but whether those ports are complete and agree was not tested.

---

## Claims

### 1. Comparison

"Hook" means the place that runs after authentication and before validation. Auth and validation are
application code in Go, Axum, Next, Nuxt and Express, so their order there is the application's.

| Stack (version read)              | Hook after auth, before validation                                                                                              | Replace the request body there                                                       | Rewrite a buffered reply                                           | Streams                                                                   | Framework errors that miss the hook                                                                                                                                       | OpenAPI document                                    | Test client passes the hook                                                                                                                                        |
| --------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ | ------------------------------------------------------------------ | ------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Django 6.1.4, plain**           | Yes where middleware authenticates; no where the view does (inferred) [DJ1]                                                     | Read yes; no public setter, `body` is read-only [DJ2]                                | Yes [DJ1]                                                          | No `content`; may be wrapped, never consumed [DJ1]                        | None made by Django itself: exceptions become responses between layers [DJ1]                                                                                              | None found; not stated                              | `Client` yes (inferred); `RequestFactory` no [DJ4]                                                                                                                 |
| **Django Ninja 1.8.0**            | Yes: the auth callback for set-up [NJ7]; the parser, for bodies only [NJ1] [NJ2]                                                | Yes: its return value is what is validated [NJ2]                                     | Yes: the renderer [NJ4]                                            | Items skip the renderer [NJ1]                                             | 405 [NJ1]; an unhandled exception [NJ3]; a URL no operation matches and body-too-large (inferred) [NJ2] [NJ3]                                                             | Built in, one per `NinjaAPI` [NJ5]                  | Ninja `TestClient`: parser and renderer yes, Django middleware no (inferred) [NJ6]                                                                                 |
| **Go 1.27.5 `net/http`**          | Yes: a wrapping `Handler` (inferred) [GO1]                                                                                      | Yes: `Request.Body` is an exported field [GO1]                                       | Yes, by passing a buffering `ResponseWriter` (inferred) [GO1]      | A wrapper may lose `Flusher`; test at run time [GO1]                      | None made by the mux if it wraps the mux; all if it wraps one route (inferred) [GO2]                                                                                      | None in the package; third party [GO4]              | Whichever handler the test calls (inferred) [GO3]                                                                                                                  |
| **Rust, Axum 0.8.9**              | Yes: a Tower layer [AX1]                                                                                                        | Yes: split, buffer, rebuild [AX2]                                                    | Yes, `map_response` or after `next.run` [AX1]                      | Buffering fails on a long-running stream [AX2]                            | None made by the router with `layer`; an unknown URL with `Router::route_layer`, and the 405 with `MethodRouter::route_layer` _(corrected 31/12/2026)_ [AX3] [AX4]        | Third party: `utoipa` [AX7]                         | Yes: the router is called as a service [AX8]                                                                                                                       |
| **Next 16.5.3 route handlers**    | No framework hook; a function wrapping each handler (inferred) [NX1] [NX3], or one handler shared across a catch-all path [NX3] | In the wrapper yes; `proxy` can read it, and lists no way to pass a new one on [NX1] | In the wrapper yes (inferred); `proxy` runs before the route [NX1] | Handler may return a `ReadableStream` [NX2]                               | 404 and 405 (inferred) [NX4]                                                                                                                                              | None listed in the documentation index [NX6]        | No client stated for route handlers; calling the exported function skips `proxy` and Next's own 405 (inferred) [NX2] [NX4]; `proxy` has experimental helpers [NX1] |
| **Nuxt 4.7.1, Nitro 2.14.0**      | Yes: ordered server middleware [NU1], with the exceptions in Section 2                                                          | Read yes; replacing it is not documented, only internal caches exist [NU3]           | Yes: `beforeResponse` holds `body` [NU2] [NU4]                     | The hook receives the stream or `Response` object itself (inferred) [NU4] | Thrown errors: the error handler sends them first [NU2] [NU10]. An unmatched path or wrong method goes to the page renderer instead of an API handler [NU5] [NU11] [NU12] | Built in, experimental [NU7]                        | End-to-end tests start a server, so yes (inferred) [NU8]                                                                                                           |
| **Angular SSR 22.3.2 on Express** | Yes: Express middleware (inferred) [AN1] [EX1]                                                                                  | Yes: `req.body` is set by a middleware [EX1]                                         | Yes: response methods may be overridden [EX2]                      | Not stated                                                                | Errors go to a separate four-argument handler [EX3]; an unmatched `/api/` path falls through to page rendering (inferred) [AN1]                                           | Not stated                                          | None among Express's run-time dependencies; its own tests use third-party `supertest` [EX4]                                                                        |
| **Laravel 13.50.0**               | Yes: route middleware after `auth`; form requests validate later (inferred) [LA1] [LA2]                                         | Yes: `replace()`; the raw content is unchanged [LA3]                                 | Yes: it receives a built response [LA2] [LA4]                      | `streamJson` exists [LA5]; effect on middleware not stated                | Unmatched URL, 405 and body-too-large miss **route** middleware (inferred) [LA2] [LA6]                                                                                    | Not stated first party; third party: Scramble [LA7] | Yes, through the simulated request (inferred) [LA8]                                                                                                                |
| **Rails 8.1.4.1**                 | Yes: a controller callback after `require_authentication` (inferred) [RA1] [RA2]                                                | Yes through `params`; raw body unchanged (inferred) [RA3] [RA4]                      | Yes: `response.body=` [RA5]                                        | With `Live`, headers are fixed once writing starts [RA6]                  | Unmatched URL, wrong verb, any raised error, and any reply sent from a `before_action`: `after_action` is skipped [RA2] [RA7] [RA8] [RA13]                                | Not stated first party; third party: rswag [RA9]    | Integration tests run the whole stack [RA10]                                                                                                                       |

**Errors from the HTTP server itself reach no hook in any row.** Go's server answers some requests before
any handler runs, all as plain text: 400 for a missing or malformed `Host` or an invalid header, 431 for
oversized headers, and 501 for an unsupported transfer encoding (stated in source) [GO2]. Hyper under
Axum (400 and 431) and Node under Express (400) did the same when run on 31/12/2026; the rest are expected to
(inferred).

**First-party help with versioning or transforming:**

| Stack         | What is offered                                                                                                     | Source |
| ------------- | ------------------------------------------------------------------------------------------------------------------- | ------ |
| Django, plain | Not stated                                                                                                          | —      |
| Django Ninja  | A separate `NinjaAPI` per version, each at its own URL                                                              | [NJ5]  |
| Go            | Not stated                                                                                                          | —      |
| Axum          | Not stated                                                                                                          | —      |
| Next          | Not stated; the guide shows a handler transforming another backend's reply                                          | [NX3]  |
| Nuxt / Nitro  | Not stated                                                                                                          | —      |
| Angular SSR   | Not stated; the generated server only marks where Express endpoints go                                              | [AN1]  |
| Laravel       | API resources and JSON:API resources shape a model into an array, on the way out only; no versioning guidance found | [LA5]  |
| Rails         | JSON rendering; no versioning guidance found                                                                        | [RA11] |

### 2. What the table cannot show

**Requests with no body** — the contract covers these too, and a hook that only sees bodies misses them.

- **Django Ninja:** `parse_body` runs only when the operation declares a body and the request has one, so
  a plain `GET` never reaches it. `parse_querydict` runs only when query, form or file values are
  declared [NJ2]. The auth callback runs either way, when authentication is configured [NJ1].
- **Nuxt:** middleware runs for every method, but h3's body reader accepts only `PATCH`, `POST`, `PUT`
  and `DELETE`, so middleware must not call it on a `GET` [NU1] [NU3].
- **Express:** `req.body` is `undefined` when nothing was parsed [EX5].
- **Go:** the server always sets `Request.Body`, which reads as empty [GO5].
- **Next:** `GET` and `HEAD` carry no body [NX3]; a wrapper still runs (inferred).
- **Axum, Laravel, Rails and Django middleware:** the hook wraps the handler, so it runs with or without
  a body (inferred) [AX1] [LA2] [RA2] [DJ1].

**Django**

- Middleware is an onion, and `process_view` runs just before the view (stated) [DJ1].
- A body over the limit raises `RequestDataTooBig`, which Django answers with **400, not 413**
  (stated in source) [DJ2] [DJ3].

**Django Ninja**

- Order in source: match, authenticate, throttle, build the parameters, call the handler [NJ1]. The
  parser is called while the parameters are built and receives the whole request, except when body
  parameters arrive as multipart form fields: then it is called once per structured field with a blank
  request holding only that field, so it cannot see the headers or anything authentication stored
  [NJ2]. The
  documentation names the **auth callback** as the place for set-up that needs the user but must happen
  before the body is validated [NJ7]. So points after authentication and before validation do exist. The
  map's N-002 said there is no single hook. For both directions that holds, because the reply needs another
  one; for the request alone one exists, `NinjaAPI.create_temporal_response` (below).
- The parser and renderer are set once per API instance (stated for the renderer [NJ4]).
- A "view" decorator starts before authentication and receives the finished response; an "operation"
  decorator starts after validation [NJ7]. Neither starts between the two.
- The renderer receives the 400, 401, 403, 404, 422 and 429 replies made by Ninja's default handlers
  [NJ3]. It does not receive an unhandled exception [NJ3], a handler's ready-made `HttpResponse` or an
  empty reply [NJ1].

**Go**

- The mux writes its own plain-text 404 and 405 through the ordinary `ResponseWriter` [GO2], so an
  outer wrapper sees them.
- An outer wrapper runs before the route is known. The matched pattern is recorded on the request as
  `Pattern` [GO1].

**Axum** — the Rust web framework the repository's own map names, with SeaORM and Utoipa
(MAP-FRAMEWORK-NEUTRAL-FOUNDATION, D17 and D25).

- `Router::layer` covers routes, fallbacks and the 405 reply. `Router::route_layer` covers a matched path, its 405
  included, but not an unknown URL; `MethodRouter::route_layer` also misses the 405 _(corrected 31/12/2026)_ [AX3]
  [AX4]. All run after routing, so none can change the URL [AX1]; a layer wrapped around the whole `Router` can.
- The default 2 MB limit applies to extractors, not to code that reads the body directly [AX5]. A
  conversion layer that buffers the body itself is therefore outside that limit (inferred).

**Next**

- Only one `proxy` file is allowed per project, and it passes information on through headers, cookies,
  rewrites or the URL [NX1] [NX3].
- When `proxy` runs, a body over 10 MB is **cut short, the request continues, and the client gets no
  error** [NX5]. The documentation says not to rely on `proxy` alone for authentication [NX3].
- The documentation shows a catch-all `/api/[...path]` route whose one factory-made handler is
  exported for several methods, and a catch-all that sends its own 404 [NX3]. One
  conversion point is therefore possible for paths under it, at the cost of routing inside that handler (inferred).
- Experimental **Go route handlers** (`route.go`) use `net/http`, not the JavaScript `Request` and
  `Response` [NX7]. A wrapper written for JavaScript handlers does not cover them (inferred).

**Nuxt**

- Nuxt 4 runs Nitro v2 by default [NU1]; Nitro v3 uses different hook names [NU9]. The attachment
  point changes with that upgrade.
- **Middleware does not see everything.** It does not run for the request that opens a WebSocket; the
  `redirect` and `proxy` route rules are applied before it; and the experimental `@nuxt/vite-server`
  builder does not run it at all [NU1].
- **h3's 405 is not reached in a normal Nuxt app.** Nuxt registers its page renderer on `/**` for every
  method, and h3 falls back to it when a route exists but not for that method [NU5] [NU11] [NU12]. The
  405 applies to Nitro with no renderer, which includes a production build with the experimental
  `noVueServer` option [NU11]. Run on 31/12/2026: an unknown URL and a wrong method both gave 404.
- **Error bodies depend on the `Accept` header.** Nuxt's error handler leaves `/api/` errors to Nitro as
  JSON, unless `Accept` includes `text/html`; then it renders an HTML page [NU10].
- `localFetch`, Nitro's internal fetch, goes through the same application handler [NU2]. A page
  rendering on the server and calling its own `/api/` is therefore also an API caller, and may have no
  key (inferred).
- The documentation warns against path-matching in middleware for authorisation, because the path that
  arrives can differ from the route reached [NU1].

**Angular SSR**

- Angular supplies page rendering, not an API layer. The generated `server.ts` is an Express app with
  a comment showing where API endpoints would go [AN1]. Everything in that row is Express behaviour.
- Express's JSON parser stops at 100 KB by default [EX1]. The generated file adds no JSON parser, and the
  generator installs Express `^5.1.0` [AN1] [AN2].
- The generated file sends whatever no earlier route answered to page rendering, so a wrong verb on an
  API path goes there too (inferred) [AN1].

**Laravel**

- An exception thrown inside the routing pipeline becomes a response there, so outer middleware
  receives a normal reply [LA2]. Route middleware sees validation failures; only global middleware sees
  an unmatched URL (inferred).
- Global middleware **trims strings and turns empty strings into null** before route middleware runs
  [LA6]. A conversion there cannot tell `""` from `null` unless that is switched off (inferred).
- JSON is decoded to PHP arrays [LA3], so `{}` and `[]` look the same afterwards (inferred).

**Rails**

- **A reply sent from a `before_action` skips `after_action`** [RA13]. That includes an authentication
  failure and a version refusal made in one (inferred).
- Rack middleware runs before the controller, and generated authentication is a controller callback
  [RA1] [RA12], so Rack middleware is too early for a pin that depends on the authenticated key (inferred).
- A known path with an unsupported verb is **404, not 405**: the router filters by verb, then returns 404 [RA7].
- A JSON body that is not an object is stored under a `_json` key [RA4].

### 3. The same bad request, answered differently

Default status only; every one can be changed by application code.

| Stack         | Malformed JSON                                                   | Fails validation                      | Body too large                                       | Wrong method                                                                   |
| ------------- | ---------------------------------------------------------------- | ------------------------------------- | ---------------------------------------------------- | ------------------------------------------------------------------------------ |
| Django, plain | Application's                                                    | Application's                         | 400 [DJ3]                                            | Application's                                                                  |
| Django Ninja  | 400 [NJ2]                                                        | 422 [NJ3]                             | 400, from Django (inferred) [NJ2] [DJ3]              | 405, a short text body labelled `text/html` [NJ1] [DJ5]                        |
| Go            | Application's                                                    | Application's                         | Application's; `MaxBytesReader` gives an error [GO1] | 405, plain text [GO2]                                                          |
| Axum          | 400 [AX6]                                                        | 422 for a body, 400 for a query [AX6] | 413 [AX9]                                            | 405 with `Allow` [AX4]                                                         |
| Next          | Application's                                                    | Application's                         | No error under `proxy`; the body is cut [NX5]        | 405, empty [NX4]                                                               |
| Nuxt          | 400 when the type is exactly `application/json` [NU3]            | 400 [NU7]                             | No limit seen in the body reader [NU3]               | Goes to the page renderer, which gave 404 (run 31/12/2026) [NU5] [NU11] [NU12] |
| Express       | 400 [EX5] [EX6]                                                  | Application's                         | 413 [EX5] [EX6]                                      | Falls through to page rendering (inferred) [AN1]                               |
| Laravel       | No error in the decoder; it becomes empty input (inferred) [LA3] | 422 when JSON is expected [LA9]       | 413 [LA10] [LA11]                                    | 405 [LA12]                                                                     |
| Rails         | 400 [RA8]                                                        | 400 for a missing parameter [RA8]     | Not stated                                           | **404** [RA7]                                                                  |

### 4. (a) What is common, as HTTP-observable behaviour

All _inferred_ from Sections 1 to 3. Each can be asserted by a client that knows only the URL.

- A request naming an older version, with an old-shape JSON body, can be accepted and answered in that
  old shape.
- The same request with no usable version can be refused before the handler runs.
- An unauthenticated request can be refused before its body is converted.
- A validation failure can be answered after conversion.
- A buffered JSON reply can be changed, along with its status and headers, before it is sent.
- An unmatched URL can be answered with `404` in every stack, but not always by default: in Nuxt and
  Angular SSR it goes to page rendering; Nuxt then gave 404 when run, and Angular SSR was not tried. Default bodies differ.

### 5. (b) What a contract must not assume

- **That one hook sees every reply.** Section 1, errors column.
- **That every error can be converted.** The HTTP server's own refusals never reach application code
  (stated for Go, inferred elsewhere) [GO2].
- **That every request has a body.** A body-only hook cannot resolve or refuse the version of a `GET`
  (Section 2).
- **That a wrong method gives `405`, or a large body `413`.** Section 3.
- **That error bodies are JSON by default.** Go's 405 is plain text [GO2], Ninja's is short text labelled
  `text/html` [NJ1] [DJ5], Next's is empty [NX4], and Nuxt's errors can be HTML [NU10].
- **That conversion knows the matched route.** Go and Next run some hooks before matching [GO1] [NX1].
- **That the raw body changes with the parsed one.** In Laravel and Rails it does not [LA3] [RA4], so a
  signature over the raw body must be checked against what arrived (inferred).
- **That `""`, `null`, omitted, `{}` and `[]` survive untouched.** Laravel is the counter-example [LA3] [LA6].
- **That a reply can be buffered.** Streams need their own rule in every stack.
- **That the framework's test client proves it.** Ninja's `TestClient` does not run Django middleware [NJ6].
- **That conversion always happens inside a request.** A webhook being sent has no incoming HTTP
  request, so no hook in Section 1 runs for it (inferred).

### 6. (c) Data-only conversion formats

| Need                     | JSON Patch (RFC 6902)                                                           | JSON Merge Patch (RFC 7396)        | JSONata                                                                       | CEL                                                                                        | JMESPath                           |
| ------------------------ | ------------------------------------------------------------------------------- | ---------------------------------- | ----------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------ | ---------------------------------- |
| **Rename**               | Yes, `move`; an error if the field is absent [F1]                               | No: constants only (inferred) [F2] | Yes: update plus delete [F3]                                                  | By building a new map; it never changes one (inferred) [F5]                                | By building a new object [F7]      |
| **Split one into two**   | No computation (inferred) [F1]                                                  | No (inferred) [F2]                 | Yes: `$split`, and computed values [F3] [F11]                                 | Not read                                                                                   | Not read                           |
| **Merge two into one**   | No (inferred) [F1]                                                              | No (inferred) [F2]                 | Yes, computed from several fields [F3]                                        | Yes, as an expression (inferred) [F5]                                                      | Not read                           |
| **Default when missing** | No: `add` overwrites a present value, `test` failure stops the whole patch [F1] | No: a value always overwrites [F2] | Yes: `??` acts on missing; `?:` also replaces `null`, `0`, `false`, `""` [F3] | Yes, with `has()` [F4]                                                                     | Cannot tell missing from null [F7] |
| **Every item in a list** | No wildcard; a path names one index (inferred) [F1]                             | No: a list is replaced whole [F2]  | Yes: applied to each match [F3]                                               | Yes: `map` [F4]; copying unknown fields needs an extension (inferred) [F6]                 | Not read                           |
| **Null against omitted** | Can write either; cannot branch on which arrived (inferred) [F1]                | **No**: `null` means remove [F2]   | An empty result drops its key [F3]; null handling needs a spike               | Reads the difference: null is not absence [F4]; omitting a key needs optional entries [F6] | **No**: missing gives null [F7]    |

**Known hazard:** JSONata treats a one-item list and its single item as equal, so a list of one can
come out as a bare value unless the expression says `[]` [F3].

**Implementations and licences** (versions are the newest stable ones in each package registry; "not read"
means not looked for, not that none exists):

| Language   | JSON Patch                                              | Merge Patch                                                  | JSONata                                                                         | CEL                                                                  | JMESPath, listed as fully compliant [F8] |
| ---------- | ------------------------------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------------------------- | -------------------------------------------------------------------- | ---------------------------------------- |
| Python     | `jsonpatch` 1.49, BSD three-clause [P1]                 | Not read                                                     | `jsonata-python` 0.7.2, Apache-2.0 [P2]                                         | `cel-python` 0.5.0, Apache-2.0 [P3]                                  | Yes, MIT [F10]                           |
| JavaScript | `fast-json-patch` 3.2.1, MIT [P4]                       | Not read                                                     | `jsonata` 2.3.3, MIT; the reference [P5]                                        | `@marcbachmann/cel-js` 8.0.1, MIT; `cel-js` 0.8.2, MIT [P17]         | Yes, Apache-2.0 [F10]                    |
| Go         | `evanphx/json-patch` 5.9.11, BSD three-clause text [P6] | Same library [P6]                                            | `gnata` 0.6.6, MIT [P7]                                                         | `cel-go` 0.33.5, Apache-2.0 [P8]                                     | Yes, Apache-2.0 [F10]                    |
| Rust       | `json-patch` 6.0.0, MIT or Apache-2.0 [P9]              | Same library [P9]                                            | `jsonata-rs` 0.16.1, Apache-2.0, self-described incomplete [P10]                | `cel` 0.16.1, MIT [P11]                                              | Yes, MIT [F10]                           |
| PHP        | `swaggest/json-diff` 3.12.1, MIT [P12]                  | Same library, citing RFC 7386, which RFC 7396 replaced [P12] | `jhumanj/jsonata-php` 0.0.12, MIT; `monster-anshu/jsonata-php` 0.0.1, MIT [P18] | `carthage-software/cel-php` 2.0.1, MIT; needs PHP 8.4 or later [P19] | Yes, MIT [F10]                           |
| Ruby       | `hana` 1.3.7, MIT; last released 03/12/2020 [P13]       | Not read                                                     | `jsonata` 2.3.3, MIT [P20]                                                      | `cel` 0.6.3, Apache-2.0 [P14]                                        | Yes, Apache-2.0 [F10]                    |

- **Having a port is not the same as having a complete one.** No JSONata or CEL port was tested against
  its reference. Both PHP JSONata packages are below version 0.1.
- JSONata's published list shows ports at different language versions, from 1.5.4 to 2.2.2 [F9]; its
  unreleased documentation adds a Ruby port at 2.3.x, and neither lists PHP [F9] [F12]. One script may
  therefore not behave the same in each (inferred).
- Go's `evanphx/json-patch` allows negative list indexes by default, which is outside the RFC [P6].
- CEL runs in linear time, does not mutate data and is not Turing-complete [F5].

### 7. (d) Proving one contract across stacks

| Approach                            | What it is                                                                                            | Limit for this contract                                                                                                                                                                                                         | Licence         |
| ----------------------------------- | ----------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------- |
| **Bruno** (already here, CLI 4.3.0) | HTTP requests with assertions, run against a base URL                                                 | The requests name no framework. `api.sh` always builds and starts `django-test`, though `API_BASE_URL` and `API_HEALTH_PATH` can already point the run elsewhere; `template-test.bru` describes a Ninja contract [R1] [R2] [R3] | MIT [P15]       |
| **Shared case data**                | JSON files of input, patch and expected output or error, read by each implementation's own tests [C1] | Proves the conversion step, not the HTTP order around it (inferred)                                                                                                                                                             | Apache-2.0 [C1] |
| **Hurl** 8.1.0                      | Plain-text requests; asserts status, headers, values, and that a field does not exist [C2]            | Another tool beside Bruno                                                                                                                                                                                                       | Apache-2.0 [C6] |
| **Schemathesis**                    | Generates requests from an OpenAPI document and checks replies against it; can add a header [C3]      | Needs one document per version (inferred, bears on N-020)                                                                                                                                                                       | MIT [C3]        |
| **Pact** verifier 1.5.2             | Replays recorded requests against a running provider in any language [C4]                             | Passes if the reply holds **at least** the expected data, so a new field leaking to an old caller would not fail it (inferred)                                                                                                  | MIT [C4]        |
| **MCP conformance suite** 0.2.0     | Runs scenarios against a server URL, with a requirement set frozen per spec version [C5]              | Tests MCP itself, not this contract; useful as a working example of the pattern                                                                                                                                                 | MIT [P16]       |

The repository has no committed old-version examples, no OpenAPI comparison tool and no Schemathesis,
Pact or Hurl use (searched 30/12/2026).

### 8. (e) MCP server libraries

Ten SDKs are listed as official [M1]. "Filter" means a different `tools/list` for each request.

| SDK (version read)               | Read HTTP headers                                                                                                                                                                                            | Read `_meta`                                           | Filter `tools/list` per request                                                                                                 | Licence                                       |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------- |
| Python 2.4.1 (docs unpinned)     | Yes, `ctx.headers`; none on stdio [M2]                                                                                                                                                                       | Yes [M2]                                               | Yes: `on_list_tools` middleware, with a worked example [M2]                                                                     | MIT [M3]                                      |
| TypeScript 2.6.0 (docs unpinned) | Yes, the factory gets the `Request` [M4]                                                                                                                                                                     | Yes [M4]                                               | Yes: a fresh server per HTTP request [M4]                                                                                       | Apache-2.0 [M5]                               |
| Go 1.9.1                         | Yes, `Extra.Header` [M6]                                                                                                                                                                                     | Yes, `GetParams().GetMeta()` [M7]                      | Yes: receiving middleware (inferred), or a server chosen from the request [M6]                                                  | Apache-2.0, MIT and CC-BY-4.0 parts [M7]      |
| Rust `rmcp` 3.17.1               | Yes, HTTP parts in the request context [M8]                                                                                                                                                                  | Yes, `meta` on the same context [M8]                   | Yes: `list_tools` receives that context (inferred) [M8] [M9]                                                                    | Apache-2.0 [M10]                              |
| PHP 0.10.0                       | Through the code that builds the server for each HTTP request (inferred) [M27]; PSR-15 middleware on the transport also sees them [M20]. **Not in handlers**, whose request object is the JSON-RPC one [M11] | Yes, `getMeta()`, in a replaced list handler too [M21] | Yes: by header, by building the server from the request (inferred) [M27]; by `_meta`, by replacing the list handler [M11] [M21] | Mixed [M22]; Packagist lists Apache-2.0 [M12] |
| Ruby 1.15.0                      | Through a controller that builds the server (inferred) [M13]                                                                                                                                                 | Yes, for tools [M13]                                   | Yes: a new server per request, for example in a Rails controller [M13]                                                          | Apache-2.0 [M14]                              |
| C# (docs unpinned)               | Yes, `HttpContext` [M15]                                                                                                                                                                                     | Yes, `Params.Meta` [M23]                               | Yes in stateless mode; **once per session** in stateful mode [M15]                                                              | Mixed [M22]                                   |
| Java (docs unpinned)             | Yes, a context extractor [M16]                                                                                                                                                                               | Yes, `meta()` on the call or the request context [M24] | Yes: `addToolFilter`; hiding a tool does not block calling it [M16]                                                             | MIT [M25]                                     |
| Swift 1.0.0                      | Yes, `httpRequest` on the handler context [M17]                                                                                                                                                              | Yes, `meta` on the same context [M17]                  | The method handler can be replaced (inferred) [M17] [M18]                                                                       | Mixed [M22]                                   |
| Kotlin 0.17.1                    | Yes, in the function that builds the server [M19]                                                                                                                                                            | Yes, `meta` on the handler's extra argument [M26]      | Yes in stateless mode, which builds a server for each request (inferred); **once per session** in stateful mode [M19]           | Mixed [M22]                                   |

"Mixed" is the MCP project's own notice: Apache-2.0 for new and relicensed code, MIT for the rest, and
CC-BY-4.0 for documentation [M22].

- **The C# documentation's own example reads an `X-Api-Version` header and picks the tool list from
  it** [M15]. It is the only first-party example found of this exact idea.
- The Python example marks a filtered list as privately cacheable, so one caller's list is not reused
  for another [M2].

**FastMCP** is a separate Python framework, not one of the ten, and the repository names it as its MCP
surface. PyPI's newest version is 4.2.12, Apache-2.0 [FM1]; `REFERENCES.md` records 3.x. The facts below
come from its default-branch documentation and were not checked against 3.x.

- **Per-tool versions register one function per version**, under one name. Clients see the highest, with
  the others named in metadata. Versioned and unversioned tools cannot share a name [FM2].
- **A client picks a version per call** through `_meta.fastmcp.version`, not a header. A missing version
  is an error, except that an unversioned tool answers any requested version [FM2].
- Versions may be ISO dates, compared as text. `VersionFilter` limits a **server** to a range; no
  per-request form of it was found [FM2].
- **Middleware is the route that does not register a tool twice** (inferred). `on_list_tools` may filter or
  change the list; `on_call_tool` may change arguments before the tool and the result after it [FM3].
  Headers are readable there through `get_http_headers()` [FM4].
- FastMCP's response-caching middleware does **not** include custom headers in its key [FM3], so a list or
  result that varies by an `API-Version` header could be served to the wrong caller. Run
  since: _MCP tools on FastMCP, run_.

### 9. Which open nodes each fact bears on

| Node      | Facts                                                                                                                                                                                                                                                                                                                                                                                                      |
| --------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **N-002** | Ninja has two points after authentication and before validation: the auth callback, and the parser for requests with a body. Its renderer covers its own handled errors but not 405, unhandled exceptions, unmatched URLs or stream items (Section 2)                                                                                                                                                      |
| **N-003** | Conversion can follow authentication in every stack, but in Rails and Ninja only inside the framework, not in outer middleware (Section 1). A body-only hook never sees a `GET` (Section 2)                                                                                                                                                                                                                |
| **N-004** | Nuxt pages can call their own `/api/` internally with no key (Section 2)                                                                                                                                                                                                                                                                                                                                   |
| **N-005** | The refusal is one of the few replies every stack can make identical, because the contract's own code sends it (Section 4, inferred)                                                                                                                                                                                                                                                                       |
| **N-006** | Body limits differ, and an Axum layer or Next `proxy` can sit outside the usual one (Sections 2 and 3)                                                                                                                                                                                                                                                                                                     |
| **N-007** | Framework errors miss the hook differently in each stack, default statuses differ, and the HTTP server's own errors cannot be converted (Sections 1 and 3)                                                                                                                                                                                                                                                 |
| **N-009** | JSON bodies are portable; URL changes were converted in every stack run, but only by attaching before the router or, in Next, by rewrites (runs of 31/12/2026); streams are not; raw bodies are not (Sections 2 and 5)                                                                                                                                                                                     |
| **N-010** | No format read is shown to cover every need. Language coverage does not separate JSONata, CEL and JSON Patch, since each has a library in all six; port completeness and version drift do, and were not tested. Null against omitted rules out Merge Patch and JMESPath for that need (Section 6)                                                                                                          |
| **N-015** | JSON Patch fails as a whole when one step fails (Section 6)                                                                                                                                                                                                                                                                                                                                                |
| **N-020** | OpenAPI is built in for Ninja, experimental for Nitro, third party for Go, Axum, Laravel and Rails, and none found or not stated for the rest (Section 1)                                                                                                                                                                                                                                                  |
| **N-022** | What a test proves depends on the client. Axum's router, Laravel's simulated requests, Rails integration tests and Nuxt's end-to-end tests pass the hook; Ninja's `TestClient` runs the parser and renderer but skips Django middleware; Go tests whichever handler is called; Next and Express ship no route-handler client that was found. Shared case data is an established pattern (Sections 1 and 7) |
| **N-032** | A webhook is sent outside any request hook, so its conversion must be callable on its own (Section 5, inferred)                                                                                                                                                                                                                                                                                            |
| **N-035** | All ten official SDKs give the handler, or the code that builds the server, a route to headers; for PHP and Ruby that is only the code that builds the server (inferred). `_meta` is readable on tool calls in all ten (Section 8)                                                                                                                                                                         |
| **N-036** | Most SDKs can vary the tool list per request without registering a tool twice; stateful sessions can fix the list at the start. FastMCP's per-tool versions do register one function per version, and are chosen by `_meta`; its middleware can change the list, arguments and results instead (Section 8)                                                                                                 |
| **N-040** | The behaviour can be stated over HTTP; Bruno's requests are neutral, and its wrapper script is tied to Django at the build and start step though not in its target URL; Pact would miss leaked fields (Sections 4 and 7)                                                                                                                                                                                   |
| **N-041** | Go, Axum and Laravel offer one hook, but the runs needed two attachment points in each; Next offers none and was run with a wrapper on every route file; Angular SSR is really Express; Nuxt's middleware has documented gaps and its hooks change with Nitro v3 (Sections 1 and 2)                                                                                                                        |

---

### Django Ninja, run

A throwaway spike on 31/12/2026 answered N-002. It ran on Django Ninja 1.8.0, the locked version, in this
repository's test stack, through Django's test client. The code was discarded. The old version named the
field `full_name`, the query `sort_by` and the path `/api/people`; the new one uses `name`, `order` and
`/api/contacts`, and handlers knew only the new names.

- **A:** Django middleware for everything. **B:** a wrapper round each view Ninja mounts. **C:** Ninja's parser
  and renderer.
- **D1:** an outer middleware for the path and every reply, with Ninja's parser for the request.
- **D2:** the same outer middleware, with `NinjaAPI.create_temporal_response` overridden for the request.

| Case                                                           | A   | B   | C   | D1  | D2  |
| -------------------------------------------------------------- | --- | --- | --- | --- | --- |
| Renamed body or query field, version in the header             | yes | yes | yes | yes | yes |
| Renamed body or query field, pinned key only                   | no  | no  | yes | yes | yes |
| Renamed endpoint, version in the header, with or without an id | yes | no  | no  | yes | yes |
| Renamed endpoint, pinned key only                              | no  | no  | no  | yes | yes |
| Plain form field                                               | yes | yes | yes | yes | yes |
| JSON field inside a file upload                                | yes | yes | no  | no  | yes |
| Async handler                                                  | yes | no  | yes | yes | yes |
| Handler's ready-made reply                                     | yes | yes | no  | yes | yes |
| 422 names the old field, version in the header                 | yes | yes | yes | yes | yes |
| 422 names the old field, pinned key only                       | no  | no  | yes | yes | yes |
| 400, 401 and 429 replies reached                               | yes | yes | yes | yes | yes |
| 405 reply reached                                              | yes | yes | no  | yes | yes |
| Unknown URL and handler crash reached                          | yes | no  | no  | yes | yes |
| Body too large reached                                         | no  | no  | no  | yes | yes |
| Streamed reply converted                                       | no  | no  | no  | no  | no  |
| New caller on the retired path gets 404                        | yes | yes | yes | no  | no  |
| Current caller's request and reply untouched                   | yes | yes | yes | yes | yes |

- **Order measured.** A and B convert before sign-in, so a caller with a bad key still triggers request
  conversion and sign-in sees the new names. C, D1 and D2 run sign-in, then limits, then convert.
- **The hook is internal.** Ninja calls `create_temporal_response` at `operation.py:233` (sync) and `:518`
  (async), just before it builds the parameters. No documentation read here names it. D2 also sets Django's
  private `request._body`.
- **Some failures belong to the spike, not the design.** B's async and crash failures come partly from a simple
  synchronous wrapper; A could read a pin through an early credential lookup; no design tried to convert a stream.
- **Ninja's `TestClient`** ran D2's hook but not the outer middleware.
- **Not tested:** a real ASGI server, speed, and a retired path later given a new meaning.

### The other six, run

Six throwaway spikes on 31/12/2026 answered N-067. Each built the same sample API in its framework's own router,
body parsing and usual validation, and was sent the same 28 HTTP requests. The cases extend Django's 23 with rules
settled since, so the two scores do not compare one to one. A small reference server passed 28 with conversion on and
16 with it off. Independent checkers restarted every server, got the same scores and read the code. The code was
discarded.

**Every framework passed 28 of 28.** Go, Axum, Angular SSR and Laravel did it with one layer attached in two
places: a reply half outside the limits, and a request half after sign-in and limits and before the router. Nuxt
converts requests and successful replies in its last middleware, and errors in its error handler. Next does both
in one wrapper, which runs after its router.

| Framework, version run            | Reply half                                                   | Request half                                                                                           | Best simpler design tried              |
| --------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | -------------------------------------- |
| Go 1.27.5, `net/http`             | A handler outside sign-in                                    | A handler directly around the `ServeMux`                                                               | 27: one hook after the limit           |
| Axum 0.8.9                        | A layer outside sign-in                                      | A layer around the whole `Router`, not `Router::layer`                                                 | 27: one hook around the router         |
| Angular SSR 22.3.2, Express 5.3.0 | First middleware on the `/api` router                        | After the limit, before the resource router                                                            | 27: both halves after the limit        |
| Laravel 13.50.0                   | Global middleware inside sign-in, outside the limiter        | Global middleware inside the limiter                                                                   | 26: one global hook                    |
| Nuxt 4.7.1, Nitro 2.14.0          | Around the router's return value, plus Nitro's error handler | The last server middleware, which calls Nitro's router itself; a catch-all route makes the 404 and 405 | 23: hooks, error handler and catch-all |
| Next 16.5.3                       | Inside one wrapper around every route file                   | The same wrapper; `next.config` rewrites carry old paths, and a catch-all route makes the 404          | 22: the wrapper alone                  |

A second design also reached 28 in four frameworks and was not preferred: Axum with crash recovery only outside
sign-in, which leaves a pinned caller's 500 with no version; Next through `proxy` and back (over twice
the time per call in one rough run, and a secret header that skips sign-in); Nuxt through an in-process second request;
and Laravel's route middleware plus an exception callback, which leaves a pinned caller's 404, 405 and 413 with no version.

**Undocumented or unstable parts relied on**

- **Go, Axum:** none.
- **Next:** `request.url` keeps the original path after a rewrite; not stated in the documentation read.
- **Nuxt:** `req.rawBody`, calling Nitro's router from middleware, `event.context.matchedRoute` (marked
  experimental) and `req.originalUrl`. Nitro v3 changes these names.
- **Angular SSR on Express:** Node's `writeHead`, `flushHeaders`, `write` and `end` are replaced on each reply, and
  the body parsers are fed a replayed stream.
- **Laravel:** `Request::initialize()`, `setJson()` and `setUserResolver()`, public but not found in the
  documentation, and the inherited `$this->auth`.

**Ways past the conversion that the 28 cases miss.** Most are faults of the spike, which a real layer can fix. The
framework itself is the cause only for Nuxt's `send()`, Laravel's chunked body and an unwrapped Next route file.
Next's list and nested-field gaps and Axum's hidden length were read in the code, not run:

- **Next:** `/api/PEOPLE` escaped, because rewrites ignore letter case and the layer did not. A route file without the
  wrapper has no sign-in, limit or conversion.
- **Nuxt:** a reply written with `send()`, or JSON returned as text, goes out unconverted. The first cannot be caught
  around the router. Renaming also reached unrelated nested fields.
- **Laravel:** an encoded old path is not recognised, and a chunked body passes the size limit, which reads only
  `Content-Length` (seen on `php -S`).
- **Go, Next, Angular SSR:** a top-level list (Go, Next) or a nested field (Next, Angular SSR) was not converted.
  Angular SSR also passes compressed JSON through.
- **Axum:** `Location` and nested fields are not converted, and a reply whose length is hidden counts as a stream.

**What the runs taught about the contract**

- **Renaming one way is not enough.** An old caller that sends the new name would be accepted. Either the layer
  refuses it, as in Go, or it renames the field so that the endpoint's own validation does, which works only where
  unknown fields are refused.
- **Framework messages leak new names,** in Axum, Nuxt and Laravel at least, so messages are fixed text.
- **Streams are told apart by content type** in Go, Next and Angular SSR, by unknown length in Axum, and by the returned
  type in Nuxt and Laravel.
- **Some replies reach no layer:** malformed requests refused by the HTTP server, seen in Go, Axum and Angular SSR.
  In Next, a 308 for a trailing or double slash and a 500 for `TRACE` escaped both designs; an empty 400 for an
  unknown method, and a 500 for a malformed `%` escape or a route file that fails to load, escaped only the wrapper.

**Not tested here:** speed beyond one rough Next run and several versions in a chain (both in the next section), a real
load balancer or PHP-FPM, and Django Ninja against these 28 cases.

### The cost of a long chain, run

A throwaway spike on 31/12/2026 measured N-023: what a caller many versions behind costs on a large list. The records
were about 800 bytes each, with a nested address and three nested lines. Chains of 1 to 50 steps cycled through five
kinds of change: a renamed field, a renamed nested field, a rename in every nested line, a changed list value, and two
fields joined or split. **Every step touched every record**, which is harsher than real use, where most versions leave
most endpoints alone.

**Whole requests through Django Ninja 1.8.0** on Python 3.14.11, with the design N-002 chose, through Django's test
client. Median milliseconds, with no database and no network:

| Steps behind          | List of 25 | List of 100 | List of 1,000 | Bulk write of 1,000 |
| --------------------- | ---------- | ----------- | ------------- | ------------------- |
| 0, the newest version | 1.28       | 4.54        | 45.1          | 43.1                |
| 1                     | 1.65       | 5.93        | 59.1          | 55.2                |
| 10                    | 1.70       | 6.15        | 61.8          | 58.0                |
| 50                    | 1.87       | 6.96        | 69.0          | 66.4                |

- **The first step costs the most:** about 30% more on these requests, nearly all of it reading the JSON and
  writing it again. That happens once, however long the chain is.
- **Each further step is small:** about 0.02 ms for 100 records and 0.2 ms for 1,000. Going from 1 step to 50 added 1 ms
  and 10 ms, where the target is 500 ms at p95 in `code/docs/performance/API-AND-MONITORING.md`. These are medians; an independent rerun put p95 for
  1,000 records at 64 to 65 ms with no steps and 87 to 94 ms with 50.

**The steps alone, in the five languages behind the seven frameworks.** Milliseconds for 1,000 records:

| Language           | Read the JSON | Write the JSON | 10 steps | 50 steps |
| ------------------ | ------------- | -------------- | -------- | -------- |
| Python 3.14.11     | 6.5           | 6.7            | 2.0      | 9.0      |
| Node 26.13.0       | 2.6           | 1.1            | 2.3      | 6.2      |
| PHP 8.5.14         | 4.5           | 2.1            | 2.7      | 12.1     |
| Rust, `serde_json` | 4.1           | 1.0            | 2.2      | 9.5      |
| Go 1.27.5          | 14.0          | 5.5            | 1.3      | 5.6      |

- **Writing was timed on unconverted records.** In Node, writing converted ones took 2.9 to 3.0 ms, not 1.1; the others were
  not measured. In Node, PHP and Rust, 50 steps cost more than the reading and writing, and 10 steps less.
- **Merging old steps into one saves little.** In Python, 50 steps merged by hand took 0.7 ms in place of 9.0 ms for
  1,000 records, and 0.07 ms in place of 0.9 ms for 100.
- **Order of work barely matters** up to 1,000 records. At 10,000, taking each record through every step was about a third
  faster in Python than taking each step through every record.
- **Every language gave the same result** for all fifteen chain and list sizes they shared, and Python's chain run
  backwards restored the original.
- **Conversion rewrites numbers, and can damage them.** Node, PHP and Go wrote a price of `5.0` as `5`: the same value in
  different bytes, so a comparison of converted replies must compare values. A whole number above 2^53 **loses digits** in
  Node and in Go's default decoding: `9007199254740993` came back as `9007199254740992`. PHP and Python kept it, and so did
  Go with `Decoder.UseNumber()`.

**Not tested:** a real server under many calls at once, where conversion occupies the worker for the whole time shown;
memory; and whole requests in the other six frameworks.

### MCP tools on FastMCP, run

A throwaway spike on 31/12/2026 tested N-036 on FastMCP 4.2.12 with MCP SDK 2.4.1 and Python 3.14.11. Each design ran on
a real server and was called by FastMCP's own client, once on protocol 2026-07-28 and once on the older handshake. The
old version named the tool `find_people`, its field `full_name` and one error code differently. With conversion off, 2 of
the 20 cases passed.

- **A1:** one middleware inside the limit. **A2:** the same work split in two, the reply half outside the limit and the
  request half inside it, as N-067 has it for `/api/`.
- **B:** FastMCP's per-tool versions, one function for each version, chosen by a middleware from our header or pin.
- **C:** a FastMCP transform that renames tools and wraps each one when it is looked up.
- **D:** a layer around FastMCP that rewrites the JSON messages.

B and C were also given a middleware outside the limit that builds the error reply and converts its code and field names, as
A2's reply half does. D's only builds it.

| Design | 2026-07-28 | Older handshake | What failed or what it costs                                                                                                                                                                      |
| ------ | ---------- | --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| A1     | 18         | 19              | A caller over the limit gets the new error code                                                                                                                                                   |
| **A2** | **19**     | **20**          | Only the header case below                                                                                                                                                                        |
| B      | 19         | 20              | Only the header case, but each old version needs its own function, so handlers no longer know only the newest                                                                                     |
| C      | 19         | 20              | Only the header case, but FastMCP also lists tools at startup, with no request, and the transform must allow it                                                                                   |
| D      | 15         | 16              | It converts before the limit. As built, it also converted before a bad credential was refused, gave version refusals no code and could not read a streamed reply (8 of 20 on the older handshake) |

- **The old tool list came from a frozen copy.** Conversion scripts edit data, not schemas, so they cannot produce an old
  input or output schema. A2, C and D served the recorded list, and it reached the client unchanged. That does not
  show the copy is right, which rests on N-076's gate. A checker confirmed on A2 that a tool the caller lacks the scope for is
  left out and refused.
- **One feature breaks across versions.** FastMCP keeps one server-wide copy of each tool's input schema, replaced
  whenever any caller lists tools, and uses it to check headers taken from arguments (`x-mcp-header`). Where two versions
  of a tool name that header differently, one caller's list makes another caller's correct call fail with a protocol
  error, on 2026-07-28 only. With the feature unused, A2 passed 20 of 20 on both.
- **FastMCP's response cache belongs inside the conversion, for reads only.** Placed outside, one credential used with two
  versions was served the wrong tool list, and a call with no version was answered from the cache. Two credentials with
  different pins were not mixed, because the cache is kept by access token. Inside, versions did not mix, but by default it
  also keeps every tool's result for an hour, so a repeated call never reaches a tool that changes data.
- **Streamed replies made no difference** to A2 on the older handshake. On 2026-07-28 the server did not stream these short
  replies.
- **Thirty mixed callers at once** never received each other's shape in A2, B, C or D.

**Not tested:** an old tool with no counterpart in the newest version, other MCP libraries, resources, prompts, long sessions, background tasks, tools mounted from another
server, and the prepare and carry-out pair in N-054.

## What is not known

- **Rails and plain Django were not run.** Their rows need a spike before they are relied on, the _inferred_ cells
  most of all.
- **Performance** under many calls at once in any stack, and of whole requests in any but Django Ninja (see _The cost
  of a long chain, run_).
- **Nuxt:** a supported way to replace a parsed body or the path. The internal caches in [NU3] are not a public API.
- **Angular SSR:** any OpenAPI support.
- **HTTP servers other than Go's:** the full list of requests they refuse before application code runs. Hyper (Axum)
  and Node (Angular SSR) were seen doing so.
- **JSONata:** how `null` behaves through the transform operator, and whether ports are complete
  or agree with each other.
- **CEL:** whether each language's port supports optional entries and the map extensions.
- **MCP:** whether a PHP server built differently for each request behaves well when sessions are on,
  and whether FastMCP 3.x behaves as its current documentation says.
- **Two Laravel sources disagree** on default middleware priority: the documentation's sample list puts
  route binding before authentication, the 13.50.0 source puts it after [LA1] [LA2]. The source was
  followed.

---

## Sources

All read 30/12/2026. "C7" marks official documentation read through Context7, which serves the
project's default branch unless a version is shown. Nothing here is quoted; facts are re-worded.
Licences are given where they were read.

**Django and Django Ninja**

- [DJ1] Django 6.1 middleware — <https://docs.djangoproject.com/en/6.1/topics/http/middleware/>. Django is BSD three-clause: <https://raw.githubusercontent.com/django/django/6.1.4/LICENSE>
- [DJ2] Django 6.1.4 source — <https://raw.githubusercontent.com/django/django/6.1.4/django/http/request.py>
- [DJ3] Django 6.1.4 source — <https://raw.githubusercontent.com/django/django/6.1.4/django/core/handlers/exception.py>
- [DJ4] C7 `/django/django`, `docs/topics/testing/advanced` and `tools` (default branch, showing 6.2 changes)
- [DJ5] Django 6.1.4 source — <https://raw.githubusercontent.com/django/django/6.1.4/django/http/response.py>
- [NJ1] Ninja 1.8.0 source — <https://raw.githubusercontent.com/vitalik/django-ninja/v1.8.0/ninja/operation.py>. MIT: `LICENSE`, same tag
- [NJ2] Ninja 1.8.0 source — `ninja/params/models.py` and `ninja/parser.py`, same tag
- [NJ3] Ninja 1.8.0 source — `ninja/errors.py`, same tag
- [NJ4] C7 `/vitalik/django-ninja`, `docs/docs/guide/renderers.md` and `errors.md`
- [NJ5] C7 `/vitalik/django-ninja`, `docs/docs/guide/versioning.md`
- [NJ6] Ninja 1.8.0 source — `ninja/testing/client.py`, same tag
- [NJ7] Ninja 1.8.0 documentation — <https://raw.githubusercontent.com/vitalik/django-ninja/v1.8.0/docs/docs/guide/decorators.md>

**Go**

- [GO1] `net/http` — <https://pkg.go.dev/net/http@go1.27.5>. Go is BSD three-clause: <https://raw.githubusercontent.com/golang/go/go1.27.5/LICENSE>
- [GO2] Go 1.27.5 source — <https://raw.githubusercontent.com/golang/go/go1.27.5/src/net/http/server.go>, `findHandler`, `Error`, `NotFound`, `readRequest`, `serve`
- [GO3] `httptest` — <https://pkg.go.dev/net/http/httptest@go1.27.5>
- [GO4] `oapi-codegen` 2.9.0, Apache-2.0 — <https://pkg.go.dev/github.com/oapi-codegen/oapi-codegen/v2> (turns a document into code, not code into a document)
- [GO5] Go 1.27.5 source — `src/net/http/request.go`, same tag, `Request.Body`

**Rust**

- [AX1] Axum 0.8.9 middleware — <https://docs.rs/axum/0.8.9/axum/middleware/index.html>. MIT: <https://crates.io/api/v1/crates/axum/0.8.9>
- [AX2] Axum 0.8.9 example — <https://raw.githubusercontent.com/tokio-rs/axum/axum-v0.8.9/examples/consume-body-in-extractor-or-middleware/src/main.rs>
- [AX3] Axum 0.8.9 source — <https://raw.githubusercontent.com/tokio-rs/axum/axum-v0.8.9/axum/src/routing/mod.rs>, and <https://docs.rs/axum/0.8.9/axum/struct.Router.html>
- [AX4] <https://docs.rs/axum/0.8.9/axum/routing/method_routing/struct.MethodRouter.html>
- [AX5] <https://docs.rs/axum/0.8.9/axum/extract/struct.DefaultBodyLimit.html>
- [AX6] Axum 0.8.9 source — `axum/src/extract/rejection.rs`, same tag
- [AX7] `utoipa-axum` 0.3.0 — <https://docs.rs/utoipa-axum/0.3.0/utoipa_axum/index.html>. MIT or Apache-2.0: <https://crates.io/api/v1/crates/utoipa-axum>
- [AX8] Axum 0.8.9 example — `examples/testing/src/main.rs`, same tag
- [AX9] Axum 0.8.9 source — `axum-core/src/extract/rejection.rs`, same tag

**Next** (16.5.3, MIT per <https://registry.npmjs.org/next/latest>)

- [NX1] <https://nextjs.org/docs/app/api-reference/file-conventions/proxy> (updated 01/12/2026)
- [NX2] <https://nextjs.org/docs/app/api-reference/file-conventions/route> (updated 15/12/2026)
- [NX3] <https://nextjs.org/docs/app/guides/backend-for-frontend> (updated 04/12/2026)
- [NX4] Next 16.5.3 source — <https://raw.githubusercontent.com/vercel/next.js/v16.5.3/packages/next/src/server/route-modules/app-route/helpers/auto-implement-methods.ts>
- [NX5] <https://nextjs.org/docs/app/api-reference/config/next-config-js/proxyClientMaxBodySize> (marked experimental)
- [NX6] <https://nextjs.org/docs/llms.txt> (index for 16.5.3)
- [NX7] Next 16.5.3 documentation — <https://raw.githubusercontent.com/vercel/next.js/v16.5.3/docs/01-app/03-api-reference/03-file-conventions/route-go.mdx> (marked experimental)

**Nuxt and Nitro** (Nuxt 4.7.1 and nitropack 2.14.0, both MIT per the npm registry)

- [NU1] <https://nuxt.com/docs/4.x/directory-structure/server> and `/server/middleware`
- [NU2] Nitro 2.14.0 source — <https://raw.githubusercontent.com/nitrojs/nitro-v2/v2.14.0/src/runtime/internal/app.ts>
- [NU3] h3 1.15.11 source — <https://raw.githubusercontent.com/h3js/h3/v1.15.11/src/utils/body.ts>
- [NU4] h3 1.15.11 source — `src/app.ts`, same tag
- [NU5] h3 1.15.11 source — `src/router.ts` and `src/adapters/node.ts`, same tag
- [NU7] C7 `/nuxt/nuxt`, `docs/3.guide/7.nitro/6.route-meta.md` and `docs/4.api/4.server/3.body.md` (main branch)
- [NU8] <https://nuxt.com/docs/4.x/getting-started/testing>
- [NU9] Nitro v3 plugins — <https://nitro.build/docs/plugins>
- [NU10] Nuxt 4.7.1 source — <https://raw.githubusercontent.com/nuxt/nuxt/v4.7.1/packages/nitro-server/src/runtime/handlers/error.ts> and `src/runtime/utils/error.ts` in the same package
- [NU11] Nuxt 4.7.1 source — `packages/nitro-server/src/index.ts`, same tag, `renderer`, `errorHandler` and `noVueServer`
- [NU12] Nitro 2.14.0 source — <https://raw.githubusercontent.com/nitrojs/nitro-v2/v2.14.0/src/rollup/plugins/handlers.ts>

**Angular SSR and Express** (`@angular/ssr` 22.3.2, MIT per the npm registry)

- [AN1] Angular CLI 22.3.2 source — <https://raw.githubusercontent.com/angular/angular-cli/v22.3.2/packages/schematics/angular/ssr/files/application-builder/server.ts.template>, and <https://angular.dev/guide/ssr>
- [AN2] Angular CLI 22.3.2 source — `packages/schematics/angular/utility/latest-versions/package.json`, same tag
- [EX1] C7 `/websites/expressjs`, body-parser resource page and Express 5 migration guide. The site is CC BY 4.0: <https://raw.githubusercontent.com/expressjs/expressjs.com/main/README.md>
- [EX2] C7 `/websites/expressjs`, overriding the Express API
- [EX3] C7 `/websites/expressjs`, error handling
- [EX4] Express 5.3.0, MIT — <https://registry.npmjs.org/express/latest>
- [EX5] body-parser 2.4.0, MIT — <https://raw.githubusercontent.com/expressjs/body-parser/v2.4.0/README.md>
- [EX6] finalhandler 2.1.0, MIT — <https://raw.githubusercontent.com/pillarjs/finalhandler/v2.1.0/README.md>, used by <https://raw.githubusercontent.com/expressjs/express/v5.3.0/lib/application.js>

**Laravel** (13.50.0, MIT per <https://repo.packagist.org/p2/laravel/framework.json>)

- [LA1] Laravel 13.50.0 source — <https://raw.githubusercontent.com/laravel/framework/v13.50.0/src/Illuminate/Foundation/Http/Kernel.php>, and C7 `/laravel/docs` 13.x `authentication.md`
- [LA2] Laravel 13.50.0 source — `src/Illuminate/Routing/Pipeline.php`, same tag; `Router.php` through C7 `/laravel/framework` 13.x
- [LA3] Laravel 13.50.0 source — `src/Illuminate/Http/Request.php`, same tag
- [LA4] C7 `/laravel/docs` 13.x, `middleware.md`
- [LA5] C7 `/laravel/docs` 13.x, `eloquent-resources.md` and `responses.md`
- [LA6] C7 `/laravel/docs` 13.x, `requests.md` and `middleware.md` (default global stack)
- [LA7] Scramble, MIT — <https://raw.githubusercontent.com/dedoc/scramble/main/composer.json>
- [LA8] C7 `/laravel/docs` 13.x, `http-tests.md`
- [LA9] C7 `/laravel/docs` 13.x, `validation.md`
- [LA10] Laravel 13.50.0 source — `src/Illuminate/Http/Middleware/ValidatePostSize.php`, same tag
- [LA11] Laravel 13.50.0 source — `src/Illuminate/Http/Exceptions/PostTooLargeException.php`, same tag
- [LA12] Laravel 13.50.0 source — `src/Illuminate/Routing/AbstractRouteCollection.php`, same tag

**Rails** (8.1.4.1, MIT per <https://rubygems.org/api/v1/gems/rails.json>)

- [RA1] C7 `/websites/guides_rubyonrails`, sign-up and settings, and security guides
- [RA2] C7 `/websites/guides_rubyonrails`, Action Controller overview, callbacks
- [RA3] C7 `/websites/api_rubyonrails`, `ActionController::Parameters`
- [RA4] Rails 8.1.4.1 source — <https://raw.githubusercontent.com/rails/rails/v8.1.4.1/actionpack/lib/action_dispatch/http/parameters.rb>
- [RA5] C7 `/websites/api_rubyonrails`, `ActionDispatch::Response`
- [RA6] C7 `/websites/api_rubyonrails`, `ActionController::Live`
- [RA7] Rails 8.1.4.1 source — `actionpack/lib/action_dispatch/journey/router.rb`, same tag
- [RA8] Rails 8.1.4.1 source — `middleware/exception_wrapper.rb` and `show_exceptions.rb`, same tag
- [RA9] `rswag-specs` 2.17.0, MIT — <https://rubygems.org/api/v1/gems/rswag-specs.json>
- [RA10] C7 `/rails/rails`, Rails 2.3 release notes and `testing/integration.rb` (main branch)
- [RA11] <https://guides.rubyonrails.org/api_app.html>
- [RA12] C7 `/websites/guides_rubyonrails`, Rails on Rack
- [RA13] Rails 8.1.4.1 source — `actionpack/lib/abstract_controller/callbacks.rb`, same tag as [RA4]

**Conversion formats**

- [F1] RFC 6902 — <https://www.rfc-editor.org/rfc/rfc6902.txt> (IETF Trust terms)
- [F2] RFC 7396 — <https://www.rfc-editor.org/rfc/rfc7396.txt> (IETF Trust terms)
- [F3] C7 `/websites/jsonata`, other operators, processing, programming, predicate and boolean functions
- [F4] C7 `/cel-expr/cel-spec`, `doc/langdef.md`
- [F5] <https://github.com/cel-expr/cel-spec>, Apache-2.0
- [F6] C7 `/cel-expr/cel-go`, `ext/README.md`; optional entries from C7 `/cel-expr/cel-spec`, wiki proposal 246 (a proposal, not the language definition)
- [F7] <https://jmespath.org/specification.html>
- [F8] <https://jmespath.org/libraries.html>
- [F9] <https://docs.jsonata.org/overview.html>
- [F10] JMESPath library licences — <https://api.github.com/search/repositories?q=org:jmespath>; JavaScript from <https://registry.npmjs.org/jmespath/latest>
- [F11] <https://docs.jsonata.org/string-functions>
- [F12] JSONata documentation source, unreleased — <https://raw.githubusercontent.com/jsonata-js/jsonata/master/docs/overview.md>

**Package metadata**

- [P1] <https://pypi.org/pypi/jsonpatch/json>
- [P2] <https://pypi.org/pypi/jsonata-python/json>
- [P3] <https://pypi.org/pypi/cel-python/json>
- [P4] <https://registry.npmjs.org/fast-json-patch/latest>
- [P5] <https://registry.npmjs.org/jsonata/latest>
- [P6] <https://raw.githubusercontent.com/evanphx/json-patch/master/README.md> and `LICENSE`; version from <https://proxy.golang.org/github.com/evanphx/json-patch/v5/@latest>
- [P7] <https://pkg.go.dev/github.com/recolabs/gnata>
- [P8] <https://pkg.go.dev/github.com/cel-expr/cel-go>; version from <https://proxy.golang.org/github.com/cel-expr/cel-go/@latest>
- [P9] <https://crates.io/api/v1/crates/json-patch> and <https://docs.rs/json-patch/6.0.0/json_patch/>
- [P10] <https://crates.io/api/v1/crates/jsonata-rs>
- [P11] <https://crates.io/api/v1/crates/cel>
- [P12] <https://repo.packagist.org/p2/swaggest/json-diff.json> and <https://raw.githubusercontent.com/swaggest/json-diff/master/README.md>
- [P13] <https://rubygems.org/api/v1/gems/hana.json>
- [P14] <https://rubygems.org/api/v1/gems/cel.json>
- [P15] <https://registry.npmjs.org/@usebruno/cli/4.3.0>
- [P16] <https://registry.npmjs.org/@modelcontextprotocol/conformance/latest>
- [P17] <https://registry.npmjs.org/@marcbachmann/cel-js/latest> and <https://registry.npmjs.org/cel-js/latest>
- [P18] <https://repo.packagist.org/p2/jhumanj/jsonata-php.json> and <https://repo.packagist.org/p2/monster-anshu/jsonata-php.json>
- [P19] <https://repo.packagist.org/p2/carthage-software/cel-php.json>
- [P20] <https://rubygems.org/api/v1/gems/jsonata.json>

**Conformance**

- [R1] `code/src/tests/api/` in this repository, including `health/readiness.bru`
- [R2] `code/src/scripts/tests/api.sh`
- [R3] `code/src/tests/template-test.bru`
- [C1] <https://raw.githubusercontent.com/json-patch/json-patch-tests/master/README.md>
- [C2] C7 `/orange-opensource/hurl`
- [C3] C7 `/schemathesis/schemathesis`, CLI and checks references, and <https://raw.githubusercontent.com/schemathesis/schemathesis/master/LICENSE>
- [C4] C7 `/websites/pact_io`, and <https://raw.githubusercontent.com/pact-foundation/pact-reference/master/rust/pact_verifier_cli/Cargo.toml>
- [C5] C7 `/modelcontextprotocol/conformance`, README and `SDK_INTEGRATION.md`
- [C6] <https://crates.io/api/v1/crates/hurl>

**MCP SDKs**

- [M1] <https://modelcontextprotocol.io/docs/2026-07-28/sdk>
- [M2] C7 `/modelcontextprotocol/python-sdk`, `docs/advanced/middleware.md`, `server/context.py`, `mcpserver/context.py`
- [M3] <https://raw.githubusercontent.com/modelcontextprotocol/python-sdk/v2.4.1/pyproject.toml>
- [M4] C7 `/modelcontextprotocol/typescript-sdk`, `docs/serving/http.md`, `createMcpHandler.ts`, `protocol-ctx.md`
- [M5] <https://registry.npmjs.org/@modelcontextprotocol/server/latest>
- [M6] C7 `/modelcontextprotocol/go-sdk`, `mcp/streamable.go`, `mcp/shared.go`, `examples/server/proxy`
- [M7] <https://pkg.go.dev/github.com/modelcontextprotocol/go-sdk@v1.9.1/mcp> and its parent page
- [M8] `rmcp` 3.17.1 source — <https://raw.githubusercontent.com/modelcontextprotocol/rust-sdk/rmcp-v3.17.1/crates/rmcp/src/transport/streamable_http_server/tower.rs> and `crates/rmcp/src/service.rs`, same tag
- [M9] C7 `/modelcontextprotocol/rust-sdk`, `service.rs` and `sampling_stdio.rs`
- [M10] <https://crates.io/api/v1/crates/rmcp>
- [M11] C7 `/modelcontextprotocol/php-sdk`, `RequestContext.php`, `StreamableHttpTransport.php`, `custom-handlers.md`
- [M12] <https://repo.packagist.org/p2/mcp/sdk.json>
- [M13] C7 `/modelcontextprotocol/ruby-sdk`, `transports.md` and `server-context.md`
- [M14] <https://rubygems.org/api/v1/gems/mcp.json>
- [M15] C7 `/modelcontextprotocol/csharp-sdk`, `stateless.md` and `httpcontext.md`
- [M16] C7 `/modelcontextprotocol/java-sdk`, `docs/server.md`
- [M17] Swift SDK 1.0.0 source — <https://raw.githubusercontent.com/modelcontextprotocol/swift-sdk/1.0.0/Sources/MCP/Server/HandlerContext.swift>
- [M18] <https://raw.githubusercontent.com/modelcontextprotocol/swift-sdk/main/Sources/MCP/Server/Tools.swift>
- [M19] Kotlin SDK 0.17.1 source — <https://raw.githubusercontent.com/modelcontextprotocol/kotlin-sdk/0.17.1/kotlin-sdk-server/src/commonMain/kotlin/io/modelcontextprotocol/kotlin/sdk/server/KtorServer.kt>
- [M20] PHP SDK 0.10.0 source — <https://raw.githubusercontent.com/modelcontextprotocol/php-sdk/v0.10.0/src/Server/Transport/StreamableHttpTransport.php>
- [M21] PHP SDK 0.10.0 source — `src/Schema/JsonRpc/Request.php` and `src/Server/Handler/Request/ListToolsHandler.php`, same tag
- [M22] `LICENSE` in each repository — <https://raw.githubusercontent.com/modelcontextprotocol/php-sdk/v0.10.0/LICENSE>, <https://raw.githubusercontent.com/modelcontextprotocol/csharp-sdk/main/LICENSE>, <https://raw.githubusercontent.com/modelcontextprotocol/swift-sdk/1.0.0/LICENSE> and <https://raw.githubusercontent.com/modelcontextprotocol/kotlin-sdk/0.17.1/LICENSE>
- [M23] C7 `/modelcontextprotocol/csharp-sdk`, `RequestParams.cs`
- [M24] C7 `/modelcontextprotocol/java-sdk`, `McpSchema.java`, `McpRequestContext.java` and `docs/server-modern.md`
- [M25] <https://raw.githubusercontent.com/modelcontextprotocol/java-sdk/main/LICENSE>
- [M26] Kotlin SDK 0.17.1 source — `kotlin-sdk-core/src/commonMain/kotlin/io/modelcontextprotocol/kotlin/sdk/shared/Protocol.kt`, same tag, `RequestHandlerExtra`
- [M27] PHP SDK 0.10.0 documentation — <https://raw.githubusercontent.com/modelcontextprotocol/php-sdk/v0.10.0/docs/run/framework-integration.md>
- [FM1] <https://pypi.org/pypi/fastmcp/json>
- [FM2] <https://raw.githubusercontent.com/prefecthq/fastmcp/main/docs/servers/versioning.mdx>
- [FM3] <https://raw.githubusercontent.com/prefecthq/fastmcp/main/docs/servers/middleware.mdx>
- [FM4] C7 `/prefecthq/fastmcp`, `docs/servers/dependency-injection.mdx` and `fastmcp/server/dependencies.py`

## Feeds

`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` — N-002, N-003, N-004, N-005, N-006,
N-007, N-009, N-010, N-015, N-020, N-022, N-032, N-035, N-036, N-040 and N-041, as set out in
Section 9. The runs of 31/12/2026 settled N-002 and N-067 there. Date: 30/12/2026, runs 31/12/2026.
