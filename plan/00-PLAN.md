# 00 · Bir saatlik koşu planı

> **Koşu yapıldı (26 Aralık 2026, 05:01–05:50).** Sonuç aşağıda; plan olduğu gibi duruyor.
>
> | Hedef | Sonuç |
> |---|---|
> | Yalnız sayı değiştiren seçenek ≤ %15 | %4 (2.001 seçenek) |
> | Her olgu en az iki yerde okunsun | 121 olgu, ortanca 7 okuma, tek yerde okunan 0 |
> | Takılma 0 | 210 oyunluk son koşuda 0; gün içinde 1.000'den çok bot oyununda 0 |
> | 600 oyun < 90 sn | 210 oyun 18 sn |
> | En az 12 adlı son, hiçbiri baskın değil | Son koşuda 20'den çok farklı son; en sık görüleni %21 (tarihî bot dahil) |
> | 1908 sonrası her koltukta boş ay olmasın | Üç koltukta da boş aralık yok |
> | Hiç gelmeyen olay | 756 olayın 8'i 210 oyunda görülmedi: `ates_yildiz cadir_taif dogu_parasiz enverciler filibe_girdik kahire_garnizonu medine_son usi_yine` |
>
> Plandan sapmalar: eski `game/` ve `Lore/Game Design/` silinmedi, Godot'dan gizlendi. Brifler beklenmeden içerik ve motor birlikte başladı; `04-HARP.md` yerine sınanmış prototip (`plan/harp/`) kullanıldı.

> **Başlatma istemi** (yapıştır, gönder):
> `ultracode: claude/stoic-carson-rpzoob dalındaki plan/00-PLAN.md'yi oku ve bir saatlik koşuyu şimdi başlat. Oyunu baştan yaratıyorsun; istediğin kadar ajan ve token kullan, bana soru sorma, plan sürelerine uy.`

## Neden bir saatte biter

Zaman alan işler **şimdiden yapıldı**: araştırma, kaynak sayfaları, hangi olayın neyi kuracağı ve okuyacağı, veri biçimi, modül arayüzleri, harp formülleri, iş akışı betikleri. Koşu yalnız yazma, birleştirme ve oynama saati. İçerik ve motor aynı anda başlar; birbirini beklemez, çünkü ikisi de donmuş sözleşmeye ve örnek veriye bakar.

| Dosya | Ne |
|---|---|
| [01-OMURGA.md](01-OMURGA.md) | Tasarım: 12 çıpa, koltuklar, iz, harp, barış, sonlar, tarihsellik |
| [02-SOZLESME.md](02-SOZLESME.md) | İçerik dili, veri, modül arayüzleri, ekranlar |
| [03-KAYIT.json](03-KAYIT.json) | Olgu kaydı: dünyanın hatırladığı her şey |
| [harp/](harp/) | Harp sisteminin tarihe göre ayarlanmış Python prototipi |
| [Iz haritasi](../Lore/Oyun/Iz%20haritasi.md) | Üretilen iz haritası: karar → okuyan olaylar → son |
| [perdeler/](perdeler/) | Altı perdenin kaynaklı yazar brifleri (14 paket) |
| [kosu/](kosu/) | `hazirlik.sh`, `godot.sh`, örnek veri, üç iş akışı, `sina.mjs` |

## Eski oyundan ne ölçtük, neyi düzeltiyoruz

| Bugün (ölçüldü) | Yeni oyunda hedef (KPI) |
|---|---|
| 927 seçeneğin 570'i (%61) yalnız sayı değiştiriyor | ≤ %15 |
| Okunan 100 bayrağın 47'si tek bir yerde okunuyor | Her olgu ≥ 2 yerde, en az biri başka perdede okunur |
| Yedi hazır stratejinin altısı oyunun ortasında takılıyor | 600 oyunda takılma 0 |
| Doğu Rumeli 400 rastgele oyunun 397'sinde aynı bitiyor | Her çıpanın ≥ 3 sürümü 600 oyunda görülür, hiçbiri > %80 değil |
| 1879–1907 arası yılda 2–4 evrak | Her yıl en az bir anlamlı karar |
| Harp = kendiliğinden kayan bir çubuk | Cephe hattı, ordular, duruş, ihtiyat, ikmal, harekât kartları |
| Karar ile sonuç arasındaki bağ görünmüyor | Her tepkide "◂ Çünkü …"; Defter'de zincir; sonda hesap |
| Son = sekiz satırlık tablo, düz liste ekranı | Beş eksen, ≥ 12 adlı son, hepsi ulaşılabilir |
| Sınama betiği 4 dakika sürüyor | 600 oyun < 90 saniye |

## Dakika dakika

Üç iş akışı: **A** içerik (`a-icerik.js`), **B** motor ve arayüz (`b-motor.js`), **C** oyna-düzelt (`c-oynat.js`). A ve B birlikte koşar. "Ana" = ana oturum; git'e yalnız o dokunur.

| Dakika | Ana | A · içerik | B · motor ve arayüz |
|---|---|---|---|
| 0–2 | `bash plan/kosu/hazirlik.sh`; A ve B'yi başlat; saat bekçilerini kur | tablolar ve ilk paketler başlar | derleyici ve çekirdek önce |
| 2–12 | — | 3 tablo + ilk 8 iş | 8 modül paralel |
| 12–20 | T+12: ilk derleme, ara commit | kalan paketler; biten perdeye editör | birleştirme: oynanır iskelet |
| 20–32 | T+20: kontrol noktası 1. T+30: ara commit | perde editörleri | görsel cila, ses |
| 32–35 | **Birleşme:** `derle.py --yaz --rapor`, `kosu.sh`, KPI tablosu, commit | biter | biter |
| 35–51 | C'yi başlat; T+43 ara commit | C: 6 oyuncu-düzeltici, iki tur | |
| 51–57 | **Cutover** (aşağıda) | | |
| 57–60 | Son commit, push, rapor ve ekran görüntüleri | | |

**Saat bekçisi:** iş akışları saati göremez. T=0'da ana oturum arka planda `sleep 720`, `1200`, `1920`, `2100`, `3060`, `3420` komutlarını başlatır; her biri uyandırır. Akış erken biterse beklenmez, sonraki adıma geçilir. Süre dolduğunda süren akış `TaskStop` ile kesilir; diske yazılmış iş kalır.

### Kontrol noktaları ve kesme sırası

| An | Beklenen | Olmazsa |
|---|---|---|
| T+12 | `derle.py` çalışıyor; çekirdek `ornek.json` ile bir oyunu bitiriyor | Ana oturum eksik olanı kendisi bitirir |
| T+20 | Menü → olay → harp → masa → son akışı ekranda | Görsel ciladan ses ve gazete düşer; bir cila ajanı birleştirmeye geçer |
| T+35 | 14 paket hatasız, takılma 0 | Eksik paket `--eksik-tamam` ile atlanır, yazarı yeniden başlatılır; C o perdeyi oynamaz |
| T+43 | C birinci tur bitti | İkinci tur yalnız `denge-harp` ve `iz-2` ile koşar |
| T+51 | KPI tablosu yeşil | Yeşil olmayan her satır raporda açıkça yazılır; gizlenmez |

Kesme sırası (önce giden): ses → köşe haberleri → gazete süsü → ordu taşı animasyonları → başlangıç yılı seçimi. **Kesilmeyenler:** iz sistemi, çıpa sürümleri, harp ekranı, barış masası, sonlar, takılma 0.

### Cutover (T+51)

1. `project.godot` ana sahnesi `res://oyun/sahneler/ana.tscn`; `export_presets.cfg` ve `.gitattributes` yolları.
2. Eski `game/` ve `Lore/Game Design/` silinir (git geçmişinde kalır). `game/assets/images`'ten kullanılanlar `oyun/gorsel`'e taşınmış olmalı; önce `grep -rn "res://game\|game/" oyun Lore/Oyun` temiz olsun.
3. `CLAUDE.md`, `oyun/README.md` ve `Lore/Oyun/Rehber.md` (yeni içerik dili) yazılır; `Lore/Handbook.md`'deki oyun bağlantıları düzeltilir; `tools/check_links.py` koşulur.
4. Temiz bir kopyada `--import` + `birim.gd` + 60 oyun + ekran görüntüleri: depoda olmayan bir dosyaya bağımlılık kalmasın.
5. Yayın paketi bu koşuda çıkarılmaz; `v*` etiketi atılınca var olan Release akışı yapar.

**Geri dönüş yolu:** Cutover adım 4 yeşil değilse eski oyun silinmez, ana sahne eskisinde kalır, yeni oyun `oyun/` altında dalda durur ve durum açıkça söylenir.

## Koşu kuralları

- Dosya sahipliği ayrıktır; iki ajan aynı dosyaya yazmaz. Git yalnız ana oturumda. Godot yalnız `godot.sh` ile (en çok 3 süreç, 4 çekirdek).
- Sözleşme koşu sırasında değişmez.
- Ajan ölürse akış `resumeFromRunId` ile sürer; biten işler önbellekten gelir.
- Çalışma `claude/stoic-carson-rpzoob` dalında yapılır; ana dala birleştirme ve PR kullanıcı isterse.

## Senin yerine verilmiş kararlar

İstemi yollamadan önce değiştirmek istediğin varsa söyle; söylemezsen böyle yapılır.

1. **Godot'da kalıyoruz**, 2B harita üstünde kabine masası. Motor değişmez, `game/` tümüyle yenilenir.
2. **"Tarihî mod" kalkıyor.** Tek seçenekli olay oyun değil; yerine her karardan sonra "Tarihte ne oldu?".
3. **Büyük Harp'ten kaçış yok.** Tarafsızlık seçilebilir ama en geç 1916'da harp kapıya gelir.
4. **1908 bastırılabilir** ama bedeliyle ertelenir; saray 1918'e kadar oturabilir.
5. **Oyun 1919'da biter**; Kurtuluş Savaşı son kartlarında kalır.
6. **1915 ve benzeri olaylar** ödül mekaniği olmaz; önleyen yollar oynanabilir, ölüler sayılır ve sonda hesabı sorulur.
