<p align="center">
  <img src="docs/banner.png" alt="ani-neko: anime con subtítulos en español desde la terminal" width="100%">
</p>

<p align="center">
  <a href="https://github.com/rlssj/ani-neko/releases"><img src="https://img.shields.io/github/v/release/rlssj/ani-neko?style=flat-square&color=cba6f7" alt="versión"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/rlssj/ani-neko?style=flat-square&color=a6e3a1" alt="Licencia MIT"></a>
  <img src="https://img.shields.io/badge/macOS%20%7C%20Linux%20%7C%20WSL-1e1e2e?style=flat-square" alt="macOS, Linux y WSL">
  <img src="https://img.shields.io/badge/bash-fzf%20%2B%20mpv-1e1e2e?style=flat-square&logo=gnubash&logoColor=white" alt="bash con fzf y mpv">
</p>

<p align="center">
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

Para actualizar en macOS: `brew upgrade ani-neko`. En Linux el propio script avisa cuando hay versión nueva.

Instalación a mano, distro por distro:

<details><summary><b>Linux</b></summary>

#### Paquetes nativos

*El instalador detecta tu gestor de paquetes e instala solo lo que falte.*

<details><summary>Debian / Ubuntu / Mint / Pop!_OS</summary>

```sh
sudo apt update
sudo apt install curl fzf python3 mpv jq grep sed
```

</details><details><summary>Fedora / RHEL / CentOS</summary>

Fedora ya trae `mpv` en sus repos (probado en Fedora 41). En RHEL o CentOS
necesitas antes EPEL y RPM Fusion.

```sh
sudo dnf install curl fzf python3 mpv jq grep sed gawk
```

</details><details><summary>Arch Linux / Manjaro / EndeavourOS</summary>

```sh
sudo pacman -S --needed curl fzf python3 mpv jq grep sed
```

</details><details><summary>openSUSE Leap / Tumbleweed</summary>

Para que `mpv` reproduzca todos los formatos, añade el repositorio
[Packman](https://en.opensuse.org/Additional_package_repositories#Packman):

```sh
sudo zypper addrepo -cfp 90 https://ftp.gwdg.de/pub/linux/misc/packman/suse/openSUSE_Tumbleweed/ packman
sudo zypper dup --from packman --allow-vendor-change
sudo zypper install curl fzf python3 mpv jq grep sed
```

</details><details><summary>Alpine Linux</summary>

```sh
sudo apk add curl fzf python3 mpv jq grep sed gawk bash
```

</details><details><summary>Void Linux</summary>

```sh
sudo xbps-install -S curl fzf python3 mpv jq grep sed
```

</details><details><summary>Gentoo</summary>

```sh
sudo emerge -a net-misc/curl app-shells/fzf dev-lang/python media-video/mpv app-misc/jq sys-apps/grep sys-apps/sed
```

</details><details><summary>NixOS / Nix</summary>

```sh
nix-env -iA nixpkgs.curl nixpkgs.fzf nixpkgs.python3 nixpkgs.mpv nixpkgs.jq nixpkgs.gnugrep nixpkgs.gnused
```

</details></details><details><summary><b>Windows (WSL)</b></summary>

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
chmod +x install.sh
./install.sh
```

Si tu distro no usa `apt-get`, `dnf`, `yum`, `pacman`, `zypper`, `apk` ni `xbps-install`, instala las dependencias a mano y copia el script:

```sh
install -m 755 ani-neko ~/.local/bin/ani-neko
```

</details>

## Uso

```bash
ani-neko               # te pregunta qué anime buscar
ani-neko death note    # busca directamente
ani-neko -c            # sigue el último anime donde lo dejaste
```

Después de cada episodio eliges **Siguiente**, **Retroceder** o **Atrás**. Para forzar mpv en macOS: `ANI_NEKO_PLAYER=mpv ani-neko`.

## Qué hace

- **Menú numerado** con temporadas, secuelas y *rewrites* de la franquicia (`1 Death Note`, `2 Death Note: Rewrite`…), como ani-cli.
- **Solo SUB**: audio japonés y subtítulos en español incrustados. Si un episodio solo existe doblado, no lo reproduce.
- **Sigue donde lo dejaste**: guarda anime, episodio y minuto en `~/ani-es/history.json`.
- **Varios servidores** (HLS, Voe, MP4Upload…) y, si uno falla, prueba el siguiente.
- **Ligero**: un script de Bash con `curl`, `fzf`, `jq`, `python3`, `grep` y `sed`, más mpv o IINA para reproducir.

Funciona en Debian, Ubuntu, Mint, Pop!_OS, Fedora, RHEL, CentOS, Arch, Manjaro, EndeavourOS, openSUSE, Alpine, Void, Gentoo, NixOS, macOS y Windows con WSL.

<details>
<summary><b>Desinstalar</b></summary>

```bash
./uninstall.sh                # Linux / WSL
brew uninstall ani-neko       # macOS
```

</details>

## Aviso

ani-neko es solo una interfaz de terminal para webs de streaming: no aloja ni distribuye contenido. Los datos salen de [AnimeAV1](https://animeav1.com).

## Qué aprendí

- Sacar datos de una web desde Bash (búsqueda, episodios y servidores de vídeo) y pasar al siguiente servidor cuando uno falla.
- Hacer un instalador que detecta la distribución de Linux y usa su gestor de paquetes.
- Publicar una herramienta en Homebrew con un *tap* y una fórmula propios.
- Guardar el historial para seguir donde lo dejaste.

## Qué mejoraría

- Pruebas automáticas del instalador en cada distribución con GitHub Actions.
- Más fuentes además de AnimeAV1 por si una deja de funcionar.

## Créditos

- Inspirado en [ani-cli](https://github.com/pystardust/ani-cli) de pystardust y en [ani-cli-mx](https://github.com/Gildedboy/ani-cli-mx).
- Basado originalmente en [ani-es](https://github.com/Zhuchii/ani-es) de Zhuchii.
- La demo se graba con [vhs](https://github.com/charmbracelet/vhs): `vhs docs/demo.tape`.

¿Quieres ayudar? Mira [CONTRIBUTING.md](CONTRIBUTING.md). Y si ani-neko te ha servido, una ⭐ ayuda a que lo encuentre más gente.
