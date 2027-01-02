# code/src/docker — Docker Configuration

Compose files, Dockerfiles, and entrypoints for all four environments. There is **one
application container, `django`**, which server-renders the site. No Node, no React, no
separate frontend container.

> **All compose commands run from the project root:**
> `docker compose -f code/src/docker/docker-compose.<env>.yml <command>`
>
> **Never run `python` or `pytest` directly — always `docker compose exec`.**

## Environments

| Environment | Compose file                 | Access                | Spun up by              |
| ----------- | ---------------------------- | --------------------- | ----------------------- |
| `dev`       | `docker-compose.dev.yml`     | `http://localhost:81` | Developer locally       |
| `test`      | `docker-compose.test.yml`    | `http://localhost:83` | CI / developer          |
| `staging`   | `docker-compose.staging.yml` | Server (tunnel)       | GitHub Actions → server |
| `prod`      | `docker-compose.prod.yml`    | Server (tunnel)       | GitHub Actions → server |

> Dev and test bind different host ports (`81` / `83`) so both can run at once. The
> container side is always `80`; host `80` is left free for other local tooling.

## Services

| Service  | Image              | dev | test | staging | prod |
| -------- | ------------------ | --- | ---- | ------- | ---- |
| `django` | `python:3.14-slim` | ✅  | ✅   | ✅      | ✅   |
| `db`     | `postgres:18`      | ✅  | ✅   | ❌      | ❌   |
| `cache`  | `valkey/valkey:8`  | ✅  | ✅   | ❌      | ❌   |
| `nginx`  | `nginx:mainline`   | ✅  | ✅   | ❌      | ❌   |

> **Staging and production:** Postgres, Valkey, and Nginx run on the server, not in
> Compose — only the `django` container is deployed. **Pin `valkey/valkey:8` to a
> digest before the first production release.**
>
> **No Alpine images (11/11/2026).** Every image is glibc-based (Debian): Alpine's musl libc is
> excluded as a decision of this template, so `-alpine` tags are never used here. The default tags of
> `postgres`, `valkey/valkey` and `nginx` are Debian; `nginx:mainline` is the non-Alpine
> equivalent of the old `nginx:alpine` channel. **A Postgres volume created under the Alpine
> image carries musl collation rules**, which glibc sorts differently, so text indexes built under
> one can be wrong under the other. Reset dev and test data once after the switch with
> `code/src/scripts/database/reset.sh`; the data is disposable at the `development` posture.

## Application server (`django`)

- **dev** — Uvicorn directly (`--reload`), so `.py` and template edits hot-reload.
- **test** — Gunicorn + one Uvicorn worker; the container stays up for `exec pytest`.
- **staging / prod** — Gunicorn + Uvicorn workers, count tuned by `GUNICORN_WORKERS`,
  `GUNICORN_TIMEOUT`, `GUNICORN_MAX_REQUESTS`.

## Logs and observability

| Environment    | Django's `LOGGING` lines                  | App-server lines                                        |
| -------------- | ----------------------------------------- | ------------------------------------------------------- |
| dev            | Wide JSON to the console and `django.log` | uvicorn access and error lines, plain text, console     |
| test           | Console only, no formatter, no file       | Gunicorn error log to stderr; no access log             |
| staging / prod | Minimal JSON to stdout                    | Gunicorn error log to stderr, plain text; no access log |

- **The dev logs mount.** The dev `django` service bind-mounts `../logs` to
  `/workspace/code/src/logs`, so `dev.py`'s `RotatingFileHandler` writes `django.log` into
  `code/src/logs/` on the host (gitignored). The container runs as root, so the host file is
  root-owned.
- **No `--access-logfile` outside dev.** `entrypoint.staging.sh`, `entrypoint.prod.sh` and
  `entrypoint.test.sh` pass only `--error-logfile -`; staging and production run at
  `--log-level warning`, test at `info`. The edge access log owns access records.
- **Collection** is the deploy repository's: stdout and stderr read through the Docker daemon with
  Compose labels (`how-to/src/SERVER-ARCHITECTURE/EDGE-REQUIREMENTS.md`, _Log collection_). The
  guide is `code/docs/logging/DJANGO-LOGGING.md`.

## Path routing (Nginx — dev / test)

Every route resolves to the django upstream, with one test-only exception: `/static/`.

| Path        | Upstream                                                                    |
| ----------- | --------------------------------------------------------------------------- |
| `/static/`  | dev: `django`, live from the finders · test: Nginx, from the collected tree |
| `/media/`   | `django`                                                                    |
| `/health/`  | `django` — liveness and readiness                                           |
| `/control/` | `django` — Django's built-in admin                                          |
| `/`         | `django` — catch-all                                                        |

**Why the two differ.** Dev runs no `collectstatic`, so Django serves every finder live under
`DEBUG` (`staticfiles_urlpatterns()` in `config/urls.py`) and an edit shows on refresh. Test
collects into a shared volume and Nginx serves it, as the server Nginx will. A dev Nginx that
served from disk would serve an empty folder: every asset 404'd that way until 16/11/2026.
`audits/dev-static.sh` holds the dev half.

> Django's built-in admin is at `/control/`, **never `/admin/`**. See
> `code/docs/URL-STRATEGY.md`.

## Directory layout

```text
docker/
├── CLAUDE.md                 # operating rules
├── CONTEXT.md                # this file
├── django/                  # the application container
│   ├── Dockerfile.dev        # Uvicorn --reload; source mounted as a volume
│   ├── Dockerfile.test       # source baked in; run pytest via exec
│   ├── Dockerfile.staging    # multi-stage; Gunicorn + Uvicorn; non-root
│   ├── Dockerfile.prod       # multi-stage; Gunicorn + Uvicorn; non-root
│   └── entrypoint.<env>.sh   # migrate → server (collectstatic in test/staging/prod)
├── nginx/                    # the reverse proxy — the only ingress in dev and test
│   ├── dev.conf              # proxy → django:8000
│   └── test.conf             # proxy → django-test:8000
├── postgres/                 # database image config
│   └── postgresql.dev.conf   # local tuning
├── docker-compose.<env>.yml  # one stack per environment: dev, test, staging, prod
├── docker-compose.usXXX.dev.yml.example    # worktree isolation template
└── docker-compose.usXXX.test.yml.example   # worktree isolation template
```

The env files the compose stacks take as `--env-file` are not here: they live one level up
in `code/src/env/`, beside this folder, because environment configuration is not a
container concern.

## Health check

The stacks probe `/health/` — the dedicated liveness route, which answers `200 ok` and
touches no dependency, so the probe reports on the process rather than on PostgreSQL.

It was `/control/` until `apps.health` landed: the admin's `302` proved the same thing by
accident, and only while the admin remained the one route the baseline served.
`Dockerfile.prod` and `Dockerfile.staging` had already been written against `/health/`, so
every production and staging container shipped permanently unhealthy until it existed.

## Network subnet scheme

Explicit bridge subnets, so Docker never auto-assigns from the 192.168.x.x pool (which
collides with common VPN and home-router ranges).

| Stack          | Subnet                                           |
| -------------- | ------------------------------------------------ |
| Main dev       | `10.0.1.0/24`                                    |
| Main test      | `10.0.0.0/24`                                    |
| Per-story dev  | `10.NNN.1.0/24` — story 7 dev → `10.7.1.0/24`    |
| Per-story test | `10.NNN.0.0/24` — story 59 test → `10.59.0.0/24` |

Third octet `0` = test, `1` = dev. Second octet = story number (`0` = main stacks). Story
numbers above 254 overflow — rename to a sub-range before that point.

## Worktree stacks

A per-story stack runs **concurrently** with the main dev stack, so every host-facing port
the base file binds must be re-scoped in the override — otherwise the second stack collides
with the first. Copy `docker-compose.usXXX.dev.yml.example`, replace `NNN` throughout, and
add the matching `/etc/hosts` entry (`127.0.0.NNN`). Keep worktree IPs at `127.0.0.2`+;
`127.0.0.1` is the main stack. The Nginx configs are `server_name _` catch-alls, so a
worktree stack reuses them unchanged.

The overlay also sets `DJANGO_CSRF_TRUSTED_ORIGINS_EXTRA` on the `django` service, naming the
stack's advertised `http://dev-usNNN.<%PROJECT_SLUG%>.localhost:3080` and its
`http://127.0.0.NNN:3080` origins. Dev nginx forwards `Host` without the port, so the browser's
`:3080` `Origin` never matches the request host and Django would refuse every form POST with a
CSRF 403; `config/settings/dev.py` appends these origins to its `:81` defaults and refuses a
wildcard or a malformed entry. `audits/worktree-overlay.sh` checks the example still sets it.

## Cross-references

- `code/src/django/CONTEXT.md` — the Django project and its settings
- `how-to/workflows/01-first-time-setup/` — first run of the dev stack
- `how-to/workflows/03-daily-development/` — daily Compose commands
