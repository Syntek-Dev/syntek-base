# Troubleshooting

**Last Updated**: 19/11/2026

What breaks, why, and what to do. Grouped by when it happens.

---

## Generation

<: raw :>

### `<%SOMETHING%>` survived in the generated project

A token exists in the tree but not in `copier.yml`. This is a template bug — <!-- doc-references: template-only -->
[report it](https://github.com/Syntek-Dev/syntek-base/issues) with the file and token.

Locally, fix by hand:

```bash
grep -rIn '<%[A-Z_]*%>' . --exclude-dir=.git
```

### A token came out mangled — the underscore became an asterisk

**Prettier did it.** Token names contain underscores, and Prettier's Markdown formatter treats
`_` as emphasis. When a paragraph contains a token and nearby `_emphasis_`, Prettier can pair the
token's underscore with the emphasis marker and rewrite both — silently replacing the underscore
in `<%PROJECT_NAME%>` with an asterisk. The result renders as an undefined variable and
disappears from the generated project.

This is a defect in the template, not in your project. After running any formatter over the
Markdown, check:

```bash
bash .github/scripts/check-template-tokens.sh
```

It reports mangled tokens, tokens that are not registered questions in `copier.yml` (they render <!-- doc-references: template-only -->
to nothing), and unclosed `<%` delimiters (they kill generation outright). CI runs it on every
pull request as **[1/4] Template Tokens**, alongside **[2/4] Shipped Documentation** — which
proves the README and the project-memory store a project receives are its own and not the
template's — **[3/4] Template Generation**, which generates both render paths and asserts on
each, and **[4/4] Parser Probes**.

That last job checks the half a text scan cannot reach. If a manifest suddenly fails to load —
`uv` refusing the project, `cargo` refusing the workspace, `docker compose config` erroring — run:

```bash
bash .github/scripts/check-template-parsers.sh
```

A token has almost certainly landed in a position its parser validates as a **name**, where `<`,
`%` and `>` are not legal characters. The fix is never to escape it: move the name out of the
parser's path, keeping a house constant in the file and branding it with a `copier.yml` `_task` <!-- doc-references: template-only -->
at generation. `pyproject.toml`'s `[project] name` is the worked example.

To avoid the problem in the first place, prefer `**bold**` over `_emphasis_` in any paragraph that
also contains a token.

<: endraw :>

### `TemplateSyntaxError` during generation

A file contains something Jinja tried to parse with the custom delimiters — a literal variable,
block or comment opener. `06-GENERATION.md` → _The delimiters_ lists all three pairs.

The fix in the template is to wrap the offending region in a Jinja **`raw` block**: the block
delimiters around the word `raw` on their own line before the content, and the same around
`endraw` after it. Everything between is emitted verbatim, delimiters and all. This guide's own
Generation section is wrapped that way, which is why it can quote the syntax at all.

One limit worth knowing if you are fixing this yourself: **`raw` blocks cannot nest.** A region
that needs to show `raw` itself has to describe it in words instead — as this entry does.

Report it; the sequences were verified absent when the delimiters were chosen, so this means new
content introduced one.

### `UnicodeDecodeError` on some file

A binary file is being rendered. `_templates_suffix: ""` makes Copier attempt every file, so
binaries must be in `_exclude`. Currently only `*.pdf` needs it. A new binary asset type needs
adding to the exclude list.

### The `.copier/` staging task failed

One of the seed files was not copied — usually because an `_exclude` pattern matched it. The
copy-gated task's `mv` lines in `copier.yml` are the list of what should have arrived. <!-- doc-references: template-only -->
Remember `_exclude` uses **gitignore semantics**: an unanchored `README.md` matches at every
depth. Root-only patterns need a leading slash.

The symptom to check for is the reverse, too: a `.copier/` directory still present after
generation, or a `VERSION` that reads the template's number rather than `0.1.0`.

### `.copier/` survived a `copier update`

Expected on an old template version, harmless, and self-correcting. `_tasks` run on `copy` only,
so an update that stages a seed file has nothing to clear it — which is why `copier.yml` carries <!-- doc-references: template-only -->
an unversioned `rm -rf .copier` migration. Delete the directory; it is staging, not content.

### Copier generated an old version

`copier copy` uses the **latest git tag**, not `main`. To take the tip:

```bash
copier copy --vcs-ref=HEAD gh:Syntek-Dev/syntek-base my-project
```

### `--vcs-ref=HEAD` on a local path ignores my uncommitted changes

It reads committed state. To test uncommitted template work, generate from a copy with no `.git`:

```bash
rsync -a --exclude=.git --exclude=node_modules /path/to/syntek-base/ /tmp/tmpl/
copier copy --trust --defaults /tmp/tmpl /tmp/check
```

---

## First run

### Docker build fails on `COPY pyproject.toml uv.lock ./`

`uv.lock` does not exist. The template commits its own, but excludes it from generation — it pins
`syntek-base`, so an inherited copy would fail `uv sync --frozen` and conflict on every update.
Yours is written by post-generation task 3, which is non-fatal and skips itself when `uv` is
absent.

```bash
bash code/src/scripts/development/install-backend.sh
git add uv.lock && git commit -m "chore: add lockfile"
```

### `dev.<slug>.localhost` does not resolve

Most systems resolve `*.localhost` automatically; some do not.

```bash
echo "127.0.0.1 dev.<your-slug>.localhost" | sudo tee -a /etc/hosts
```

`bash install.sh` offers to do this.

### Port already allocated

A local Postgres (5432), Redis/Valkey (6379) or web server is running. The dev stack publishes
Nginx on **81**, not 80, precisely because a local router usually holds 80 — so a clash here is
something else already on 81. Stop the host service, or change the published port in
`code/src/docker/docker-compose.dev.yml`.

```bash
ss -tulpn | grep -E ':(81|5432|6379|8000)'
```

### `permission denied` running a script

```bash
bash install.sh          # sets executable bits on every project script
# or
chmod +x code/src/scripts/**/*.sh
```

### Docker needs `sudo`

```bash
sudo usermod -aG docker "$USER"    # then log out and back in
```

Several scripts assume `docker compose` works unprivileged.

### `install.sh` cannot find `uv` / `pnpm`

They must be on `PATH` in the shell running the script. If you installed uv in the same session,
`source $HOME/.local/bin/env` or restart the shell.

---

## Development

### Migrations will not apply

```bash
bash code/src/scripts/database/migrate.sh show     # what state are we in
bash code/src/scripts/database/migrate.sh check    # unapplied or conflicting
```

Conflicting migrations from parallel branches usually need a merge migration. In dev, the blunt
fix is:

```bash
bash code/src/scripts/database/reset.sh --seed     # destructive
```

### Tests pass locally, fail in CI

Common causes, in order of likelihood:

1. The test stack was not running locally in the same configuration.
2. A test depends on seeded data CI does not have.
3. Ordering dependence — CI runs a different order.
4. A stale lockfile: the pre-PR gate's `[2/8] Lockfile alignment` fails when the lock and the
   manifest disagree.

```bash
bash code/src/scripts/tests/server.sh up
bash code/src/scripts/tests/all.sh --coverage
```

### `css-tokens.sh` fails

Component CSS used a raw value instead of `var(--token)`, or a token that does not resolve in the
token layer. Design values are DB-canonical — add the token through `/admin/design-tokens` or a
migration, never as a literal. See `code/docs/DESIGN-TOKENS.md`.

### The cloc audit fails

A source file passed 800 lines. Split it — the limit is 750 with grace to 800, and it is a design
signal rather than an arbitrary rule.

### Playwright says `Executable doesn't exist at .../chromium-<rev>`

Playwright ties each release to an exact Chromium **revision**, so the browser that is installed
and the release that drives it have to be the same pair. Install it the way the audit asks and the
pair holds:

```bash
uv run --no-project --with 'playwright==1.65.3' playwright install chromium
```

**Do not drop the `==` and take the latest.** An unpinned install resolves whichever release is
newest today, downloads that release's revision, and the pinned detector then asks for a different
one — which is this error, arrived at by following an instruction.

If your host supplies browsers as a **bundle** instead — a Nix store path, a distro package, a
warmed CI cache — it has one revision and only the matching Playwright release can launch. That is
provisioning, not a repository fault: take the matching release from whoever owns the bundle, put
it on `PLAYWRIGHT_PIN` in `code/src/scripts/audits/render-slop.sh`, and run
`code/src/scripts/audits/playwright-pin.sh` — it names every other site that has to follow.

### The stub audit fails

`NotImplementedError`, `TODO`, `FIXME` or `HACK` reached a commit. Either finish it, or move it to
`GAPS.md` (active blocker) or `DEFERRED.md` (deferred to a named story) and remove the marker.

---

## Claude Code

### Claude ignores the conventions

It has not read the entry files. Start with:

```text
Read .claude/CLAUDE.md and .claude/MEMORY.md before doing anything.
```

If it persists, the target directory is probably missing its `CONTEXT.md`/`CLAUDE.md` pair.

### Claude asks endless questions

That is grilling, and it is deliberate (`.claude/CLAUDE.md` Section 10). For genuinely trivial work, say
so — "this is a mechanical rename, skip the grilling pass". To remove it entirely, edit Section 10.

### Context fills up

Do not compact — auto-compaction is disabled and intercepted. Run `/handoff`, which writes
`handoffs/HANDOFF-<DESCRIPTOR>-DD-MM-YYYY.md`, then `/clear` and resume from that file.

### Claude warns about context from the very first prompt

`context-threshold-handoff.sh` cannot read the window size — nothing in the transcript reports it
— so it assumes **1M tokens**. On a 200k plan every prompt looks like 50% used. Set the real
figure in your environment:

```bash
export CLAUDE_CONTEXT_WINDOW=200000
```

`CLAUDE_CONTEXT_ADVISE_PCT` and `CLAUDE_CONTEXT_INSIST_PCT` move the two tiers off 50 and 75.

### The code-review-graph or graphify is stale

```bash
code-review-graph update
graphify update .
```

Refresh both whenever you revise the layered docs — they are views of one codebase and are
meant to move together. `graphify update .` refreshes graphify's **code layer** only; a docs
change reaches its doc layer through `/graphify --update`. graphify is **advisory**: never run it
with `--force`. If it is absent, or
refuses because it would drop semantic nodes, record it unmeasured; the semantic rebuild
(`/graphify`) is your call.

---

## Updating

### `copier update` refuses to run

The working tree is dirty. Commit or stash first.

### Conflicts everywhere

You have edited files the template also maintains. Resolve as a normal merge:

```bash
git diff --name-only --diff-filter=U
```

To reduce it next time, see the _Keeping updates cheap_ section of `11-CUSTOMISING.md`.

### `fatal: malformed index info` during `copier update`

Your repository uses the SHA-256 object format (`git rev-parse --show-object-format` prints
`sha256`), and the update hit a conflict. Copier 9.19.1 stages a conflict with a SHA-1-sized null
object ID, which a SHA-256 index rejects. The fix is merged upstream (copier-org/copier #2963) but
not yet released, and a repository's object format cannot be changed in place.

Until a Copier release carries it, either wait, or run that one update with Copier pinned to the
upstream fix commit:

```bash
git restore --staged --worktree .
uvx --from 'git+https://github.com/copier-org/copier@1fa8cf268' copier update
```

The first line discards the half-applied update's edits to tracked files; delete any new file it
left behind (`git status` lists them) before running the second. That commit carries both
upstream SHA-256 fixes.

### Deleted files came back

`copier update` restores anything the template still ships. Delete again, or fork and add them to
`_exclude`.

### No `.copier-answers.yml`

The project predates Copier (generated with the old `setup.sh`), or the file was not committed.
Recreate it by hand from a fresh generation's format, filling in your values with `_src_path` and
`_commit`, then updates will work. See `14-UPDATING.md`.

### The update wants an answer and will not proceed

```text
Interactive session required: Use `--defaults` and/or `--data`/`--data-file`
```

A release added a question with no default, and Copier will not guess. Supply it:

```bash
bash code/src/scripts/development/template-update.sh -- --data KEY=value
```

The release notes name any such question. `PROJECT_DESCRIPTION` in v2.1.0 is the current example.

### My stories/ADRs vanished after an update

They have not vanished — they are in the folder they were always in, which the template no longer
uses. A release that renumbered a directory took its own scaffolding to the new path and left your
files behind, because Copier only tracks files it generated. Nothing warned you, because from
Copier's point of view nothing went wrong.

```bash
bash code/src/scripts/audits/template-orphans.sh
```

That lists every stranded file. Move each into the folder that replaced it — check
`project-management/src/CONTEXT.md` for the current numbering — then re-run until clean.

To not be here again: preview updates with `template-update.sh`, which runs this same audit
against a throwaway copy and refuses to apply when it finds anything.

---

## Still stuck

1. `TEMPLATE-GUIDE/` — the guide for the area you are in
2. `how-to/docs/DEVELOPMENT.md` and `CLI-TOOLING.md` — environment and commands
3. `GAPS.md` in your own project — it may be a known gap you recorded
4. `GAPS.md` in the `syntek-base` repository — it may be a known gap in the template itself. It is
   a **different file from yours**: `copier.yml` excludes the template's and seeds you a blank one, <!-- doc-references: template-only -->
   so neither repository can ever read the other's open items
5. [Open an issue](https://github.com/Syntek-Dev/syntek-base/issues) with the bug template

Security problems go through [private disclosure](https://github.com/Syntek-Dev/syntek-base/security),
never a public issue.
