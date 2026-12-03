#!/bin/bash
#
# Instalador de ani-neko (Linux y WSL)
#   curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/install.sh | bash
#
# Todo va dentro de main() y se llama en la última línea: con "curl | bash",
# bash lee el script entero antes de ejecutar nada, así que un paquete que lea
# de la entrada estándar (apt, debconf...) no puede comerse el resto.

set -e

REPO_RAW="https://raw.githubusercontent.com/rlssj/ani-neko/main"
DEPS=(curl fzf grep sed awk python3 mpv jq ffmpeg)

# Algunos gestores de paquetes (apk, xbps) viven en /sbin, fuera del PATH de usuario.
PATH="$PATH:/usr/sbin:/sbin"

# sudo solo si no somos root (en Alpine o en un contenedor puede no haber sudo).
SUDO=""
[ "$(id -u)" -eq 0 ] || SUDO=sudo

info() { printf '\033[0;36m%s\033[0m\n' "$*"; }
ok()   { printf '\033[0;32m%s\033[0m\n' "$*"; }
warn() { printf '\033[0;33m%s\033[0m\n' "$*"; }
err()  { printf '\033[0;31m%s\033[0m\n' "$*"; }

is_wsl() {
    grep -qi microsoft /proc/version 2>/dev/null || [ -n "${WSL_DISTRO_NAME:-}" ]
}

# Actualiza la lista de paquetes e instala los pedidos con el gestor de la distro.
# Nunca leen de la entrada estándar (</dev/null): sudo pide la contraseña por
# la terminal, así que sigue funcionando.
install_packages() {
    local pm
    for pm in apt-get dnf yum zypper pacman apk xbps-install; do
        command -v "$pm" &> /dev/null && break
        pm=""
    done
    case $pm in
        apt-get)
            $SUDO env DEBIAN_FRONTEND=noninteractive apt-get update -y
            $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y "$@" ;;
        dnf|yum)
            $SUDO "$pm" makecache -y
            $SUDO "$pm" install -y "$@" ;;
        zypper)
            $SUDO zypper --non-interactive refresh
            $SUDO zypper --non-interactive install "$@" ;;
        pacman)       $SUDO pacman -Sy --noconfirm "$@" ;;
        apk)          $SUDO apk add --update-cache "$@" ;;
        xbps-install) $SUDO xbps-install -Sy "$@" ;;
        *)
            err "Gestor de paquetes no soportado."
            err "Instala manualmente estas dependencias: ${DEPS[*]}"
            exit 1 ;;
    esac < /dev/null
}

# Añade el directorio al PATH en el fichero de arranque de la shell (una sola vez).
add_to_path() {
    local rc line="export PATH=\"$1:\$PATH\""
    for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
        [ "$rc" = "$HOME/.zshrc" ] && [ ! -f "$rc" ] && continue
        grep -qsF "$line" "$rc" || printf '\n# ani-neko\n%s\n' "$line" >> "$rc"
    done
}

main() {
    # En Windows (Git Bash) no hay apt ni sudo: se instala con Scoop, como ani-cli.
    case "$(uname -s)" in
        MINGW*|MSYS*|CYGWIN*)
            err "En Windows ani-neko se instala con Scoop (en PowerShell):"
            echo "  scoop bucket add extras"
            echo "  scoop bucket add ani-neko https://github.com/rlssj/ani-neko"
            echo "  scoop install ani-neko"
            exit 1
            ;;
    esac

    # --- 1. Dependencias (solo instala las que falten) ----------------------
    local missing=() dep
    for dep in "${DEPS[@]}"; do
        # En WSL vale el mpv.exe de Windows si ya está instalado.
        [ "$dep" = "mpv" ] && is_wsl && command -v mpv.exe &> /dev/null && continue
        command -v "$dep" &> /dev/null || missing+=("$dep")
    done
    # Alpine trae grep, sed y awk de busybox, que no entienden todo lo que usa ani-neko.
    if [ "$(readlink -f "$(command -v grep)" 2>/dev/null)" = "/bin/busybox" ]; then
        missing+=(grep sed awk)
    fi

    if [ ${#missing[@]} -eq 0 ]; then
        ok "Todas las dependencias ya están instaladas."
    else
        info "Faltan dependencias: ${missing[*]}"
        # awk se instala como gawk en todas las distros soportadas.
        install_packages "${missing[@]/#awk/gawk}"
        ok "Dependencias instaladas."
    fi

    # --- 2. Obtener el script (local si estamos en el repo, si no descargar) -
    local src="./ani-neko"
    if [ ! -f "$src" ]; then
        src="$(mktemp)"
        info "Descargando ani-neko..."
        curl -fsSL "$REPO_RAW/ani-neko" -o "$src"
    fi

    # --- 3. Instalar en el PATH (sin sudo siempre que sea posible) ----------
    local dir="$HOME/.local/bin"
    if mkdir -p "$dir" 2> /dev/null && [ -w "$dir" ]; then
        install -m 755 "$src" "$dir/ani-neko"
    else
        dir="/usr/local/bin"
        $SUDO install -m 755 "$src" "$dir/ani-neko"
    fi
    echo ""
    ok "ani-neko instalado en $dir/ani-neko"

    # --- 4. Asegurar que el directorio está en el PATH ----------------------
    case ":$PATH:" in
        *":$dir:"*)
            echo "Ejecuta:  ani-neko" ;;
        *)
            add_to_path "$dir"
            warn "He añadido $dir al PATH en tu ~/.bashrc (y ~/.zshrc si lo usas)."
            warn "Abre una terminal nueva y ejecuta:  ani-neko" ;;
    esac
    echo "Ayuda:    ani-neko --help"
}

main "$@"
