<p align="center">
  <img src="docs/banner.png" alt="ani-neko: anime with Spanish subtitles from your terminal" width="100%">
</p>

<p align="center">
  <a href="https://ani-neko.pages.dev/en/">Website</a> ·
  <a href="README.md">Español</a>
</p>

# ani-neko

**ani-neko** lets you choose a season and episode with fzf and play it in mpv, IINA or VLC. Audio is Japanese, subtitles are in Spanish, and the interface is in Spanish. Use `-s` for video without subtitles or `-d` to download.

<p align="center">
  <img src="docs/demo.gif" alt="Demo: searching frieren, picking season 1 and episode 4, then the menu shown after the episode" width="100%">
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

Update with `ani-neko -U`, `brew upgrade ani-neko` or `scoop update ani-neko`, depending on the installation method.

## Usage

Run `ani-neko`, type a title at **Buscar anime**, and choose a season from the numbered **Elige anime** list. At **Elige episodio**, press Enter for one episode or mark the endpoints of a range with Tab. Single results are selected automatically. Options can go before or after the title.

```bash
ani-neko frieren
ani-neko -d -e 1-12 frieren
ani-neko -c
ani-neko -S 2 -e 4 frieren
ani-neko frieren -r "5 6" --skip
ani-neko -s -q 720p frieren
ani-neko -d -s -e 3 frieren
ani-neko -S 1 -e -1 --exit-after-play frieren
ani-neko -N frieren
```

The **Reproduciendo episodio…** menu offers **Siguiente** (next), **Repetir** (replay), **Anterior** (previous), **Elegir episodio** (select), **Descargar** (download the current episode), **Cambiar calidad** (when available) and **Salir** (quit). By default the menu is available during playback. Each subsequent episode waits for the previous player to close. For a range, the menu appears on the final episode.

| Option | Action |
|---|---|
| `-c`, `--continue` | Pick a series from recent history and resume the saved episode and position. Use `-c frieren` to filter by title. |
| `-d`, `--download` | Download an MKV from Miruro with selectable Spanish subtitles. |
| `-D`, `--delete` | Clear history **without confirmation**. Keeps the old `history.db` and prevents it from being imported again. |
| `-l`, `--logview` | List titles, episodes, playback positions and dates. |
| `-s`, `--sin-subs` | Watch or download Japanese video from Miruro without subtitles. |
| `-S N`, `--select-nth N` | Pick result N from search or history, starting at 1. |
| `-q`, `--quality` | Choose `best` (default), `worst`, `720`, `1080p`, etc. A missing resolution triggers a warning and falls back to the best available version or the original URL. |
| `-v`, `--vlc` | Use VLC (`vlc.exe` on Windows). |
| `-V`, `--version` | Print the version. |
| `-h`, `--help` | Show help in Spanish. |
| `-e`, `--episode`, `-r`, `--range` | Watch or download one episode (`5`) or an inclusive range (`1-12`, `"5 6"`). Use `-1` for the latest episode. |
| `--skip` | Use `ani-skip` with mpv if installed. Otherwise use built-in AniSkip opening and ending markers. |
| `--no-detach` | Wait for the player to close before showing the menu. |
| `--exit-after-play` | Wait, skip the menu and return the player exit code. An error stops the range. |
| `-N`, `--nextep-countdown` | Show time until the next Japanese airing using AniList. Subtitles may arrive later. |
| `-U`, `--update` | Update a manual installation from `main`. Packaged installations show the appropriate upgrade command. |

## Playback and downloads

AnimeAV1 provides the catalog and Japanese video with embedded Spanish subtitles. Dubbed episodes are excluded. Both `-d` and `-s` use Miruro. Downloads require a full Spanish subtitle track unless you specify `-s`. Files go to `Downloads/ani-neko/<series>`. Subtitled and subtitle-free files have different names. Existing files are skipped. Downloads never advance watch history.

The existing `~/ani-es/history.json` keeps `last_cap`, `progress` and `updated`. mpv saves the position when it closes. IINA depends on its mpv script and application exit. For ranges, macOS prefers mpv when installed unless you choose a player. VLC accepts a saved position but does not report where you stopped. With built-in [AniSkip](https://aniskip.com) markers, Shift+T toggles skipping in mpv.

If `~/ani-es/history.db` exists and Python has the `sqlite3` module, ani-neko imports missing titles into the JSON file once. The original database stays intact.

macOS looks for IINA, mpv or VLC. Linux supports mpv or VLC. WSL also recognizes Windows players. Termux can launch mpv for Android or VLC (`-v`), with limited support for headers, separate audio and sequential playback. Some servers require headers VLC cannot send.

## Configuration

```bash
ANI_NEKO_PLAYER=mpv ani-neko --skip frieren
ANI_NEKO_DOWNLOAD_DIR="$HOME/Anime" ani-neko -d -e 1-3 frieren
ANI_NEKO_QUALITY=720p ANI_NEKO_NO_DETACH=1 ani-neko frieren
```

| Variable | Value |
|---|---|
| `ANI_NEKO_PLAYER` | Player executable, such as `mpv`, `iina` or `vlc`. |
| `ANI_NEKO_PLAYER_FLAGS`, `ANI_NEKO_MENU_FLAGS` | Extra player or fzf arguments separated by spaces. |
| `ANI_NEKO_DOWNLOAD_DIR` | Base download folder. Each series gets a subfolder. |
| `ANI_NEKO_HIST_DIR`, `ANI_NEKO_TMP_DIR` | History and temporary folders. Defaults are `~/ani-es` and `$TMPDIR` or `/tmp`. |
| `ANI_NEKO_QUALITY` | Same values as `-q`. |
| `ANI_NEKO_NO_DETACH`, `ANI_NEKO_EXIT_AFTER_PLAY`, `ANI_NEKO_SKIP_INTRO` | Set to `1` to enable the matching option. |

**Upgrading to 5.0.0.** Replace `-a` with a range, `-k` with `--skip`, and `-o` with `ANI_NEKO_DOWNLOAD_DIR`. Use `-V` for the version. The settings menu and volume overrides are gone. The old settings file is left untouched and ignored.

ani-neko is an MIT-licensed terminal client inspired by [ani-cli](https://github.com/pystardust/ani-cli). It does not host or distribute media.
