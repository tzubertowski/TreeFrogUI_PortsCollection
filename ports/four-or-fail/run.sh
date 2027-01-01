#!/bin/sh
set -eu
PORT_DIR=/mnt/sdcard/roms/ports/four-or-fail
cd "$PORT_DIR"
exec /mnt/sdcard/cubegm/picoarch "$PORT_DIR/four_or_fail_libretro.so" "$PORT_DIR/Four or Fail.txt"
