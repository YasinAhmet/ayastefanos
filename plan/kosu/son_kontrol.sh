#!/usr/bin/env bash
# Son kontrol: derle, birim testleri, harp denemesi, N bot oyunu. Bir satırda KPI özeti.  son_kontrol.sh [N] [yaz]
set -u
cd "$(dirname "$0")/../.."
N="${1:-300}"; D="$(mktemp -d)"
if [ "${2:-}" = yaz ]; then python3 oyun/araclar/derle.py --yaz --rapor > "$D/derle.txt" 2>&1; python3 oyun/araclar/iz_haritasi.py > "$D/iz.txt" 2>&1
else python3 oyun/araclar/derle.py --rapor > "$D/derle.txt" 2>&1; fi
grep -E '^(HATA|TEMİZ|HATALI|olay |yalnız sayı|perdeler arası|hiç konma)|boş aralık' "$D/derle.txt" | cut -c1-260 | head -20
cat "$D/iz.txt" 2>/dev/null
SURE=100 plan/kosu/godot.sh --headless --path . -s res://oyun/testler/birim.gd > "$D/birim.txt" 2>&1 &
SURE=100 plan/kosu/godot.sh --headless --path . -s res://oyun/testler/harp_deneme.gd > "$D/harp.txt" 2>&1 &
wait
echo "birim: $(grep -iE 'yeşil|geçti|/[0-9]+|FAIL|KALDI' "$D/birim.txt" | tail -2 | tr '\n' ' ')"
echo "harp: $(grep -iE 'yeşil|geçti|FAIL|KALDI|HATA' "$D/harp.txt" | tail -2 | tr '\n' ' ')"
grep -hE 'SCRIPT ERROR|Parse Error' "$D/birim.txt" "$D/harp.txt" | sort | uniq -c | head
CIKTI="$D/k" oyun/testler/kosu.sh "$N" hepsi > "$D/kosu.txt" 2>&1
sed -n '/^KOŞU/,/eksen toplum/p;/^HARPLER/,/^MASALAR/p;/^KAYNAK/,/^OLAY/p' "$D/kosu.txt" | cut -c1-360
grep -E 'HİÇ GELMEYEN' "$D/kosu.txt" | cut -c1-900
echo "ayrıntı: $D"
