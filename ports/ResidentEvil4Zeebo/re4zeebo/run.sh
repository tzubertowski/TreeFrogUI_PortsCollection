#!/bin/sh
PORT_DIR=/mnt/sdcard/roms/ports/re4zeebo
# vale tanto con los archivos sueltos como con la carpeta "mod" copiada entera
GAME="$PORT_DIR/bio4_brew.mod"
[ -f "$GAME" ] || GAME="$PORT_DIR/mod/276675/bio4_brew.mod"
if [ ! -f "$GAME" ]; then
    /mnt/sdcard/cubegm/port_check.sh re4zeebo "roms/ports/re4zeebo/LEEME.txt" \
        "$PORT_DIR/boxart.png" "$PORT_DIR" mod/276675/bio4_brew.mod
    exit 0
fi
cd "$PORT_DIR" || exit 1
rm -f /mnt/sdcard/cubegm/port_error.txt
LOG="$PORT_DIR/re4z_consola.txt"
echo "=== inicio (version 4) ===" >> "$LOG"
ls -l "$GAME" "$PORT_DIR" >> "$LOG" 2>&1
/mnt/sdcard/cubegm/picoarch "$PORT_DIR/re4z_libretro.so" "$GAME" >> "$LOG" 2>&1
echo "=== termino con codigo $? ===" >> "$LOG"
sync
