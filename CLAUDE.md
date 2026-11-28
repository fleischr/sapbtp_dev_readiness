# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A "readiness check" for SAP BTP developers: a single script that checks which CLIs/tools are on the user's PATH, auto-installs a few via npm, and prints ASCII-art rewards (bat signal, bicep, "gigachad") depending on how far through the tiers the user gets. There is no build, no test suite, and no dependencies — `package.json` is a stub (its `test` and `batman` scripts do nothing).

## Running

- Bash/zsh (macOS/Linux, or Git Bash on Windows): `bash batman.sh`
- PowerShell: `.\batman.ps1`
- Quick syntax check without executing installs: `bash -n batman.sh`; for PowerShell, `[System.Management.Automation.Language.Parser]::ParseFile('batman.ps1',[ref]$null,[ref]$null)`

Note: running either script **for real** performs `npm i -g` installs in Phase II for any missing tool (yeoman-generator, @ui5/cli, mbt, @abaplint/cli, @sap/cds-dk).

## Structure

Two parallel implementations of the same flow — `batman.sh` and `batman.ps1` (contributed separately). **Any tool added, removed, or re-tiered must be changed in both scripts**, and the README's per-phase tool descriptions should be updated too. They have drifted before (e.g. `jq` and `btptf` were once only in `batman.sh`), so diff them when making changes.

The flow, in order:

1. **Phase I** (git, node, npm) — hard requirements; the script `exit 1`s if any is missing.
2. **Phase II** (yo, ui5, mbt, abaplint, cds) — npm-installable; auto-installed globally if missing.
3. **Phase III** (jq, cf, btp, python/py, pip, java, sqlite3) — check only; each sets a `<tool>_installed` flag. All flags = 1 → `show_batman` (bat signal).
4. **Phase IV** (openssl, docker, kubectl + `kubectl oidc-login`, go, terraform, btptf) — `show_batman` plus all Phase IV flags → `show_muscle`.
5. **Phase V** (gcloud, aws, az, ibmcloud, oc, nats, geth, ollama, rustup, cargo) — bonus `<tool>_exists` flags → `show_gigachad`. In `batman.sh` Phase V only runs inside the `show_muscle` branch; in `batman.ps1` it runs unconditionally.
6. If `show_batman` is 0, print a "try again" banner and a list of missing Phase III/IV tools.
7. **AI Agent Cats bonus frame** (claude, codex, grok, gemini, muse, agy, joule) runs unconditionally at the end of both scripts. Each tool sets a `<tool>_cat` flag and prints its own cat art, and all seven → "certified cat herder". Adding a cat means a detection block, its flag in the grand-prize condition, and one more face in the parade line. `@sap/joule-studio-cli` is auto-installed via npm, but only on Node 24–26 (its `engines` range). On other versions the script tells the user to update Node.js instead.

Adding a tool means: a detection block setting its flag, adding the flag to the relevant `show_*` condition, and (for Phase III/IV) a line in the "missing tools" list at the end.

## Conventions

- `batman.sh` uses `command_exists` (`command -v`) and ANSI color variables with `echo -e`; it was adjusted to work under macOS zsh as well as bash, so avoid bash-only constructs.
- `batman.ps1` uses `Get-Command <tool> -ErrorAction SilentlyContinue` and `Write-Host -ForegroundColor`; it sets UTF-8 output encoding first so the ASCII/Braille art renders.
- Multi-line ASCII art: in `batman.sh`, use `print_cat "$COLOR" <<'EOF'` (a quoted heredoc, so backticks and backslashes stay literal). In `batman.ps1`, use single-quoted here-strings `@'...'@` with the closing `'@` at column 0.
- The working tree may have CRLF line endings (`core.autocrlf=true`), but the repo stores LF. To run `batman.sh` locally on Windows, pipe it through `tr -d '\r'` first.
- The tone of messages is deliberately playful — keep that style when adding checks.
