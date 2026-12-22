# mac-toolkit

Portable, zero-dependency CLI utilities for inspecting and maintaining macOS developer machines.

## Tools

| Command | Description |
|---|---|
| `mac-hygiene` | Read-only dashboard by default with disk usage (accurate APFS container math), Trash, largest dev/AI/app caches with proportional bars, duplicate `/Applications` bundles, user `LaunchAgents`, active Conda/venv & Python/Node toolchains (`python`, `pip`, `uv`, `poetry`, dynamic `conda`, `node`/`npm`), and Homebrew updates. Includes `--venvs` scanner and interactive `--clean` mode. |

## Install

```bash
./install.sh
```

This symlinks everything in `bin/` into `~/.local/bin` (pass a custom path as the first argument if preferred). Make sure `~/.local/bin` is on your `PATH`:

```zsh
export PATH="$HOME/.local/bin:$PATH"
```

## Usage

```bash
mac-hygiene                    # Full read-only report (includes Homebrew outdated check)
mac-hygiene --py               # Instant Python/Node toolchain-only view
mac-hygiene --no-brew          # Fast / offline full report
mac-hygiene --venvs            # Scan ~/code-playground (+ ~/caveman-agent) for .venv / venv
mac-hygiene --venvs ~/projects # Scan a custom directory for virtual environments
mac-hygiene --clean --dry-run  # Preview eligible safe cache cleanups
mac-hygiene --clean            # Interactive [y/N] cleanup (uv, poetry, pnpm, npm, brew, Trash)
NO_COLOR=1 mac-hygiene         # Disable ANSI colors
```

## Notes & Roadmap

- **Default is strictly read-only:** `mac-hygiene` never deletes or modifies files unless run with `--clean` (and even then, every item requires `[y/N]` confirmation).
- **`--clean` scope:** only rebuildable package caches (`uv`, `poetry`, `pnpm`, `npm`, `brew`) and `~/.Trash`. Browser caches, Spotify, LM Studio/Ollama models, and Colima VMs are never touched.
