#!/usr/bin/env bash
# Bütün ajanlar Godot'yu yalnız bununla çağırır: aynı anda en çok 3 süreç (4 çekirdek), 170 sn süre sınırı.
#   plan/kosu/godot.sh --headless --path . -s res://oyun/testler/sim.gd -- ...
#   EKRAN=1 plan/kosu/godot.sh --path . --resolution 1600x900 -s res://oyun/testler/ekran.gd -- <klasör>
set -u
G="${AYAS_GODOT_DIR:-$HOME/.cache/ayas-godot}/godot"; S="${SURE:-170}"
while :; do
  for i in 1 2 3; do
    exec 9>"/tmp/ayas-godot-$i.kilit"
    if flock -n 9; then
      if [ "${EKRAN:-0}" = 1 ]; then timeout "$S" xvfb-run -a -s "-screen 0 1600x900x24" "$G" "$@"
      else timeout "$S" "$G" "$@"; fi
      exit $?
    fi
  done
  sleep 1
done
