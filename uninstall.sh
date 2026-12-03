#!/bin/bash
#
# Desinstalador de ani-neko (Linux y WSL). Borra también el historial (~/ani-es).
#   curl -fsSL https://raw.githubusercontent.com/rlssj/ani-neko/main/uninstall.sh | bash

removed=0
for file in "$HOME/.local/bin/ani-neko" /usr/local/bin/ani-neko; do
    [ -f "$file" ] || continue
    if [ -w "$(dirname "$file")" ]; then
        rm -f "$file"
    else
        sudo rm -f "$file"
    fi
    echo "Eliminado: $file"
    removed=1
done
[ "$removed" -eq 1 ] || echo "El script ani-neko no está instalado en el sistema."

# Quita la línea del PATH que añadió el instalador.
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    if [ -f "$rc" ] && grep -q '^# ani-neko$' "$rc"; then
        sed -i '/^# ani-neko$/,+1d' "$rc" 2>/dev/null && echo "Limpiado el PATH en: $rc"
    fi
done

if [ -d "$HOME/ani-es" ]; then
    rm -rf "$HOME/ani-es"
    echo "Eliminado el historial: $HOME/ani-es"
fi

echo "ani-neko ha sido desinstalado correctamente."
