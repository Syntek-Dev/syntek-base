# Copier composition and runtime services

**Last Updated**: 11/12/2026

## Question

Do the Copier, background-job, broker, cache, ACME and PostgreSQL-backup facts that
MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-006, N-055, N-056 and N-058 rest on hold against their
primary sources as of 11/12/2026?

## Corrections

**Read these first.** These are the places where a primary source contradicts or refines a
fact as the map's earlier session recorded it, before the sources were re-read.

1. **Fact 2: the `django-tasks` package no longer has a database backend.** Since `django-tasks`
   0.12.0, the database and RQ backends ship as separate packages (`django-tasks-db`,
   `django-tasks-rq`). The `django-tasks` backport itself ships only the Dummy and Immediate
   backends, and its PyPI classifier is **5 - Production/Stable**, so it is not pre-1.0 in
   maturity terms, though its version is 0.12.0. The pre-1.0 database backend is
   **`django-tasks-db` 0.13.0** (classifier **4 - Beta**).
2. **Fact 3, additions.** Celery 5.7's status table lists two more experimental transports
   besides Kafka: Zookeeper and Google Cloud Pub/Sub. Its broker instructions also list
   PostgreSQL PGMQ, which has no row in the status table. The Kafka page states one further
   limit: **only one worker can be used** with Kafka as broker.
3. **Fact 5, refinement.** nginx's native option is `ngx_http_acme_module` (`nginx-acme`). It is
   a **separately built or separately packaged dynamic module**, not part of the default nginx
   build. It is at **0.4.2**, which is pre-1.0. Its upstream status is "Active", meaning stable
   and usable. It does **not** support the DNS-01 challenge, so it cannot issue wildcard
   certificates.

All the other facts are confirmed as stated. The exact versions are below.

## Verdict

All six facts hold, except that the `django-tasks` database backend now lives in
`django-tasks-db` 0.13.0 (Beta). Current versions are:

| Software       | Version |
| -------------- | ------- |
| Copier         | 9.19.1  |
| Django         | 6.1.4   |
| `django-tasks` | 0.12.0  |
| Celery / Kombu | 5.7.0   |
| Valkey         | 9.2.2   |
| Redis          | 8.12.2  |
| `nginx-acme`   | 0.4.2   |
| pgBackRest     | 2.60.1  |
| Barman         | 3.21.0  |
| WAL-G          | v3.0.10 |

## Claims

### 1. Copier 9.19.x

- The installed CLI reports `copier 9.19.1`. The latest GitHub release is v9.19.1, published
  13/10/2026. — `copier --version`; GitHub API `repos/copier-org/copier/releases/latest`.
- **No native presets feature.** The configuring reference has no "preset" setting or concept.
  A search of Copier's issue tracker for "preset" returns only #2421 (conditionally
  pre-selected multiselect choices, open) and #1436 (error messages); neither is a presets
  feature. The closest built-in mechanism is `data_file` (`--data-file`), a YAML file of
  answers. It is **CLI-only** and is not supported in `copier.yml` or the API.
  — <https://copier.readthedocs.io/en/stable/configuring/> (_data_file_);
  <https://github.com/copier-org/copier/issues/2421>.
- **Multiselect answers are lists.** With `multiselect: true`, the answer is a `list[T]`, not a
  `T`. The probe recorded `surfaces: [web, mobile]` as a YAML list in `.copier-answers.yml`.
  — <https://copier.readthedocs.io/en/stable/configuring/> (_Advanced prompt formatting_,
  `multiselect`); /tmp probe, 11/12/2026.
- **A per-choice `validator` disables that choice.** When a choice's validator renders to a
  non-empty string, the choice is disabled and the message is shown. In the probe, supplying a
  disabled choice through `-d` failed with `ValueError: Invalid choice for 'iac': Requires AWS`,
  so the choice was rejected rather than silently replaced. — Configuring reference (choice
  validation example); /tmp probe.
- **`when: false` questions are computed, not recorded.** A false `when` skips the question,
  and the docs suggest setting it to `false` to create a computed value. A skipped answer is not
  recorded and any previous answer is discarded, but the default stays available to templates.
  In the probe, `computed` rendered as `aws-x` in the output and was absent from the answers
  file. — Configuring reference (`when`); /tmp probe.
- **`copier update --defaults` records a new question's default without prompting.** The docs
  state that `--defaults` uses default answers, and that a question without a default must be
  answered through the CLI or API or an error is raised. In the probe, adding a new question to
  template v2 and running `copier update --defaults` moved `_commit` to v2 and recorded
  `new_q: valkey` (its default) with no prompt. — Configuring reference (`defaults`);
  <https://copier.readthedocs.io/en/stable/updating/> (_Never change the answers file
  manually_); /tmp probe.

### 2. Django tasks

- The current Django release is **6.1.4**. — <https://www.djangoproject.com/download/>.
- Django's Tasks framework (new in 6.0) defines and enqueues tasks but provides no worker.
  Its built-in backends are for **development and testing only**: `ImmediateBackend` (the
  default) and `DummyBackend`. Production needs a third-party backend with a worker and a
  durable queue. — <https://docs.djangoproject.com/en/6.0/topics/tasks/> (_Configuring a Task
  backend_, _Third-party backends_).
- The 6.1 topic page has the same backend sections (Immediate, Dummy, Third-party), so 6.1 adds
  no production backend. — <https://docs.djangoproject.com/en/6.1/topics/tasks/>.
- `django-tasks` (the backport) ships Dummy and Immediate. Before 0.12.0 it also included the
  database and RQ backends. Its latest release is **0.12.0** (06/02/2026), BSD-3-Clause, and
  its classifier is 5 - Production/Stable. — <https://pypi.org/project/django-tasks/>; GitHub
  API `repos/RealOrangeOne/django-tasks/releases/latest`.
- `django-tasks-db` is the ORM-based backend (`django_tasks_db.DatabaseBackend`, run with the
  `db_worker` management command). Its latest release is **0.13.0** (28/08/2026), BSD-3-Clause,
  classifier **4 - Beta**, and it requires Django >= 5.2. — <https://pypi.org/pypi/django-tasks-db/json>.

### 3. Celery brokers

- The current stable Celery release is **5.7** (docs dated 05/11/2026). The GitHub tag is
  `v5.7.0`, and Kombu is also at `v5.7.0` (03/11/2026). —
  <https://docs.celeryq.dev/en/stable/getting-started/backends-and-brokers/index.html>; GitHub
  API `repos/celery/celery`, `repos/celery/kombu` releases.
- The broker status table lists RabbitMQ, Redis and Amazon SQS as **Stable**. It lists
  Zookeeper, Kafka and GC Pub/Sub as **Experimental**, which it defines as possibly functional
  but without dedicated maintainers. SQS supports neither monitoring nor remote control. — same
  page, _Broker Overview_.
- The Kafka transport is configured as `confluentkafka://…`, with Celery queues routed to Kafka
  topics. Its stated limitation is that **only one worker can be used** (kombu#1785). —
  <https://docs.celeryq.dev/en/stable/getting-started/backends-and-brokers/kafka.html>
  (_Limitations_).
- Kombu's transport comparison table lists amqp, qpid, redis, mongodb, pgmq, SQS, zookeeper,
  in-memory, SLMQ and Pyro. Kafka is absent from it. —
  <https://docs.celeryq.dev/projects/kombu/en/stable/introduction.html> (_Transport Comparison_).

### 4. Valkey and Redis

- The current Valkey release is **9.2.2** (09/12/2026). It was released alongside the 9.1.5
  and 9.0.9 patch lines. — GitHub API `repos/valkey-io/valkey/releases`.
- Valkey is **BSD-3-Clause**. The `COPYING` file keeps the Redis Ltd. 2006–2020 copyright
  alongside the Valkey contributors' 2024 copyright. —
  <https://raw.githubusercontent.com/valkey-io/valkey/unstable/COPYING>.
- The current Redis release is **8.12.2** (08/12/2026). — GitHub API `repos/redis/redis/releases`.
- Redis Open Source 8.0.0 and later is **RSALv2 or SSPLv1 or AGPLv3**, at the user's choice.
  Redis 7.4 is RSALv2/SSPLv1, and Redis 7.2 and earlier is BSD-3-Clause. —
  <https://redis.io/legal/licenses/>.

### 5. Let's Encrypt and ACME

- Let's Encrypt is a free, automated and open certificate authority run by ISRG. —
  <https://letsencrypt.org/about/>.
- Let's Encrypt issues certificates to an ACME client running on the web server, which proves
  domain control through challenges. — <https://letsencrypt.org/how-it-works/>.
- ACME is RFC 8555 (IETF Standards Track, March 2019): a protocol for automating domain
  verification and certificate issuance between a CA and an applicant. —
  <https://www.rfc-editor.org/rfc/rfc8555.html> (Abstract).
- **Caddy** obtains and renews certificates for public DNS names automatically from a public
  ACME CA such as Let's Encrypt or ZeroSSL. It needs no separate tooling, but its ports 80 and
  443 must be reachable. — <https://caddyserver.com/docs/automatic-https>.
- **Traefik** obtains certificates through ACME certificate resolvers and tracks their expiry
  automatically for renewal. — <https://doc.traefik.io/traefik/reference/install-configuration/tls/certificate-resolvers/acme/>.
- **nginx** has no automatic certificates by default. It has two options:
  - **An external ACME client.** Certbot is EFF's client: it fetches a Let's Encrypt
    certificate and deploys it to the web server. — <https://eff-certbot.readthedocs.io/en/stable/intro.html>.
  - **The native `ngx_http_acme_module`.** It implements ACMEv2 and is available as source, as
    the prebuilt `nginx-module-acme` package, and in NGINX Plus since 1.29.0. —
    <https://nginx.org/en/docs/http/ngx_http_acme_module.html>.

  The module is version **0.4.2** (09/11/2026), Apache-2.0, and its project status is "Active".
  It requires a `resolver`, and is built as a dynamic module that needs a Rust toolchain. It
  supports the HTTP-01 and TLS-ALPN-01 challenges, but not DNS-01. —
  <https://raw.githubusercontent.com/nginx/nginx-acme/main/README.md>; GitHub API
  `repos/nginx/nginx-acme/releases/latest`.

### 6. PostgreSQL backup and PITR

- **pgBackRest 2.60.1** (16/11/2026), **MIT**: backup and restore for PostgreSQL, with
  parallel asynchronous WAL push and get, full, differential and incremental backups, and S3,
  Azure, GCS and SFTP repositories. —
  <https://raw.githubusercontent.com/pgbackrest/pgbackrest/main/README.md>;
  <https://raw.githubusercontent.com/pgbackrest/pgbackrest/main/LICENSE>.
- **Barman 3.21.0** (17/11/2026), **GPL-3.0-or-later**, maintained by EnterpriseDB: remote
  backup and disaster recovery for multiple PostgreSQL servers, built on PostgreSQL's
  point-in-time recovery. — <https://pgbarman.org/>;
  <https://raw.githubusercontent.com/EnterpriseDB/barman/master/README.rst>.
- **WAL-G v3.0.10** (17/11/2026), **Apache-2.0**: archival and restoration for PostgreSQL,
  MySQL/MariaDB and SQL Server, with beta support for MongoDB and Redis. It succeeds WAL-E.
  Its optional LZO support is GPL-3.0+. —
  <https://raw.githubusercontent.com/wal-g/wal-g/master/docs/README.md>;
  <https://raw.githubusercontent.com/wal-g/wal-g/master/LICENSE.md>.

## Sources

- Copier: <https://copier.readthedocs.io/en/stable/configuring/> ·
  <https://copier.readthedocs.io/en/stable/updating/> ·
  <https://github.com/copier-org/copier/issues/2421> · installed CLI 9.19.1. The probe
  template was under `/tmp/copier-probe-nEmH/` (throwaway, not pinned).
- Django: <https://www.djangoproject.com/download/> ·
  <https://docs.djangoproject.com/en/6.0/topics/tasks/> ·
  <https://docs.djangoproject.com/en/6.1/topics/tasks/> · <https://pypi.org/project/django-tasks/> ·
  <https://pypi.org/pypi/django-tasks-db/json>
- Celery / Kombu: <https://docs.celeryq.dev/en/stable/getting-started/backends-and-brokers/index.html> ·
  <https://docs.celeryq.dev/en/stable/getting-started/backends-and-brokers/kafka.html> ·
  <https://docs.celeryq.dev/projects/kombu/en/stable/introduction.html>
- Valkey / Redis: <https://raw.githubusercontent.com/valkey-io/valkey/unstable/COPYING> ·
  <https://redis.io/legal/licenses/>
- ACME: <https://letsencrypt.org/about/> · <https://letsencrypt.org/how-it-works/> ·
  <https://www.rfc-editor.org/rfc/rfc8555.html> · <https://caddyserver.com/docs/automatic-https> ·
  <https://doc.traefik.io/traefik/reference/install-configuration/tls/certificate-resolvers/acme/> ·
  <https://nginx.org/en/docs/http/ngx_http_acme_module.html> ·
  <https://raw.githubusercontent.com/nginx/nginx-acme/main/README.md> ·
  <https://eff-certbot.readthedocs.io/en/stable/intro.html>
- Backup: <https://raw.githubusercontent.com/pgbackrest/pgbackrest/main/README.md> ·
  <https://pgbarman.org/> · <https://raw.githubusercontent.com/EnterpriseDB/barman/master/README.rst> ·
  <https://raw.githubusercontent.com/wal-g/wal-g/master/docs/README.md>
- Release versions and dates: GitHub REST API `releases` / `releases/latest` for
  copier-org/copier, celery/celery, celery/kombu, RealOrangeOne/django-tasks, valkey-io/valkey,
  redis/redis, nginx/nginx-acme, pgbackrest/pgbackrest, EnterpriseDB/barman and wal-g/wal-g,
  read 11/12/2026.

## Feeds

[MAP-FRAMEWORK-NEUTRAL-FOUNDATION](../project-management/src/01-FEATURE-MAPS/MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md)
nodes N-006 (presets, `when:` gates, validators), N-055 (brokers and job libraries), N-056
(Valkey or Redis) and N-058 (which server decisions become Copier questions). The map does not
yet link back to this note. — 11/12/2026.
