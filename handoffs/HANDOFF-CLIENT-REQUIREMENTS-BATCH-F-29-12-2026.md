# Handoff — MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK, batches F and G next — 29/12/2026

## Goal

Resolve the rest of `MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK` to `Blockers Clear`. Seven blocking
nodes are left in two batches: **F** (the Word requirements document: N-024, then N-025 and N-026)
and **G** (the three signed client gates: N-035, N-037, N-038, then N-036).

## Done this session (branch `pm/resolve-client-requirements-b`)

- **N-030 and batch C** (N-009, N-010) settled. Commit `36376fc2`, pushed.
- **Batch D** (N-011, N-012) settled, plus a new `GAPS.md` 29/12/2026 entry (local-model
  redaction script, event-triggered). Commit `fda51e7e`, pushed.
- **Batch E** (N-014 to N-018) settled, and the edge on
  `project-management/src/01-FEATURE-MAPS/MAP-PM-TOOL-NEUTRAL-SYNC.md` redrawn: its N-018 and S-04
  have no open blockers, so its S-01 to S-04 can be cut. Committed and pushed with this handoff.
- **Every decision is recorded** in the map's Resolved decisions, Slices (S-01 to S-05 acceptance)
  and Session log (four 29/12/2026 rows). Counts are now Frontier 15 · Blocking 7.
- **Checks passed on each change:** `format.sh`, `lint.sh`, `pm-board.sh --check`,
  `audits/doc-references.sh`, and the lefthook pre-commit and pre-push gates.

## In-flight

- `project-management/src/01-FEATURE-MAPS/MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md:135-137`: batch F
  (N-024 to N-026), open. N-024 is unblocked; N-025 and N-026 wait on it.
  - **Sharpened today:** N-024 can no longer place a `.docx` master in `questionnaires/BLANK/`
    (N-009). N-026 now produces a redacted plain-text `.txt` source, not markdown (N-011).
- `…MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md:124-127`: batch G (N-035 to N-038), open. N-035,
  N-037 and N-038 are unblocked; N-036 waits on N-025.
- `…MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md:142`: the takeable-edge line, current as of batch E.

## Next

Run `/wayfinder resolve MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK` on batch F. Before the grilling round,
re-measure N-024 to N-026's claims with read-only surveys: `research/WORD-DOCUMENT-TOOLING.md`
(N-028), `copier.yml:356-358`, and the `brand_guide.py` text-source precedent.

## Next skills

`wayfinder` → `grill-with-docs` / `grilling` (frontier rounds, recommend every option) ·
`completion` (any status vocabulary) · `scaffold` and `doc-writer` only if a node's acceptance
touches their remit.

## How this session ran (so the next one matches it)

- For each batch: two read-only survey agents in one Workflow (no forking skills, nothing
  written) re-measured the map's claims. The corrections were stated at the top of the round.
- Then a single grilling round per frontier. Decisions graduate into Resolved rows, Slice
  acceptance, blockers, fog routes, the Status note, counts, the takeable edge and a Session log row.
- After writing, run `format.sh --fix`, `lint.sh`, `pm-board.sh --write` and `--check`, and
  `doc-references.sh`. Sam then approves the commit and push per batch.
- Sam is syntek-base's client, so client-side questions are put to Sam (`.claude/MEMORY.md`).

## Artefacts

- Map: `project-management/src/01-FEATURE-MAPS/MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md`
- Edge map: `project-management/src/01-FEATURE-MAPS/MAP-PM-TOOL-NEUTRAL-SYNC.md`
- Register: `GAPS.md` (29/12/2026 local-model redaction script)
- Research: `research/REQUIREMENTS-SOURCES-AND-IDENTIFIABILITY.md`,
  `research/WORD-DOCUMENT-TOOLING.md`
- Commits: `f776816d` (batches A and B), `36376fc2`, `fda51e7e`, and this one
