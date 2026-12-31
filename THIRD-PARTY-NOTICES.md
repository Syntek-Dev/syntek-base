# Third-party notices

Files in this project that contain **substantial portions of someone else's licensed work** are
listed here with the notice that licence requires. This is distinct from the influences credited in
`README.md` — those are _derived_, re-authored from scratch, and carry no notice obligation. These
are _adapted_, and the obligation travels with the copy.

**This file ships into every generated project**, because the adapted files do. `LICENSE` is <!-- doc-references: template-only -->
copier-excluded and cannot carry the obligation on their behalf.

> **Standing rule.** Adapting an outside file adds its row here **in the same change** — the same
> discipline `.claude/CLAUDE.md` Section 6 applies to attribution. A notice added retrospectively has
> already shipped non-compliant at least once.

---

## `mattpocock/skills` — Matt Pocock

**Licence:** MIT · **Source:** <https://github.com/mattpocock/skills>

**Files adapted from it:**

| File                                                          | Relationship                                                         |
| ------------------------------------------------------------- | -------------------------------------------------------------------- |
| `.claude/skills/improve-codebase-architecture/SKILL.md`       | Adapted — structure and much of the prose, re-pathed to this project |
| `.claude/skills/improve-codebase-architecture/HTML-REPORT.md` | Adapted — the report format, scaffold and tone rules, near-verbatim  |

Every other skill under `.claude/skills/` that shares a name with one of his — `grilling`,
`grill-me`, `grill-with-docs`, `wayfinder`, `codebase-design`, `domain-modelling`, `prototype`,
`research`, `teach`, `handoff` — is **independently authored** against the same idea and carries no
notice obligation. The concept is not the expression, and only the expression is licensed.

**`grilling` is the one to watch.** Its **frontier-round method** — work the design as a tree, ask
every question whose prerequisites are settled in one round, let the answers redraw the frontier —
is **derived from his `grilling` skill** (adopted 09/08/2026, replacing an earlier
one-question-per-message rule that was our own). The method is derived; **every word of
`.claude/skills/grilling/SKILL.md` is ours**, and the question format, the recommendation rule and
the `AskUserQuestion` ban have no counterpart upstream. Measured at **2.6% five-gram overlap** with
his text, and what remains is the method's own vocabulary ("recompute the frontier", "ask the whole
frontier in one round") rather than borrowed expression. Credited under `.claude/CLAUDE.md` Section 6
(attribution at the point the rule is written), listed here for traceability rather than because
MIT demands a notice for it.

**Four further skills were derived the same way (09/08/2026)** — his skill list read as a checklist
of concerns, each then authored here against this project's own stack, conventions and file
classes:

| Skill                       | What was taken                                               | Overlap |
| --------------------------- | ------------------------------------------------------------ | ------- |
| `resolving-merge-conflicts` | The never-abort rule and intent-before-text ordering         | 1.8%    |
| `wizard`                    | The staged-wizard idea and its scope→trace→author sequence   | 1.0%    |
| `to-questionnaire`          | "Grill the send, not the subject" — the load-bearing idea    | 4.5%    |
| `wait-what`                 | The premise: a reply that missed is re-pitched, not repeated | 0.0%    |

`tdd`, `to-spec`, `code-review`, `implement`, `triage` and the rest of his set were **assessed and
declined** — each already covered by a workflow, an agent, or a gate here. No text was copied in
any case, so none of these carry a notice obligation; they are recorded because Section 6 requires the
credit to be written in the same change as the rule, not retrospectively.

```text
MIT License

Copyright (c) 2026 Matt Pocock

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## `cloudinary-devs/skills` — Cloudinary

**Licence:** MIT · **Source:** <https://github.com/cloudinary-devs/skills>

**Vendored verbatim — 15 files, unmodified**, installed via `skills-lock.json` (which records the
source and a content hash for each) and symlinked into `.claude/skills/` as `cloudinary-docs`,
`cloudinary-react` and `cloudinary-transformations`:

```text
.agents/skills/cloudinary-docs/SKILL.md
.agents/skills/cloudinary-react/            SKILL.md + 4 references/*.md
.agents/skills/cloudinary-transformations/  SKILL.md + 8 references/*.md
```

This is the most clear-cut obligation in this file: not adapted, not derived — **copied**, tracked,
and rendered into every generated project (`copier.yml` excludes neither `.agents/` nor <!-- doc-references: template-only -->
`skills-lock.json`).

**Two facts about the grant, stated because they are unusual.** The upstream repository has **no
`LICENSE` file** — its only root file is `README.md`, and the GitHub licence API returns null. The <!-- doc-references: template-only -->
grant is per-file YAML frontmatter instead: each `SKILL.md` declares `license: MIT` with
`metadata.author: cloudinary`. The twelve `references/*.md` files carry **no frontmatter and no
explicit grant of their own**, and are treated here as covered by their skill directory. Both
points are worth confirming with Cloudinary before relying on them commercially; the MIT terms are
reproduced below against the declared author.

```text
MIT License

Copyright (c) Cloudinary — declared in each SKILL.md as `license: MIT`,
`metadata.author: cloudinary`. No upstream LICENSE file exists to quote verbatim.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## `tirth8205/code-review-graph` — Tirth Patel

**Licence:** MIT · **Source:** <https://github.com/tirth8205/code-review-graph>

The **MCP server is run as-is** and needs no notice — running a tool is not redistributing it.
The **four generated playbook cards do**:

```text
.claude/skills/debug-issue.md · explore-codebase.md · refactor-safely.md · review-changes.md
```

`code-review-graph install` writes them, and this repository **commits them**. Their prose is
authored upstream in `code_review_graph/skills.py` (the card bodies are string literals from
around line 700) — spot-checked at **6 of 12 sampled lines verbatim**. Generated output whose text
was written by the tool's author is still that author's text, and it ships into every generated
project.

They remain **auto-generated and never hand-edited** — the notice does not change that; it only
records who wrote what `install` emits.

```text
MIT License

Copyright (c) Tirth Patel

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## `Graphify-Labs/graphify` — Safi Shamsi and the Graphify contributors

**Licence:** Apache-2.0 · **Source:** <https://github.com/Graphify-Labs/graphify>

The **CLI and MCP server are run as-is** (PyPI `graphifyy`, host-provided, unpinned) and need no
notice — running a tool is not redistributing it. **None of its text is committed**: its output
lands in `graphify-out/`, which is gitignored, so nothing it writes ships into a generated project.
If that ever changes — a generated file committed, as code-review-graph's cards are — its row and
its Apache-2.0 `NOTICE` text are added here in the same change.

---

## Not listed here, and why

Each row below was **measured**, not assumed — five-gram overlap between the upstream text and the
guide said to derive from it, on 09/08/2026, the two TigerStyle rows on 11/08/2026, and the two
skill-authoring rows on 11/08/2026:

| Source                                      | Derived into                                       | Overlap  |
| ------------------------------------------- | -------------------------------------------------- | -------- |
| `emilkowalski/skills` (motion standard)     | `code/docs/VISUAL-DESIGN.md` Section 5             | **0.0%** |
| `pbakaus/impeccable` (native audit)         | `code/docs/visual-design/MOBILE.md`                | **0.0%** |
| `pbakaus/impeccable` (craft floor)          | `code/docs/visual-design/WEB.md`                   | **0.0%** |
| `hardikpandya/stop-slop` (prose taxonomy)   | `how-to/src/BRAND-VOICE.md` Section 4              | **0.0%** |
| `wshobson/agents` (background jobs)         | `code/docs/TASK-AUTHORING.md` · `PROCESS-MODEL.md` | **0.0%** |
| `tigerbeetle` TigerStyle (negative space)   | `code/docs/NEGATIVE-SPACE.md`                      | **0.0%** |
| `tigerbeetle` TigerStyle (negative space)   | `how-to/src/INVARIANTS.md`                         | **0.0%** |
| Agent Skills specification (the six fields) | `how-to/docs/skill-authoring/` (all six files)     | **0.0%** |
| Claude Code Agent Skills docs (runtime)     | `how-to/docs/skill-authoring/` (all six files)     | **0.0%** |

The last two rows were re-measured after an earlier draft failed them: the fork guide carried six
shared five-grams with the unlicensed runtime docs, and the frontmatter and craft guides eight with
the specification. **Both are why the measurement is a step and not a claim** — every one of those
sentences read as re-authored until it was counted.

Numeric values (durations, easing curves, contrast ratios, character limits) are facts and carry no
obligation regardless — but the wording around them would have, and none was taken.

| Source                                | Why no notice                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| ------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| The remaining design/platform sources | Read as a checklist of concerns and re-authored (`README.md` → Influences). Facts and method are not copyrightable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| `trailofbits/skills`                  | CC-BY-SA-4.0 — **read only, never derived into shipped text**. A notice would not cure share-alike (`.claude/CLAUDE.md` Section 6)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| `audits/rules/*.yml`                  | Authored in-house; each file carries an explicit "no upstream rule text consulted" header. Semgrep's rules are not redistributable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| `anthropics/skills` · `vercel-labs`   | No LICENCE upstream — read for ideas, never quoted, so nothing of theirs is redistributed                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| `agentskills/agentskills`             | Apache-2.0 covers the **specification text**, and Section 4(d) binds only a derivative of a work that ships a `NOTICE` file. The repository ships none — checked 11/08/2026, root holds `LICENSE` and no `NOTICE` — so the obligation never attaches. Separately, what is taken is the field set, their limits and each field's job, measured at 0.0% overlap above <!-- doc-references: template-only -->                                                                                                                                                                                                                                                                                                                                                                                                 |
| Claude Code's own Agent Skills docs   | **No LICENCE upstream**, so no grant exists to redistribute under — which is why only facts are taken and every derived rule is re-authored, at 0.0% overlap above. **Nothing quotes them, here or downstream:** nothing in `how-to/docs/skill-authoring/` quotes, and `research/CLAUDE.md` bans verbatim quotation of a no-grant source outright. That ban replaced the guarantee this row used to rest on — that research notes were untracked. Since 17/08/2026 they are committed (so they sync across devices) and still never ship (`copier.yml` `_exclude`), which means "not redistributed downstream" no longer implies "not published here", and the ban is what carries the claim instead. With no quotation redistributed, the absent grant never bites <!-- doc-references: template-only --> |
| `mattpocock/dictionary-of-ai-coding`  | **Open question — see below.** Not a notice problem, a permission problem                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |

### syntek-base's own research notes

**These rows are about the template repository, not your project.** They record the licence
position of sources quoted in syntek-base's own `research/` notes. Those notes are committed in
syntek-base, which is public, and never ship to a generated project, so in a generated project
each row describes research you do not have. They stay here because the licence record has to be
accurate where the quotation is published.

| Source                                                        | Why no notice                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| ------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Interpretable Context Methodology                             | **Read as primary sources, nothing adapted.** The [paper](https://arxiv.org/abs/2603.16021) (Van Clief & McDermott, arXiv:2603.16021v2) is **CC BY 4.0**, which binds sharing and adapting the material — this template does neither, and takes only facts and method. Both repositories are MIT. The template's working note that quotes all three, with the paper beside it, is committed here since 17/08/2026 and **never ships** — `copier.yml` `_exclude` empties every artefact tree at generation, gated by `.github/scripts/shipped-artefacts.sh` — so no quotation is redistributed into a generated project. The quotation published here is licensed for it: CC BY 4.0 and MIT both permit redistribution with attribution, and `README.md` → Influences carries it. **One carve-out, stated because the repository badge is misleading:** the protocol repo is MIT at root but its bundled `workspaces/*/skills/pptx/` and `skills/frontend-design/` carry "© 2025 Anthropic, PBC. All rights reserved", governed by the reader's own Anthropic terms — **not MIT, and not vendorable onward.** Credited in `README.md` → Influences <!-- doc-references: template-only -->                                                                                                                                |
| Sources of the template's design-handoff research             | Vendor help, developer and legal pages (Figma, Canva, Adobe, OpenAI, Anthropic, Penpot's legal pages, Framer, Lunacy, Miro, draw.io, Affinity, Sketch, Uizard), the strings of the installed Claude Code 2.1.291 binary and the GitHub issue threads it cites grant **no licence**. Penpot's docs (MPL-2.0), the DTCG 2025.10 reports (W3C Community Final Specification Agreement; the newer draft is under the W3C Community Contributor License Agreement), FigCraft, `drawio-mcp`, Copier and nixpkgs (MIT or Apache-2.0) are permissive. Its CHART Step 7 addendum (15/10/2026) adds Figma's, Penpot's, Anthropic's, Adobe's, Miro's, Icons8's and Google's legal and help pages (no licence; `icons8/lunacy-docs` has no LICENCE upstream), and `figma/plugin-samples` (MIT), `google-labs-code/stitch-sdk`, `google-labs-code/design.md` and the `AdobeDocs` repositories (Apache-2.0). **Facts re-authored, nothing reproduced** — re-measured 15/10/2026 over the whole note against 357 copies kept whole (scripts and metadata included), only full URLs removed: 26 of 11,914 distinct five-grams shared, every one a backticked locator or identifier, and **0 of 11,141** with backticked spans removed. The full list is the note's _Sources_                                                            |
| Sources of the template's mutation-testing research           | mutmut, pytest-django, Django and Click (BSD-3-Clause); cosmic-ray, pytest-gremlins, poodle, cargo-mutants, pytest and uv (MIT or Apache-2.0); StrykerJS and PyO3 (Apache-2.0); the TSE 2021 manuscript (CC BY 4.0). The GitHub issue threads, the ICSE-SEIP 2018 paper (the owners' copyright) and two arXiv papers (distribution-only licence) grant **no reuse**. Its CHART Step 7 addendum (15/10/2026) adds Arcmutate's pages and EULA, GitHub threads, an unlicensed Homebrew formula and pub.dev records (no grant); the pitest.org FAQ (CC BY-NC-SA 3.0, **read as a checklist only**, so the share-alike term never attaches); Descartes (LGPL-3.0, metadata only); and permissive PIT, Muter, mutflow, `dart_mutant`, `mutation_test` and cargo. **Facts re-authored, nothing reproduced** — in the addendum, 52 of 7,782 distinct five-grams are shared, all backticked identifiers or paths, and **0 of 5,976** with backticked spans removed, measured 15/10/2026 against 645 copies kept whole; the body, re-measured the same way, shares no prose run, and titles appear only as citations. No code is copied, and CC BY binds sharing or adapting the material, which the note does not do, so no _Influences_ row is owed. The full list is the note's _Sources_                                      |
| Sources of the template's image-scanning research             | Grype and its installer, Anchore's docs site (`anchore/oss-docs`), `grype-db` and `cosign-installer` (Apache-2.0); `anchore/scan-action`, `setup-uv`, pnpm and its docs site, and Expo's CLI source and docs (MIT); uv (`MIT OR Apache-2.0`); GitHub Docs (CC BY 4.0, which binds sharing or adapting the material, and the note does neither, so no _Influences_ row is owed). The GitHub issue, discussion, advisory and release-note text (`actions/runner-images`, `anchore/scan-action`, Trivy, Grype, pnpm, uv), Expo's changelog page, and the `api.expo.dev`, npm, `ghcr.io` and Grype database records grant **no reuse**. **Facts re-authored, nothing reproduced** — measured 16/10/2026 against 151 text views of 67 copies kept whole: 33 of 8,257 distinct five-grams shared, 31 of them backticked identifiers, paths, locators or versions and 2 runs of numerals from a results table, so **no run of prose**. The full list is the note's _Sources_                                                                                                                                                                                                                                                                                                                                                   |
| Sources of the template's AI-slop tells research              | 90 sources; the full list is the note's _Sources_. Permissive (CC0, CC BY 4.0, Apache-2.0, MIT, the curl licence): 37. Facts only: 53 — CC BY-SA and NC variants (6; Wikipedia's _Signs of AI writing_ and Gentoo's policy among them, **read as checklists only**), arXiv's distribution-only licence (26), and vendor prompt guides and pages with no stated grant (21). The Antislop repository claims MIT in its paper but carries no licence file, so its lists give facts only. **Facts re-authored, no verbatim quotation** (26/12/2026); **a five-gram overlap measurement has not been taken** and is owed before a rule is derived from the note. No _Influences_ row is owed until a rule is derived <!-- doc-references: template-only -->                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| Sources of the template's perceived-performance research      | About 137 sources; the full list is the note's _Sources_. Permissive (web.dev and Chrome docs, Microsoft Learn, W3C and WHATWG, Google AIPs, the framework docs of Next, React, Vue, Angular, Nuxt, SvelteKit, Astro, htmx, Django, templ, Leptos, Laravel and Expo, Go, Celery, PostgreSQL): about 90. Facts only: about 47 — NN/g, ACM, Apple, IETF RFCs, share-alike sources (MDN, clig.dev and the Rails guides, **read as checklists only**), the SRE book (CC BY-NC-ND), GPL CMS docs, proprietary hosted-builder docs and pages with no stated grant. The Android docs' licence is recorded as permissive with a re-check owed. **Facts re-authored, no verbatim quotation** (26/12/2026); **a five-gram overlap measurement has not been taken** and is owed before a rule is derived from the note <!-- doc-references: template-only -->                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| Sources of the template's API-versioning research             | Five notes; each lists its sources and licences. Permissive (MIT, Apache-2.0, BSD, CC BY): Cadwyn, `stripe/openapi`, Kubernetes, GitHub Docs, `djangorestframework-versioning`, FastMCP, the MCP specification and most of its SDKs, Codex, Gemini CLI, VS Code and its docs, the OpenAPI comparison tools (oasdiff, `openapi-changes`, both `openapi-diff` tools and Criteo's comparator, Apache-2.0; `libopenapi`, Optic, Azure's `openapi-diff`, Schemathesis, Specmatic and the Bump.sh CLI, MIT), the OpenAPI generators (Django Ninja, Huma, swag, Nitro, Scramble and rswag, MIT; utoipa, `MIT OR Apache-2.0`), the client generator OpenAPI Generator (Apache-2.0), and the frameworks and format libraries whose licences the notes record. Facts only: Stripe's blog, docs and services agreement, and the Claude, OpenAI and Cursor docs (no reuse licence seen), the pb33f and Specmatic documentation sites and the GitHub, npm and crates.io release records (licence not seen), and Zed's GPL-3.0-or-later crates. **Facts re-authored, no block quotation from an outside source** (31/12/2026); **a five-gram overlap measurement has not been taken** and is owed before a rule is derived from the notes. No _Influences_ row is owed until a rule is derived <!-- doc-references: template-only --> |
| `syntek-media` · `syntek-author` and their untracked handoffs | **No LICENCE upstream** at any commit read — `4d508a9`, `b841fd4`, `95581d6` and PR #4 for media; `9a65902` and `b4669a5` for author; checked 15/10/2026 — so no grant exists. Read for facts only, into the template's native-design-tier tooling research (and its 15/10/2026 addendum). **Facts re-authored, nothing reproduced** — 0 of 5,331 distinct prose five-grams shared, measured 15/10/2026; the only matches at `4d508a9` are seven runs of numbers. No code is taken. Re-authoring their patterns into syntek-base is credited in `README.md` → _Influences_, licence "none", in the change that first derives a rule from them                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

### Open: `dictionary-of-ai-coding` has no licence

`how-to/docs/AI-DICTIONARY.md` is described in `README.md` as adapted from
<https://github.com/mattpocock/dictionary-of-ai-coding> — which ships **no `LICENSE` file**, <!-- doc-references: template-only -->
verified 09/08/2026. No licence means no reuse rights granted, so there is no notice that makes an
adaptation compliant. Resolve by one of: obtaining permission, confirming the terms published at
<https://www.aicodingdictionary.com/>, or re-authoring the entries independently. Until then this is
a known gap, recorded rather than papered over.
