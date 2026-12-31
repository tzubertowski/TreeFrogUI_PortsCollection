#!/bin/sh
PORT_DIR=/mnt/sdcard/roms/ports/smash64
cd "$PORT_DIR" || exit 1
# sirve cualquier nombre de archivo: el nucleo comprueba que sea la ROM correcta
ROM=""
for f in "$PORT_DIR"/smash64.z64 "$PORT_DIR"/*.z64 "$PORT_DIR"/*.Z64 "$PORT_DIR"/*.n64 "$PORT_DIR"/*.N64 "$PORT_DIR"/*.v64 "$PORT_DIR"/*.V64; do
    [ -f "$f" ] && ROM="$f" && break
done
[ -n "$ROM" ] || ROM="$PORT_DIR/LEEME.txt"   # sin ROM: el juego muestra que falta
rm -f /mnt/sdcard/cubegm/port_error.txt
/mnt/sdcard/cubegm/picoarch "$PORT_DIR/smash64_libretro.so" "$ROM" > "$PORT_DIR/smash64_consola.txt" 2>&1
echo "termino con codigo $?" >> "$PORT_DIR/smash64_consola.txt"
sync
