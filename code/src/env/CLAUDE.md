@./CONTEXT.md

# CLAUDE.md — code/src/env/

Read order: `.claude/CLAUDE.md` → `.claude/MEMORY.md` → this folder's `CONTEXT.md`
(the four environments, the retired names — imported above) → this file.

## Purpose (one line)

The stack's env files, one per environment (`dev`, `test`, `staging`, `production`); only the
`.example` templates are tracked.

## How to work here

- **Routing:** a new variable or environment → the `setup` skill; the compose and CI plumbing
  that consumes it → the `cicd` skill.
- **Model:** Opus.
- **Concrete steps:** add the key to every `.example` it applies to, with a placeholder or a
  working dev default, then document it in `how-to/docs/DEVELOPMENT.md`. A live file is created
  by `install.sh` or by copying its template — never by an AI tool.
- **Definition of done:** the templates agree on every shared key; `audits/env-read-deny.sh`
  is clean; no live file is staged.

## Guardrails

- **Never read a live env file** — `.env.dev`, `.env.test`, `.env.staging`, `.env.production`,
  or the retired `.env.testing` and `.env.prod` — by any route (`.claude/CLAUDE.md` Section 6).
  The `.example` files are readable; running a script that uses a live file is allowed only
  when it prints no value from it.
- **A template carries placeholders, never a real secret** — `change_me` or a working dev
  default, nothing more.
- **Never reintroduce a retired name.** A fifth environment is a decision recorded first, then
  added here, to every deny list and to `audits/env-read-deny.sh` in the same change.

## Output & naming

- **Tracked:** `.env.<env>.example` for `dev`, `test`, `staging` and `production`, plus this
  pair.
- **Never committed:** `.env.dev`, `.env.test`, `.env.staging`, `.env.production`.
