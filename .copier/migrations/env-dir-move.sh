#!/usr/bin/env bash
#
# env-dir-move.sh — move the env files out of code/src/docker/ into code/src/env/, renaming
#                   the two retired names on the way.
#
# WHAT CHANGED (13/12/2026, MAP-FRAMEWORK-NEUTRAL-FOUNDATION N-063). The env files leave the
# container directory for a directory of their own, beside it, with one canonical name per
# environment:
#
#   code/src/docker/.env.dev[.example]      ->  code/src/env/.env.dev[.example]
#   code/src/docker/.env.test[.example]     ->  code/src/env/.env.test[.example]
#   code/src/docker/.env.testing[.example]  ->  code/src/env/.env.test[.example]        (retired)
#   code/src/docker/.env.staging[.example]  ->  code/src/env/.env.staging[.example]
#   code/src/docker/.env.prod[.example]     ->  code/src/env/.env.production[.example]  (retired)
#   code/src/docker/.env.production[...]    ->  code/src/env/.env.production[.example]
#
# WHY A MIGRATION IS NEEDED. Two kinds of file move, and Copier carries neither safely:
#
#   * The LIVE files are gitignored, so Copier never sees them. Left alone they stay in
#     code/src/docker/, every script now passes code/src/env/.env.dev as --env-file, and the
#     stack starts on defaults or fails on a missing secret, behind an update that reported
#     success.
#   * The `.example` templates are template-owned. Measured 13/12/2026 (the N-011 tracer):
#     Copier deletes a developer's edit to a template file the template moves, exit 0 and no
#     warning. Moving the file through the index (`git mv`) BEFORE Copier diffs keeps the
#     edit, as a whole-file add/add conflict against the new template where the two differ.
#     A plain `mv` does not: Copier diffs `git write-tree`, so the edit stays at the old path
#     in its diff and is dropped (both measured on the probe, 13/12/2026).
#
# WHY THE BEFORE STAGE. That second point decides it: in the after stage Copier has already
# deleted the old template copy, so there is no edit left to carry. The live files would move
# safely in either stage; they move here so one script owns the whole rename.
#
# WHAT IT DOES. Plans every move first and checks every destination. If any destination already
# exists — or two sources map to one destination, as `.env.test` and `.env.testing` do — it moves
# NOTHING, names each collision and exits 1, which stops the update before Copier writes a file
# (the shared-ai-symlinks.sh precedent: a refusal that leaves the tree intact beats a half-done
# move). Otherwise it creates code/src/env/ and moves each file — a tracked template with
# `git mv`, so the move reaches the index Copier diffs, a live file with `mv -n` — guarded,
# never an overwrite, never an `rm`. It reports names only — it never reads, prints or copies a value.
# Any other `.env*` file left in code/src/docker/ is reported for a human and left in place.
#
# Idempotent: once moved there is nothing in code/src/docker/ to plan, and it exits 0 saying
# so. A no-op too, and silent, on a project with no code/src/docker/ — which is why it runs
# ungated, on project state, while its version key is pending (copier.yml `_migrations`).
#
# Working directory is the project being updated.
#
# Exit codes:  0 = moved, or nothing to move   1 = a collision, nothing moved   2 = a move failed
#
set -euo pipefail

OLD="code/src/docker"
NEW="code/src/env"

[[ -d "$OLD" ]] || exit 0

# Source name -> canonical destination name. Canonical names first, so a collision between a
# canonical file and its retired twin is reported against the canonical one.
declare -a PAIRS=(
  ".env.dev:.env.dev"
  ".env.test:.env.test"
  ".env.staging:.env.staging"
  ".env.production:.env.production"
  ".env.testing:.env.test"
  ".env.prod:.env.production"
)

declare -a SRC=()
declare -a DST=()
declare -a COLLISIONS=()

# claimed_by DST — the source already planned for DST, or nothing. A loop rather than an
# associative array, because macOS still ships bash 3.2 and copier runs whatever `bash` is first.
claimed_by() {
  local i
  [[ ${#DST[@]} -gt 0 ]] || return 0
  for i in "${!DST[@]}"; do
    [[ "${DST[$i]}" == "$1" ]] && { printf '%s' "${SRC[$i]}"; return 0; }
  done
  return 0
}

for pair in "${PAIRS[@]}"; do
  from="${pair%%:*}"
  to="${pair##*:}"
  for suffix in "" ".example"; do
    src="$OLD/$from$suffix"
    dst="$NEW/$to$suffix"
    # -e or -L: a dangling symlink is still a file this would otherwise silently skip.
    [[ -e "$src" || -L "$src" ]] || continue
    if [[ -e "$dst" || -L "$dst" ]]; then
      COLLISIONS+=("$src -> $dst (already exists)")
    elif [[ -n "$(claimed_by "$dst")" ]]; then
      COLLISIONS+=("$src -> $dst (also the destination of $(claimed_by "$dst"))")
    else
      SRC+=("$src")
      DST+=("$dst")
    fi
  done
done

printf '\n▸ env files — moving code/src/docker/.env.* to code/src/env/\n'

if [[ ${#COLLISIONS[@]} -gt 0 ]]; then
  printf '\n  REFUSED — %d destination(s) are taken, so NOTHING was moved:\n\n' "${#COLLISIONS[@]}" >&2
  for c in "${COLLISIONS[@]}"; do printf '    %s\n' "$c" >&2; done
  printf '\n  Reconcile each pair by hand (keep one file per environment, under the canonical\n' >&2
  printf '  name in code/src/env/), then re-run copier update. No file was changed.\n\n' >&2
  exit 1
fi

if [[ ${#SRC[@]} -eq 0 ]]; then
  printf '  nothing in code/src/docker/ to move\n'
else
  mkdir -p -- "$NEW"
  for i in "${!SRC[@]}"; do
    # A TRACKED file (an .example) moves through the index, `git mv`, because Copier diffs the
    # old render against `git write-tree` of the index, not the working tree: a plain `mv`
    # leaves the edit at the old path in that diff, where nothing receives it, and the update
    # drops it (measured on the probe). A live file is gitignored, so it moves with `mv -n`.
    # Neither overwrites — `git mv` without -f refuses an existing destination, and `mv -n`
    # declines one; the -e check after it turns a silent no-op into a reported failure.
    if git ls-files --error-unmatch -- "${SRC[$i]}" >/dev/null 2>&1; then
      mover=(git mv --)
    else
      mover=(mv -n --)
    fi
    if ! "${mover[@]}" "${SRC[$i]}" "${DST[$i]}" 2>/dev/null || [[ -e "${SRC[$i]}" || -L "${SRC[$i]}" ]]; then
      printf '\n  FAILED to move %s -> %s. Files moved before it stay moved;\n' "${SRC[$i]}" "${DST[$i]}" >&2
      printf '  move the rest by hand, then re-run copier update.\n\n' >&2
      exit 2
    fi
    printf '  moved  %s -> %s\n' "${SRC[$i]}" "${DST[$i]}"
  done
fi

# Anything else env-shaped left behind is not this rename's to guess at.
declare -a LEFT=()
while IFS= read -r f; do LEFT+=("$f"); done < <(
  find "$OLD" -maxdepth 1 \( -type f -o -type l \) -name '.env*' 2>/dev/null | sort
)
if [[ ${#LEFT[@]} -gt 0 ]]; then
  printf '\n  Left in code/src/docker/ — not one of the four environments, so not moved:\n\n'
  for f in "${LEFT[@]}"; do printf '    %s\n' "$f"; done
  printf '\n  Nothing reads these from there any more. Move or delete each by hand.\n'
fi

if [[ ${#SRC[@]} -gt 0 ]]; then
  # Measured on the probe: an .example the developer edited, or whose template text changed in
  # this release (dev and test), comes back as a whole-file add/add conflict with an empty base.
  # That conflict IS the preserved edit; an unchanged, unedited one merges clean.
  printf '\n  An .example you edited, or whose template text changed, now shows as a whole-file\n'
  printf '  conflict. Keep the "after updating" side and re-add your own keys from the other.\n'
  printf '\n  Review with %s, then commit.\n' 'git status'
fi
printf '\n'
exit 0
