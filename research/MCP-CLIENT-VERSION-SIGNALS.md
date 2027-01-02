# MCP client version signals — what a real client can send, and which keep an old tool list

**Written**: 30/12/2026 · **Driver**: research node N-034 on
`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` · **Feeds**: that map's N-035 and
N-036, with facts bearing on N-033 and N-038

Every source was read on 30/12/2026. In the tables, **not stated** means the sources read do not say;
it does not mean no. **Inferred** marks a conclusion of this note, not of a source.

## Question

What can real MCP clients send that could carry an API version, and does any client keep an old tool
list?

## Verdict

**Two signals reach every client read: the server URL and the credential.** Each client is given a URL by
its user or developer, so a path or query string could name a version. A credential identifies a caller but
does not let the caller state a version.

**A fixed custom header is the widest signal that states a version outside the URL, but it is not
universal.** The **Claude API MCP connector** has no field for one. **ChatGPT's** custom-server form offers
none; OpenAI's plugin package format describes a named custom header for a credential, but not for public
submissions, and does not say which ChatGPT surfaces send it. **claude.ai and Claude Desktop send only
header names Anthropic has approved**, so `API-Version` is refused there until it is. OAuth does not rule a
header out: most clients document both.

**No end-user app read documents a way for its user to set request `_meta`.** Code built on an SDK can.
That matters to any server that reads a version from `_meta`, as FastMCP, one Python server library, does
for its per-tool versions.

**Yes, several clients keep an old tool list.** claude.ai can hold one for hours: its documentation gives
about two in one place and about six in another. ChatGPT can freeze a workspace server's list until an admin
refreshes it, and keeps a published plugin's approved tool details while a change is held. The Claude API
and the OpenAI Responses API reuse a recorded list for as long as the developer sends it back. Codex, the
VS Code editor client, Cursor, both SDKs and (when switched on) Claude Code cache too. **A server must
therefore expect calls shaped by a list it no longer serves.**

**The protocol has changed underneath this question.** The current revision, **2026-07-28**, has no
sessions and no `initialize`. A version declared once at connection has nowhere to live on it, and
has to travel on each request.

---

## 1. The specification

The current revision is **2026-07-28** ([Versioning][spec-ver], _Revisions_). The draft after it lists
only small changes and brings back neither sessions nor `initialize` ([draft changelog][spec-draft]).

| Subject                           | What the current revision says                                                                                                                                                                                                                                                                                                                                                                                    | Source                                                                |
| --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Sessions and `initialize`         | Both removed. Each request carries its own protocol version and client capabilities                                                                                                                                                                                                                                                                                                                               | [Key Changes][spec-log], major 1 and 2                                |
| `MCP-Protocol-Version`            | Required on every POST, and must equal the value in `_meta`; a mismatch is a `400`. It names the **protocol** revision                                                                                                                                                                                                                                                                                            | [Streamable HTTP][spec-http], _Protocol Version Header_               |
| Other headers                     | `Mcp-Method` is required, and `Mcp-Name` on tool calls. The page defines no header for an application's own version, and none of its rejection rules covers an unknown extra header                                                                                                                                                                                                                               | same, _Standard Request Headers_, _Server Validation_                 |
| Header taken from a tool argument | A server may mark a parameter with `x-mcp-header`; clients must then copy its value into `Mcp-Param-{name}`. It covers `tools/call` only, and the value is an ordinary call argument                                                                                                                                                                                                                              | same, _Custom Headers from Tool Parameters_                           |
| `clientInfo`                      | Moved to `_meta`; should be sent on each request. Self-reported, and **should not be used to change behaviour**                                                                                                                                                                                                                                                                                                   | [Overview][spec-base], _`_meta`_                                      |
| `_meta` keys                      | An optional prefix and a name. Reverse-DNS prefixes are advised. A prefix whose second label is `modelcontextprotocol` or `mcp` is reserved, so `com.example/api-version` is allowed                                                                                                                                                                                                                              | same                                                                  |
| `tools/list`                      | Must not vary by connection or as a side effect of another request. It **may vary by the authorisation presented**, because that is per-request input. Varying it by another header or by `_meta` is **not addressed**                                                                                                                                                                                            | [Tools][spec-tools], _Capabilities_                                   |
| Caching                           | `tools/list` must carry `ttlMs` and `cacheScope`. The cache key is the method and the parameters that affect the result. `private` entries are kept apart by authorisation context. A `public` entry may be stored and served to **any** user, even across access tokens and even from an authenticated endpoint, so it suits only a list that is identical for everyone; a list that varies by user is `private` | [Caching][spec-cache], _Cache Scope Field_, _Security Considerations_ |
| `list_changed`                    | Sent only on a `subscriptions/listen` stream the client opened; it makes a cached list stale at once                                                                                                                                                                                                                                                                                                              | [Tools][spec-tools]; [Caching][spec-cache]                            |
| Versions of a tool or server      | The listed fields of a tool include **no version**. The server's own version travels in `serverInfo`, which is for display and logging                                                                                                                                                                                                                                                                            | [Tools][spec-tools], _Tool_; [Overview][spec-base]                    |

**Inferred:** the cache rules do not mention HTTP headers or the server's URL. If one credential asks for the tool list
under two header values, the spec does not oblige a cache to keep the two apart. `private` does not
help, because it separates credentials, not headers. A list that varies by credential must not be `public`.

**Older revisions still matter.** From 2025-03-26 to 2025-11-25 a server could issue `Mcp-Session-Id`,
and the client opened with `initialize`. `MCP-Protocol-Version` arrived in 2025-06-18
([Streamable HTTP][spec-http], _Protocol Version Header_, _Earlier Streamable HTTP Revisions_).
The VS Code 1.151.1 editor client and Zed 1.33.0 both name 2025-11-25 as their latest revision
([VS Code][vsc-proto], [Zed][zed-types]), so a server meets both kinds of client today.

---

## 2. What each client can send

**Every client below also takes a server URL**, so it is not a column. Where each says so: Claude Code
([docs][cc-mcp]), claude.ai and Claude Desktop ([docs][cl-add]), the Claude API ([docs][api-conn]), Codex
([docs][cx-docs]), ChatGPT ([docs][gpt-add]), the Responses API ([SDK][oai-sdk]), Cursor
([docs][cur-docs]), both VS Code clients ([docs][vsc-docs]), Zed ([docs][zed-docs]), Gemini CLI
([docs][gem-docs]), the Python SDK ([source][py-http]) and the TypeScript SDK ([source][ts-url]). ChatGPT
and the Responses API can use an OpenAI tunnel instead of a URL.

| Client                                                                                                  | Static custom header                                                                                                                                                                                                                                                                                                                                                                      | Header together with OAuth                                                                                                                                    | User or developer sets `_meta`                                                                                      |
| ------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| Claude Code (docs current to v2.1.330 or later)                                                         | **Yes**: `--header`, `headers`, or a `headersHelper` command ([docs][cc-mcp])                                                                                                                                                                                                                                                                                                             | **Yes**, provided the header is not `Authorization` ([docs][cc-mcp], the proxy's header)                                                                      | Not stated                                                                                                          |
| claude.ai connectors                                                                                    | **Yes, approved names only**: up to four, fixed when the connector is added ([docs][cl-add])                                                                                                                                                                                                                                                                                              | **Yes** ([docs][cl-add], _Authenticate with request headers_)                                                                                                 | Not stated                                                                                                          |
| Claude Desktop                                                                                          | **As claude.ai** for remote connectors, which share its infrastructure ([docs][cl-auth]). The third-party-inference build also takes `headers` on a managed server ([docs][cl-3p])                                                                                                                                                                                                        | **As claude.ai** ([docs][cl-add])                                                                                                                             | Not stated                                                                                                          |
| Claude API MCP connector                                                                                | **No field**: the server entry has `type`, `url`, `name` and `authorization_token` only ([docs][api-conn], _Field descriptions_)                                                                                                                                                                                                                                                          | **No field** ([docs][api-conn])                                                                                                                               | **No field** ([docs][api-conn])                                                                                     |
| OpenAI Codex CLI 0.180.0                                                                                | **Yes**: `http_headers`, `env_http_headers`, `http_headers_helper` ([docs][cx-docs])                                                                                                                                                                                                                                                                                                      | **Yes**: OAuth takes over only a helper's `Authorization` ([docs][cx-docs])                                                                                   | **No setting** in the server configuration type ([source][cx-conf]); Codex adds keys of its own ([source][cx-meta]) |
| ChatGPT                                                                                                 | **Custom-server form: none offered**; the choices are OAuth, no authentication, or a mix ([docs][gpt-add]). **Packaged plugin: one named header for a credential** (`api_key` with `custom_header`), not in public submissions ([docs][gpt-pkg], _Fixed bearer tokens and API keys_), which also refuse a non-empty `headers` ([docs][gpt-sub]). Which surfaces send either is not stated | **Form: none offered** ([docs][gpt-add]). **Package:** the `auth` block takes one type, so its credential header is an alternative to OAuth ([docs][gpt-pkg]) | Not stated for users. ChatGPT sends its own keys, such as `openai/session` and `openai/subject` ([docs][gpt-ref])   |
| OpenAI Responses API, `mcp` tool                                                                        | **Yes**: `headers` ([SDK 3.77.0][oai-sdk])                                                                                                                                                                                                                                                                                                                                                | **Yes**: `authorization` and `headers` are separate fields ([SDK][oai-sdk])                                                                                   | **No field** ([SDK][oai-sdk])                                                                                       |
| Cursor                                                                                                  | **Yes**: `headers` in `mcp.json` ([docs][cur-docs])                                                                                                                                                                                                                                                                                                                                       | **Yes, by a forum reply only**: it advises a dummy header and says a server with sign-in may ask again ([forum][cur-forum])                                   | Not stated                                                                                                          |
| VS Code, Copilot harness                                                                                | **Yes**: `headers` in the portable `mcpServers` format ([docs][vsc-docs], _Portable configuration_)                                                                                                                                                                                                                                                                                       | **Both documented** for one remote server: `headers` and `oauthClientId` ([docs][vsc-docs]). Whether both are sent together is not stated                     | Not stated                                                                                                          |
| VS Code 1.151.1, editor client (Local harness: deprecated, removal due February 2027, [docs][vsc-docs]) | **Yes**: `headers` ([docs][vsc-docs])                                                                                                                                                                                                                                                                                                                                                     | **Yes**: the token is added to the configured headers ([source][vsc-http])                                                                                    | Not stated for users. The host merges in keys such as `vscode.conversationId` ([source][vsc-call])                  |
| Zed 1.33.0                                                                                              | **Yes**: `headers` ([docs][zed-docs])                                                                                                                                                                                                                                                                                                                                                     | **Yes**: static headers, then the token ([source][zed-http])                                                                                                  | **No**: tool calls are sent with `meta: None` ([source][zed-reg])                                                   |
| Gemini CLI 0.74.1                                                                                       | **Yes**: `headers` ([docs][gem-docs])                                                                                                                                                                                                                                                                                                                                                     | **Yes**: headers and the OAuth provider are passed together ([source][gem-src], 2528-2567)                                                                    | **No**: only a progress token is sent ([source][gem-src], 1611-1617)                                                |
| Python SDK 2.4.1                                                                                        | **Yes**: supply an HTTP client carrying it ([source][py-http])                                                                                                                                                                                                                                                                                                                            | **Yes**: the same HTTP client carries both ([source][py-http])                                                                                                | **Yes**: `meta=` on `call_tool` and `list_tools` ([source][py-client])                                              |
| TypeScript SDK 2.6.0                                                                                    | **Yes**: `requestInit.headers` ([source][ts-http])                                                                                                                                                                                                                                                                                                                                        | **Yes**: only `Authorization`, the session and the protocol version are overwritten ([source][ts-http])                                                       | **Yes**: the caller passes the request `params` ([source][ts-client], 2567 and 2774)                                |

- OpenAI's separate Agents API also takes `transport.headers`, and other headers can accompany stored
  credentials ([MCP connections][oai-agents], _Add authentication_).
- claude.ai refuses to save a header name that is not approved, and approval means asking Anthropic.
  Changing a header means removing the connector and adding it again. On Team and Enterprise plans
  one value serves the whole organisation ([docs][cl-add]).
- **A changed URL has a cost too.** claude.ai needs the connector removed and added again
  ([docs][cl-add]); a published ChatGPT plugin needs a staged update ([docs][gpt-sub]).
- **Claude Code treats a different path or query string as a different server** ([docs][cc-mcp]). The
  Python SDK's cache and Codex's cache both include the URL in their key ([source][py-cfg];
  [source][cx-cache]).
- **VS Code's documentation recommends the Copilot harness for new set-ups.** It runs on a runtime shared
  with GitHub Copilot CLI ([docs][vsc-harness]).

## 3. Who keeps an old tool list

| Client                                                | Acts on `list_changed`                                                                                                                                                                                                                                                                             | Caches, pins or snapshots                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| ----------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Claude Code                                           | **Yes**. If its stream keeps closing, it can wait about six hours to retry, or stop, and it keeps the last list meanwhile ([docs][cc-mcp], _Dynamic tool updates_)                                                                                                                                 | **Yes, when enabled**: a cache kept between sessions, off by default unless a rollout enabled it. Refreshed in the background after 15 minutes, discarded after 4 hours by default ([env vars][cc-env])                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| claude.ai connectors                                  | Not stated                                                                                                                                                                                                                                                                                         | **Yes, with two published figures**: an account's `tools/list` can be kept for up to about **six hours** ([docs][cl-files], _Test in Claude Code_), while a changed MCP App entry point, which is part of that list, can take up to about **two hours** to appear ([docs][cl-entry]). Neither page explains the difference. A user can choose **Refresh tools list** for their own account ([docs][cl-entry])                                                                                                                                                                                                                                                   |
| Claude Desktop                                        | Not stated                                                                                                                                                                                                                                                                                         | **As claude.ai** for the same connectors (inferred from the shared infrastructure, [docs][cl-auth])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Claude API MCP connector                              | Not stated                                                                                                                                                                                                                                                                                         | **Yes, a pin**: with the 2026-09-15 or 2026-11-21 beta header, a recorded list is reused through the conversation, or a copied list is sent as `tools`. The server is then not asked ([docs][api-conn], _Pin an MCP server's tool list_)                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Codex CLI 0.180.0                                     | **Off by default**: the feature is marked under development ([source][cx-feat])                                                                                                                                                                                                                    | **Yes**: in memory for 30 minutes. Not used for OAuth servers or a headers helper. The headers are part of the key ([source][cx-cache])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| ChatGPT                                               | Not stated                                                                                                                                                                                                                                                                                         | **Yes, in two ways. Workspace custom servers:** with dynamic tools off, a shared snapshot is used until an admin updates it, and a call can fail once the server no longer matches ([help][gpt-help], FAQ). With them on, the default for new workspace plugins, each connection discovers its own, and an admin's **Refresh** makes connections fetch again at next use ([docs][gpt-admin]). **Published plugins:** OpenAI scans the server daily; changes go live after automated checks, a new tool stays unavailable until approved, and an existing tool keeps its approved metadata while its update is held ([docs][gpt-sub], _Manage MCP tool updates_) |
| OpenAI Responses API                                  | Not stated                                                                                                                                                                                                                                                                                         | **Yes**: no new fetch while the `mcp_list_tools` item stays in the context, which OpenAI recommends ([docs][oai-mcp])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Cursor                                                | **Yes, by a forum reply only**: "should" reload ([forum][cur-forum])                                                                                                                                                                                                                               | **Yes, by a forum reply only** (15/10/2026): reused across reconnects until Cursor is fully quit or the server entry changes ([forum][cur-forum])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| VS Code, Copilot harness                              | Not stated                                                                                                                                                                                                                                                                                         | **Local servers, yes (inferred from the runtime shared with Copilot CLI, [docs][vsc-harness])**: Copilot CLI saves a snapshot of each local server's tool list for start-up, then replaces it once live discovery finishes. **Remote servers: not stated**; the setting that turns it off is listed for local servers only ([docs][cop-ref], _Tool snapshot caching_). The editor's cache-clearing command clears only the editor's own lists and does not reset a Copilot runtime connection ([docs][vsc-docs]); its effect on the saved snapshot is not stated                                                                                                |
| VS Code 1.151.1, editor client (deprecated, as above) | **Yes** ([source][vsc-call], 1185-1188)                                                                                                                                                                                                                                                            | **Yes**: stored on disk to show tools before the server starts ([source][vsc-call], 112-133 and 400-430). For a server in a configuration file, a changed launch definition, URL and headers included, marks it outdated ([source][vsc-nonce]; [hash][vsc-hash]). For one supplied by an extension, only the version the extension declares does ([source][vsc-ext]). A command clears it ([docs][vsc-docs])                                                                                                                                                                                                                                                    |
| Zed 1.33.0                                            | **Yes** ([docs][zed-docs])                                                                                                                                                                                                                                                                         | **In memory only**: loaded when the server starts running, reloaded on `list_changed`, dropped when it stops. No expiry in that file ([source][zed-list])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Gemini CLI 0.74.1                                     | **Yes**, even if the server did not declare it ([source][gem-src], 415-435)                                                                                                                                                                                                                        | **No stored cache in the client file read**: tools are registered at discovery and refreshed on `list_changed` ([docs][gem-docs]; [source][gem-src])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Python SDK 2.4.1                                      | **Yes, if the message arrives**: drops the cached entry and passes the message on ([source][py-client], 203-217). On 2026-07-28 it arrives only if the application calls `listen()` ([source][py-client], 861-892)                                                                                 | **Yes, by default on 2026-07-28**: honours `ttlMs`, capped at 24 hours; no hint means no caching. A call carrying `meta` always reaches the server ([source][py-client], 428-440; [caching][py-cache]). With `auth=` and no partition set, only `public` results are kept, and adding middleware turns the default cache off ([source][py-cfg], 524-536)                                                                                                                                                                                                                                                                                                        |
| TypeScript SDK 2.6.0                                  | **Yes, if the message arrives**: drops the cached entry; an application handler is optional ([source][ts-client], 2386-2416). On 2026-07-28 it arrives only if the application sets the `listChanged` option, which opens the stream, or calls `listen()` ([source][ts-client], 318 and 1288-1347) | **Yes, by default**: honours `ttlMs`, capped at 24 hours; no hint means no reuse ([source][ts-client], 1888-1903; [cache][ts-cache])                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |

**Inferred:** on 2026-07-28, an SDK application that has not opted in to notifications keeps a cached list
until its `ttlMs` runs out, whatever the server does. On older connections the message comes unasked.

---

## 4. The server side: one library's facts, FastMCP 4.2.12

**This section covers one Python server library and is not a model for the others.** Per-tool versions,
`_meta.fastmcp.version`, `VersionFilter` and the hook names below are FastMCP's own; none is in the MCP
specification. FastMCP is not one of the ten official MCP SDKs. Their server side
(headers, `_meta` and a list that varies per request) is covered in
`research/API-VERSION-CONVERSION-BY-FRAMEWORK.md`, _(e) MCP server libraries_.

**4.2.12 is the current release**, uploaded 28/12/2026 ([PyPI][fm-pypi]).

- **Headers.** `get_http_headers()` works in tools and in middleware, and returns an empty dictionary
  when there is no HTTP request. It hides credential headers unless asked, and an `API-Version`
  header is not among those it strips ([dependencies.py][fm-deps], 648-710).
- **`_meta`.** `ctx.request_context.meta` is a plain dictionary in tools, resources and prompts. On
  2026-07-28 connections it includes the protocol's own keys ([Context][fm-ctx], _Client Metadata_).
- **`_meta` in middleware.** A hook reaches the same dictionary through
  `context.fastmcp_context.request_context.meta`. The 4.2.12 source binds that context before any hook
  runs, `on_list_tools` and `on_call_tool` included ([low_level.py][fm-low]; [mcp_operations.py][fm-ops],
  187). The documentation still tells middleware to check first, because `request_context` can be `None`
  in `on_request` before the handshake completes, and `meta` is `None` when the client sent none
  ([Context][fm-ctx], _Request Context Availability_). Over HTTP, headers can be read either way. The
  `on_list_tools` message itself carries no `_meta`, so it must come from the context
  ([server.py][fm-srv]).
- **`initialize` hook.** `on_initialize` runs only for older clients; current ones use `on_discover`
  ([Middleware][fm-mw]). **Inferred:** a version read only in `on_initialize` would miss current clients.
- **Per-tool versions.** One function is registered per version under one name. The highest version is
  listed and run by default ([Versioning][fm-ver]).
- **How a client picks one.** By `_meta.fastmcp.version` on the call, which the FastMCP client sets
  from `version=`. A version that does not exist is an error, and an unversioned tool matches any
  request ([Versioning][fm-ver], _Requesting Specific Versions_). The version is read from `_meta`
  alone, never a header ([dependencies.py][fm-deps], 158-167).
- **The list ignores that choice.** `tools/list` always reduces to the highest visible version
  ([mcp_operations.py][fm-ops], 181-192). It adds the available versions in `meta.fastmcp.versions`
  but gives the schema of the highest only ([Versioning][fm-ver], _Version Discovery_). That step
  runs after the `on_list_tools` hook, which receives every version ([server.py][fm-srv]), so,
  **inferred**, middleware could remove newer versions first.
- **An older list** is offered through `VersionFilter`, whose range is fixed when the server is built.
  The documented pattern is one server per version range over shared components, so the client picks a
  version by the server it connects to ([Versioning][fm-ver], _Versioned API Surfaces_).
- **Dates sort correctly**: strings that are not Python-style versions compare alphabetically, which
  the docs say suits ISO dates ([Versioning][fm-ver], _Version Comparison_).
- **A trap in its cache.** The response-caching middleware keys on the method, arguments, requested
  component version and token, but **not on custom headers**. The docs say to disable it for tools whose
  results depend on one ([Middleware][fm-mw], note in the caching section).
- **Cache hints.** `cache_ttl` and `cache_scope` apply to the whole server, so `tools/list` cannot be
  given its own value there ([Server][fm-server]).

---

## 5. Which signal works for which client

Facts only. N-035 chooses.

| Signal                                      | Usable by                                                                                                                                                           | Not usable by, or unknown                                                                                                                                                                                                               |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Server URL** (path or query string)       | Every client read; each is given a URL. Two URLs are two servers to a client (stated by Claude Code, **inferred** for the rest), so each can have its own tool list | Whether each client keeps a query string intact was not tested. Changing it means editing the server entry, or adding the server again                                                                                                  |
| **Custom request header**                   | Claude Code, Codex, Responses API, Cursor, both VS Code clients, Zed, Gemini CLI, both SDKs. claude.ai and Claude Desktop once the name is approved                 | Claude API connector: no field. ChatGPT: none in the custom-server form; a packaged plugin can name one header for a credential outside public submissions, and ChatGPT on the web is unconfirmed                                       |
| **Request `_meta`**                         | Both SDKs, and any application built on them                                                                                                                        | No setting documented or found in any end-user app read; no field in either vendor API                                                                                                                                                  |
| **`_meta.fastmcp.version`**                 | FastMCP servers only: sent by the FastMCP client, or by SDK code that sets the key by hand                                                                          | As `_meta`, and any server not built on FastMCP. It selects a call, never the list                                                                                                                                                      |
| **The credential** (API key or token)       | Every client read can send one: each accepts OAuth or a bearer token. The spec allows the tool list to vary by it, and such a list must be marked `private`         | It identifies a caller; no client lets the user state a version through it. ChatGPT's custom-server form and public plugins offer no API key, so there it is an OAuth token; a packaged plugin outside public submissions can use a key |
| **`clientInfo`**                            | Sent by clients in general                                                                                                                                          | The spec says not to change behaviour on it, and it names the client, not the API version                                                                                                                                               |
| **`MCP-Protocol-Version`**                  | All clients on 2025-06-18 or later                                                                                                                                  | Names the protocol revision. It must match `_meta`, so it cannot carry another value                                                                                                                                                    |
| **Session state from `initialize`**         | Only clients still on 2025-11-25 or earlier                                                                                                                         | Gone from the current revision                                                                                                                                                                                                          |
| **`Mcp-Param-{name}` from a tool argument** | Clients conforming to 2026-07-28                                                                                                                                    | Older clients; `tools/list` for everyone                                                                                                                                                                                                |

**The URL row and the map.** Decision 2 on the map settles plain `/api/` URLs with no `/v1/`. It does not
mention `/mcp/`. Whether it also rules out a version in the `/mcp/` URL is for N-035.

## What is not known

- Whether Anthropic would approve `API-Version` as a header name, or how long that takes.
- Whether ChatGPT on the web sends a packaged plugin's credential header, or its `headers`.
- Which of claude.ai's two figures, about two hours or about six, applies to a changed tool.
- Whether claude.ai's kept copy honours `ttlMs` or `cacheScope`, and whether it differs by header.
- How Claude Code, claude.ai, ChatGPT, Cursor and the Copilot harness treat `ttlMs`: no page read says.
- Whether ChatGPT, claude.ai, the Copilot harness or the vendor APIs act on `list_changed`.
- Cursor's cache, `list_changed` and header-with-OAuth cells rest on one forum reply. It is written as
  from the vendor, but the raw text read carries no staff label. The product documentation is silent.
- The Copilot harness beyond its documentation: its source was not read. Whether it saves a remote
  server's tool list, and what it puts in `_meta`, is not stated.
- **Nothing here was tested against a live client.** Cells citing source code describe that release only.

## Sources

Wording here is this note's own; nothing is quoted beyond field names and single words. Web pages were
read through `scrapling`. Release source was read as text from the public repository at the tag named, and
nothing was installed or run. FastMCP's versioning and context pages were also checked through `context7`.

| Source                                                                             | Version or date                                        | Licence                                                                                              |
| ---------------------------------------------------------------------------------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------------------------- |
| MCP specification and docs, modelcontextprotocol.io                                | 2026-07-28, and the draft                              | Specification moving from MIT to Apache-2.0, and part of it still MIT; other documentation CC BY 4.0 |
| FastMCP, PrefectHQ/fastmcp                                                         | 4.2.12                                                 | Apache-2.0                                                                                           |
| MCP Python SDK                                                                     | 2.4.1                                                  | MIT                                                                                                  |
| MCP TypeScript SDK                                                                 | 2.6.0                                                  | Moving from MIT to Apache-2.0, and part of it still MIT                                              |
| OpenAI Codex                                                                       | 0.180.0                                                | Apache-2.0                                                                                           |
| OpenAI Python SDK, for the Responses API types                                     | 3.77.0                                                 | Apache-2.0                                                                                           |
| Gemini CLI                                                                         | 0.74.1                                                 | Apache-2.0                                                                                           |
| VS Code                                                                            | 1.151.1                                                | MIT                                                                                                  |
| VS Code documentation                                                              | Pages dated 15/12/2026                                 | CC BY 3.0 US; code samples MIT                                                                       |
| GitHub Copilot CLI documentation                                                   | Undated                                                | CC BY 4.0; code MIT                                                                                  |
| Zed                                                                                | 1.33.0                                                 | The `context_server` and `agent` crates are GPL-3.0-or-later; read for facts only                    |
| Claude Code, claude.com and Claude Platform docs                                   | Undated pages                                          | No licence seen                                                                                      |
| OpenAI developer, ChatGPT and Help Center docs                                     | Undated; the Help article says updated 14 days earlier | No licence seen                                                                                      |
| Cursor docs, now served from docs.grok.com under the name Grok Build; Cursor forum | Undated; forum reply 15/10/2026                        | No licence seen                                                                                      |

## Feeds

- **Map:** `project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`
- **N-035** (how an MCP client declares a version): sections 1, 2, 3 and 5.
- **N-036** (the conversion adapter): section 4, and the kept tool lists in section 3.
- **N-033** (FastMCP guidance to 4.x, that library only): the current release is 4.2.12, and the `initialize` hook no longer
  sees every client.
- **N-038** (measuring old versions): a cached or pinned list means a client can go on calling an old
  shape without asking for the list again.

[spec-ver]: https://modelcontextprotocol.io/docs/2026-07-28/learn/versioning.md
[spec-draft]: https://modelcontextprotocol.io/specification/draft/changelog.md
[spec-log]: https://modelcontextprotocol.io/specification/2026-07-28/changelog.md
[spec-http]: https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http.md
[spec-base]: https://modelcontextprotocol.io/specification/2026-07-28/basic/index.md
[spec-tools]: https://modelcontextprotocol.io/specification/2026-07-28/server/tools.md
[spec-cache]: https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/caching.md
[cc-mcp]: https://code.claude.com/docs/en/mcp.md
[cc-env]: https://code.claude.com/docs/en/env-vars
[cl-add]: https://claude.com/docs/connectors/custom/add-unlisted.md
[cl-auth]: https://claude.com/docs/connectors/building/authentication.md
[cl-files]: https://claude.com/docs/connectors/building/files.md
[cl-entry]: https://claude.com/docs/connectors/building/mcp-apps/entry-points.md
[cl-3p]: https://claude.com/docs/third-party/claude-desktop/managed-mcp-servers.md
[api-conn]: https://platform.claude.com/docs/en/agents-and-tools/mcp-connector.md
[cx-docs]: https://learn.chatgpt.com/docs/extend/mcp.md
[cx-conf]: https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/config/src/mcp_types.rs#L232-L320
[cx-meta]: https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/core/src/mcp_tool_call.rs#L706-L786
[cx-feat]: https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/features/src/lib.rs#L2128-L2134
[cx-cache]: https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/codex-mcp/src/tool_catalog_cache.rs#L34-L415
[gpt-add]: https://developers.openai.com/api/docs/guides/custom-mcp-server
[gpt-ref]: https://developers.openai.com/plugins/reference
[gpt-pkg]: https://developers.openai.com/plugins/build/plugins.md
[gpt-sub]: https://developers.openai.com/plugins/deploy/submission.md
[gpt-help]: https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-apps-in-chatgpt
[gpt-admin]: https://learn.chatgpt.com/docs/enterprise/apps-and-connectors.md
[oai-sdk]: https://github.com/openai/openai-python/blob/v3.77.0/src/openai/types/responses/tool_param.py#L119-L201
[oai-mcp]: https://developers.openai.com/api/docs/guides/tools-connectors-mcp.md
[oai-agents]: https://developers.openai.com/api/docs/guides/agents-api/tools/mcp.md
[cur-docs]: https://docs.grok.com/build/agents-window/mcp.md
[cur-forum]: https://forum.cursor.com/raw/174607
[vsc-docs]: https://code.visualstudio.com/docs/agents/reference/mcp-configuration
[vsc-harness]: https://code.visualstudio.com/docs/agents/concepts/agent-harnesses
[cop-ref]: https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-command-reference
[vsc-proto]: https://github.com/microsoft/vscode/blob/1.151.1/src/vs/platform/mcp/common/modelContextProtocol.ts#L43
[vsc-http]: https://github.com/microsoft/vscode/blob/1.151.1/src/vs/workbench/api/common/extHostMcp.ts#L427-L438
[vsc-call]: https://github.com/microsoft/vscode/blob/1.151.1/src/vs/workbench/contrib/mcp/common/mcpServer.ts#L1338-L1367
[vsc-nonce]: https://github.com/microsoft/vscode/blob/1.151.1/src/vs/workbench/contrib/mcp/common/discovery/installedMcpServersDiscovery.ts#L101
[vsc-ext]: https://github.com/microsoft/vscode/blob/1.151.1/src/vs/workbench/api/common/extHostMcp.ts#L224-L230
[vsc-hash]: https://github.com/microsoft/vscode/blob/1.151.1/src/vs/workbench/contrib/mcp/common/mcpTypes.ts#L839-L842
[zed-docs]: https://github.com/zed-industries/zed/blob/v1.33.0/docs/src/ai/mcp.md
[zed-types]: https://github.com/zed-industries/zed/blob/v1.33.0/crates/context_server/src/types.rs#L11
[zed-http]: https://github.com/zed-industries/zed/blob/v1.33.0/crates/context_server/src/transport/http.rs#L103-L136
[zed-reg]: https://github.com/zed-industries/zed/blob/v1.33.0/crates/agent/src/tools/context_server_registry.rs#L367-L373
[zed-list]: https://github.com/zed-industries/zed/blob/v1.33.0/crates/agent/src/tools/context_server_registry.rs#L241-L270
[gem-docs]: https://github.com/google-gemini/gemini-cli/blob/v0.74.1/docs/tools/mcp-server.md
[gem-src]: https://github.com/google-gemini/gemini-cli/blob/v0.74.1/packages/core/src/tools/mcp-client.ts
[py-http]: https://github.com/modelcontextprotocol/python-sdk/blob/v2.4.1/src/mcp/client/streamable_http.py#L838-L860
[py-client]: https://github.com/modelcontextprotocol/python-sdk/blob/v2.4.1/src/mcp/client/client.py#L924-L1128
[py-cfg]: https://github.com/modelcontextprotocol/python-sdk/blob/v2.4.1/src/mcp/client/client.py#L503-L536
[py-cache]: https://github.com/modelcontextprotocol/python-sdk/blob/v2.4.1/src/mcp/client/caching.py#L340-L351
[ts-http]: https://github.com/modelcontextprotocol/typescript-sdk/blob/v2.6.0/packages/client/src/client/streamableHttp.ts#L492-L524
[ts-url]: https://github.com/modelcontextprotocol/typescript-sdk/blob/v2.6.0/packages/client/src/client/streamableHttp.ts#L379-L380
[ts-client]: https://github.com/modelcontextprotocol/typescript-sdk/blob/v2.6.0/packages/client/src/client/client.ts
[ts-cache]: https://github.com/modelcontextprotocol/typescript-sdk/blob/v2.6.0/packages/client/src/client/responseCache.ts#L255
[fm-pypi]: https://pypi.org/pypi/fastmcp/json
[fm-ver]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/docs/servers/versioning.mdx
[fm-ctx]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/docs/servers/context.mdx
[fm-mw]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/docs/servers/middleware.mdx
[fm-server]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/docs/servers/server.mdx
[fm-deps]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/fastmcp_slim/fastmcp/server/dependencies.py#L158-L167
[fm-ops]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/fastmcp_slim/fastmcp/server/mixins/mcp_operations.py#L181-L192
[fm-low]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/fastmcp_slim/fastmcp/server/low_level.py#L185-L204
[fm-srv]: https://github.com/PrefectHQ/fastmcp/blob/v4.2.12/fastmcp_slim/fastmcp/server/server.py#L1062-L1110
