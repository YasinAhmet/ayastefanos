# oyun/ · Ayastefanos Utancı

1873'ten 1919'a Osmanlı devletinin masası. Godot 4.7, GDScript, 2B harita üstünde kabine masası.

Akış yarı doğrusaldır. On iki **çıpa** (1875 iflası, 1876 taht krizi, 93 Harbi, Ayastefanos ve Berlin, Makedonya, 1908, Trablus, Balkan, Büyük Harp, harbin kapıya gelişi, Rusya'nın çözülmesi, hesap) her oyunda gelir. Oyuncu gelmelerini engelleyemez; nasıl bir memlekete, hangi sürümle, hangi orduyla ve hangi masada geleceklerini belirler.

## Oynanış

- **Evrak:** telgraf, irade, nota, mektup. Danışmanlar bilgi verir ama kendi çıkarını savunur. Her kararın bir **izi** kalır; ileride bir olay o izi okuduğunda "◂ Çünkü …" satırı görünür. Karardan sonra "Tarihte ne oldu?" açılabilir.
- **Girişim:** haritada bir yere tıklayıp evrak beklemeden başlattığınız işler.
- **Harp:** cephe hattı duraklar boyunca ilerler ya da geriler. Her tur duruş, ihtiyat, kumandan ve ikmal emri verirsiniz. Yıllar önceki yol, tüfek ve depo kararları ikmale girer. Belirli anlarda harekât kartları açılır.
- **Barış masası:** karşı tarafın maddeleri ve ısrarı, sizin kozunuz. Koz hattın yerinden, itibardan ve dost devletlerden gelir; maddeleri geri çevirmeye ya da yumuşatmaya harcanır.
- **Defter:** her kararın neyi doğurduğu, neyin onu doğurduğu.
- **Son:** beş eksen (rejim, sınır, egemenlik, toplum, hafıza) ve sizi oraya getiren kararlar zinciri.

Klavye: 1–4 seçenek, boşluk devam, Esc kapat/menü.

## Klasörler

| Yol | Ne |
|---|---|
| `cekirdek/` | Kurallar; arayüz bilmez, başsız çalışır. `oyun.gd` kapıdır |
| `arayuz/` | Ekranlar. `tema.gd` renk ve yazılar, `harita.gd` harita, `evrak.gd` belge, `harp_ekrani.gd`, `baris_masasi.gd`, `defter.gd`, `gazete.gd`, `payitaht.gd`, `son.gd` |
| `araclar/` | `derle.py` içerik derleyicisi, `portre.py` gravür portreler, `ses.py` sesler (Godot bu klasörü görmez) |
| `testler/` | `birim.gd`, `harp_deneme.gd`, `sim.gd` + `kosu.sh` (toplu bot oyunları), `ekran.gd` (ekran görüntüleri) |
| `veri/` | Üretilen veri: `oyun.json` (elle düzenlenmez), `harita.json` |
| `gorsel/`, `ses/` | Portreler, olay görselleri, dokular, yazı tipleri, sesler. Lisanslar `KUNYE.md` dosyalarında |

İçerik `Lore/Oyun/` klasöründedir ve Obsidian'da düzenlenir; dili `Lore/Oyun/Rehber.md` anlatır.

## Komutlar

```bash
python3 oyun/araclar/derle.py --yaz --rapor
```

```bash
bash plan/kosu/hazirlik.sh
```

```bash
oyun/testler/kosu.sh 300
```

```bash
EKRAN=1 plan/kosu/godot.sh --path . --resolution 1600x900 -s res://oyun/testler/ekran.gd -- /tmp/ekranlar
```

Portreleri kendi çizimlerinizle değiştirmek için `gorsel/portre/PROMPTLAR.md`.
