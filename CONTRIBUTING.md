# Cómo colaborar

Lo más útil ahora mismo:

- **Un anime o episodio que no se encuentra o no se reproduce.** Abre un issue con lo que buscaste, el episodio y tu sistema (distro o macOS, mpv o IINA).
- **Probar el instalador** en distribuciones poco habituales y contar si falla algo.
- **Ideas**, por ejemplo más fuentes además de AnimeAV1.

## Pull requests

- Uno por cambio, explicando qué arregla.
- Que siga siendo un solo script de Bash con las dependencias actuales: `curl`, `fzf`, `jq`, `python3`, `grep`, `sed` y `awk` (gawk en Linux), más mpv o IINA.
- Pasa `shellcheck -S warning ani-neko install.sh uninstall.sh` y prueba en Linux y, si puedes, en macOS.
- Si cambias la interfaz, regenera la demo con [vhs](https://github.com/charmbracelet/vhs): `vhs docs/demo.tape`.

Los issues marcados como `good first issue` son un buen sitio para empezar.
