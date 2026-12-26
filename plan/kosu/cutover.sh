#!/usr/bin/env bash
# Eski oyundan yenisine geçiş. Eski game/ silinmez: .gdignore ile Godot'dan gizlenir (arşiv).
set -euo pipefail
cd "$(dirname "$0")/../.."
touch game/.gdignore
python3 - <<'P'
import re
p=open('project.godot',encoding='utf-8').read()
p=re.sub(r'run/main_scene=.*','run/main_scene="res://oyun/sahneler/ana.tscn"',p)
p=re.sub(r'config/name=.*','config/name="Ayastefanos Utancı"\nconfig/description="1873–1919. Harp gelecek. Nasıl bir memlekete geleceği sizin elinizde."\nconfig/version="0.2.0"',p,count=1) if 'config/version' not in p else p
open('project.godot','w',encoding='utf-8').write(p)
e=open('export_presets.cfg',encoding='utf-8').read()
e=re.sub(r'exclude_filter=".*"','exclude_filter="Lore/*,tools/*,build/*,plan/*,dist/*,game/*,oyun/araclar/*,oyun/testler/*,oyun/veri/ornek.json,oyun/gorsel/portre/PROMPTLAR.md,*.py"',e)
open('export_presets.cfg','w',encoding='utf-8').write(e)
P
sed -i 's#"res://game/assets/images/"#"res://oyun/gorsel/olay/"#g' oyun/arayuz/*.gd
grep -E 'main_scene|config/name|version=' project.godot; grep exclude export_presets.cfg | head -1
