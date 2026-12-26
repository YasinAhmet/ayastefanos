# Ayastefanos Utancı

A Godot 4.7 project (GDScript). The game lives in `oyun/`, its content in `Lore/Oyun/`, and the lore in the Obsidian vault `Lore/`. `game/` and `Lore/Game Design/` are the archived first prototype: Godot ignores them, do not build on them.

**Before answering any question about the lore, the books or the vault, read `Lore/Handbook.md` and follow it.** The vault's rules are in `Lore/Rules.md`:
- Answer only from the books in `Lore/Converted/` and the notes built on them. The web is used only when the user explicitly asks, and it is marked ⚠ Not from vault sources.
- Cite every claim with a page link, and name the author's side.

**Before changing the game, read `oyun/README.md`** (code, commands) and `Lore/Oyun/Rehber.md` (how events, conditions and effects are written). The design contract is `plan/01-OMURGA.md` and `plan/02-SOZLESME.md`.
- `oyun/veri/oyun.json` is generated: edit `Lore/Oyun/`, then run `python3 oyun/araclar/derle.py --yaz --rapor`.
- `bash plan/kosu/hazirlik.sh` installs Godot; `oyun/testler/kosu.sh 300` plays 300 bot games and must report `takılma 0`.
- Every event stands on a vault source; invented branches are marked `alternatif`. Mass violence is never rewarded.

Tools for the vault (conversion, OCR, mentions, link checks, images) are in `tools/`; the handbook explains them. The user writes in Turkish; answer in Turkish unless asked otherwise.
