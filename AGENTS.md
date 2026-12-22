# Syntek project instructions for Codex

Read [`.ai/INSTRUCTIONS.md`](.ai/INSTRUCTIONS.md) before starting a task. Follow its
loading order, including the current project manual, project memory, root references,
and the `CONTEXT.md` / `CLAUDE.md` pair for each area being changed.

## Codex compatibility

- Read referenced files explicitly. Claude's `@` imports and folder `CLAUDE.md` files
  are instructions to load context here; do not assume Codex has already loaded them.
- Discover project skills through `.agents/skills/`. Shared access is available through
  `.ai/skills/`; both resolve to the same existing skill definitions. Load the matching
  `SKILL.md` and its relevant references before following a workflow.
  Flat graph cards and roster files are reference documents, not additional skills.
- Interpret Claude model names, tool names and skill frontmatter using the host mapping
  in `.ai/INSTRUCTIONS.md`. Use the model and tools available in the current Codex
  session; `model: opus` is not a Codex model selection.
- Codex runtime and MCP settings live in `.codex/config.toml`. Claude settings,
  permissions, hooks, plugins and browser integration do not configure Codex.
  Apply the documented project checks explicitly when the current host has no hook.
- **MCP servers are the one duplication `.ai/` cannot resolve by a link.** The formats
  differ and neither host reads the other's file, so `.codex/config.toml` and `.mcp.json`
  declare the same servers twice and must agree on the server set, each `command` and
  each `args` list. Per-host supervision keys — `startup_timeout_sec`, `tool_timeout_sec`,
  `enabled`, and the env blocks — are expected to differ and are not drift. Adding a
  server to one file only is the failure this arrangement produces; the rule is
  `.ai/INSTRUCTIONS.md` and the gate is `code/src/scripts/audits/mcp-parity.sh`.
- The project config adds `CLAUDE.md` as an instruction fallback when Codex loads a
  directory's instructions. Still read the scoped pairs for the files being changed;
  launching at the repository root does not load every descendant manual.
- Keep existing user authorisation in scope. Ask only for an unresolved decision or
  permission the host actually requires; a change of coding tool does not restart
  clarification or approval already settled in this conversation.

`.ai/` is the shared entry point for this compatibility phase. The current project
manual, skill bodies and project memory retain their existing physical locations
under `.claude/`; follow the shared instructions before editing those sources.

Project settings load only when Codex trusts the project. Start a fresh session after
installing this setup so it can discover the skills and settings. The configured MCP
servers need `uvx` and `npx` on the host; Context7 receives `CONTEXT7_API_KEY` from the
launching environment, with no secret value stored in the repository.

`perplexity-computer` is tier 3 of the lookup order, between Context7 and web search; how its
answers may be used is `.claude/CLAUDE.md` Section 3.2. It is a remote server Perplexity hosts,
so it needs no key: sign in once with your own Perplexity account (`codex mcp login
perplexity-computer`), and it draws on your plan's Computer usage. Until you do, only that one
server is unavailable. Approving a Computer action is disabled — it is used to research, never to act.

`scrapling` is the tier-4 reader in that lookup order: it returns a page's own markdown, or a `css_selector` fragment of it, so a claim is cited to text that
was actually read. **Default to `get`** — it needs no browser. Climb only on failure:
`fetch` renders what `get` returns as an empty shell, and `stealthy_fetch` is the anti-bot tier
for a source this project is entitled to read that answers `fetch` with a challenge — a standard,
a changelog, an advisory, never a paywall or a login. The browser-backed
tools are host-dependent: Playwright pins an exact Chromium _revision_ per release, so they
run only where the host supplies that revision and otherwise fail at runtime. That is
provisioning rather than a broken dependency — say the tier was unavailable instead of
loosening a pin. Its `startup_timeout_sec` is raised because a cold `uvx` resolves and
downloads roughly 110 MB before the server speaks.
