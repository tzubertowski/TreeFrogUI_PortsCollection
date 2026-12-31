#!/bin/sh
PORT_DIR=/mnt/sdcard/roms/ports/mk64
cd "$PORT_DIR" || exit 1
# el nucleo busca la ROM en esta carpeta: .z64, .n64, .v64 o .zip, con cualquier nombre
MARCA="$PORT_DIR/mk64.txt"
[ -f "$MARCA" ] || MARCA="$PORT_DIR/LEEME.txt"
rm -f /mnt/sdcard/cubegm/port_error.txt
/mnt/sdcard/cubegm/picoarch "$PORT_DIR/mk64_libretro.so" "$MARCA" > "$PORT_DIR/mk64_consola.txt" 2>&1
echo "termino con codigo $?" >> "$PORT_DIR/mk64_consola.txt"
sync
