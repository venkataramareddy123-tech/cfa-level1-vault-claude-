#!/usr/bin/env bash
set -euo pipefail

# Safe, general-purpose revert helper for the CFA Level 1 Obsidian vault.
# NEVER runs `git clean -fdx` and NEVER modifies or deletes `00_Inbox/`.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
cd "$REPO_ROOT"

DRY_RUN=0
ARGS=()
for arg in "$@"; do
  if [[ "$arg" == "--dry-run" ]]; then
    DRY_RUN=1
  else
    ARGS+=("$arg")
  fi
done

usage() {
  cat <<'EOF'
Usage:
  vault-revert.sh --list
  vault-revert.sh --commit <sha> [--dry-run]
  vault-revert.sh --scope <workflow|tooling|obsidian|notes> <ref> [--dry-run]
  vault-revert.sh --full [tag] [--dry-run]   (default tag: baseline-v1)

Scopes:
  workflow  GEMINI.md, Prompts-Library.md, Antigravity-Playbook.md, SKILL.md, references/
  tooling   .agents/scripts/vault_lint.py, .agents/skills/chapter-notes/scripts/
  obsidian  .obsidian/
  notes     01_MOC/, 02_Subjects/, 03_Concepts/, _assets/diagrams/
EOF
}

inbox_snapshot() {
  if [[ ! -d "$REPO_ROOT/00_Inbox" ]]; then
    echo "0 0"
    return
  fi
  python3 - <<'PY' "$REPO_ROOT/00_Inbox"
import os, sys
root = sys.argv[1]
count = 0
total_bytes = 0
for dirpath, _, filenames in os.walk(root):
    for name in filenames:
        if name == ".DS_Store":
            continue
        p = os.path.join(dirpath, name)
        if os.path.isfile(p):
            count += 1
            total_bytes += os.path.getsize(p)
print(f"{count} {total_bytes}")
PY
}

ensure_skeleton_dirs() {
  mkdir -p \
    "$REPO_ROOT/00_Inbox/slides" \
    "$REPO_ROOT/00_Inbox/transcripts" \
    "$REPO_ROOT/00_Inbox/curriculum/schweser" \
    "$REPO_ROOT/01_MOC" \
    "$REPO_ROOT/02_Subjects/01_Ethical_and_Professional_Standards" \
    "$REPO_ROOT/02_Subjects/02_Quantitative_Methods" \
    "$REPO_ROOT/02_Subjects/03_Economics" \
    "$REPO_ROOT/02_Subjects/04_Financial_Statement_Analysis" \
    "$REPO_ROOT/02_Subjects/05_Corporate_Issuers" \
    "$REPO_ROOT/02_Subjects/06_Equity_Investments" \
    "$REPO_ROOT/02_Subjects/07_Fixed_Income" \
    "$REPO_ROOT/02_Subjects/08_Derivatives" \
    "$REPO_ROOT/02_Subjects/09_Alternative_Investments" \
    "$REPO_ROOT/02_Subjects/10_Portfolio_Management" \
    "$REPO_ROOT/03_Concepts"
}

assert_clean_tracked() {
  if ! git diff --quiet || ! git diff --cached --quiet; then
    echo "Error: Tracked files have uncommitted changes. Commit or stash them before running this operation." >&2
    git status -s >&2
    exit 1
  fi
}

assert_inbox_intact() {
  local before="$1"
  local after
  after="$(inbox_snapshot)"
  if [[ "$before" != "$after" ]]; then
    echo "WARNING: 00_Inbox/ snapshot changed ($before -> $after)" >&2
    exit 1
  fi
  local cnt bytes
  read -r cnt bytes <<<"$after"
  echo "Verified 00_Inbox/ untouched: $cnt files ($bytes bytes)."
}

reload_reminder() {
  echo ""
  echo "Next step: Reload Obsidian to pick up restored files/CSS/SVGs:"
  echo "  open \"obsidian://open?vault=cfa-level1-vault\""
}

if [[ ${#ARGS[@]} -eq 0 ]]; then
  usage
  exit 1
fi

MODE="${ARGS[0]}"

case "$MODE" in
  --help|-h)
    usage
    ;;

  --list)
    echo "=== Vault Snapshot Tags ==="
    git tag -l --sort=creatordate -n1 || true
    echo ""
    echo "=== Commit History ==="
    git log --oneline --decorate -n 30
    ;;

  --commit)
    if [[ ${#ARGS[@]} -lt 2 ]]; then
      echo "Error: --commit requires <sha>." >&2
      exit 1
    fi
    SHA="${ARGS[1]}"
    if ! git rev-parse --verify "${SHA}^{commit}" >/dev/null 2>&1; then
      echo "Error: Unknown commit '$SHA'." >&2
      exit 1
    fi
    assert_clean_tracked
    BEFORE="$(inbox_snapshot)"
    if [[ "$DRY_RUN" -eq 1 ]]; then
      echo "[dry-run] Would run: git revert --no-edit $SHA"
      git show --stat --oneline "$SHA"
      exit 0
    fi
    git revert --no-edit "$SHA"
    ensure_skeleton_dirs
    assert_inbox_intact "$BEFORE"
    reload_reminder
    ;;

  --scope)
    if [[ ${#ARGS[@]} -lt 3 ]]; then
      echo "Error: --scope requires <workflow|tooling|obsidian|notes> <ref>." >&2
      exit 1
    fi
    SCOPE="${ARGS[1]}"
    REF="${ARGS[2]}"
    if ! git rev-parse --verify "${REF}^{commit}" >/dev/null 2>&1; then
      echo "Error: Unknown Git ref '$REF'." >&2
      exit 1
    fi

    declare -a SCOPE_PATHS
    case "$SCOPE" in
      workflow)
        SCOPE_PATHS=(
          "GEMINI.md"
          "Prompts-Library.md"
          "Antigravity-Playbook.md"
          ".agents/skills/chapter-notes/SKILL.md"
          ".agents/skills/chapter-notes/references"
        )
        ;;
      tooling)
        SCOPE_PATHS=(
          ".agents/scripts/vault_lint.py"
          ".agents/skills/chapter-notes/scripts"
        )
        ;;
      obsidian)
        SCOPE_PATHS=(".obsidian")
        ;;
      notes)
        SCOPE_PATHS=("01_MOC" "02_Subjects" "03_Concepts" "_assets/diagrams")
        ;;
      *)
        echo "Error: Unknown scope '$SCOPE'. Expected workflow|tooling|obsidian|notes." >&2
        exit 1
        ;;
    esac

    BEFORE="$(inbox_snapshot)"
    ADDED_FILES=()
    while IFS= read -r line; do
      [[ -n "$line" ]] && ADDED_FILES+=("$line")
    done < <(git diff --diff-filter=A --name-only "$REF" HEAD -- "${SCOPE_PATHS[@]}")

    RESTORE_FILES=()
    while IFS= read -r line; do
      [[ -n "$line" ]] && RESTORE_FILES+=("$line")
    done < <(git ls-tree -r --name-only "$REF" -- "${SCOPE_PATHS[@]}")

    if [[ "$DRY_RUN" -eq 1 ]]; then
      echo "[dry-run] Scope '$SCOPE' -> ref '$REF'"
      echo "Would remove tracked files added after $REF (${#ADDED_FILES[@]}):"
      if [[ ${#ADDED_FILES[@]} -gt 0 ]]; then
        printf '  - %s\n' "${ADDED_FILES[@]}"
      else
        echo "  - (none)"
      fi
      echo "Would restore tracked files from $REF (${#RESTORE_FILES[@]}):"
      if [[ ${#RESTORE_FILES[@]} -gt 0 ]]; then
        printf '  - %s\n' "${RESTORE_FILES[@]}"
      else
        echo "  - (none)"
      fi
      exit 0
    fi

    if [[ ${#ADDED_FILES[@]} -gt 0 ]]; then
      git rm -f --ignore-unmatch -- "${ADDED_FILES[@]}"
    fi
    if [[ ${#RESTORE_FILES[@]} -gt 0 ]]; then
      git checkout "$REF" -- "${RESTORE_FILES[@]}"
    fi

    # Prune empty subdirectories inside _assets/diagrams only (never 00_Inbox or 02_Subjects)
    if [[ -d "$REPO_ROOT/_assets/diagrams" ]]; then
      find "$REPO_ROOT/_assets/diagrams" -type d -empty -delete || true
    fi
    ensure_skeleton_dirs
    assert_inbox_intact "$BEFORE"
    echo ""
    echo "Scope '$SCOPE' restored to '$REF'. Review changes with 'git status' and commit when ready:"
    git status -s
    reload_reminder
    ;;

  --full)
    TAG="${ARGS[1]:-baseline-v1}"
    if ! git rev-parse --verify "${TAG}^{commit}" >/dev/null 2>&1; then
      echo "Error: Unknown tag/ref '$TAG'." >&2
      exit 1
    fi

    BEFORE="$(inbox_snapshot)"
    BACKUP_TAG="backup-before-revert-$(date +%Y%m%d-%H%M%S)"
    ADDED_FILES=()
    while IFS= read -r line; do
      [[ -n "$line" ]] && ADDED_FILES+=("$line")
    done < <(git diff --diff-filter=A --name-only "$TAG" HEAD)

    if [[ "$DRY_RUN" -eq 1 ]]; then
      echo "[dry-run] Full revert to '$TAG'"
      echo "Would create safety tag '$BACKUP_TAG' at $(git rev-parse --short HEAD)"
      echo "Would remove tracked files added after $TAG (${#ADDED_FILES[@]}):"
      if [[ ${#ADDED_FILES[@]} -gt 0 ]]; then
        printf '  - %s\n' "${ADDED_FILES[@]}"
      else
        echo "  - (none)"
      fi
      echo "Would run: git reset --hard $TAG"
      echo "Would ensure skeleton folders exist and verify 00_Inbox/ ($BEFORE)"
      exit 0
    fi

    git tag -a "$BACKUP_TAG" -m "Automatic pre-revert backup of $(git rev-parse --short HEAD)"
    echo "Created safety backup tag: $BACKUP_TAG"

    if [[ ${#ADDED_FILES[@]} -gt 0 ]]; then
      for f in "${ADDED_FILES[@]}"; do
        rm -f -- "$REPO_ROOT/$f"
      done
    fi

    git reset --hard "$TAG"
    if [[ -d "$REPO_ROOT/_assets/diagrams" ]]; then
      find "$REPO_ROOT/_assets/diagrams" -type d -empty -delete || true
    fi
    ensure_skeleton_dirs
    assert_inbox_intact "$BEFORE"
    echo "Full vault reverted to '$TAG' (undo anytime via: git reset --hard $BACKUP_TAG)."
    reload_reminder
    ;;

  *)
    echo "Error: Unknown option '$MODE'." >&2
    usage
    exit 1
    ;;
esac
