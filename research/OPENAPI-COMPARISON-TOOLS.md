# OpenAPI comparison tools — which one can report every change N-014 calls breaking

**Written**: 30/12/2026 · **Driver**: research node N-030 on
`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` · **Feeds**: that map's N-016, and
`MAP-NATIVE-MOBILE-SURFACE.md` N-019

Every source was read on 30/12/2026. **Nothing was installed or run.** **Not stated** means the sources
read do not say; it does not mean no. **Inferred** marks a conclusion of this note, not of a source.

## Question

Which tool, or an in-repository one, can compare two OpenAPI documents and report every change the map's
N-014 row calls breaking?

## Verdict

**No tool matches N-014 as it ships, and no comparison of documents can cover all of N-014.** Some of its
cases, a changed sort order above all, never appear in an OpenAPI document (Section 4).

**oasdiff 1.46.0 is the best-supported option, behind a small in-repository wrapper.** It sees every
N-014 case that the document records, apart from the gaps listed in Section 3. It is one binary with no
language runtime, so it suits all eight frameworks equally. It lets each rule be raised, lowered or turned
off by name, reads a marking for open lists, and exits with a different code when a document cannot be
loaded than when a break is found.

**Its defaults are looser than N-014 in five places**, so the wrapper must carry a severity file:

1. a changed, added or removed request default is only information;
2. a removed error status is only information;
3. a removed **optional** response field is only information;
4. removing something already marked `deprecated` is only information;
5. a removed request field or parameter is a warning, so the gate must fail on warnings too.

**Its list marking is the opposite way round.** N-014 marks the **closed** lists. oasdiff takes a plain
`enum` as closed and wants the **open** ones marked. This needs a decision (Section 5).

**openapi-changes 0.6.0 is the credible second choice.** Its defaults are nearer N-014 on defaults,
statuses and removed fields, but its rules are coarser, it has no marking for an open list, and its exit
code does not separate a break from a failure. **openapi-diff 2.1.8 is ruled out for now**: its own test
results say it does not compare types in OpenAPI 3.1 documents, the version most of the generators read
here emit.

N-016 and the developer decide.

---

## Claims

### 1. The candidates

| Tool                            | OpenAPI 3.0 / 3.1 / 3.2                                                                            | Licence                                                | Last release and state                                                                                                               |
| ------------------------------- | -------------------------------------------------------------------------------------------------- | ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| **oasdiff**                     | Yes / yes, with two stated gaps / read, but its authors say 3.2 support is still being built [OD1] | Apache-2.0 [OD2]                                       | 1.46.0, 16/12/2026 [OD3]. Active. Its notes warn that this release changes some results and advise pinning the last one if surprised |
| **openapi-changes** (pb33f)     | 3.x stated; its rules carry 3.1 and 3.2 entries [PC1] [PC2]                                        | Apache-2.0 [PC3]; its engine `libopenapi` is MIT [PC4] | 0.6.0, 21/12/2026 [PC5]. Active, below 1.0                                                                                           |
| **openapi-diff** (OpenAPITools) | 3.0 stated [DF1] / 3.1 read but partly compared: 324 of 981 test cases pass [DF2] / 3.2 not stated | Apache-2.0 [DF1]                                       | 2.1.8, 21/12/2026 [DF3]. Active; a conversion to 3.1 is planned and does not exist yet [DF4]                                         |
| **Optic**                       | Not read                                                                                           | MIT [OP1]                                              | 1.0.9, 10/08/2025 [OP2]. **Repository archived** [OP1]. Ruled out                                                                    |
| **Azure openapi-diff** (`oad`)  | Not read                                                                                           | MIT [AZ1]                                              | **Retired 01/07/2026** by its own README [AZ2]. Ruled out                                                                            |
| **Schemathesis**                | 2.0, 3.0, 3.1 and 3.2 [SC1]                                                                        | MIT [SC2]                                              | 4.36.5, 22/12/2026 [SC3]. Active. **Not a document comparer**: it sends requests to a running API                                    |

**oasdiff's two stated 3.1 gaps:** dynamic references are not followed, and reusable path items under
`components` are dropped silently [OD1].

**Schemathesis belongs to the other half of the gate.** Its documentation shows a custom check that sends
the same request to a second server and compares status and body [SC4]. That is a replay, which N-016 is
already weighing.

### 2. Installing, running and adjusting them

| Subject            | oasdiff 1.46.0                                                                                                                                                                                          | openapi-changes 0.6.0                                                                                                                                                                 | openapi-diff 2.1.8                                                                                           |
| ------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Without Docker     | Binaries with a checksum file for Linux, macOS and Windows, on x64 and arm64; also `.deb`, `.rpm`, `.apk`, Homebrew, npm (since 1.45.0, with no install-time script), asdf and `go install` [OD3] [OD4] | Binaries with checksums for the same systems; Homebrew, npm and an install script [PC5] [PC1]                                                                                         | Needs Java 8 or later; Homebrew, or Maven Central for the library [DF1]. The release carries no binary [DF3] |
| WSL                | The Linux binary (inferred)                                                                                                                                                                             | The Linux binary (inferred)                                                                                                                                                           | Any system with Java (inferred)                                                                              |
| Exit codes         | **0 even when breaks are found**, unless `--fail-on` is given [OD5]. Then 1 for a break; 101 bad flag, 102 document not loaded, 103 no match [OD6] [OD7]                                                | `summary` exits 1 on a break, and **1 on any failure as well** [PC6] [PC7]. `report`, the JSON command, exits 0 when it finds breaks [PC8]                                            | 1 on a break with `--fail-on-incompatible`; 2 on an error [DF5]                                              |
| Machine output     | JSON, YAML, JUnit, GitHub annotations, Markdown, HTML, with a published schema for the JSON [OD8]                                                                                                       | JSON, Markdown, HTML [PC1]                                                                                                                                                            | JSON, Markdown, AsciiDoc, HTML, text [DF5]                                                                   |
| Changing severity  | Per rule, by name, to error, warning, information or off. A level set this way is always used as set [OD9]                                                                                              | Per object and property, for added, modified and removed [PC2]. One setting covers requests and responses alike [PC9]                                                                 | On or off per named property [DF6]. A changed default has no property [DF2]                                  |
| Adding a rule      | Go code inside the tool itself, so a fork or an upstream change [OD10]                                                                                                                                  | Not stated for the command line                                                                                                                                                       | A Java plugin for `x-` fields; a path matcher [DF1]                                                          |
| Vendor extensions  | Rules read `x-extensible-enum`, `x-sunset` and `x-stability-level` [OD11] [OD12] [OD13]. `diff` reports any `x-` change, but not as breaking or otherwise [OD14]                                        | Removing any schema `x-` field is breaking by default; adding or changing one is not [PC4]. The configuration page lists no setting for extensions, and none names a single one [PC2] | Not compared without a plugin [DF2]                                                                          |
| Knowing its limits | Lists every possible edit of a document and says which are covered, waived or outside the contract [OD15]                                                                                               | Not stated                                                                                                                                                                            | Publishes every test case with its result, wrong ones included [DF2]                                         |

### 3. N-014 case by case, at default settings

**B** reported as breaking · **W** oasdiff's warning level · **O** reported, but not as breaking ·
**-** not detected. Schemathesis compares no documents, so it is **-** throughout. Optic and Azure's tool
were not read case by case (not stated).

Sources by column, unless a cell names another: oasdiff [OD16], openapi-changes [PC4] and [PC9],
openapi-diff [DF2], whose results are for OpenAPI 3.1 documents. The openapi-changes cells were read from
its source and follow its default rules, so treat them as **inferred** until it is run.

| N-014 case                                   | N-014 says              | oasdiff 1.46.0                                                                                     | openapi-changes 0.6.0                                         | openapi-diff                                                      |
| -------------------------------------------- | ----------------------- | -------------------------------------------------------------------------------------------------- | ------------------------------------------------------------- | ----------------------------------------------------------------- |
| Stricter validation: a new or tighter limit  | Breaking                | **B**                                                                                              | **B**                                                         | **B**                                                             |
| Stricter validation: a pattern added         | Breaking                | **B**; a **changed** pattern is **W**                                                              | O when added; B when changed                                  | **B**                                                             |
| Looser validation: a limit raised or removed | Not breaking            | O                                                                                                  | O                                                             | O                                                                 |
| New required input                           | Breaking                | **B**, even where it has a default                                                                 | **B** [PC10]                                                  | **B**                                                             |
| New optional input                           | Not breaking            | O                                                                                                  | O; an added request body is B even when optional              | O                                                                 |
| Changed default                              | Breaking                | **O** for changed, added and removed [OD17]                                                        | **B** when changed; O when added or removed                   | **O**                                                             |
| Changed sort order                           | Breaking                | **-**                                                                                              | **-**                                                         | **-**                                                             |
| Changed page size                            | Breaking                | As a default if declared as one; a lower maximum is **B**; otherwise **-**                         | The same, where a changed default is **B**                    | As a default, so **O**; a lower maximum is **B**; otherwise **-** |
| Changed success status                       | Breaking                | **B**, as a removal and an addition [OD18]                                                         | **B**                                                         | **B**                                                             |
| Changed error status                         | Breaking                | **O** [OD18]                                                                                       | **B**                                                         | **B**                                                             |
| Changed error code in the body               | Breaking                | Only if the codes are listed: the new one **B**, the lost one O. Otherwise **-**                   | The same                                                      | The same                                                          |
| New error code for a new fault               | Not breaking            | A new status is O. A new code is **B** on a closed list, nothing on an open one                    | A new status is O. A new code is B on a closed list           | A new status is O. A new code is B on a closed list               |
| Response field can now be null               | Breaking                | **B** in each common form [OD19]                                                                   | **B**                                                         | **-** in 3.1                                                      |
| Response field can now be missing            | Breaking                | **B**                                                                                              | **B**                                                         | **B**                                                             |
| New response field                           | Not breaking            | O; **B** where the object forbids extra fields [OD9]                                               | O; B where the object forbids extra fields                    | O                                                                 |
| New response value, **closed** list          | Breaking                | **B** for a plain `enum`                                                                           | **B**                                                         | **B**                                                             |
| New response value, **open** list            | Not breaking (inferred) | Not reported if marked `x-extensible-enum`, or an `anyOf` of the list and plain text [OD11] [OD20] | B for a plain `enum`; O for the `anyOf` form. No marking read | B for a plain `enum`; `anyOf` is not compared in 3.1              |
| Removed response field                       | Breaking                | **B** if it was required; **O** if optional                                                        | **B**                                                         | **B** if it was required; **O** if optional                       |
| Removed request field or parameter           | Breaking                | **W**; **B** where the object forbids extra fields [OD9]                                           | **B**                                                         | Parameter **B**; body field **O**                                 |
| Removed endpoint                             | Breaking                | **B**; **O** if it was `deprecated`; **-** once its `x-sunset` date has passed [OD12]              | **B**                                                         | **B**                                                             |
| Renamed field or endpoint                    | Breaking                | Seen as a removal and an addition, so as the removal rows                                          | The same                                                      | The same                                                          |
| Changed type                                 | Breaking                | **B** for a request or response body field; **W** for a field inside an object parameter           | **B** when incompatible in that direction                     | **-** in 3.1                                                      |
| Sign-in now required on an open endpoint     | Breaking                | **B** [OD21]                                                                                       | **O** [PC10]                                                  | **O**; its own tests call this wrong                              |
| An accepted sign-in method removed           | Breaking                | **B** [OD21]                                                                                       | **B** [PC10]                                                  | **B**                                                             |
| A new permission scope required              | Breaking                | **B** [OD21]                                                                                       | O [PC11]                                                      | Not stated                                                        |
| Changed message wording                      | Not breaking            | **-**                                                                                              | **-**                                                         | **-**                                                             |

N-014 does not name removals, renames, type or sign-in changes. They count as breaking under its rule that
an unlisted change is breaking.

**Gaps in oasdiff that a severity file cannot close:**

- **A removal after its `x-sunset` date is not reported at all** [OD12]. The document must not carry that
  field, or the wrapper must strip it.
- **Endpoints marked `draft` or `alpha` are skipped** unless `--stability-level draft` is given [OD13].
- **Changes under `allOf` drop to a warning.** `--flatten-allof` restores the level, but loses extensions,
  conditional rules and `unevaluatedProperties` on the merged parts [OD22]. Failing on warnings avoids
  that trade (inferred).
- **The status check skips `default` and ranges such as `4XX`**, because it reads only whole numbers
  [OD18].
- **Not checked at all:** callbacks, parameters described by `content`, fields inside a header object
  [OD5], and a changed query-parameter `style` [OD10].

### 4. What no document comparison can see

N-016 has to cover these another way. **All inferred**, from what an OpenAPI document contains.

| Case                                                                       | Can the document be made to show it?                                                            | Otherwise                                 |
| -------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------- |
| Changed sort order                                                         | Partly: a declared `sort` input with a default shows a changed default, not a changed tie-break | Replay a recorded request over fixed data |
| Changed page size                                                          | Yes, if the size is a declared input with a default                                             | Replay                                    |
| A default applied in code and never declared                               | Only by declaring it                                                                            | Replay with the input left out            |
| A different status for the same fault, where both were already documented  | No                                                                                              | Replay the fault                          |
| A different error code for the same fault                                  | Only that a code came or went, and only if codes are listed                                     | Replay the fault                          |
| Stricter checks written in code, such as one field depending on another    | No                                                                                              | Replay accepted requests                  |
| A field really being null or missing where the document already allowed it | No                                                                                              | Replay                                    |
| A change of meaning or unit with the same type                             | No                                                                                              | Review                                    |
| Who may act: ownership, roles, record visibility                           | No; only the declared sign-in method and scopes show                                            | Permission tests per version              |
| Code that no longer matches its own document                               | No                                                                                              | Check replies against the document        |

**A replay covers only what was recorded.** Neither half replaces the other (inferred), so the facts
support N-016's "both".

### 5. The list marking

- N-014 marks a **closed** list in the document. **No tool read has a marking for closed** [OD11] [PC2]
  [DF2].
- In oasdiff a plain `enum` is already treated as closed, which fails safe: a forgotten marking blocks a
  merge instead of letting a break through (inferred).
- Three ways to reconcile the two (inferred):
  1. **Mark the open lists instead**, as `x-extensible-enum` or as `anyOf` of the list and plain text. The
     tool reads both today. This rewords one sentence of N-014.
  2. **Keep the closed marking and translate it.** The wrapper rewrites each unmarked list as open in
     temporary copies of both documents before comparing. A forgotten marking then **hides** a break.
  3. **Use the `anyOf` form only**, which is ordinary JSON Schema and needs no vendor field. It is also the
     only form openapi-changes appears to accept. It must be tested with each client generator
     MAP-NATIVE-MOBILE-SURFACE N-019 uses.
- After 1.46.0, oasdiff's main branch adds a report of a new value on an open list, documented as
  information [OD23]. A gate that failed on everything unlisted would then start to fail on it.

### 6. Which OpenAPI version each framework emits

| Framework          | Generator                                            | Version emitted                                                                                             | Basis                    |
| ------------------ | ---------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ------------------------ |
| Django, plain      | None found [FW]                                      | —                                                                                                           | —                        |
| Django Ninja 1.8.0 | Built in                                             | 3.1.0, fixed in source                                                                                      | [GE1]                    |
| Go                 | None in the standard library [FW]; Huma, third party | 3.1                                                                                                         | [GE2]                    |
| Go                 | swag, third party                                    | **Swagger 2.0**, which oasdiff does not accept: it expects OpenAPI 3 [OD6]                                  | [GE3]                    |
| Rust, Axum         | utoipa, third party                                  | 3.1.0 by default; 3.2.0 by choice                                                                           | [GE4], unreleased branch |
| Next               | None listed in its documentation [FW]                | —                                                                                                           | —                        |
| Nuxt / Nitro       | Built in, experimental                               | 3.1.0 on the main branch; **2.14.0 not read**                                                               | [GE5]                    |
| Angular SSR        | Not stated [FW]                                      | Not stated                                                                                                  | —                        |
| Laravel            | Scramble, third party                                | 3.1.2 by default; 3.2.1 by choice                                                                           | [GE6], unreleased branch |
| Rails              | rswag, third party                                   | Written by the author in a settings file; its examples use 3.0.x. Its README says it is seeking maintainers | [GE7], unreleased branch |

[FW] is `research/API-VERSION-CONVERSION-BY-FRAMEWORK.md`, Section 1.

**So the tool must handle 3.0 and 3.1 now, and 3.2 soon.** oasdiff can compare a 3.0 document with a 3.1
one through `--auto-upgrade`, which is off by default [OD1]. **Where a framework has no generator, the
document is written by hand**, and the gate then checks what its author wrote, not what the code does
(inferred).

### 7. The in-repository option

- **A full comparer of our own is poorly supported by the facts (inferred).** oasdiff registers 636 rules
  [OD16]. Direction, shared references, three spellings of null and combined schemas each change the
  verdict, and openapi-diff, a mature project, still fails most of its own 3.1 cases [DF2].
- **A thin wrapper is well supported (inferred).** It would:
  - fetch a pinned version and check its checksum;
  - run `changelog` with `--stability-level draft` and the severity file, failing on warnings at least;
  - refuse or strip `x-sunset`;
  - treat exit 1 as a break, and 101 to 103 or a missing binary as **not run**, which S-02 asks for.
- **"An unlisted change counts as breaking" can be enforced (inferred):** fail at information level, and
  turn off by name only the rules N-014 lists as safe. A rule added by an upgrade then fails until someone
  classifies it. Edits oasdiff waives still pass unseen; its coverage listing names them [OD15].

### 8. The best-supported option

**oasdiff 1.46.0, pinned, inside a thin wrapper with a severity file, beside a replay of recorded
requests.** The reasons, in order:

1. It reports every documented N-014 case except the Section 3 gaps, and each default that is too loose
   can be raised by name.
2. It is the only candidate read that has a marking for an open list.
3. Its exit codes separate a break from a failure to look.
4. It needs no language runtime, so no framework is favoured, and MAP-NATIVE-MOBILE-SURFACE N-019 can use
   the same binary.
5. Apache-2.0 allows use and redistribution.

**The costs:** its results move between releases, so an upgrade needs the planted-break fixtures re-run;
3.2 support is unfinished; and N-014's closed-list wording needs the Section 5 decision.

---

## What is not known

- **Whether any cell in Section 3 holds in practice.** Each was read, not run. N-016's spike should plant
  one break per row.
- **openapi-changes:** its cells rest on reading its engine. Whether the released command applies every
  one, and how its rule file treats extensions, was not confirmed.
- **openapi-diff:** its published results track the main branch, not 2.1.8 exactly, and its authors say
  the suite says nothing about how two 3.0 documents compare [DF4].
- **oasdiff on 3.2-only features:** no list of what is missing was found.
- **Whether setting an oasdiff rule to the level it already has also stops the "forbids extra fields"
  increase** in Section 3.
- **Whether each generator can write a vendor field on a list.** utoipa and swag document `x-` fields on a
  schema or field [GE3] [GE4]; the others were not checked for it.
- **Client generators** for Kotlin, Swift and TypeScript, and how each treats the open-list forms.
- **Smaller and newer tools** seen in a search but not examined: oastools, openapi-bc-checker, Breakwatch,
  SpecShield, SpecShift and Criteo's comparator.

---

## Sources

All read 30/12/2026. "C7" is a Context7 library; the rest were read with `scrapling`. Everything is
re-worded; nothing is quoted. **Licences:** oasdiff, openapi-changes and openapi-diff are Apache-2.0;
libopenapi, Optic, Azure's tool and Schemathesis are MIT. The generators' licences were not read here, bar
those in [FW].

**oasdiff 1.46.0** — paths under <https://github.com/oasdiff/oasdiff/blob/v1.46.0/>

- [OD1] `docs/OPENAPI-31.md`
- [OD2] `LICENSE`
- [OD3] Releases 1.46.0 and 1.45.0 — <https://api.github.com/repos/oasdiff/oasdiff/releases>
- [OD4] `docs/README.md`, _Installation_
- [OD5] `docs/BREAKING-CHANGES.md`, with _Known Limitations_; the exit default is in `docs/VERSIONING.md`
- [OD6] `docs/ERRORS.md`
- [OD7] `internal/run.go`
- [OD8] `docs/OUTPUT-FORMATS.md`
- [OD9] `docs/SEVERITY-LEVELS.md`
- [OD10] `docs/CUSTOMIZING-CHECKS.md`
- [OD11] `docs/EXTENSIBLE-ENUM.md`
- [OD12] `docs/DEPRECATION.md`
- [OD13] `docs/STABILITY.md`
- [OD14] `docs/DIFF.md`, _OpenAPI Extensions_
- [OD15] `docs/CHECKS.md`, _Coverage Map_
- [OD16] `checker/rules.go`, the level given to each rule; 636 is this note's count of its registrations
- [OD17] `checker/check_request_parameters_default_value_changed.go`,
  `checker/check_request_property_default_value_changed.go`
- [OD18] `checker/check_response_status_updated.go`
- [OD19] `docs/NULLABILITY.md`
- [OD20] `checker/internal/values/open_union.go`, `checker/check_response_property_enum_value_added.go`
- [OD21] `checker/check_api_security_updated.go`
- [OD22] `docs/ALLOF.md`
- [OD23] Main branch, unreleased — `docs/EXTENSIBLE-ENUM.md` and
  `checker/check_response_property_x_extensible_enum_value_added.go`

**openapi-changes 0.6.0**, and its engine `libopenapi` 0.46.0 (pinned in its `go.mod`)

- [PC1] <https://raw.githubusercontent.com/pb33f/openapi-changes/main/README.md>
- [PC2] <https://pb33f.io/openapi-changes/configuring/> and
  <https://pb33f.io/libopenapi/what-changed/>, _Default Breaking Rules Reference_
- [PC3] <https://raw.githubusercontent.com/pb33f/openapi-changes/v0.6.0/LICENSE>
- [PC4] <https://raw.githubusercontent.com/pb33f/libopenapi/v0.46.0/what-changed/model/breaking_rules.go>
  (MIT by its file header)
- [PC5] <https://api.github.com/repos/pb33f/openapi-changes/releases/latest>
- [PC6] <https://raw.githubusercontent.com/pb33f/openapi-changes/v0.6.0/cmd/summary.go>
- [PC7] <https://raw.githubusercontent.com/pb33f/openapi-changes/v0.6.0/cmd/root.go>
- [PC8] <https://raw.githubusercontent.com/pb33f/openapi-changes/v0.6.0/cmd/report.go>
- [PC9] `contract_effect.go` and `contract_member.go`, same folder and tag as [PC4]
- [PC10] `operation.go`, same folder and tag as [PC4]
- [PC11] `security_requirement.go`, same folder and tag as [PC4]

**openapi-diff (OpenAPITools)**

- [DF1] <https://raw.githubusercontent.com/OpenAPITools/openapi-diff/master/README.md>
- [DF2] <https://openapitools.github.io/openapi-diff/test-cases/diff-results.json>, behind
  <https://openapitools.github.io/openapi-diff/test-cases/>. The 324 and 981 are this note's counts
- [DF3] <https://api.github.com/repos/OpenAPITools/openapi-diff/releases/latest>
- [DF4] <https://raw.githubusercontent.com/OpenAPITools/openapi-diff/master/TESTING.md>
- [DF5] `cli/src/main/java/org/openapitools/openapidiff/cli/Main.java`, tag 2.1.8
- [DF6] `core/src/main/java/org/openapitools/openapidiff/core/model/BackwardIncompatibleProp.java`, tag 2.1.8

**Others**

- [OP1] <https://api.github.com/repos/opticdev/optic>
- [OP2] <https://api.github.com/repos/opticdev/optic/releases/latest>
- [AZ1] <https://api.github.com/repos/Azure/openapi-diff>
- [AZ2] <https://raw.githubusercontent.com/Azure/openapi-diff/main/README.md>
- [SC1] C7 `/schemathesis/schemathesis`, `docs/index.md`
- [SC2] <https://raw.githubusercontent.com/schemathesis/schemathesis/v4.36.5/pyproject.toml>
- [SC3] <https://api.github.com/repos/schemathesis/schemathesis/releases/latest>
- [SC4] C7 `/websites/schemathesis_readthedocs_io_en_stable`, `guides/extending`

**Generators**

- [GE1] <https://raw.githubusercontent.com/vitalik/django-ninja/v1.8.0/ninja/openapi/schema.py>
- [GE2] <https://raw.githubusercontent.com/danielgtaylor/huma/main/README.md>
- [GE3] C7 `/swaggo/swag`, `README.md`
- [GE4] C7 `/juhaku/utoipa`, `utoipa/src/openapi.rs` and `utoipa-gen/src/component/features/attributes/extensions.rs`
- [GE5] <https://raw.githubusercontent.com/nitrojs/nitro/main/src/runtime/internal/routes/openapi.ts>
- [GE6] C7 `/dedoc/scramble`, `src/OpenApiVersion.php`
- [GE7] <https://raw.githubusercontent.com/rswag/rswag/master/README.md>

## Feeds

`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` — N-030, and through it N-016 and N-017;
Section 5 bears on N-014's closed-list wording and Section 6 on N-020.
`project-management/src/01-FEATURE-MAPS/MAP-NATIVE-MOBILE-SURFACE.md` — N-019. Facts and a best-supported
option only; the decision is the developer's. Date: 30/12/2026.
