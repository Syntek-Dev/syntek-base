# MAP-SHELL-PORTABILITY — Every script and documented command works from the developer's own terminal

**Charted**: 30/12/2026 · **Charted by**: Sam and Claude · **Workflow**: `01-feature-map`
**Status:** Complete
**Status note:** charted ready to cut on Sam's instruction (30/12/2026: a simple feature that needs no resolve pass); the answers under Resolved decisions follow Sam's request, measurements or rulings already made on other maps; six slices, none cut; corrected the same day (Sam): the terminal is a setting per developer, and PowerShell and Command Prompt are in
**Frontier open**: 0 · **Blocking open**: 0 · **Resolved**: 10

> A **low-resolution index**, not a storage vault. `FEATURE-MAPS-BOARD.md` is generated, so no index
> row is written by hand.

---

## Destination

Each developer on a team works from the terminal they prefer, on the system they use, and the project's
scripts and documented commands work for all of them. The terminal is read from each developer's own
machine and is a setting of that developer, never of the project. AI agents write shell that respects it.

---

## Notes

| Field                    | Value                                                                                                                                                                                                                                                        |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Domain                   | Shell scripts · installer · Copier question · guides                                                                                                                                                                                                         |
| Skills to load           | `cicd` · `setup` · `runbook` · `doc-writer` · `global-workflow`                                                                                                                                                                                              |
| Standing preferences     | Scripts stay the only route for dev operations (`.claude/CLAUDE.md` Section 6). Guides carry one form of each command, never one per shell (`how-to/CLAUDE.md`, _Guardrails_). Generation needs only Copier and git (MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-009) |
| Umbrella ADRs            | None expected                                                                                                                                                                                                                                                |
| Register entries triaged | 0 closes · 0 blocks · 99 unrelated (30/12/2026: 94 open dated entries and one undated in `GAPS.md`, 4 rows in `DEFERRED.md`)                                                                                                                                 |

### Facts measured, 30/12/2026

- **Scripts:** 156 tracked `.sh` files. 142 start with `#!/usr/bin/env bash`, 4 with `#!/bin/sh`, and 10 are
  parts another script loads.
- **Launched normally they already work.** `./script.sh` and `bash script.sh` ran correctly from zsh and
  fish, because the first line picks bash whatever the terminal is.
- **Handed to another shell they fail.** `zsh script.sh`, `dash script.sh`, `mksh script.sh` and
  `busybox ash script.sh` all stopped on the first bash-only line. 146 of the 156 use bash-only syntax.
- **A short guard at the top fixes those four.** It restarts the script under bash and kept the arguments
  intact, one with a space included. Without a marker it restarts for ever when `POSIXLY_CORRECT` is set.
- **fish cannot be guarded.** `fish script.sh` fails while reading the file, before any line runs.
- **Pasted comments break in zsh.** Interactive zsh does not treat `#` as a comment by default, so
  `script.sh --x   # note` passes `#` and `note` to the script. At least 133 documented script commands
  in 30 Markdown files end in such a comment.
- **AI agents trip on this too.** On 30/12/2026 an agent ran five checks through an unquoted loop variable. zsh
  took each whole command as one file name, so none ran (exit 127) until they were repeated.
- **macOS ships bash 3.2** (`code/src/scripts/development/template-render.sh:72`). Nine scripts and hooks
  use features added in bash 4, such as `mapfile`, `declare -A` and `${id^^}`.
- **Nothing checks shell today.** `lint.sh` has no shell file type, and no workflow runs ShellCheck, though
  25 scripts carry its exception comments. ShellCheck 0.11.0 reports 11 errors, 48 warnings and 230 notes
  over 95 files. shfmt 3.15.0, at a two-space indent, would change 135 of 156.
- **Copier cannot see the terminal.** Its documented template context has no environment variables. Adding
  them needs an extension installed beside Copier, which N-009 on the foundation map rules out. The
  installer can read them.
- **Copier can keep an answer out of the project.** A question marked `secret` is not saved in the committed
  answers file, and a developer can hold their own default in Copier's user settings (Copier docs,
  _Advanced prompt formatting_ and _settings.yml_). Its prompt is masked, and it has to have a default.
- **Only the person generating a project answers Copier.** A teammate who clones it never sees the question,
  so the installer has to ask or detect for them.

### Edges across maps

- **MAP-FRAMEWORK-NEUTRAL-FOUNDATION** — its N-052 and S-15 later replace these scripts with the `syntek`
  command, and its installer gains native PowerShell and Command Prompt versions; the launcher in S-05 here serves until then. The guard leaves with the
  scripts; the question, the detection and the paste-safe guides stay. The question takes that map's
  lowercase axis style (its N-004), and a machine may differ from the answer, as in its N-062.
- **MAP-GATE-PARITY** — the checks in S-01 and S-03 are registered where that map says.
- **MAP-GENERATION-COVERAGE** — the answer changes wording only and adds or removes no file, so it need not
  multiply that map's cases.

---

## Register claimed

**Nothing claimed.** Every open entry is unrelated. The nearest is `GAPS.md` 11/11/2026, that
`03-PREREQUISITES.md` says `install.sh` checks version floors it never checks. S-01 adds one real check,
for bash, and does not fix that entry.

---

## Resolved decisions

| Node  | Decision                                                                                                                                                                                                                                                                                                                                                                                                                                       | Type     | Settled    | Became           |
| ----- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | ---------- | ---------------- |
| N-001 | **Which terminals.** bash, zsh, fish and any POSIX shell on Linux, macOS and WSL 2, and PowerShell and Command Prompt on Windows (Sam: one team may hold all of them)                                                                                                                                                                                                                                                                          | grilling | 30/12/2026 | S-01, S-02, S-03 |
| N-002 | **Scripts stay written in bash, with a guard**, not rewritten in plain `sh`. 146 of them use bash-only syntax, and N-052 on the foundation map already replaces them                                                                                                                                                                                                                                                                           | tracer   | 30/12/2026 | S-01             |
| N-003 | **Oldest bash: 4.4.** An older one is refused with the command that fixes it. `install.sh` and the Copier migrations still run on 3.2, because they run before anything can be fixed                                                                                                                                                                                                                                                           | grilling | 30/12/2026 | S-01             |
| N-004 | **A setting per developer, not per project** (Sam). The installer reads the terminal from the machine it runs on and confirms it with that developer. The Copier question `terminal_shell` (detect by default, bash, zsh, fish, PowerShell, Command Prompt, other) serves the person generating the project and is never saved in the committed answers file. The value is kept in an untracked file on that machine, and can be changed there | grilling | 30/12/2026 | S-02             |
| N-005 | **What the setting changes:** the installer's advice, such as which start-up file to edit, and the shell an AI tool writes for. It changes no tracked file, so an AI tool reads the developer's own setting or its session's shell, never a line in `CLAUDE.md`                                                                                                                                                                                | grilling | 30/12/2026 | S-02             |
| N-006 | **One paste-safe form in the guides.** No comment after a command, and nothing only one shell understands. The comment moves to its own sentence or table cell                                                                                                                                                                                                                                                                                 | grilling | 30/12/2026 | S-03             |
| N-007 | **Gates.** One check that every script a person runs has the guard, and one that no documented command ends in a comment. Each proves itself on a planted fault                                                                                                                                                                                                                                                                                | build    | 30/12/2026 | S-01, S-03       |
| N-008 | **Shell written by AI agents follows the same rule** (Sam). A one-off command uses only what bash and zsh read alike, or is handed to bash explicitly; it never assumes the terminal is bash. A script an agent creates carries the first line and guard from S-01. The rule lives in the shared instructions, so every AI tool gets it                                                                                                        | grilling | 30/12/2026 | S-04             |
| N-009 | **PowerShell and Command Prompt reach the scripts through a small launcher** that passes the script and its arguments to bash in WSL 2. The scripts are not rewritten, and WSL 2 stays required on Windows until the `syntek` command runs natively there                                                                                                                                                                                      | grilling | 30/12/2026 | S-05             |
| N-010 | **The shell is each developer's; the checking tools are the project's.** ShellCheck and shfmt run the same for everyone, at pinned versions, or two developers get two results. ShellCheck gates every script. shfmt gates only scripts a change touches, because 135 of 156 would otherwise be rewritten just before the `syntek` command replaces them                                                                                       | grilling | 30/12/2026 | S-06             |

---

## Slices

| Slice | Story | Title                                                            | Nodes                                     | Acceptance                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | Flags                                                                                                                                                                            | Carries |
| ----- | ----- | ---------------------------------------------------------------- | ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------- |
| S-01  | —     | Scripts run from any shell                                       | N-001 ✅ · N-002 ✅ · N-003 ✅ · N-007 ✅ | Every bash script a person runs gives the same output and exit code started directly, with bash, zsh, dash, ksh or ash, or typed at a fish prompt, and arguments with spaces survive; the guard restarts at most once, so it cannot loop; bash older than 4.4 is refused with the fix, while `install.sh` and the migrations still run on 3.2; a new script without the guard fails CI. Scripts loaded by others and the container `sh` entrypoints are exempt. `fish script.sh` is documented as unsupported, with the form that works                       | Gates: guard check · QA: each script's help or a harmless run under every shell, on Linux and macOS · Docs: `03-PREREQUISITES.md`, scripts `CLAUDE.md`                           | —       |
| S-02  | —     | Each developer's terminal is known                               | N-001 ✅ · N-004 ✅ · N-005 ✅            | On a clone, `install.sh` names the terminal it found and lets that developer confirm or change it; the person generating the project can answer in Copier instead; two developers on different terminals and systems share one project, and `git status` stays clean for both; the committed answers file never holds the value; advice names that terminal's own start-up file; an unknown terminal gets neutral advice, not an error; an existing project gains this on `copier update` with nothing else altered, and an update does not stop to ask again | Copier: `terminal_shell` (unsaved), token contract · Docs: template guide · QA: two developers with different settings, a fresh clone, each answer, update from an older project | —       |
| S-03  | —     | Documented commands paste cleanly anywhere                       | N-001 ✅ · N-006 ✅ · N-007 ✅            | Every command in a shipped guide, skill, workflow or script header runs as written when pasted into bash, zsh or fish; none ends in a comment; a planted trailing comment fails the check, and a missing tool reads as not run; `how-to/CLAUDE.md` states the rule once                                                                                                                                                                                                                                                                                       | Gates: trailing-comment check · Docs: at least 30 files, re-counted at the cut · QA: pasted samples in each shell                                                                | —       |
| S-04  | —     | AI agents write shell that works in your terminal                | N-001 ✅ · N-005 ✅ · N-008 ✅            | The shared AI instructions state the rule once and every skill that writes shell routes to it; an agent uses the developer's own setting, or the shell of its session, and never assumes bash; the rule names the known traps: an unquoted variable is split into words in bash but not in zsh, a pasted `#` comment, a pattern that matches nothing, and arrays counted from 0 or 1; every shell example in a skill runs unchanged in bash and zsh; a script written by an agent passes the S-01 check                                                       | Docs: `.ai/INSTRUCTIONS.md`, `global-workflow`, `wizard` and the other skills that write shell · QA: each example run in bash and zsh                                            | —       |
| S-05  | —     | Windows developers can stay in PowerShell or Command Prompt      | N-001 ✅ · N-009 ✅                       | From PowerShell and from Command Prompt, one launcher runs any project script in WSL 2 and returns its output and exit code; arguments with spaces and quotes survive; it works on a repository stored inside WSL 2, which Command Prompt cannot use as its current folder; a missing WSL 2 is reported with the fix; guides still show one form of each command and say once how to type it on Windows                                                                                                                                                       | Docs: `03-PREREQUISITES.md`, `how-to/CLAUDE.md` · QA: both terminals on a real Windows machine                                                                                   | —       |
| S-06  | —     | Shell scripts are linted and formatted like every other language | N-010 ✅                                  | `lint.sh` and `format.sh` accept shell as a file type and run ShellCheck and shfmt at pinned versions, the same locally and in CI; ShellCheck errors and warnings are at zero, each exception carrying its reason; a planted quoting fault fails CI; a changed script that shfmt would alter fails, an untouched one does not; a missing tool reads as not run, never as clean                                                                                                                                                                                | Gates: shell lint and format · Docs: `CLI-TOOLING.md`, `03-PREREQUISITES.md` · QA: planted fault, missing tool                                                                   | —       |

**Node state:** `✅` resolved · `○` open · `⛔` open **and** blocking.

S-04 uses the guard from S-01 and the setting from S-02; the others stand alone. **S-01 first** is the natural order, because it fixes failures.

---

## Frontier

Empty. No decision is open.

---

## Fog of war

Empty.

---

## Out of scope

| Ruled out                                    | Why                                                                                                                                   |
| -------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| Git Bash                                     | It rewrites the paths these scripts pass to Docker (`how-to/src/TEMPLATE-GUIDE/03-PREREQUISITES.md`)                                  |
| Running the scripts on Windows without WSL 2 | Arrives with the `syntek` command, MAP-FRAMEWORK-NEUTRAL-FOUNDATION S-15                                                              |
| Rewriting the scripts in plain `sh`          | About 46,500 lines, due to be replaced by the `syntek` command                                                                        |
| bats and shunit2                             | The scripts already prove themselves with `--self-test` and `code/src/scripts/tests/`; a second test framework adds nothing they lack |
| basher and bpkg                              | No script needs an outside shell library, and each would add a supply chain to watch                                                  |
| `fish script.sh`                             | fish rejects the file before a guard can run; `./script.sh` and `bash script.sh` both work from fish                                  |

---

## Session log

| Date       | Node settled   | Outcome                                                                                                                                                                                  | Frontier redrawn |
| ---------- | -------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- |
| 30/12/2026 | N-001 to N-010 | Charted and settled in one sitting on Sam's instruction; the guard was tested in zsh, dash, mksh and busybox ash, and launching from fish was tested. macOS and bash 3.2 were not tested | [x]              |

---

## Gate to stories

- [x] Destination and out-of-scope bounds confirmed (Sam's request, 30/12/2026)
- [x] Every open `GAPS.md` / `DEFERRED.md` entry triaged — closes / blocks / unrelated
- [x] Every claimed entry names what will retire it, is carried here in substance, and is gone
      from `GAPS.md` / `DEFERRED.md` (nothing claimed)
- [x] Every knowable decision is a node or in fog of war; every fog item has an `F-NN`
- [x] Every fog item a cut must take is in its slice's **Carries** cell
- [x] Every node typed and blocker-wired
- [x] **Every node marked "blocking a story" is resolved**
- [x] Every resolved node links to the artefact it became
- [x] **Every slice has a flag manifest** — every gate it needs, `N/A` omitted

**Stories may be cut in `workflows/02-story-creation/`**, in the order `CUT-PLAN.md` P16 allows.
