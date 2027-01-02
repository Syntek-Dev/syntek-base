# Object storage after MinIO, and Terraform against OpenTofu

**Last Updated**: 13/12/2026

## Question

MinIO is leaving future servers. Which self-hostable S3-compatible stores can replace it, can the
backup tools write to them, and for cloud targets on Azure and AWS, what separates Terraform from
its open-source HCL equivalent, OpenTofu? Every claim below was read from its primary source on
13/12/2026, and each was re-read by a second, adversarial pass.

## Verdict

- **MinIO's community edition is finished.** The repository is archived, it ships source only,
  and nixpkgs has removed the package. It cannot stay a "proven alternate".
- **Five self-hosted stores are credible, and they differ on what they can do.** SeaweedFS (the
  template's default) and RustFS have presigned URLs, multipart uploads, versioning and object
  lock. Garage lacks versioning and object lock. Ceph RGW has everything but is not meant for one
  node. Versity S3 Gateway puts S3 over a filesystem and needs a flag for versioning. Zenko
  CloudServer and three further servers also exist.
- **Every PITR tool can write to any S3-compatible endpoint**, and so can restic. Borg can only in
  its 2.x beta.
- **Terraform is BSL 1.1 under IBM. OpenTofu is MPL 2.0 under the Linux Foundation and a CNCF
  Sandbox project.** Both use the same MPL-licensed `azurerm` and `aws` providers, and OpenTofu
  reads Terraform state. OpenTofu alone encrypts state at rest.

## Claims

### MinIO

| #   | Claim                                                                                                                                                           | Source                                                                                                                                                                                |
| --- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| M1  | `minio/minio` is archived (last push 24/04/2026). Its README now says the repository is unmaintained and points to AIStor.                                      | [GitHub API](https://api.github.com/repos/minio/minio); [README](https://github.com/minio/minio)                                                                                      |
| M2  | The community edition has shipped source only since 15/10/2025; the last release, RELEASE.2025-10-15T17-29-55Z, tells container users to build their own image. | [commit 9e49d5e](https://github.com/minio/minio/commit/9e49d5e7a648f00e26f2246f4dc28e6b07f8c84a); [release](https://github.com/minio/minio/releases/tag/RELEASE.2025-10-15T17-29-55Z) |
| M3  | RELEASE.2025-05-24 deprecated the embedded console and moved LDAP and OIDC login to AIStor.                                                                     | [release](https://github.com/minio/minio/releases/tag/RELEASE.2025-05-24T17-08-30Z)                                                                                                   |
| M4  | MinIO says the community edition has been unmaintained since late 2025; critical fixes go only to customer branches.                                            | [MinIO blog, 09/02/2026](https://www.min.io/blog/minio-aistor-vs-minio-oss-technical-comparison)                                                                                      |
| M5  | `minio/mc` is archived too, and the `minio/minio` and `minio/mc` images return 404 on Docker Hub.                                                               | [GitHub API](https://api.github.com/repos/minio/mc); [Docker Hub](https://hub.docker.com/v2/repositories/minio/?page_size=50)                                                         |
| M6  | nixpkgs removed `minio` (11/10/2026) as abandoned upstream, naming Garage, SeaweedFS and Ceph instead, and removed `minio-client` (28/11/2026).                 | [nixpkgs `aliases.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix)                                                                                      |

### Self-hosted S3-compatible stores

| #   | Store              | Licence       | Latest stable        | Presigned · multipart · versioning · object lock | One node                                                           | Nix                                | Source                                                                                                                                                                                                                                                         |
| --- | ------------------ | ------------- | -------------------- | ------------------------------------------------ | ------------------------------------------------------------------ | ---------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| S1  | SeaweedFS          | Apache-2.0    | 4.57 (07/12/2026)    | yes · yes · yes · yes (no MFA Delete)            | `weed mini`, which its README rates fit for single-node production | package 4.55, no module            | [release](https://github.com/seaweedfs/seaweedfs/releases/tag/4.57); [README](https://github.com/seaweedfs/seaweedfs/blob/master/README.md); [S3 API wiki](https://github.com/seaweedfs/seaweedfs/wiki/Amazon-S3-API)                                          |
| S2  | RustFS             | Apache-2.0    | 1.0.7 (26/11/2026)   | yes · yes · yes · yes                            | yes, but a single-drive install cannot grow in place               | package 1.0.7, `services.rustfs`   | [release](https://github.com/rustfs/rustfs/releases/tag/1.0.7); [README](https://github.com/rustfs/rustfs/blob/main/README.md); `docs/operations/presigned-size-limits.md` in the repo                                                                         |
| S3  | Garage             | AGPL-3.0      | v2.6.0 (24/11/2026)  | yes · yes · **no · no**                          | `--single-node`, `replication_factor = 1`                          | `garage_2`, `services.garage`      | [releases](https://git.deuxfleurs.fr/Deuxfleurs/garage/releases); [quick start](https://garagehq.deuxfleurs.fr/documentation/quick-start/); [S3 compatibility](https://garagehq.deuxfleurs.fr/documentation/reference-manual/s3-compatibility/)                |
| S4  | Ceph RGW           | LGPL-2.1 or 3 | Umbrella 21.2.0      | yes · yes · yes · yes                            | the docs advise against one-node clusters in production            | 20.2.4, `services.ceph` with `rgw` | [releases](https://docs.ceph.com/en/latest/releases/); [Ceph S3 support](https://docs.ceph.com/en/latest/radosgw/s3/); [cephadm](https://docs.ceph.com/en/latest/cephadm/install/)                                                                             |
| S5  | Versity S3 Gateway | Apache-2.0    | v1.12.0 (07/12/2026) | SigV4 only · yes · with `--versioning-dir` · yes | a gateway over the local filesystem                                | package 1.12.0, no module          | [release](https://github.com/versity/versitygw/releases/tag/v1.12.0); [AWS incompatibilities](https://github.com/versity/versitygw/wiki/Incompatibilities-With-AWS-S3); [posix backend](https://github.com/versity/versitygw/blob/main/backend/posix/posix.go) |
| S6  | Zenko CloudServer  | Apache-2.0    | 9.6.5 (10/12/2026)   | unconfirmed · yes · yes · yes                    | file or memory backend                                             | none                               | [repo](https://github.com/scality/cloudserver); [API handlers](https://github.com/scality/cloudserver/tree/development/9.6/lib/api)                                                                                                                            |

S7. Further credible servers: s3proxy (Apache-2.0, 4.3.0), Apache Ozone (Apache-2.0, 2.2.2) and
OpenStack Swift's `s3api` (Apache-2.0) — [s3proxy releases](https://github.com/gaul/s3proxy/releases); Ozone and Swift `s3api` were checked by the same pass, which recorded no page URL for them.

### Backup tools against a generic S3 endpoint

| #   | Claim                                                                                                                                                          | Source                                                                                                                                                  |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| B1  | pgBackRest targets any S3 endpoint through `repo-s3-endpoint` and `repo-s3-uri-style`; nixpkgs has 2.58.0 and `services.pgbackrest`.                           | [pgBackRest configuration](https://pgbackrest.org/configuration.html)                                                                                   |
| B2  | WAL-G's `AWS_ENDPOINT` points at an S3-compatible service, with `AWS_S3_FORCE_PATH_STYLE` for path-style addressing.                                           | [WAL-G storages](https://github.com/wal-g/wal-g/blob/master/docs/STORAGES.md)                                                                           |
| B3  | barman-cloud supports S3-compatible stores through `--endpoint-url`, warning that some fail boto3 1.36's integrity checks.                                     | [Barman cloud docs](https://docs.pgbarman.org/release/3.17.0/user_guide/barman_cloud.html)                                                              |
| B4  | restic reaches any S3-compatible store with `s3:https://server:port/bucket`. Borg 1.4.5 documents only local and SSH repositories; S3 is Borg 2.x, still beta. | [restic](https://restic.readthedocs.io/en/stable/030_preparing_a_new_repo.html); [Borg](https://borgbackup.readthedocs.io/en/master/usage/general.html) |

### Terraform and OpenTofu

| #   | Claim                                                                                                                                                                       | Source                                                                                                                                                                                                                                                                                       |
| --- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| T1  | Terraform moved from MPL 2.0 to BSL 1.1 on 10/08/2023. Production use is allowed unless it competes as a hosted or embedded offering; internal use is not competitive.      | [commit b145fbc](https://github.com/hashicorp/terraform/commit/b145fbcaad); [LICENSE](https://raw.githubusercontent.com/hashicorp/terraform/main/LICENSE)                                                                                                                                    |
| T2  | IBM completed the HashiCorp acquisition on 27/02/2025. On 11/03/2026 the licensor changed to IBM; the terms stayed BSL 1.1. Latest Terraform: v1.17.3 (02/12/2026).         | [IBM newsroom](https://newsroom.ibm.com/2025-02-27-ibm-completes-acquisition-of-hashicorp,-creates-comprehensive,-end-to-end-hybrid-cloud-platform); [commit 4eba7c0](https://github.com/hashicorp/terraform/commit/4eba7c0596); [releases](https://github.com/hashicorp/terraform/releases) |
| T3  | OpenTofu is MPL 2.0, launched by the Linux Foundation on 20/09/2023 and accepted to the CNCF Sandbox on 23/04/2025. Latest: v1.13.11 (30/11/2026), supported to 01/08/2027. | [LICENSE](https://raw.githubusercontent.com/opentofu/opentofu/main/LICENSE); [Linux Foundation](https://www.linuxfoundation.org/press/announcing-opentofu); [v1.13.11](https://github.com/opentofu/opentofu/releases/tag/v1.13.11); [CNCF](https://www.cncf.io/projects/opentofu/)           |
| T4  | The OpenTofu registry serves `hashicorp/azurerm` 5.16.0 and `hashicorp/aws` 6.75.0, matching upstream; both providers are MPL 2.0.                                          | [OpenTofu registry API](https://registry.opentofu.org/v1/providers/hashicorp/azurerm/versions); [aws provider LICENSE](https://github.com/hashicorp/terraform-provider-aws/blob/main/LICENSE)                                                                                                |
| T5  | OpenTofu reads existing Terraform state and configuration, and its migration guide calls the switch safe and reversible.                                                    | [migration guide](https://opentofu.org/docs/intro/migration/migration-guide/)                                                                                                                                                                                                                |
| T6  | OpenTofu alone encrypts state and plan files at rest (since 1.7): AES-GCM with PBKDF2, AWS KMS, GCP KMS, Azure Key Vault, OpenBao or external key providers.                | [state encryption](https://opentofu.org/docs/language/state/encryption/)                                                                                                                                                                                                                     |

## Sources

Primary sources only, each linked in its row; Perplexity was not used. Unconfirmed: when the MinIO
Docker images were withdrawn, and whether Zenko CloudServer issues presigned URLs.

## Feeds

MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-058 (the object-store and backup choices) and N-068 (IaC for
cloud targets); the ADRs are authored by the S-10 story.
