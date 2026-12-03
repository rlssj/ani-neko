#!/bin/bash
#
# Instalador de ani-neko
#   curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/install.sh | bash
#
# Todo va dentro de main() y se llama en la última línea: con "curl | bash",
# bash lee el script entero antes de ejecutar nada, así que un paquete que lea
# de la entrada estándar (apt, debconf...) no puede comerse el resto.

set -e

REPO_RAW="https://raw.githubusercontent.com/rlssj/ani-neko/main"
SCRIPT_NAME="ani-neko"
DEPS=(curl fzf grep sed awk python3 mpv jq)

# Algunos gestores de paquetes (apk, xbps) viven en /sbin, fuera del PATH de usuario.
PATH="$PATH:/usr/sbin:/sbin"

info() { printf '\033[0;36m%s\033[0m\n' "$*"; }
ok()   { printf '\033[0;32m%s\033[0m\n' "$*"; }
warn() { printf '\033[0;33m%s\033[0m\n' "$*"; }
err()  { printf '\033[0;31m%s\033[0m\n' "$*"; }

is_wsl() {
    grep -qi microsoft /proc/version 2>/dev/null || [ -n "${WSL_DISTRO_NAME:-}" ]
}

detect_package_manager() {
    if command -v apt-get &> /dev/null; then
        PKG_MANAGER="apt"
    elif command -v dnf &> /dev/null; then
        PKG_MANAGER="dnf"
    elif command -v yum &> /dev/null; then
        PKG_MANAGER="yum"
    elif command -v zypper &> /dev/null; then
        PKG_MANAGER="zypper"
    elif command -v pacman &> /dev/null; then
        PKG_MANAGER="pacman"
    elif command -v apk &> /dev/null; then
        PKG_MANAGER="apk"
    elif command -v xbps-install &> /dev/null; then
        PKG_MANAGER="xbps"
    else
        err "Gestor de paquetes no soportado."
        err "Instala manualmente estas dependencias: ${DEPS[*]}"
        exit 1
    fi
}

# Los gestores nunca leen de la entrada estándar (</dev/null): sudo pide la
# contraseña por la terminal, así que sigue funcionando.
refresh_packages() {
    case $PKG_MANAGER in
        apt)    sudo DEBIAN_FRONTEND=noninteractive apt-get update -y ;;
        dnf)    sudo dnf makecache -y ;;
        yum)    sudo yum makecache -y ;;
        zypper) sudo zypper --non-interactive refresh ;;
        pacman) sudo pacman -Sy --noconfirm ;;
        apk)    sudo apk update ;;
        xbps)   sudo xbps-install -S ;;
    esac < /dev/null
}

install_package() {
    local package=$1
    # awk se instala como gawk en todas las distros soportadas
    [ "$package" = "awk" ] && package="gawk"
    case $PKG_MANAGER in
        apt)    sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "$package" ;;
        dnf)    sudo dnf install -y "$package" ;;
        yum)    sudo yum install -y "$package" ;;
        zypper) sudo zypper --non-interactive install "$package" ;;
        pacman) sudo pacman -S --noconfirm "$package" ;;
        apk)    sudo apk add "$package" ;;
        xbps)   sudo xbps-install -Sy "$package" ;;
    esac < /dev/null
}

# Añade ~/.local/bin al PATH en el fichero de arranque de la shell (una sola vez).
add_to_path() {
    local dir=$1 rc line
    line="export PATH=\"$dir:\$PATH\""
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
        if [ "$dep" = "mpv" ] && is_wsl && command -v mpv.exe &> /dev/null; then
            continue
        fi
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
        detect_package_manager
        refresh_packages
        local pkg
        for pkg in "${missing[@]}"; do
            install_package "$pkg"
        done
        ok "Dependencias instaladas."
    fi

    # --- 2. Obtener el script (local si estamos en el repo, si no descargar) -
    local src
    if [ -f "./$SCRIPT_NAME" ]; then
        src="./$SCRIPT_NAME"
    else
        src="$(mktemp)"
        info "Descargando $SCRIPT_NAME..."
        curl -fsSL "$REPO_RAW/$SCRIPT_NAME" -o "$src"
    fi

    # --- 3. Instalar en el PATH (sin sudo siempre que sea posible) ----------
    local install_dir
    if mkdir -p "$HOME/.local/bin" 2> /dev/null && [ -w "$HOME/.local/bin" ]; then
        install_dir="$HOME/.local/bin"
        install -m 755 "$src" "$install_dir/$SCRIPT_NAME"
    else
        install_dir="/usr/local/bin"
        sudo install -m 755 "$src" "$install_dir/$SCRIPT_NAME"
    fi

    echo ""
    ok "ani-neko instalado en $install_dir/$SCRIPT_NAME"

    # --- 4. Asegurar que el directorio está en el PATH ----------------------
    case ":$PATH:" in
        *":$install_dir:"*)
            echo "Ejecuta:  $SCRIPT_NAME"
            ;;
        *)
            add_to_path "$install_dir"
            warn "He añadido $install_dir al PATH en tu ~/.bashrc (y ~/.zshrc si lo usas)."
            warn "Abre una terminal nueva y ejecuta:  $SCRIPT_NAME"
            ;;
    esac
    echo "Ayuda:    $SCRIPT_NAME --help"
}

main "$@"
