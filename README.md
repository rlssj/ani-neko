<p align="center">
  <img src="docs/banner.png" alt="ani-neko: anime con subtítulos en español desde la terminal" width="100%">
</p>

<p align="center">
  <a href="https://github.com/rlssj/ani-neko/releases"><img src="https://img.shields.io/github/v/release/rlssj/ani-neko?style=flat-square&color=cba6f7" alt="versión"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/rlssj/ani-neko?style=flat-square&color=a6e3a1" alt="Licencia MIT"></a>
  <img src="https://img.shields.io/badge/macOS%20%7C%20Linux%20%7C%20Windows-1e1e2e?style=flat-square" alt="macOS, Linux y Windows">
  <img src="https://img.shields.io/badge/bash-fzf%20%2B%20mpv-1e1e2e?style=flat-square&logo=gnubash&logoColor=white" alt="bash con fzf y mpv">
</p>

<p align="center">
  <a href="https://ani-neko.pages.dev">Web</a> ·
  <a href="#instalación">Instalación</a> ·
  <a href="#uso">Uso</a> ·
  <a href="#qué-hace">Qué hace</a> ·
  <a href="README.en.md">English</a>
</p>

**ani-neko** te deja elegir una temporada y un episodio con fzf y verlo en mpv, IINA o VLC. El audio es japonés y los subtítulos están en español. Usa `-s` para ver el vídeo sin subtítulos o `-d` para descargarlo.

<p align="center">
  <img src="docs/demo.gif" alt="Demo: se busca frieren, se elige la primera temporada y el episodio 4, y aparece el menú de después del episodio" width="100%">
</p>

## Instalación

**Linux y WSL**, un solo comando. Detecta tu distribución, instala lo que falte y deja `ani-neko` en `~/.local/bin` (sin sudo):

```bash
curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/install.sh | bash
```

**macOS**, con Homebrew. Se reproduce con IINA y, si no está, con mpv:

```bash
brew tap rlssj/ani-neko https://github.com/rlssj/ani-neko.git
brew trust rlssj/ani-neko
brew install ani-neko && brew install --cask iina
```

**Windows**, con Scoop y sin instalar Linux, como ani-cli. En PowerShell:

```powershell
scoop install git
scoop bucket add extras
scoop bucket add ani-neko https://github.com/rlssj/ani-neko
scoop install ani-neko
```

Si aún no tienes Scoop, o prefieres WSL, mira la sección **Windows** de abajo.

Para actualizar: `brew upgrade ani-neko` en macOS y `scoop update ani-neko` en Windows. En Linux y WSL, ejecuta `ani-neko -U`.

<details><summary><b>Instalación a mano en Linux</b> (distro por distro)</summary>

<details><summary>Debian / Ubuntu / Mint / Pop!_OS</summary>

```sh
sudo apt update
sudo apt install curl fzf python3 mpv jq grep sed gawk ffmpeg
```

</details><details><summary>Fedora / RHEL / CentOS</summary>

Fedora ya trae `mpv` en sus repos (probado en Fedora 41). En RHEL o CentOS
necesitas antes EPEL y RPM Fusion.

```sh
sudo dnf install curl fzf python3 mpv jq grep sed gawk ffmpeg
```

</details><details><summary>Arch Linux / Manjaro / EndeavourOS</summary>

```sh
sudo pacman -S --needed curl fzf python3 mpv jq grep sed gawk ffmpeg
```

</details><details><summary>openSUSE Leap / Tumbleweed</summary>

Para que `mpv` reproduzca todos los formatos, añade el repositorio
[Packman](https://en.opensuse.org/Additional_package_repositories#Packman):

```sh
sudo zypper addrepo -cfp 90 https://ftp.gwdg.de/pub/linux/misc/packman/suse/openSUSE_Tumbleweed/ packman
sudo zypper dup --from packman --allow-vendor-change
sudo zypper install curl fzf python3 mpv jq grep sed gawk ffmpeg
```

</details><details><summary>Alpine Linux</summary>

Como root (o con `doas`):

```sh
apk add curl fzf python3 mpv jq grep sed gawk ffmpeg bash
```

</details><details><summary>Void Linux</summary>

```sh
sudo xbps-install -S curl fzf python3 mpv jq grep sed gawk ffmpeg
```

</details><details><summary>Gentoo</summary>

```sh
sudo emerge -a net-misc/curl app-shells/fzf dev-lang/python media-video/mpv app-misc/jq sys-apps/grep sys-apps/sed sys-apps/gawk media-video/ffmpeg
```

</details><details><summary>NixOS / Nix</summary>

```sh
nix-env -iA nixpkgs.curl nixpkgs.fzf nixpkgs.python3 nixpkgs.mpv nixpkgs.jq nixpkgs.gnugrep nixpkgs.gnused nixpkgs.gawk nixpkgs.ffmpeg
```

</details></details><details><summary><b>Windows</b></summary>

#### Con Scoop (sin Linux)

Como ani-cli: ani-neko se ejecuta con el bash de Git for Windows y el vídeo se abre en `mpv.exe`.

1. Abre **PowerShell** (sin administrador) e instala [Scoop](https://scoop.sh) si no lo tienes:

   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
   ```

2. Instala ani-neko. Scoop trae también git, fzf, jq, Python, ffmpeg y mpv:

   ```powershell
   scoop install git
   scoop bucket add extras
   scoop bucket add ani-neko https://github.com/rlssj/ani-neko
   scoop install ani-neko
   ```

3. Escribe `ani-neko`. Si no lo encuentra, cierra PowerShell y ábrelo otra vez.

Funciona en PowerShell, Windows Terminal y Git Bash. El historial se guarda en `%USERPROFILE%\ani-es`.

Problemas conocidos:

- **Se queda parado en el menú** en la ventana propia de Git Bash (mintty). Es un fallo entre fzf y mintty: usa PowerShell o Windows Terminal, o ejecuta antes `export MSYS=enable_pcon`.
- **La configuración de mpv** instalado con Scoop está en `%USERPROFILE%\scoop\persist\mpv\portable_config`.

#### Con WSL

1. Abre **PowerShell como administrador**, instala WSL con Ubuntu y reinicia:

   ```powershell
   wsl --install
   ```

2. Abre **Ubuntu** desde el menú Inicio, crea tu usuario y ejecuta el instalador:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/install.sh | bash
   ```

3. Cierra Ubuntu, ábrelo otra vez y escribe `ani-neko`.

WSL busca primero `mpv.exe` en el PATH y después el mpv de Linux. En Windows 11 puedes usar este último con WSLg.

Desde PowerShell, sin abrir Ubuntu: `wsl -e bash -lc ani-neko`. Con `wsl ani-neko` a secas no encuentra el comando, porque esa shell no carga tu PATH.

</details>

<details><summary><b>Desde el código fuente</b></summary>

```sh
git clone https://github.com/rlssj/ani-neko.git
cd ani-neko
./install.sh
```

Si tu distro no usa `apt-get`, `dnf`, `yum`, `pacman`, `zypper`, `apk` ni `xbps-install`, instala las dependencias a mano y copia el script:

```sh
mkdir -p ~/.local/bin && install -m 755 ani-neko ~/.local/bin/ani-neko
```

</details>

## Uso

Escribe `ani-neko`, introduce el título en **Buscar anime** y elige una temporada en la lista numerada. En **Elige episodio**, pulsa Intro para ver uno o marca los dos extremos con Tab para ver el intervalo completo. Si solo hay un resultado, se selecciona automáticamente. Puedes poner las opciones antes o después del título.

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

El menú **Reproduciendo episodio 4 de Frieren** permite ir al **Siguiente**, **Repetir**, volver al **Anterior**, **Elegir episodio**, **Descargar** el actual, **Cambiar calidad** si hay varias resoluciones o **Salir**. Por defecto puedes usar el menú mientras ves el vídeo. El siguiente episodio espera a que se cierre el reproductor. Con un intervalo, el menú aparece en el último episodio.

| Opción | Qué hace |
|---|---|
| `-c`, `--continue` | Elige una serie del historial, ordenado por fecha, y vuelve al episodio y minuto guardados. `-c frieren` filtra por título. |
| `-d`, `--download` | Descarga desde Miruro en MKV con una pista de subtítulos en español que puedes desactivar. |
| `-D`, `--delete` | Vacía el historial **sin confirmación**. Conserva el antiguo `history.db` e impide que se vuelva a importar. |
| `-l`, `--logview` | Muestra serie, episodio, minuto y fecha del historial local. |
| `-s`, `--sin-subs` | Usa el vídeo japonés de Miruro sin subtítulos, también con `-d`. |
| `-S N`, `--select-nth N` | Elige el resultado N del catálogo o del historial. El primero es el 1. |
| `-q`, `--quality` | Elige `best` (por defecto), `worst`, `720`, `1080p`… Si falta esa resolución, avisa y usa la mejor disponible o el enlace original. |
| `-v`, `--vlc` | Abre VLC. En Windows busca `vlc.exe`. |
| `-V`, `--version` | Muestra la versión. |
| `-h`, `--help` | Muestra la ayuda. |
| `-e`, `--episode`, `-r`, `--range` | Reproduce o descarga un episodio (`5`) o un intervalo inclusivo (`1-12`, `"5 6"`). `-1` selecciona el último. |
| `--skip` | Con mpv usa `ani-skip` si está instalado. Como alternativa usa las marcas de opening y ending de AniSkip. |
| `--no-detach` | Mantiene el reproductor en primer plano y muestra el menú al cerrarlo. |
| `--exit-after-play` | Espera al reproductor y sale con su código, sin menú. Un error interrumpe el intervalo. |
| `-N`, `--nextep-countdown` | Consulta en AniList el tiempo hasta la próxima emisión japonesa. La publicación de subtítulos puede ser posterior. |
| `-U`, `--update` | Actualiza una instalación manual desde `main`. Si usas Homebrew o Scoop, indica el comando del gestor. |

## Qué hace

- **Catálogo y reproducción.** AnimeAV1 muestra las temporadas disponibles y proporciona el vídeo japonés con subtítulos en español integrados. Si solo hay doblaje, se omite. `--dub` no está disponible.
- **Descargas.** Miruro proporciona el vídeo, el audio y los subtítulos por separado. Sin `-s`, si falta una pista española completa, la descarga falla. Los archivos se guardan en `Descargas/ani-neko/<serie>`. Cada versión con y sin subtítulos tiene su propio nombre. Se omiten los archivos existentes. Las descargas no cambian el historial.
- **Historial.** Se conserva `~/ani-es/history.json` con `last_cap`, `progress` y `updated`. mpv registra la posición al cerrar. Con IINA depende de que su proceso termine y cargue el script de mpv. Para intervalos en macOS se prefiere mpv si está instalado y no has elegido reproductor. VLC puede empezar en un minuto guardado, pero no comunica la posición final.
- **Historial antiguo.** Si existe `~/ani-es/history.db` y Python dispone de `sqlite3`, se importan una sola vez las series que faltan en el JSON. La base original queda intacta.
- **Marcas.** Cuando [AniSkip](https://aniskip.com) tiene los tiempos, el modo integrado añade capítulos en mpv e IINA. En mpv, Mayús+T activa o desactiva el salto integrado.
- **Compatibilidad.** En macOS se busca IINA, mpv o VLC. En Linux se usa mpv o VLC. En WSL se reconoce también el reproductor de Windows. En Termux se intenta abrir mpv para Android o VLC con `-v`. Android puede perder las cabeceras, el audio externo y el control del fin del episodio. Algunos servidores necesitan cabeceras que VLC no admite.

## Configuración

```bash
ANI_NEKO_PLAYER=mpv ani-neko --skip frieren
ANI_NEKO_DOWNLOAD_DIR="$HOME/Anime" ani-neko -d -e 1-3 frieren
ANI_NEKO_QUALITY=720p ANI_NEKO_NO_DETACH=1 ani-neko frieren
```

| Variable | Valor |
|---|---|
| `ANI_NEKO_PLAYER` | Ejecutable del reproductor, por ejemplo `mpv`, `iina` o `vlc`. |
| `ANI_NEKO_PLAYER_FLAGS`, `ANI_NEKO_MENU_FLAGS` | Opciones adicionales del reproductor o de fzf, separadas por espacios. |
| `ANI_NEKO_DOWNLOAD_DIR` | Carpeta base de descargas. Se crea una subcarpeta por serie. |
| `ANI_NEKO_HIST_DIR`, `ANI_NEKO_TMP_DIR` | Carpeta del historial y carpeta temporal. Por defecto, `~/ani-es` y `$TMPDIR` o `/tmp`. |
| `ANI_NEKO_QUALITY` | Calidad predeterminada, con los mismos valores que `-q`. |
| `ANI_NEKO_NO_DETACH`, `ANI_NEKO_EXIT_AFTER_PLAY`, `ANI_NEKO_SKIP_INTRO` | Usa `1` para activar la opción correspondiente. |

**Cambios en 5.0.0.** Sustituye `-a` por un intervalo con `-e`, `-k` por `--skip` y `-o` por `ANI_NEKO_DOWNLOAD_DIR`. La versión se consulta con `-V`. El menú Ajustes y el volumen forzado desaparecen. El archivo antiguo de ajustes queda intacto y ya no se lee.

<details>
<summary><b>Desinstalar</b></summary>

```bash
curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/uninstall.sh | bash   # Linux / WSL
brew uninstall ani-neko                                                                # macOS
scoop uninstall ani-neko                                                               # Windows
```

En Linux y WSL se borra también el historial (`~/ani-es`). Con brew y Scoop el historial se queda; bórralo a mano si quieres.

</details>

## Aviso

ani-neko no aloja ni distribuye contenido. Consulta [AnimeAV1](https://animeav1.com) para el catálogo y la reproducción, [Miruro](https://miruro.cx) para las descargas y el modo sin subtítulos, [AniSkip](https://aniskip.com) para las marcas y [AniList](https://anilist.co) para las emisiones.

## Hoja de ruta

- [ ] Probar el instalador en cada distribución con GitHub Actions.
- [ ] Ver con amigos sincronizados (Syncplay), como ani-cli.
- [ ] Proponer ani-neko en el bucket Extras de Scoop, como ani-cli.

## Créditos

- Inspirado en [ani-cli](https://github.com/pystardust/ani-cli) de pystardust y en [ani-cli-mx](https://github.com/Gildedboy/ani-cli-mx).
- Basado originalmente en [ani-es](https://github.com/Zhuchii/ani-es) de Zhuchii.

¿Quieres ayudar? Mira [CONTRIBUTING.md](CONTRIBUTING.md). Y si ani-neko te ha servido, una ⭐ ayuda a que lo encuentre más gente.
