# code/src/env — Environment Files

One env file per environment for the **whole stack**, beside `code/src/docker/` rather than
inside it: environment configuration is not a container concern, and a project that runs
nothing in a container still needs one home for it. The compose stacks and every script under
`code/src/scripts/**` take these files as `--env-file`; a framework that would read a `.env`
from its own directory takes the same values from the container environment instead.

Only the `.example` twins are tracked. The live files are gitignored by the path-independent
`.env.*` rule in the root `.gitignore`, and no AI tool reads them by any route
(`.claude/CLAUDE.md` Section 6).

## Directory Tree

```text
code/src/env/
├── CLAUDE.md                  ← operating rules
├── CONTEXT.md                 ← this file
├── .env.dev.example           ← dev template — install.sh copies it and generates the secrets
├── .env.test.example          ← test template — every value has a default in the test compose
├── .env.staging.example       ← staging template — the server copy is filled by the deploy side
└── .env.production.example    ← production template — documents the keys, never the values
```

## The four names are canonical

| Environment | Live file (gitignored) | Template                  | Read by                                                   |
| ----------- | ---------------------- | ------------------------- | --------------------------------------------------------- |
| dev         | `.env.dev`             | `.env.dev.example`        | `development/server.sh` and every dev-stack script        |
| test        | `.env.test`            | `.env.test.example`       | `tests/*.sh`, falling back to the template when absent    |
| staging     | `.env.staging`         | `.env.staging.example`    | The server, at `/etc/<%ORG_SLUG%>/.env.<env>`, not here   |
| production  | `.env.production`      | `.env.production.example` | The server, as staging — the template is the key contract |

**`.env.prod` and `.env.testing` are retired names (13/12/2026).** Nothing reads them; the deny
lists still cover them, as defence in depth. A project generated before the move had these files
under `code/src/docker/`, and the `env-dir-move.sh` Copier migration moves them here on update,
renaming `.env.prod` and `.env.testing` and never overwriting a file already present.

## Cross-references

- `how-to/docs/DEVELOPMENT.md` — every variable and its default
- `how-to/src/SERVER-ARCHITECTURE/NIXOS-HANDOFF.md` — the app-env plane on the server
- `code/src/docker/CONTEXT.md` — the compose stacks that consume these files
