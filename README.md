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

**ani-neko** busca un anime, te deja elegir temporada y episodio con fzf y lo abre en mpv o IINA, siempre en japonés con subtítulos en español. Recuerda el episodio y el minuto en el que lo dejaste, así que mañana sigues con `ani-neko -c`.

<p align="center">
  <img src="docs/demo.gif" alt="Demo: se busca frieren, se elige la primera temporada y el episodio 4" width="100%">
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

Para actualizar: `brew upgrade ani-neko` en macOS y `scoop update ani-neko` en Windows. En Linux el propio script avisa cuando hay versión nueva.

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

El vídeo se abre con el mpv de Ubuntu, que en Windows 11 sale como una ventana normal (WSLg). Si prefieres el mpv de Windows, instálalo, añádelo al PATH de Windows y ani-neko usará `mpv.exe` solo.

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

No hace falta aprender opciones: al elegir un episodio puedes **Ver** o **Ver sin subtítulos** (con Enter se ve como siempre). Después sale un menú con **Siguiente**, **Retroceder**, **Descargar**, **Ajustes** y **Atrás**. En **Ajustes** cambias la carpeta de descargas, ves el historial y quitas animes de él, y en Mac eliges el reproductor (IINA o mpv). Se guarda en `~/ani-es/ajustes`. **Descargar** te pregunta qué episodios bajar, con el que estabas viendo ya escrito: Enter para ese, o escribe `1-12` o `1-2 4-5`. Se baja igual que lo estabas viendo, con o sin subtítulos.

Si prefieres hacerlo de una vez desde la terminal:

```bash
ani-neko                     # te pregunta qué anime buscar
ani-neko frieren             # busca directamente
ani-neko -c                  # sigue el último anime que viste, en su episodio y minuto
ani-neko -c frieren          # sigue ese anime donde lo dejaste
ani-neko -a -k frieren       # maratón: salta opening y ending y pasa solo al siguiente
ani-neko -s frieren          # en japonés sin subtítulos
ani-neko -d frieren          # descarga un episodio con subtítulos en español
ani-neko -d -r 1-12 frieren  # descarga del 1 al 12
ani-neko -d -r "1-2 4-5" frieren  # descarga el 1, 2, 4 y 5
ani-neko -d -s -r 3 frieren  # descarga el 3 sin subtítulos
ani-neko -l                  # lo que estás viendo (anime, episodio, minuto, fecha)
ani-neko -D                  # borra el historial (pregunta antes)
```

| Opción | Qué hace |
|---|---|
| `-c`, `--continue` | Sigue el último anime (o el que busques) en su episodio y minuto. |
| `-d`, `--descargar` | Descarga en vez de reproducir: un `.mkv` igual que el que ves (subtítulos en español dentro del vídeo, normalmente en 1080p). |
| `-s`, `--sin-subs` | Japonés sin subtítulos, para ver o, con `-d`, para descargar. |
| `-r`, `--rango` | Varios episodios: `-r 5`, `-r 1-12` o `-r "1-2 4-5"`. Sin `-d` los ves seguidos. |
| `-a`, `--auto` | Al acabar un episodio empieza el siguiente sin pasar por el menú. Si cierras mpv antes del final, vuelve al menú. |
| `-k`, `--saltar` | Salta opening y ending con [AniSkip](https://aniskip.com), si ese episodio está en su base de datos. Una sola vez: si vuelves atrás, puedes verlo. |
| `-o`, `--carpeta` | Carpeta de descargas. Por defecto `Descargas/ani-neko/<anime>` de tu sistema (también con `ANI_NEKO_DOWNLOAD_DIR`). |
| `-l`, `--historial` / `-D`, `--borrar-historial` | Ver o borrar el historial. |

El volumen empieza al 100 % y sube hasta el 200 % con la tecla `0` (la `9` lo baja). Para forzar mpv en macOS: `ANI_NEKO_PLAYER=mpv ani-neko`; con IINA, `-a` y `-r` usan mpv si lo tienes, porque IINA no avisa cuando acaba el episodio.

## Qué hace

- **Menú numerado** con temporadas, secuelas y *rewrites* de la franquicia (`1 Death Note`, `2 Death Note: Rewrite`…), como ani-cli.
- **Japonés con subtítulos en español**. Si un episodio solo existe doblado, no lo reproduce. Con `-s`, japonés sin subtítulos.
- **Descargas rápidas**: baja los trozos del vídeo con varias conexiones a la vez y te enseña una sola línea con el porcentaje. El archivo es el mismo vídeo que ves (sin reescalados). Comprueba que el episodio no se haya cortado y, si se corta, lo reintenta.
- **Opening y ending marcados** en la barra del reproductor (capítulos Episodio / Opening / Ending de AniSkip). Con `-k` se saltan solos; en mpv, **Shift+T** activa o quita el salto mientras ves el episodio.
- **Maratón** (`-a -k`): pasa solo al siguiente episodio y salta opening y ending.
- **Sigue donde lo dejaste**: guarda anime, episodio y minuto en `~/ani-es/history.json`.
- **Varios servidores** (HLS, Voe, MP4Upload…) y, si uno falla, prueba el siguiente.
- **Ligero**: un script de Bash con `curl`, `fzf`, `jq`, `python3`, `grep`, `sed`, `awk` y `ffmpeg`, más mpv o IINA para reproducir.

Funciona en Debian, Ubuntu, Mint, Pop!_OS, Fedora, RHEL, CentOS, Arch, Manjaro, EndeavourOS, openSUSE, Alpine, Void, Gentoo, NixOS, macOS y Windows (con Scoop o WSL).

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

ani-neko es solo una interfaz de terminal para webs de streaming: no aloja ni distribuye contenido. Los datos salen de [AnimeAV1](https://animeav1.com) (ver) y de [Miruro](https://miruro.cx) (sin subtítulos, `-s`); los tiempos de opening y ending, de [AniSkip](https://aniskip.com).

## Hoja de ruta

- [ ] Probar el instalador en cada distribución con GitHub Actions.
- [ ] Elegir la calidad (`-q 720`) para gastar menos datos.
- [ ] Ver con amigos sincronizados (Syncplay), como ani-cli.
- [ ] Proponer ani-neko en el bucket Extras de Scoop, como ani-cli.

## Créditos

- Inspirado en [ani-cli](https://github.com/pystardust/ani-cli) de pystardust y en [ani-cli-mx](https://github.com/Gildedboy/ani-cli-mx).
- Basado originalmente en [ani-es](https://github.com/Zhuchii/ani-es) de Zhuchii.

¿Quieres ayudar? Mira [CONTRIBUTING.md](CONTRIBUTING.md). Y si ani-neko te ha servido, una ⭐ ayuda a que lo encuentre más gente.
