<p align="center">
  <img src="docs/banner.png" alt="ani-neko: anime with Spanish subtitles from your terminal" width="100%">
</p>

<p align="center"><a href="README.md">Español</a></p>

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

WSL also works: run the Linux one-liner inside Ubuntu.

## Use

```bash
ani-neko               # asks what to search for
ani-neko death note    # searches right away
ani-neko -c            # resumes the last anime you watched, at the same episode and minute
```

## Features

- Numbered menu with seasons, sequels and rewrites of the franchise.
- Sub only: Japanese audio with Spanish subtitles burned in.
- History in `~/ani-es/history.json` (anime, episode and minute).
- Several video servers with automatic fallback.
- A single Bash script: `curl`, `fzf`, `jq`, `python3`, `grep`, `sed`, plus mpv or IINA.

The interface text is in Spanish. ani-neko is only a terminal client for streaming sites: it doesn't host or distribute any content. MIT licensed.
