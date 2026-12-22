# The Claude Code Setup

**Last Updated**: 23/08/2026

What ships in `.claude/`, how it routes work, and what to expect from it. This is the part of the
template with the least equivalent elsewhere, so it is worth understanding before you fight it.

---

## Read order

Every session starts the same way, and every folder's `CLAUDE.md` repeats the chain:

```text
1. .claude/CLAUDE.md      ← global rules; @-imports CONTEXT.md and REFERENCES.md
2. .claude/MEMORY.md      ← project memory — never skipped
3. <target>/CONTEXT.md    ← orientation for the directory being worked in
4. <target>/CLAUDE.md     ← operating rules for that directory
5. routing frontmatter    ← on the specific docs/ or workflows/ file being opened
```

The point is that context is **scoped**. A session doing frontend work never loads the GDPR
registers. This is why the 300-line instructional cap exists.

## Skills — one category, two shapes

Everything in `.claude/skills/` is a **skill**: a folder with a `SKILL.md` and optional
sub-documents. There is no tier above it and no roster to memorise. Within the one category
there is a single split, and it is about **where the work runs**:

| Kind                | What it is                                                                | Where it runs                                                    |
| ------------------- | ------------------------------------------------------------------------- | ---------------------------------------------------------------- |
| **Reference skill** | States conventions — `stack-django`, `codebase-design`, `global-workflow` | Inline, in the current context. Never forks                      |
| **Task skill**      | An executable procedure — `implement-story`, `bugfix`, `story`, `release` | Forks into a fresh context, unless its input is the conversation |

Skills fire on **description match**, so most work needs no explicit routing — name one only to
force a choice. The ones you will hit first are the task skills that sequence others: `implement-story`
(a new capability), `bugfix` (something is broken), `review` (a quality pass before a PR),
`security` (an OWASP audit), `refactor` (restructuring without behaviour change), `story` and
`sprint` (planning), `pr` (raise and promote), `release` (bump, changelog, deploy). Each pulls in
the scoped skills it needs — `backend`, `frontend`, `database`, `test-writer`, `qa-tester`,
`code-reviewer`, `gdpr-mechanics`, and so on.

**Three skills ship only with their surface.** `stack-react-native` (mobile), `stack-rust` (Rust)
and `stack-slint` (desktop) mirror what `stack-django` does for the backend and
`stack-htmx-templates` does for the web frontend — and are absent entirely when you answered no.
Either way the registry lists all three, flagged: that keeps `.claude/skills/CONTEXT.md` free of
conditional contents, which is the rule the whole opt-in rests on. `frontend` stays
Django-templates-only in every case.

The gating is not tidiness. **A skill fires on description match rather than on being named**, so
a mobile skill in a project with no mobile app does not sit inert — it competes for work it
cannot do.

Two rules that shape the output:

- **No skill reviews its own work.** Each phase dispatches separately.
- **Every task skill that ships code has a documentation phase as a hard gate before its commit
  phase.**

**How a fork happens.** A skill that needs a clean context dispatches `general-purpose` through
the Agent tool and **names the skill to load in the prompt**. The built-in targets are `Explore`,
`Plan` and `general-purpose`; the first two skip `CLAUDE.md`, so they are only valid where the
work writes nothing.

## Models

One tier only. `sonnet` and `haiku` are never used.

| Alias  | For                                                                                                                  |
| ------ | -------------------------------------------------------------------------------------------------------------------- |
| `opus` | **Everything** — planning, specification and design as well as code, tests, migrations, review, PR, release and docs |

Sessions run on Opus at `effortLevel: medium`. Every skill, workflow and docs-guide still declares
`model:` in its frontmatter — the value is uniform, and the key stays because it is the carrier
any future tier split would use.

> **Plan requirement.** Opus at extra-high effort means this is designed for **Claude Max 20× or
> above, or the Anthropic API**. On a smaller plan everything still works, but expect to hit
> usage limits during a long implementation or review pass.
>
> **On another provider?** Only the model routing is Claude-specific. Swap the aliases in
> `.claude/CLAUDE.md` Section 4, each skill's `model:` frontmatter, and the `model:` lines in `docs/` and
> `workflows/` routing frontmatter. The documentation system and gates are provider-agnostic.

## The skills you will meet first

| Skill                                       | Loaded when                                                         |
| ------------------------------------------- | ------------------------------------------------------------------- |
| `stack-django`                              | Backend code — models, services, Ninja endpoints, pytest            |
| `stack-htmx-templates`                      | Frontend — templates, components, HTMX, Alpine, token CSS           |
| `stack-fastmcp`                             | The MCP tool surface at `/mcp/` — tools, token auth, tests          |
| `runbook`                                   | Writing operator guides a human executes under pressure             |
| `global-workflow`                           | Branches, commits, PRs, version bumps, docs, comments               |
| `grilling` · `grill-me` · `grill-with-docs` | Design interrogation (see below)                                    |
| `codebase-design`                           | Architecture and refactor — the deep-module vocabulary              |
| `domain-modelling`                          | Recording a new concept or decision                                 |
| `improve-codebase-architecture`             | `/improve-codebase-architecture` — deepening review                 |
| `scale-planning`                            | `/scale-planning` — size the deployment, prove it scales            |
| `teach`                                     | `/teach <topic>` — a sandbox that writes only to `learning/`        |
| `wayfinder`                                 | Charting an epic too big for one session                            |
| `handoff`                                   | `/handoff` — the auto-compaction replacement                        |
| `prototype`                                 | `/prototype` — a throwaway spike answering one question             |
| `research`                                  | `/research` — a primary-source-cited note                           |
| `incident`                                  | `/incident` — Claude scribes a live incident, you drive it          |
| `wait-what`                                 | `/wait-what` — that reply did not land; re-pitch it                 |
| `to-questionnaire`                          | A decision is blocked on someone outside the session                |
| `resolving-merge-conflicts`                 | A merge, rebase or `copier update` left conflict markers            |
| `syntax`                                    | The tree is mechanically broken — lint, format, types, nothing else |
| `wizard`                                    | Authoring an interactive bash wizard for human-only steps           |
| `legal-documents`                           | Privacy policy, T&C, DPA, GDPR notice                               |
| `msp-scp-documents`                         | Security and compliance policies                                    |

Plus `cloudinary-*` for media work. That is a selection, not the roster —
`.claude/skills/CONTEXT.md` lists every skill with its trigger, and quotes no total, because it
moves on every change and differs between two correct projects once the optional surfaces are in
play.

## Grilling — the one to understand first

Substantial work does not begin with the work. It begins with an interview:

- asked in rounds — the whole settled frontier at once, never trickled out one at a time
- each carries a **recommended answer** with its rationale
- facts are looked up, not asked — "does a `Customer` model exist?" is never a question
- nothing is built until you confirm

This applies across design, code, tests, QA, refactors, migrations and docs. It supersedes every
static "clarifying questions" checklist in the repo. Only trivial or mechanical work skips it.

**Expect it to feel slow at first.** It exists because the expensive failure in agentic coding is
not bad code — it is confidently building the wrong thing.

### Three entry points

| Command            | What it is                                                                                      | Records anything?                                         |
| ------------------ | ----------------------------------------------------------------------------------------------- | --------------------------------------------------------- |
| `grilling`         | The **engine**. Not invoked directly — design skills load it as their opening move.             | n/a                                                       |
| `/grill-me`        | **Stateless.** Interview only. The sharpened design lives in the conversation and nowhere else. | No                                                        |
| `/grill-with-docs` | **Stateful.** Same interview, but each decision is written to its real home as it resolves.     | ADRs, plan Open Questions, glossary terms, story criteria |

Use `/grill-me` to think out loud, pressure-test an idea, or rehearse an argument you are not
committing to. Use `/grill-with-docs` for anything that should still be true next month — it is
the one that stops a decision being re-litigated in review six weeks later.

## Grilling vs wayfinder — which one

Both interrogate. They operate at different scales, and picking the wrong one is the most common
way to have a bad afternoon with this template.

**Grilling sharpens one design surface in one sitting.** One schema, one API contract, one story,
one refactor. It ends when that surface is settled.

**Wayfinder charts a whole epic's decision _frontier_** — work too big to hold in one head — into
a markdown map, then settles the nodes one at a time across many sessions. It is the cartographer;
grilling is the per-node engine it dispatches to.

| Reach for…           | When                                                                                                      |
| -------------------- | --------------------------------------------------------------------------------------------------------- |
| `/grill-me`          | One surface, and you want to think rather than commit                                                     |
| `/grill-with-docs`   | One surface, and the answer must survive the session                                                      |
| `/wayfinder chart`   | The work spans several stories, you cannot list the decisions yet, and one sitting will not get you there |
| `/wayfinder resolve` | A map exists and you are settling its next unblocked node                                                 |

The tell: **can you name the decisions?** If you can list them, grill them. If the honest answer is
"I do not yet know what I need to decide", that fog is what wayfinder is for — its map has an
explicit **Fog of war** section for exactly the things not yet sharp enough to be a question.

### How wayfinder works

Two modes, deliberately never in the same session:

- **CHART** (once) — pin the destination and what is consciously out of scope, explore breadth-first
  to surface every knowable open decision, wire the blocking edges so the unblocked ones are
  visible, write `MAP-<EPIC>.md` into `project-management/src/01-FEATURE-MAPS/`, fire the research
  nodes, and **stop**. Charting settles nothing; that is the discipline.
- **RESOLVE** (each later session) — load the map, take the next unblocked node, settle it by its
  type, **graduate** the outcome into its real artefact, then redraw the frontier.

Nodes are typed, and the type determines who does the work:

| Node type    | Settled by                                                                  |
| ------------ | --------------------------------------------------------------------------- |
| **Research** | Claude alone — facts looked up from code, docs or APIs                      |
| **Tracer**   | A rough spike that raises fidelity on a foggy area before it can be decided |
| **Grilling** | You, through one `/grill-with-docs` pass                                    |
| **Task**     | Manual unblocking — provision infra, run a migration, seed data             |

The map is a **low-resolution index, never a storage vault.** A resolved decision graduates to
where it belongs — an ADR, a story plus plan, a `GAPS.md` blocker, a `DEFERRED.md` row, or a
glossary term in the nearest `CONTEXT.md` — and the map keeps only a link. The epic is done when
Frontier and Fog of war are both empty.

**Do not grill an entire epic in one sitting.** That is the anti-pattern wayfinder exists to
prevent: you will either run out of context or make twenty decisions at a fidelity that suited
none of them.

## Session continuity

Auto-compaction is **disabled** (`settings.json` → `autoCompactEnabled: false`) and intercepted by
a `PreCompact` hook. Instead, when context fills, the session invokes the `handoff` skill, writes
`handoffs/HANDOFF-<DESCRIPTOR>-DD-MM-YYYY.md`, and stops so you can `/clear` and resume from a
committed document.

Silent compaction loses decisions; a written handoff does not.

## Hooks

Six scripts in `.claude/hooks/`, wired to five Claude Code events in `settings.json`:

| Hook                           | Fires                                                                                                                                                                                                                                                      |
| ------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `pre-pr-check.sh`              | Before `gh pr create` — 8 gates: cloc, lockfiles, format, lint, stubs, typecheck, tests, security. Blocks the PR on failure.                                                                                                                               |
| `template-docs-readonly.sh`    | Before any `Edit`/`Write` — makes `TEMPLATE-GUIDE/` and `TEMPLATE-TOKENS.md` read-only **in your project**, never here                                                                                                                                     |
| `post-pr-comment.sh`           | Posts gate results as a PR comment                                                                                                                                                                                                                         |
| `graph-update.sh`              | After every `Edit`/`Write`/`Bash` — keeps the code-review-graph in step with the tree, and starts graphify's code-layer update beside it only when the tree's content fingerprint differs from the last run's, or that run was killed (detached, advisory) |
| `context-threshold-handoff.sh` | Every prompt — measures context use and advises at 50%, insists at 75%                                                                                                                                                                                     |
| `pre-compact-handoff.sh`       | Intercepts compaction, on both the `auto` and `manual` matchers                                                                                                                                                                                            |

`context-threshold-handoff.sh` assumes a **1M-token window**. On a smaller plan, set
`CLAUDE_CONTEXT_WINDOW` in your environment or it fires from the opening prompt.

One hook is a bare command rather than a script: `code-review-graph status` at `SessionStart`.

## Ultracode and dynamic workflows

`settings.json` also ships `ultracode: true`, `effortLevel: medium` and `enableWorkflows: true`, so
substantial work is orchestrated with the **Workflow tool**. That supplies the fan-out, the
adversarial verification and the synthesis — **not the procedure**. The steps, gates and order come
from the numbered `**/workflows/NN-…/` folder that matches the task, and a phase invented where an
internal workflow already covers it is a second, unreviewed copy of a gate
(`.claude/CLAUDE.md` Section 2.7).

## Helper plugins

Six read-only Python scripts in `.claude/plugins/` that Claude calls to gather context —
`project`, `env`, `db`, `git`, `log`, `pm`. They inspect; they never run dev operations. Those go
through `code/src/scripts/`.

## MCP servers

| Server                | Use                                                                                                               | How you get it                     |
| --------------------- | ----------------------------------------------------------------------------------------------------------------- | ---------------------------------- |
| `code-review-graph`   | Structural context and impact analysis — cheaper than Grep                                                        | `.mcp.json`                        |
| `graphify`            | Cross-artefact questions — docs, PM artefacts, a concept across code and docs; each graph is the other's fallback | `.mcp.json`; host-provided CLI     |
| `context7`            | Current library and framework documentation                                                                       | `.mcp.json`                        |
| `mcp-mermaid`         | Architecture and flow diagrams                                                                                    | `.mcp.json`                        |
| `perplexity-computer` | Cited web answers — the lookup tier between `context7` and web search                                             | `.mcp.json` + a Perplexity sign-in |
| `scrapling`           | Reading a primary source — the page's own markdown                                                                | `.mcp.json`                        |
| `claude-in-chrome`    | Rendered UI inspection and browser automation                                                                     | the Chrome extension               |

The first six are **repo-scoped** — `.mcp.json` ships with the project, so anyone who clones it
gets them, launched on demand through `uvx` and `npx`. The last one is yours to install; nothing
in the repository supplies it.

**`perplexity-computer` alone waits for a sign-in.** It is a remote server Perplexity hosts, so
there is no key: authenticate once with your Perplexity account through `/mcp`, and it draws on your
plan's Computer usage. Claude Code asks before enabling a project's servers either way. It is used
to research, never to act — approving a Computer action is denied in `.claude/settings.json`. How its
answers may be used is `.claude/CLAUDE.md` Section 3.2.

**Codex gets the same five from `.codex/config.toml`.** The two files are hand-maintained, neither
host reads the other's, and `code/src/scripts/audits/mcp-parity.sh` is the only thing holding them
to the same server set, commands and arguments — so add a server to both or to neither.

**The graph and the layered docs are two views of the same codebase** — machine-derived structure
and human-curated orientation. Explore with both, and refresh the graph whenever you revise the
docs so they do not drift.

---

## Turning parts off

It is all files. `.claude/settings.json` controls permissions, model and hooks; deleting a skill
directory removes it. If grilling is not for you, the rule lives in `.claude/CLAUDE.md`
Section 10 — edit it. Nothing here is load-bearing for the application.

---

## Next

- Add your own skill or workflow → `12-EXTENDING.md`
- Put it to work → `10-FIRST-FEATURE.md`
