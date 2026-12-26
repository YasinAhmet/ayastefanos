#!/usr/bin/env bash
# Koşunun ilk dakikası: Godot 4.7, Python paketleri, klasörler, hammadde varlıkları. Tekrar çalıştırmak zararsızdır.
set -euo pipefail
cd "$(dirname "$0")/../.."
V=4.7-stable; D="${AYAS_GODOT_DIR:-$HOME/.cache/ayas-godot}"; mkdir -p "$D"
if [ ! -x "$D/godot" ]; then
  curl -fsSL --retry 3 -o "$D/g.zip" "https://github.com/godotengine/godot-builds/releases/download/$V/Godot_v${V}_linux.x86_64.zip"
  python3 -c "import zipfile,sys; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])" "$D/g.zip" "$D"
  mv "$D/Godot_v${V}_linux.x86_64" "$D/godot"; chmod +x "$D/godot"; rm "$D/g.zip"
fi
pip install -q rapidfuzz pillow numpy 2>/dev/null || true
mkdir -p Lore/Oyun oyun/{araclar,cekirdek,arayuz,testler,veri,gorsel,ses,sahneler}
touch oyun/araclar/.gdignore
[ -e oyun/veri/harita.json ] || cp game/data/map/provinces.json oyun/veri/harita.json
[ -e oyun/veri/ornek.json ] || cp plan/kosu/ornek.json oyun/veri/ornek.json
[ -e Lore/Oyun/Kayit.json ] || cp plan/03-KAYIT.json Lore/Oyun/Kayit.json
"$D/godot" --version
echo "hazır"
