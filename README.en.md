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
ani-neko -a -k frieren # binge: skips opening/ending and plays the next episode on its own
ani-neko -s frieren    # Japanese with no subtitles
ani-neko -d -r 1-12 frieren  # downloads episodes 1-12 with Spanish subtitles (.mkv)
ani-neko -d -r "1-2 4-5" frieren  # downloads 1, 2, 4 and 5
ani-neko -l            # shows your history (-D clears it)
```

After picking an episode you choose **Ver** (watch) or **Ver sin subtítulos** (watch without subtitles); Enter just plays it. After each episode you pick **Siguiente** (next), **Retroceder** (previous), **Descargar** (download), **Ajustes** (settings: download folder, history, and IINA or mpv on macOS) or **Atras** (back to search). Download asks which episodes, with the current one already typed: press Enter, or type `1-12` or `1-2 4-5`. It downloads the same video you were watching. Volume starts at 100 % and goes up to 200 % with the `0` key. Downloads go to your system's Downloads folder (`ani-neko/<anime>`), or to `-o <dir>` / `ANI_NEKO_DOWNLOAD_DIR`. To force mpv on macOS: `ANI_NEKO_PLAYER=mpv ani-neko`.

## Features

- Numbered menu with seasons, sequels and rewrites of the franchise.
- Japanese audio with Spanish subtitles, or no subtitles with `-s`.
- Fast downloads (several connections at once, one progress line), same video you watch, usually 1080p.
- Auto-play the next episode and skip openings/endings ([AniSkip](https://aniskip.com)).
- Opening and ending marked as chapters in the player's progress bar; with mpv, **Shift+T** toggles skipping while you watch.
- History in `~/ani-es/history.json` (anime, episode and minute).
- Several video servers with automatic fallback.
- A single Bash script: `curl`, `fzf`, `jq`, `python3`, `grep`, `sed`, `awk` and `ffmpeg`, plus mpv or IINA.

The interface text is in Spanish. ani-neko is only a terminal client for streaming sites: it doesn't host or distribute any content. MIT licensed.
