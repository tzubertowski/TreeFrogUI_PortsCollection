#!/bin/sh
# run.sh [resolucion]  (vacio = la de opciones.txt)
PORT_DIR=/mnt/sdcard/roms/ports/nzp
cd "$PORT_DIR" || exit 1
[ -n "$1" ] && export NZ_RES="$1"
rm -f /mnt/sdcard/cubegm/port_error.txt
/mnt/sdcard/cubegm/picoarch "$PORT_DIR/nzp_libretro.so" "$PORT_DIR/nzp/nzp.pak" > "$PORT_DIR/nzp_consola.txt" 2>&1
echo "termino con codigo $?" >> "$PORT_DIR/nzp_consola.txt"
sync
