# Cómo colaborar

Para comunicar un fallo, indica el sistema, el reproductor, la salida de `ani-neko -V`, la búsqueda, la temporada y el episodio. Distingue entre el catálogo y el vídeo SUB de AnimeAV1, la descarga o el modo sin subtítulos de Miruro, las marcas de AniSkip y la cuenta atrás de AniList. Omite enlaces firmados, cookies y datos personales.

## Cambios en el script

Mantén un solo ejecutable compatible con Bash 3.2 y Git Bash. Las dependencias son curl, fzf, jq, Python 3, grep, sed y awk. Para descargar se necesitan FFmpeg y ffprobe. Los reproductores admitidos son mpv, IINA y VLC. `ani-skip` y `yt-dlp` son opcionales. La licencia es MIT. Usa ani-cli como referencia de comportamiento sin incorporar código GPL.

La ayuda y ambos README deben coincidir con las opciones reales. Comprueba `-c`, `-d`, `-D`, `-l`, `-s`, `-S`, `-q`, `-v`, `-V`, `-h`, `-e` y `-r`, `--skip`, `--no-detach`, `--exit-after-play`, `-N`, `-U` y sus nombres largos. Conserva el historial existente y comprueba que las descargas no lo adelantan.

## Pruebas

```bash
for script in ani-neko install.sh uninstall.sh; do bash -n "$script" || exit 1; done
shellcheck -S warning ani-neko install.sh uninstall.sh
./ani-neko --help
./ani-neko -V
```

Para probar la búsqueda con red sin abrir ventanas, usa un HOME aislado y un reproductor falso. Este ejemplo selecciona el segundo resultado de la lista, guarda una posición simulada y la recupera con `-c`.

```bash
(
  set -e
  HOME="$(mktemp -d "$PWD/.ani-neko-test.XXXXXX")"
  export HOME
  trap 'rm -rf "$HOME"' EXIT
  export TMPDIR="$HOME" ANI_NEKO_HIST_DIR="$HOME/ani-es" ANI_NEKO_PLAYER="$HOME/mpv"
  export PATH="$HOME:$PATH"
  printf '%s\n' '#!/bin/bash' 'echo "$@"' 'echo "AV: 00:12:34"' > "$HOME/mpv"
  chmod +x "$HOME/mpv"
  ./ani-neko -S 2 -e 4 frieren --exit-after-play
  ./ani-neko -l
  ./ani-neko -c --exit-after-play
)
```

Comprueba también `ani-neko frieren` con fzf en modo `--filter`, el menú tras reproducir y el intervalo `ani-neko -d -e 1-12 frieren` con datos de prueba. Verifica las pistas del MKV con ffprobe, tanto con `-s` como sin él. Prueba `-D` solo con un historial temporal y `-U` sobre una copia. Si cambia el flujo, actualiza `docs/demo.tape` y usa un reproductor de prueba para la demo.

Antes de publicar una versión, comprueba el tag de Homebrew, la versión y URL de Scoop y el SHA-256 del ejecutable con `shasum -a 256 ani-neko`. El instalador por tubería debe seguir funcionando desde `main`.
