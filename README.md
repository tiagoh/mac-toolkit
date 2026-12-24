# mac-toolkit

Portable, zero-dependency CLI utilities for inspecting and maintaining macOS developer machines.

**Requirements:** macOS (Apple Silicon or Intel) with built-in `zsh`. Optional integrations are auto-detected (`brew`, `uv`, `poetry`, `pnpm`, `npm`, `conda`). Colors automatically turn on in interactive terminals, turn off when piped, and respect `NO_COLOR=1`.

<p align="center">
  <img src="assets/mac-hygiene-demo.png" alt="mac-hygiene CLI output demo (synthetic data)" width="540" />
</p>

---

## Install (new or home Mac)

```bash
git clone https://github.com/tiagoh/mac-toolkit.git
cd mac-toolkit
./install.sh
```

`install.sh` safely symlinks everything in `bin/` into `~/.local/bin` (pass a custom directory as the first argument if you prefer). Make sure `~/.local/bin` is on your `PATH`:

```zsh
export PATH="$HOME/.local/bin:$PATH"
```

---

## `mac-hygiene`

A single unified command for Mac health, disk/cache visibility, Python/Node toolchain inspection, virtual environment auditing, and optional safe cleanup.

```bash
mac-hygiene --help   # or: mac-hygiene -h / mac-hygiene help
```

### Quick Reference

| Command | Mode | Modifies files? |
|---|---|---|
| `mac-hygiene` | Full dashboard (disk, Trash, caches, apps, LaunchAgents, toolchains, Homebrew) | No |
| `mac-hygiene --no-brew` | Full dashboard without `brew outdated --verbose` (fast / offline) | No |
| `mac-hygiene --py` | Instant Python & Node toolchain view (replaces standalone `pyinfo`) | No |
| `mac-hygiene --venvs` | Scan common dev dirs (`~/code`, `~/projects`, `~/dev`, `~/src`) for `.venv` / `venv` folders | No |
| `mac-hygiene --venvs <DIR>` | Scan a specific directory for `.venv` / `venv` folders | No |
| `mac-hygiene --clean --dry-run` | Preview eligible safe caches and sizes | No |
| `mac-hygiene --clean` | Interactive `[y/N]` safe cache cleanup | Only what you confirm |

---

### Examples

#### 1. Full monthly health check (read-only)
```bash
mac-hygiene
```
Displays four closed, color-coded cards:
- **Disk & Trash** — accurate APFS container usage (`(total - avail) / total`, not macOS's misleading read-only snapshot %) and Trash size.
- **Top Caches** — proportional bars sorted largest-first (`lm-studio`, `Google`, `colima`, `ollama`, `uv`, `spotify`, `pypoetry`, `Firefox`, `pnpm`, `ms-playwright-go`, `Homebrew`, `npm`) with color thresholds (red ≥ 5G, yellow ≥ 1G, green < 1G).
- **Environment & Toolchains** — duplicate `/Applications` bundles, user `LaunchAgents`, active Conda/venv, default `python`/`pip`, `uv` (+ installed interpreters), `poetry`, `node`/`npm`, and dynamic `conda` detection.
- **Homebrew** — outdated formulae and casks.

#### 2. Fast offline check
```bash
mac-hygiene --no-brew
```
Skips the `brew outdated` network check.

#### 3. Instant Python & Node toolchain snapshot
```bash
mac-hygiene --py
```
Skips disk, cache, and Homebrew scans (~0.1s, no spinner). Great right after `cd`-ing into a project or activating a venv/Conda env:
- Active Conda env & active venv
- Default `python` (or `python3`) version and full path
- Default `pip` (or `pip3`) path
- Installed `uv` version and `uv`-managed Python interpreters
- `poetry`, `node`/`npm`, and dynamically detected `conda`

#### 4. Find large or stale virtual environments
```bash
mac-hygiene --venvs              # scans existing ~/code, ~/projects, ~/dev, ~/src
mac-hygiene --venvs ~/projects   # scans a custom directory
```
Set `MAC_HYGIENE_VENV_ROOTS` (colon-separated) to override the default roots:
```zsh
export MAC_HYGIENE_VENV_ROOTS="$HOME/work:$HOME/personal"
```
Lists every `.venv` and `venv` folder (up to depth 3) sorted by size with proportional bars and the parent project's last-modified date, plus a total count and size.

#### 5. Safe cache cleanup
Always preview first:
```bash
mac-hygiene --clean --dry-run
```
Then run interactively (prompts `[y/N]` for each item):
```bash
mac-hygiene --clean
```

**Eligible items (rebuildable caches & Trash only):**
- `uv cache prune` (`~/.cache/uv`)
- `poetry cache clear --all .` (`~/Library/Caches/pypoetry`)
- `pnpm store prune` (`~/Library/Caches/pnpm`)
- `npm cache clean --force` (`~/.npm`)
- `brew cleanup --prune=all` (`~/Library/Caches/Homebrew`)
- Empty `~/.Trash`

**Never touched by `--clean`:** browser caches (`Google`, `Firefox`), Spotify, local AI models (`~/.cache/lm-studio`, `~/.ollama`), Colima VMs (`~/.colima`), or project virtual environments.

---

### Environment Variables

| Variable | Effect |
|---|---|
| `NO_COLOR=1` | Disable ANSI colors |
| `FORCE_COLOR=1` | Force ANSI colors even when output is piped |
| `MAC_HYGIENE_VENV_ROOTS` | Colon-separated directories for `mac-hygiene --venvs` default scan |

```bash
NO_COLOR=1 mac-hygiene --no-brew
```

---

## Repo Layout

```text
mac-toolkit/
├── README.md        # Usage, examples & safety notes
├── LICENSE          # Apache License 2.0
├── .gitignore
├── install.sh       # Idempotent symlink installer -> ~/.local/bin
├── assets/
│   └── mac-hygiene-demo.png  # README demo screenshot (synthetic data)
└── bin/
    └── mac-hygiene  # Unified CLI dashboard & optional safe cleaner
```

---

## License

Licensed under the [Apache License 2.0](LICENSE).
