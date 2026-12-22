# mac-toolkit

Portable, zero-dependency CLI utilities for inspecting and maintaining macOS developer machines.

## Tools

| Command | Description |
|---|---|
| `mac-hygiene` | Read-only dashboard with disk usage (accurate APFS container math), Trash, largest dev/AI/app caches with proportional bars, duplicate `/Applications` bundles, user `LaunchAgents`, Python/Node toolchains (including `uv` interpreters and dynamic `conda` detection), and Homebrew updates. |
| `pyinfo` | Quick snapshot of active Conda/venv environments plus installed `python`, `pip`, `uv`, `poetry`, `conda`, and `node`/`npm` versions. |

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
mac-hygiene            # Full read-only report (includes Homebrew outdated check)
mac-hygiene --no-brew  # Fast / offline mode
NO_COLOR=1 mac-hygiene # Disable ANSI colors
pyinfo                 # Active Python/Node toolchain summary
```

## Notes & Roadmap

- **Default is strictly read-only:** `mac-hygiene` never deletes or modifies files.
- **Planned:** optional `--clean` mode (with confirmation prompts) for safe cache pruning (`uv cache prune`, `poetry cache clear`, Trash, etc.).
