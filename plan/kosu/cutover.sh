#!/usr/bin/env bash
# Eski oyundan yenisine geçiş. Yalnız ana oturum çalıştırır; testler yeşilse.
set -euo pipefail
cd "$(dirname "$0")/../.."
if grep -rnE 'res://game/|"game/|Game Design/' oyun --include=*.gd --include=*.tscn --include=*.py | grep -v '^oyun/araclar/.*#' ; then echo "UYARI: oyun/ hâlâ eski yollara bakıyor (yukarıda)"; fi
python3 - <<'P'
import re
p=open('project.godot',encoding='utf-8').read()
p=re.sub(r'run/main_scene=.*','run/main_scene="res://oyun/sahneler/ana.tscn"',p)
open('project.godot','w',encoding='utf-8').write(p)
e=open('export_presets.cfg',encoding='utf-8').read()
e=e.replace('Lore/*,tools/*,build/*,game/tools/*,game/tests/*,*.py','Lore/*,tools/*,build/*,plan/*,dist/*,oyun/araclar/*,oyun/testler/*,*.py')
open('export_presets.cfg','w',encoding='utf-8').write(e)
P
echo "ana sahne: $(grep main_scene project.godot)"
