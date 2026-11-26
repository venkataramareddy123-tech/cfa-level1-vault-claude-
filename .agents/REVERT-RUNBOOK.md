# Vault Revert Runbook

This vault tracks all rules, scripts, Obsidian settings, SVGs, and Markdown notes in local Git (`main` branch) while keeping `00_Inbox/` (`*.pdf` slides, transcripts, Schweser PDFs), `_assets/chunks/`, `_assets/previews/`, `_assets/processed_slides/`, and `.obsidian/workspace*.json` permanently ignored.

> [!CAUTION]
> Never run `git clean -fdx` in this vault. Always use `.agents/scripts/vault-revert.sh` so `00_Inbox/` PDFs and volatile Obsidian workspace state are never touched.

---

## Quick Commands

| Goal | Command |
| :--- | :--- |
| List tags & commits | `.agents/scripts/vault-revert.sh --list` |
| Undo one upgrade tier | `.agents/scripts/vault-revert.sh --commit <sha>` |
| Revert one area only | `.agents/scripts/vault-revert.sh --scope <scope> baseline-v1` |
| Full revert to baseline | `.agents/scripts/vault-revert.sh --full baseline-v1` |
| Preview without changing files | Append `--dry-run` to `--commit`, `--scope`, or `--full` |

---

## Scoped Reverts (`--scope <scope> <ref>`)

| Scope | Files Affected |
| :--- | :--- |
| `workflow` | `GEMINI.md`, `Prompts-Library.md`, `Antigravity-Playbook.md`, `.agents/skills/chapter-notes/SKILL.md`, `references/` |
| `tooling` | `.agents/scripts/vault_lint.py`, `.agents/skills/chapter-notes/scripts/` |
| `obsidian` | `.obsidian/` (`app.json`, `appearance.json`, `core-plugins.json`, `snippets/visual-clarity.css`) |
| `notes` | `01_MOC/`, `02_Subjects/`, `03_Concepts/`, `_assets/diagrams/` |

---

## Safety Guarantees & Undo

1. **Auto-Backup Before `--full`:** Running `--full <tag>` automatically creates `backup-before-revert-<YYYYMMDD-HHMMSS>` on the previous `HEAD` before resetting.
2. **To Undo a Full Revert:** Run `.agents/scripts/vault-revert.sh --list` to find the backup tag, then run `git reset --hard <backup-tag>`.
3. **Inbox Verification:** Every `--commit`, `--scope`, and `--full` run verifies `00_Inbox/` file count and byte total before and after execution, and recreates empty subject/inbox skeleton folders.
4. **Reload Obsidian:** After any revert, refresh Obsidian (`open "obsidian://open?vault=cfa-level1-vault"` or reopen the vault) so updated CSS snippets and SVGs reload cleanly.
