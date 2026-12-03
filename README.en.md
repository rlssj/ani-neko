<p align="center">
  <img src="docs/banner.png" alt="ani-neko: anime with Spanish subtitles from your terminal" width="100%">
</p>

<p align="center">
  <a href="https://ani-neko.pages.dev/en/">Website</a> ·
  <a href="README.md">Español</a>
</p>

# ani-neko

**ani-neko** searches for an anime, lets you pick the season and episode with fzf and plays it in mpv or IINA, always in Japanese with Spanish subtitles. It remembers the episode and the minute where you stopped, so `ani-neko -c` picks up where you left off. Think of it as [ani-cli](https://github.com/pystardust/ani-cli) for Spanish subs.

<p align="center">
  <img src="docs/demo.gif" alt="Demo: searching frieren, picking season 1 and episode 4" width="100%">
</p>

## Install

Linux and WSL:

```bash
curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/install.sh | bash
```

macOS (Homebrew):

```bash
brew tap rlssj/ani-neko https://github.com/rlssj/ani-neko.git
brew trust rlssj/ani-neko
brew install ani-neko && brew install --cask iina
```

Windows (Scoop, no Linux needed, like ani-cli). In PowerShell:

```powershell
scoop install git
scoop bucket add extras
scoop bucket add ani-neko https://github.com/rlssj/ani-neko
scoop install ani-neko
```

WSL also works: run the Linux one-liner inside Ubuntu. Manual install for each distro: see the [Spanish README](README.md#instalación).

To uninstall on Linux and WSL (this also deletes the history in `~/ani-es`):

```bash
curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/uninstall.sh | bash
```

On macOS: `brew uninstall ani-neko`. On Windows: `scoop uninstall ani-neko`.

## Use

```bash
ani-neko               # asks what to search for
ani-neko frieren       # searches right away
ani-neko -c            # resumes the last anime you watched, at the same episode and minute
ani-neko -c frieren    # resumes that anime where you left it
```

After each episode you pick **Siguiente** (next), **Retroceder** (previous) or **Atras** (back to search). To force mpv on macOS: `ANI_NEKO_PLAYER=mpv ani-neko`.

## Features

- Numbered menu with seasons, sequels and rewrites of the franchise.
- Sub only: Japanese audio with Spanish subtitles burned in.
- History in `~/ani-es/history.json` (anime, episode and minute).
- Several video servers with automatic fallback.
- A single Bash script: `curl`, `fzf`, `jq`, `python3`, `grep`, `sed` and `awk`, plus mpv or IINA.

The interface text is in Spanish. ani-neko is only a terminal client for streaming sites: it doesn't host or distribute any content. MIT licensed.
