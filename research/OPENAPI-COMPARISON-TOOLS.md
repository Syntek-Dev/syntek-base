# OpenAPI comparison tools — which one can report every change N-014 calls breaking

**Written**: 30/12/2026 · **Corrected**: 31/12/2026 · **Driver**: research node N-030 on
`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` · **Feeds**: that map's N-016 and N-045, and
`MAP-NATIVE-MOBILE-SURFACE.md` N-019

**How each fact was established:**

- **[M], measured.** An independent check on 30/12/2026 ran the released tools on about 110 small planted
  pairs of documents. [M] marks each result recorded from it. **Its raw output is not kept in this
  repository**, so those results cannot be inspected here, only repeated.
- **Section 9, measured separately.** Its results come from a spike run on 31/12/2026 on a stand-in API. Its code
  and raw output were discarded, so they too can only be repeated.
- **Unmarked, read.** Taken from the cited source, on 30/12/2026 or, where Sources says so, 31/12/2026. The
  record of the check does not say which unmarked cells it also ran, so an unmarked cell is not confirmed.
- **Not stated** means the sources read do not say; it does not mean no.
- **Inferred** marks a conclusion of this note, not of a source.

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

**The wrapper has to check the input first.** oasdiff reads a Swagger 2.0 document, or an empty one, as clean
[M], so exit code 0 alone does not prove that anything was compared (Section 7).

**Its defaults are looser than N-014 in five places**, so the wrapper must carry a severity file:

1. a changed, added or removed request default is only information;
2. a removed error status is only information;
3. a removed **optional** response field is only information;
4. removing something already marked `deprecated` is only information;
5. a removed request field or parameter is a warning, so the gate must fail on warnings too.

**It takes a plain `enum` as closed and wants the open lists marked.** N-014 first marked the closed ones; Sam
chose the open ones on 31/12/2026 (N-058), so the two now agree (Section 5).

**openapi-changes 0.6.0 is the credible second choice.** Its defaults are nearer N-014 on changed defaults,
error statuses and removed fields, and it sees callbacks and `4XX` replies, which oasdiff misses [M]. But it
passes a new pattern, a new scope, and sign-in newly required where the old document had no `security` [M].
Its rules are coarser, it has no marking for an open list, and its exit code does not separate a break from
a failure. **openapi-diff 2.1.8 is ruled out for now**: it does not compare types in OpenAPI 3.1 documents,
the version most of the generators read here emit, it refuses 3.2, and it passes a higher `minLength` [M].

**Decided on 31/12/2026** (N-016): oasdiff, a replay of recorded requests, and a
proof for each reported break (Section 9).

---

## Claims

### 1. The candidates

| Tool                                  | OpenAPI 3.0 / 3.1 / 3.2                                                                                                                       | Licence                                                | Last release and state                                                                                                               |
| ------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| **oasdiff**                           | Yes / yes, with two stated gaps / read, and a removed `query` operation is caught [M]; its authors say 3.2 support is still being built [OD1] | Apache-2.0 [OD2]                                       | 1.46.0, 16/12/2026 [OD3]. Active. Its notes warn that this release changes some results and advise pinning the last one if surprised |
| **openapi-changes** (pb33f)           | 3.x stated; its rules carry 3.1 and 3.2 entries [PC1] [PC2]. 3.2 is read, and a removed `query` operation is caught [M]                       | Apache-2.0 [PC3]; its engine `libopenapi` is MIT [PC4] | 0.6.0, 21/12/2026 [PC5]. Active, below 1.0                                                                                           |
| **openapi-diff** (OpenAPITools)       | 3.0 stated [DF1] / 3.1 read but partly compared (below) / **3.2 refused, with exit 2** [M]                                                    | Apache-2.0 [DF1]                                       | 2.1.8, 21/12/2026 [DF3]. Active; a conversion to 3.1 is planned and does not exist yet [DF4]                                         |
| **Optic**                             | Not read                                                                                                                                      | MIT [OP1]                                              | 1.0.9, 10/08/2025 [OP2]. **Repository archived** [OP1]. Ruled out                                                                    |
| **Azure openapi-diff** (`oad`)        | Not read                                                                                                                                      | MIT [AZ1]                                              | **Retired 01/07/2026** by its own README [AZ2]. Ruled out                                                                            |
| **Schemathesis**                      | 2.0, 3.0, 3.1 and 3.2 [SC1]                                                                                                                   | MIT [SC2]                                              | 4.36.5, 22/12/2026 [SC3]. Active. **Not a document comparer**: it sends requests to a running API                                    |
| **Specmatic**                         | OpenAPI and Swagger, versions not stated [SM1]                                                                                                | MIT [SM2]                                              | 2.58.3, 29/12/2026 [SM3]. Active. Considered, not chosen                                                                             |
| **Bump.sh CLI**                       | 3.x, and Swagger 2.0 [BU1]                                                                                                                    | MIT [BU2]                                              | 2.12.0, 23/10/2026 [BU3]. Active. Considered, not chosen                                                                             |
| **`openapi-diff` on npm** (Atlassian) | OpenAPI 3 and Swagger 2; 3.1 not stated [ND1]                                                                                                 | Apache-2.0 [ND2]                                       | 0.24.1, 06/08/2025 [ND2]. A separate tool from the OpenAPITools one. Considered, not chosen                                          |
| **Criteo's comparator**               | 2.0 to 3.0.0 only, so no 3.1 [CR1]                                                                                                            | Apache-2.0 [CR1]                                       | 0.8.3, 13/11/2025 [CR2]. Considered, not chosen                                                                                      |

**oasdiff's two stated 3.1 gaps:** dynamic references are not followed, and reusable path items under
`components` are dropped silently [OD1].

**openapi-diff's own 3.1 suite has 981 cases:** 324 pass, 123 are labelled bugs, 450 are not covered yet, and
84 never will be [DF2] [DF4].

**Why the last four are not chosen:**

- **Specmatic** needs Java, 17 or later for its install script [SM4]. It misses tighter limits, changed
  defaults, new scopes and removed optional fields [M]; its published rules also call removing an optional
  response field compatible [SM5].
- **Bump.sh CLI** sends the documents to a hosted service: given two files, its `diff` command posts both to
  the Bump.sh API [BU4].
- **The npm `openapi-diff`** lists parameters, sign-in and callbacks as not supported [ND1]. It was not
  examined case by case.
- **Criteo's comparator** cannot read 3.1, which most of the generators in Section 6 emit. It is a .NET tool
  [CR1].

**Schemathesis belongs to the other half of the gate.** Its documentation shows a custom check that sends
the same request to a second server and compares status and body [SC4]. That is a replay, which is
the second part of the gate N-016 settled.

### 2. Installing, running and adjusting them

| Subject            | oasdiff 1.46.0                                                                                                                                                                                                                                            | openapi-changes 0.6.0                                                                                                                                                                               | openapi-diff 2.1.8                                                                                           |
| ------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| Without Docker     | Binaries with a checksum file for Linux, macOS and Windows, on x64 and arm64; also `.deb`, `.rpm`, `.apk`, Homebrew, npm (since 1.45.0, with no install-time script), asdf and `go install` [OD3] [OD4]                                                   | Binaries with checksums for the same systems; Homebrew, npm and an install script [PC5] [PC1]                                                                                                       | Needs Java 8 or later; Homebrew, or Maven Central for the library [DF1]. The release carries no binary [DF3] |
| WSL                | The Linux binary (inferred)                                                                                                                                                                                                                               | The Linux binary (inferred)                                                                                                                                                                         | Any system with Java (inferred)                                                                              |
| Exit codes         | **0 even when breaks are found**, unless `--fail-on` is given [OD5]. Then **0 clean, 1 a break, every other code not run** [M]: among them 100 bad flag, 102 not loaded, 103 no match, 106 unreadable severity file, 122 unmergeable `allOf` [OD7] [OD24] | `summary` exits 1 on a break, and **1 on any failure as well** [PC6] [PC7]. `report`, the JSON command, exits 0 when it finds breaks [PC8]                                                          | 1 on a break with `--fail-on-incompatible`; 2 on an error [DF5], a 3.2 document included [M]                 |
| Machine output     | JSON, YAML, JUnit, GitHub annotations, Markdown, HTML, with a published schema for the JSON [OD8]                                                                                                                                                         | JSON, Markdown, HTML [PC1]                                                                                                                                                                          | JSON, Markdown, AsciiDoc, HTML, text [DF5]                                                                   |
| Changing severity  | Per rule, by name, to error, warning, information or off. A level set this way is used as set **everywhere**, so it also switches off the tool's own case-by-case adjustments [OD9]                                                                       | Per object and property, for added, modified and removed [PC2]. One setting covers requests and responses alike [PC9]                                                                               | On or off per named property [DF6]. A changed default has no property [DF2]                                  |
| Adding a rule      | Go code inside the tool itself, so a fork or an upstream change [OD10]                                                                                                                                                                                    | Not stated for the command line                                                                                                                                                                     | A Java plugin for `x-` fields; a path matcher [DF1]                                                          |
| Vendor extensions  | Rules read `x-extensible-enum`, `x-sunset` and `x-stability-level` [OD11] [OD12] [OD13]. `diff` reports any `x-` change, but not as breaking or otherwise [OD14]                                                                                          | Removing any schema `x-` field is breaking by default; adding or changing one is not [PC4]. One setting, `schema.extensions`, covers **all** extensions together [M] [PC4]; none names a single one | Not compared without a plugin [DF2]                                                                          |
| Knowing its limits | Lists every possible edit of a document and says which are covered, waived or outside the contract [OD15]. Prints a notice when the documents differ but it has nothing to report [OD26]                                                                  | Not stated                                                                                                                                                                                          | Publishes every test case with its result, wrong ones included [DF2]                                         |

**Where oasdiff's documentation and the check disagree**, the measured result is kept:

- `docs/ERRORS.md` gives 101 for invalid flags [OD6]. The check got 100 for a bad flag. The source has both:
  100 is the general failure code and 101 is returned by some flag checks [OD7] [OD24].
- The same page says a valid OpenAPI 3 document is expected [OD6], but a Swagger 2.0 one is read as clean [M].

### 3. N-014 case by case, at default settings

**B** reported as breaking · **W** oasdiff's warning level · **O** reported, but not as breaking ·
**-** not detected. Schemathesis compares no documents, so it is **-** throughout. The other candidates in
Section 1 were not read case by case (not stated).

Sources by column, unless a cell names another: oasdiff [OD16], openapi-changes [PC4] and [PC9],
openapi-diff [DF2], whose results are for OpenAPI 3.1 documents. **[M]** in a cell means that result was
measured; the rest were read. The unmarked openapi-changes cells were read from its source and follow its
default rules, so treat them as **inferred**.

| N-014 case                                          | N-014 says              | oasdiff 1.46.0                                                                                                                                                                               | openapi-changes 0.6.0                                                                                                      | openapi-diff                                                                                                              |
| --------------------------------------------------- | ----------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| Stricter validation: a new or tighter limit         | Breaking                | **B**                                                                                                                                                                                        | **B**                                                                                                                      | **B** for `maxLength`, `minimum` and `maximum` [M]. **O** for a higher `minLength`, or a new `minItems` or `maxItems` [M] |
| Stricter validation: a pattern added                | Breaking                | **B**; a **changed** pattern is **W**                                                                                                                                                        | **O** when added [M]; B when changed                                                                                       | **B**                                                                                                                     |
| Looser validation: a limit raised or removed        | Not breaking            | O                                                                                                                                                                                            | O                                                                                                                          | O                                                                                                                         |
| Looser validation: a pattern removed from a request | Not breaking            | O                                                                                                                                                                                            | O                                                                                                                          | **B**, wrongly [M]; its own tests call this wrong                                                                         |
| New required input                                  | Breaking                | **B**, even where it has a default                                                                                                                                                           | **B** for a new one [PC10]. **O** when an optional parameter becomes required and the old document left `required` out [M] | **B**                                                                                                                     |
| New optional input                                  | Not breaking            | O                                                                                                                                                                                            | O; an added request body is B even when optional                                                                           | O                                                                                                                         |
| Changed default                                     | Breaking                | **O** for changed, added and removed [OD17]                                                                                                                                                  | **B** when changed; **O** when added or removed [M]                                                                        | **O**                                                                                                                     |
| Changed sort order                                  | Breaking                | **-**                                                                                                                                                                                        | **-**                                                                                                                      | **-**                                                                                                                     |
| Changed page size                                   | Breaking                | As a default if declared as one; a lower maximum is **B**; otherwise **-**                                                                                                                   | The same, where a changed default is **B**                                                                                 | As a default, so **O**; a lower maximum is **B**; otherwise **-**                                                         |
| Changed success status                              | Breaking                | **B**, as a removal and an addition [OD18]                                                                                                                                                   | **B**                                                                                                                      | **B**                                                                                                                     |
| Changed error status                                | Breaking                | **O** [OD18]                                                                                                                                                                                 | **B**                                                                                                                      | **B**                                                                                                                     |
| Changed error code in the body                      | Breaking                | Only if the codes are listed: the new one **B**, the lost one O. Otherwise **-**                                                                                                             | The same                                                                                                                   | The same                                                                                                                  |
| New error code for a new fault                      | Not breaking            | A new status is O. A new code is **B** on a closed list, nothing on an open one                                                                                                              | A new status is O. A new code is B on a closed list                                                                        | A new status is O. A new code is B on a closed list                                                                       |
| Response field can now be null                      | Breaking                | **B** in each common form [OD19]                                                                                                                                                             | **B**                                                                                                                      | **-** in 3.1; seen in 3.0 [M]                                                                                             |
| Response field can now be missing                   | Breaking                | **B**                                                                                                                                                                                        | **B**                                                                                                                      | **B**                                                                                                                     |
| New response field                                  | Not breaking            | O; **B** where the object forbids extra fields [OD9]                                                                                                                                         | O; B where the object forbids extra fields                                                                                 | O                                                                                                                         |
| New response value, **closed** list                 | Breaking                | **B** for a plain `enum`                                                                                                                                                                     | **B**                                                                                                                      | **B**                                                                                                                     |
| New response value, **open** list                   | Not breaking (inferred) | Not reported if `x-extensible-enum` **replaces** `enum`, or if an `anyOf` of the list and plain text is used [M] [OD11] [OD20]. `x-extensible-enum` beside `enum` does not open the list [M] | B for a plain `enum`; O for the `anyOf` form. No marking read                                                              | B for a plain `enum`; `anyOf` is not compared in 3.1                                                                      |
| A value removed from a request list                 | Breaking                | **B** [M]                                                                                                                                                                                    | **B** [M]                                                                                                                  | **B** [M]                                                                                                                 |
| Removed response field                              | Breaking                | **B** if it was required; **O** if optional                                                                                                                                                  | **B**                                                                                                                      | **B** if it was required; **O** if optional                                                                               |
| Removed request field or parameter                  | Breaking                | **W**; **B** where the object forbids extra fields [OD9]                                                                                                                                     | **B**                                                                                                                      | Parameter **B**; body field **O**                                                                                         |
| Removed endpoint                                    | Breaking                | **B**; **O** if it was `deprecated`; **-** once its `x-sunset` date has passed [OD12]                                                                                                        | **B**, also after an `x-sunset` date has passed [M]                                                                        | **B**                                                                                                                     |
| Renamed field or endpoint                           | Breaking                | Seen as a removal and an addition, so as the removal rows                                                                                                                                    | The same                                                                                                                   | The same                                                                                                                  |
| Changed type                                        | Breaking                | **B** for a body field or a plain parameter [M]. Inside an object parameter: **B** if narrower, **W** if unrelated [M] [OD27]                                                                | **B** when incompatible in that direction                                                                                  | **-** in 3.1; seen in 3.0 [M]                                                                                             |
| Sign-in now required on an open endpoint            | Breaking                | **B** [OD21]                                                                                                                                                                                 | **O** where `security` was absent; **B** where an empty alternative is removed [M] [PC10]                                  | **O**; its own tests call this wrong                                                                                      |
| An accepted sign-in method removed                  | Breaking                | **B** [OD21]                                                                                                                                                                                 | **B** [PC10]                                                                                                               | **B**                                                                                                                     |
| A new permission scope required                     | Breaking                | **B** [OD21]                                                                                                                                                                                 | **O** [M] [PC11]                                                                                                           | **B** [M]                                                                                                                 |
| Changed message wording                             | Not breaking            | **-**                                                                                                                                                                                        | **-**                                                                                                                      | **-**                                                                                                                     |

N-014 does not name removals, renames, type or sign-in changes, or a value removed from a request list. They
count as breaking under its rule that an unlisted change is breaking.

**One disagreement:** openapi-diff's published suite passes its case for a higher `minLength` [DF2], while the
check found that 2.1.8 lets the change through. The measured result is kept. In 2.1.8 the rule for it is off
by default [DF6].

**Gaps in oasdiff that a severity file cannot close:**

- **A removal after its `x-sunset` date is not reported at all** [OD12]. The document must not carry that
  field, or the wrapper must strip it.
- **Endpoints marked `draft` or `alpha` are skipped** unless `--stability-level draft` is given [OD13].
- **Changes under `allOf` drop to a warning.** `--flatten-allof` restores the level, but loses extensions,
  conditional rules and `unevaluatedProperties` on the merged parts [OD22]. Failing on warnings avoids
  that trade (inferred).
- **The status check skips `default` and ranges such as `4XX`** [M], because it reads only whole numbers
  [OD18].
- **Not checked at all:** callbacks and parameters described by `content` [M] [OD5]; fields inside a header
  object [OD5]; a query parameter's `style`, `explode` and `allowReserved`, and OAuth flows [M] [OD25]; and
  `unevaluatedProperties: false`, which is not treated as forbidding extra fields [M] [OD5].

openapi-changes catches callbacks, `content` parameters, `default` and `4XX` replies, and removals after a
sunset date [M].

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

**Sam chose option A, marking the open lists, on 31/12/2026** (N-058 on the driving map). Both options are kept
here as the record of what was weighed. The open form is `x-extensible-enum` in place of `enum` (N-016, Section 9).

**The facts:**

- N-014 marked a **closed** list in the document when this was written. **No tool compared in Section 3 has a marking for closed**
  [OD11] [PC2] [DF2].
- In oasdiff a plain `enum` is closed. An open list is written in one of two forms [M]:
  - `x-extensible-enum` **in place of** `enum`. Beside `enum` it has no effect on a new value;
  - an `anyOf` of the list and plain text, which is ordinary JSON Schema and needs no vendor field. It is also
    the only form openapi-changes appears to accept.
- **Moving a plain list to either form is itself reported as breaking, once** [M].

| Effect (inferred unless marked) | Option A: mark the **open** lists                                                          | Option B: mark the **closed** lists, as N-014 first said                                                                |
| ------------------------------- | ------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------- |
| What the document carries       | Each open list in one of the two forms above; a closed list is a plain `enum`              | A marking of our own on each closed list; an open list is a plain `enum`                                                |
| What the wrapper does           | Nothing extra; oasdiff reads both forms today                                              | Rewrites each unmarked list into an open form, replacing `enum`, in temporary copies of both documents before comparing |
| A forgotten marking             | Blocks a merge: an open list is treated as closed                                          | **Hides** a break: a closed list is treated as open                                                                     |
| Moving an existing plain list   | Reported as breaking once [M]                                                              | Does not arise: an open list stays a plain `enum`                                                                       |
| N-014's wording                 | One sentence changes                                                                       | Stays                                                                                                                   |
| Client generators               | See the open form, so each one MAP-NATIVE-MOBILE-SURFACE N-019 uses must be tested with it | See a plain `enum`, and may treat the list as closed                                                                    |

After 1.46.0, oasdiff's main branch adds a report of a new value on an open list, documented as information
[OD23]. Under either option, a gate that failed on everything unlisted would then start to fail on it.

### 6. Which OpenAPI version each framework emits

| Framework          | Generator                                                   | Version emitted                                                                                                           | Basis                    |
| ------------------ | ----------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- | ------------------------ |
| Django, plain      | None found [FW]                                             | —                                                                                                                         | —                        |
| Django Ninja 1.8.0 | Built in                                                    | 3.1.0, fixed in source                                                                                                    | [GE1]                    |
| Go                 | None in the standard library [FW]; Huma 2.41.0, third party | 3.1.0, with a 3.0.3 copy served beside it                                                                                 | [GE2]                    |
| Go                 | swag 1.16.6, third party                                    | **Swagger 2.0**, which oasdiff reads as clean instead of refusing [M]. Its 2.0.0 release candidates add 3.1 behind a flag | [GE3]                    |
| Rust, Axum         | utoipa 6.0.0, third party                                   | 3.1.0 by default; 3.2.0 by choice                                                                                         | [GE4]                    |
| Next               | None listed in its documentation [FW]                       | —                                                                                                                         | —                        |
| Nuxt / Nitro       | Built in, experimental; Nitro 2.14.0                        | 3.1.0                                                                                                                     | [GE5]                    |
| Angular SSR        | Not stated [FW]                                             | Not stated                                                                                                                | —                        |
| Laravel            | Scramble 0.13.55, third party                               | 3.1.2 by default; 3.2.1 by choice                                                                                         | [GE6]                    |
| Rails              | rswag, third party                                          | Written by the author in a settings file; its examples use 3.0.x. Its README says it is seeking maintainers               | [GE7], unreleased branch |

[FW] is `research/API-VERSION-CONVERSION-BY-FRAMEWORK.md`, Section 1.

**So the tool must handle 3.0 and 3.1 now, and 3.2 soon.** oasdiff can compare a 3.0 document with a 3.1
one through `--auto-upgrade`, which is off by default [OD1]. **Where a framework has no generator, the
document is written by hand**, and the gate then checks what its author wrote, not what the code does
(inferred).

### 7. The in-repository option

- **A full comparer of our own is poorly supported by the facts (inferred).** oasdiff has 815 rules:
  375 at error, 24 at warning and 416 at information [OD16]. Direction, shared references, three spellings
  of null and combined schemas each change the verdict, and openapi-diff, a mature project, still fails most
  of its own 3.1 cases [DF2].
- **A thin wrapper is well supported (inferred).** It would:
  - fetch a pinned version and check its checksum;
  - **before comparing, check that each document says `openapi: 3.x` and has at least one path**, because
    oasdiff reads Swagger 2.0 and empty documents as clean [M]. The map's S-02 says how the gate
    reports a project with no API: clean, with a note;
  - run `changelog` with `--stability-level draft` and the severity file, failing on warnings at least;
  - refuse or strip `x-sunset`;
  - treat exit 0 as clean, exit 1 as a break, and **every other code**, or a missing binary, as **not run**,
    which S-02 asks for;
  - pass a severity to `--fail-on`, never `MISSING-VERSION-BUMP`: that policy also exits 1 when it cannot
    judge, and it cannot judge a dated version [OD28];
  - **show the notice oasdiff prints when edits go unreported**. The text report carries it and the JSON one
    does not [OD26]. It appears only when there is nothing else to report, so an unreported edit beside a
    reported one gets no notice.
- **The severity file lists only the rules whose level changes.** Naming a rule fixes its level everywhere
  [OD9]. Naming the removed-request-field rule at its present warning level, for example, would also stop its
  rise to an error where the object forbids extra fields.
- **"An unlisted change counts as breaking" can be enforced (inferred):** fail at information level, and
  turn off by name only the rules N-014 lists as safe. A rule added by an upgrade then fails until someone
  classifies it. Turning off the rule for a new response field also hides that change on an object that
  forbids extra fields, so the wrapper would have to test for that case itself. Edits oasdiff waives still
  pass unseen; its coverage listing names them [OD15].

### 8. The best-supported option

**oasdiff 1.46.0, pinned, inside a thin wrapper with a severity file, beside a replay of recorded
requests.** The reasons, in order:

1. It reports every documented N-014 case except the Section 3 gaps, and each default that is too loose
   can be raised by name.
2. Of the three tools compared in Section 3, only it has a marking for an open list.
3. Its exit codes separate a break from a failure to look, once the wrapper has checked the input.
4. It needs no language runtime, so no framework is favoured, and MAP-NATIVE-MOBILE-SURFACE N-019 can use
   the same binary.
5. Apache-2.0 allows use and redistribution.

**The costs:** its results move between releases, so an upgrade needs the planted-break fixtures re-run;
3.2 support is unfinished; and the one client generator tried reads the two open forms very differently (Section 9).

### 9. The gate, run

A throwaway spike on 31/12/2026 answered N-016. It ran oasdiff 1.46.0, its checksum verified, on Linux. The API
was a small stand-in written as plain functions, tied to no framework; requests were recorded from its old version
and replayed through conversion scripts against its new one. The code and raw output were discarded.

19 planted changes were judged by five rules. The severity file raised the changed-default rules, a removed error
status and a removed optional reply field to errors, and warnings failed too.

| Rule                                   | Wrong verdicts of 19 | What it got wrong                                                                                    |
| -------------------------------------- | -------------------- | ---------------------------------------------------------------------------------------------------- |
| Document comparison only               | 8                    | Refused six properly handled changes; missed a changed sort order and an unrecorded behaviour change |
| Replay only                            | 6                    | Missed every break no recording exercised                                                            |
| Both, and any script exists            | 5                    | Let four breaks through beside an unrelated or incomplete script                                     |
| Both, and the endpoint has a recording | 5                    | Passed a tighter length limit, because the recorded value was short                                  |
| **Both, and each break is proved**     | **1**                | A behaviour change on an endpoint with no recording                                                  |

- **Proved** means an example on the reported endpoint gives a wrong result with the scripts off and the right one
  with them on. A change handled by a new endpoint is declared instead.
- **The proof also refused** an optional input whose removal loses a value old callers get back. That is right: no
  script can restore it, so it goes to N-013.
- **Read as not run:** an empty document and Swagger 2.0, by the wrapper's own check, and a missing file, by
  oasdiff's exit code 102.

**The two open forms, through OpenAPI Generator 7.29.0** [GE8] (`kotlin` and `swift6`, default options; output read, not
compiled):

| Form                                   | oasdiff, new value added | Generated Kotlin and Swift                                                |
| -------------------------------------- | ------------------------ | ------------------------------------------------------------------------- |
| Plain `enum`                           | A break                  | A closed enum type                                                        |
| `x-extensible-enum` in place of `enum` | Clean                    | Plain text: an unknown value is safe, and the known values are not listed |
| `anyOf` of the list and plain text     | Clean                    | **An empty type**, so the value is lost                                   |

**Not tested:** any real framework, CI, another client generator, or a list used in a request.

---

### 10. The migration check, run

A throwaway spike on 31/12/2026 tested N-045: how CI stops a migration that breaks a supported version. It used Django
6.1.4 and PostgreSQL 18.7. An old version returned a full name, a fax number, a total and tags; the newest dropped the
fax and tags and split the name. Seventeen changes were planted, six that should pass and eleven that should fail. An
independent check added the last three kinds, after finding that rows alone missed a change that breaks old writes.

- **Empty:** migrate an empty database, write rows with the new code, then compare the old version's replies.
- **Names:** compare the columns and tables a migration removes with the field names the supported versions return.
- **Rows:** write rows with the **previous release's code**, migrate them, then compare the old version's replies.
- **Rows and writes:** the same, then send the old version's writes again and compare once more.

| Planted change                                    | Should | Empty    | Names    | Rows     | Rows and writes |
| ------------------------------------------------- | ------ | -------- | -------- | -------- | --------------- |
| No schema change                                  | pass   | pass     | pass     | pass     | pass            |
| Drop a column no version returns                  | pass   | pass     | pass     | pass     | pass            |
| Rename a column properly                          | pass   | pass     | pass     | pass     | pass            |
| Drop a column the script can work out             | pass   | pass     | **fail** | pass     | pass            |
| Drop a column whose version has retired           | pass   | pass     | **fail** | pass     | pass            |
| Add a column and fill old rows properly           | pass   | pass     | pass     | pass     | pass            |
| Drop a column an old handler still reads          | fail   | fail     | fail     | fail     | fail            |
| Drop it, and the old reply sends a blank          | fail   | fail     | fail     | fail     | fail            |
| Rename by dropping and adding, so values go       | fail   | **pass** | fail     | fail     | fail            |
| Work a dropped value out wrongly                  | fail   | fail     | fail     | fail     | fail            |
| Drop a column by raw SQL                          | fail   | fail     | **pass** | fail     | fail            |
| Shorten a column, so values are cut               | fail   | fail     | **pass** | fail     | fail            |
| Drop a table, and the old reply sends no tags     | fail   | fail     | fail     | fail     | fail            |
| A data step overwrites existing values            | fail   | **pass** | **pass** | fail     | fail            |
| A new column is read before old rows are filled   | fail   | **pass** | **pass** | fail     | fail            |
| A migration deletes rows                          | fail   | **pass** | **pass** | fail     | fail            |
| A new required column that old writes do not fill | fail   | fail     | **pass** | **pass** | fail            |
| **Right, of 17**                                  |        | 13       | 9        | 16       | 17              |

- **An empty database hides lost data.** All four it missed damage only rows that existed before the migration.
- **Rows alone hide broken writes,** so the check needs both halves.
- **Names say little.** Scripts read reply fields, not columns, and a removal says nothing about whether the value
  survives another way. Its score is generous: the test columns share names with the reply fields, and a dropped table was
  matched to its field by hand. It was not given the list of retired versions, which could clear one false alarm.
- **The rows must hold real values.** With blank faxes, no discounts and no tags, Rows fell from 16 to 12. A test that
  every field the old version returns has a real value would have named the blank fax and the missing tags, but not the
  discount, which that version never returns.
- **It is not tied to Django** (inferred). It needs the previous release running, the new migrations and HTTP replies.
- **It would refuse a deliberate correction** of stored values, and a legal removal (N-074), unless the change declares it
  (inferred).

**The same check from a stored history (Sam's design, run).** One JSON file recorded, for the old version, the last
migration it shipped with, its rows, its writes and its expected replies. CI migrated an empty database to that point,
loaded the rows, applied the later migrations and compared. It got **17 of 17**, from a file of about 2 KB, using only the
new code. It depends on the recorded migration still existing, so a migration that a supported version names cannot be
deleted, a squash included.

**Replies were compared exactly.** A checker found that a harmless new reply field then fails, so the real check must compare
the recorded fields and ignore others.

**A checker found one false failure:** a migration that inserts reference data clashes with stored rows for the same table.

**Not tested:** third-party packages' own migrations, encrypted columns, row-level security, generated ids and times, large
tables, locks, the previous release still running against the new schema during a deploy, and any
other framework. Replies were built by plain functions, not sent over HTTP. A value the reply depends on but never shows
can still slip through.

## What is not known

- **Whether the unmarked cells in Section 3 hold in practice.** The check's raw output is not kept, and
  N-016's spike planted 19 changes without recording a result for each row, so S-02's fixtures should plant one
  break per row.
- **openapi-changes:** its unmarked cells rest on reading its engine. Whether the released command applies
  every one was not confirmed.
- **openapi-diff:** its published results track the main branch, not 2.1.8 exactly, and its authors say
  the suite says nothing about how two 3.0 documents compare [DF4].
- **3.2-only features:** beyond the removed `query` operation, no list of what oasdiff or openapi-changes
  misses was found.
- **Whether each generator can write a vendor field on a list.** utoipa and swag document `x-` fields on a
  schema or field [GE3] [GE4]; the others were not checked for it.
- **Client generators** beyond OpenAPI Generator 7.29.0 for Kotlin and Swift (Section 9): none was tried, and
  none for TypeScript. Whether the generated code compiles was not checked.
- **Smaller and newer tools** seen in a search but not examined: oastools, openapi-bc-checker, Breakwatch,
  SpecShield and SpecShift.

---

## Sources

Read 30/12/2026, except those marked **(31/12)**, read or re-read on 31/12/2026. "C7" is a Context7 library;
the rest were read at the address given, with `scrapling`, the GitHub API or a plain request. Everything is
re-worded; nothing is quoted.

**The [M] results have no source here.** They come from the independent check of 30/12/2026, whose raw output
is not kept in the repository.

**Licences:** oasdiff, openapi-changes, openapi-diff, the npm `openapi-diff`, Criteo's comparator and OpenAPI Generator are
Apache-2.0. libopenapi, Optic, Azure's tool, Schemathesis, Specmatic, the Bump.sh CLI, Django Ninja, Huma,
swag, Nitro, Scramble and rswag are MIT; utoipa is MIT or Apache-2.0. **No licence was seen** for the
documentation sites of pb33f and Specmatic, or for the GitHub, npm and crates.io release records: facts only.

**oasdiff 1.46.0** — paths under <https://github.com/oasdiff/oasdiff/blob/v1.46.0/>

- [OD1] `docs/OPENAPI-31.md`
- [OD2] `LICENSE`
- [OD3] Releases 1.46.0 and 1.45.0 — <https://api.github.com/repos/oasdiff/oasdiff/releases>
- [OD4] `docs/README.md`, _Installation_
- [OD5] `docs/BREAKING-CHANGES.md`, with _Known Limitations_; the exit default is in `docs/VERSIONING.md`
- [OD6] `docs/ERRORS.md`
- [OD7] `internal/run.go` (31/12)
- [OD8] `docs/OUTPUT-FORMATS.md`
- [OD9] `docs/SEVERITY-LEVELS.md`
- [OD10] `docs/CUSTOMIZING-CHECKS.md`
- [OD11] `docs/EXTENSIBLE-ENUM.md`
- [OD12] `docs/DEPRECATION.md`
- [OD13] `docs/STABILITY.md`
- [OD14] `docs/DIFF.md`, _OpenAPI Extensions_
- [OD15] `docs/CHECKS.md`, _Coverage Map_
- [OD16] `checker/rules.go` and `checker/bound_rules.go` (31/12). Counted from the source: 635 hand-written
  rules and 180 generated ones, the same totals as the check recorded
- [OD17] `checker/check_request_parameters_default_value_changed.go`,
  `checker/check_request_property_default_value_changed.go`
- [OD18] `checker/check_response_status_updated.go`
- [OD19] `docs/NULLABILITY.md`
- [OD20] `checker/internal/values/open_union.go`, `checker/check_response_property_enum_value_added.go`
- [OD21] `checker/check_api_security_updated.go`
- [OD22] `docs/ALLOF.md`
- [OD23] Main branch, unreleased — `docs/EXTENSIBLE-ENUM.md` and
  `checker/check_response_property_x_extensible_enum_value_added.go`
- [OD24] `internal/errors.go` (31/12)
- [OD25] `checker/coverage/waivers.go` (31/12)
- [OD26] `formatters/format_text.go` and `formatters/format_json.go` (31/12)
- [OD27] `checker/check_request_parameters_type_changed.go` and
  `checker/check_request_parameter_property_type_changed.go` (31/12)
- [OD28] `docs/VERSIONING.md` (31/12)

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
  <https://openapitools.github.io/openapi-diff/test-cases/> (31/12). The case totals are this note's counts
- [DF3] <https://api.github.com/repos/OpenAPITools/openapi-diff/releases/latest>
- [DF4] <https://raw.githubusercontent.com/OpenAPITools/openapi-diff/master/TESTING.md>, with _Adding or
  changing a case_ for the labels (31/12)
- [DF5] `cli/src/main/java/org/openapitools/openapidiff/cli/Main.java`, tag 2.1.8
- [DF6] `core/src/main/java/org/openapitools/openapidiff/core/model/BackwardIncompatibleProp.java`, tag 2.1.8 (31/12)

**Others**

- [OP1] <https://api.github.com/repos/opticdev/optic>
- [OP2] <https://api.github.com/repos/opticdev/optic/releases/latest>
- [AZ1] <https://api.github.com/repos/Azure/openapi-diff>
- [AZ2] <https://raw.githubusercontent.com/Azure/openapi-diff/main/README.md>
- [SC1] C7 `/schemathesis/schemathesis`, `docs/index.md`
- [SC2] <https://raw.githubusercontent.com/schemathesis/schemathesis/v4.36.5/pyproject.toml>
- [SC3] <https://api.github.com/repos/schemathesis/schemathesis/releases/latest>
- [SC4] C7 `/websites/schemathesis_readthedocs_io_en_stable`, `guides/extending`
- [SM1] <https://raw.githubusercontent.com/specmatic/specmatic/2.58.3/README.md> (31/12)
- [SM2] `License.md`, same repository and tag (31/12)
- [SM3] <https://api.github.com/repos/specmatic/specmatic/releases> (31/12)
- [SM4] <https://docs.specmatic.io/download> (31/12)
- [SM5] <https://docs.specmatic.io/spec_driven_api_development/backward_compatibility_rules> (31/12)
- [BU1] <https://raw.githubusercontent.com/bump-sh/cli/v2.12.0/README.md> (31/12)
- [BU2] The same README, _License_, and <https://registry.npmjs.org/bump-cli> (31/12)
- [BU3] <https://api.github.com/repos/bump-sh/cli/releases> (31/12)
- [BU4] `src/core/diff.ts`, same repository and tag (31/12)
- [ND1] The README, and `docs/OPENAPI3.md` in the 0.24.1 package:
  <https://cdn.jsdelivr.net/npm/openapi-diff@0.24.1/docs/OPENAPI3.md> (31/12)
- [ND2] <https://registry.npmjs.org/openapi-diff> (31/12)
- [CR1] <https://raw.githubusercontent.com/criteo/openapi-comparator/v0.8.3/README.md> (31/12)
- [CR2] <https://api.github.com/repos/criteo/openapi-comparator/releases> (31/12)

**Generators**, with licences read 31/12/2026 from each repository or package record

- [GE1] <https://raw.githubusercontent.com/vitalik/django-ninja/v1.8.0/ninja/openapi/schema.py>
- [GE2] `api.go` and `openapi.go`, <https://github.com/danielgtaylor/huma/tree/v2.41.0> (31/12)
- [GE3] `README.md` at tags v1.16.6 and v2.0.0-rc6, <https://github.com/swaggo/swag> (31/12); C7 `/swaggo/swag`
- [GE4] `utoipa/src/openapi.rs`, <https://github.com/juhaku/utoipa/tree/utoipa-6.0.0> (31/12); C7
  `/juhaku/utoipa`, `utoipa-gen/src/component/features/attributes/extensions.rs`
- [GE5] <https://cdn.jsdelivr.net/npm/nitropack@2.14.0/dist/runtime/internal/routes/openapi.mjs> (31/12)
- [GE6] `config/scramble.php` and `src/Support/Generator/OpenApi.php`,
  <https://github.com/dedoc/scramble/tree/v0.13.55> (31/12)
- [GE7] <https://raw.githubusercontent.com/rswag/rswag/master/README.md>
- [GE8] OpenAPI Generator 7.29.0, the client generator run in Section 9; licence read at
  <https://raw.githubusercontent.com/OpenAPITools/openapi-generator/v7.29.0/LICENSE> (31/12)

## Feeds

`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md` — N-030, and through it N-016 and N-017;
Section 5 fed N-058, which marks the open lists, Section 6 bears on N-020, and Section 9 settled N-016.
`project-management/src/01-FEATURE-MAPS/MAP-NATIVE-MOBILE-SURFACE.md` — N-019. This note holds the facts;
the decisions are in those rows. Date: 30/12/2026, corrected 31/12/2026.
