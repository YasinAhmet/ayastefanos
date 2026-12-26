# 02 · Sözleşme: içerik dili, durum, modüller

**Donmuştur.** Koşu sırasında kimse değiştirmez; eksik bulan, kendi modülünde uyarlar ve raporunda yazar.

## 1. Klasörler ve sahiplik

| Yol | Ne |
|---|---|
| `Lore/Oyun/` | Yeni içerik kaynağı (Markdown, Obsidian'da okunur). Paket başına bir dosya: `P1a.md` … `P6b.md`, ayrıca `Kayit.json`, `Kisiler.md`, `Ordular.md`, `Harpler.md`, `Barislar.md`, `Dunya.md`, `Sonlar.md`, `Gazete.md` |
| `oyun/araclar/derle.py` | Derleyici ve denetleyici → `oyun/veri/oyun.json` |
| `oyun/cekirdek/*.gd` | Kurallar. Arayüz bilmez, başsız çalışır |
| `oyun/arayuz/*.gd` | Ekranlar. Kural içermez, yalnız çekirdeğin sorgularını kullanır |
| `oyun/testler/*.gd` | Başsız ve ekran görüntülü testler |
| `oyun/veri/`, `oyun/gorsel/`, `oyun/ses/` | Üretilen veri ve varlıklar |

Eski `game/` ve `Lore/Game Design/` cutover'a kadar **dokunulmadan** durur (hammadde ve geri dönüş yolu).

## 2. Durum

| Tür | Kayıt | Okuma (koşul) | Yazma (etki) |
|---|---|---|---|
| Kaynak 0–100 | `hazine borc ordu donanma mesruiyet itibar` (görünür) · `subay sanayi dogu_ikmal guney_ikmal rumeli_ikmal` (gizli) | `hazine >= 20` | `hazine -8` |
| Olgu (sayılı değer) | `Kayit.json` | `misir = ingiliz` · `misir != hidiv` | `olgu misir = ingiliz` |
| İlişki −100…100 | devlet kodu: `RU IN FR AL AV IT YU BU SR RO AB RS` | `iliski.IN >= 20` | `iliski IN +10` |
| Güven 0–100 | `ermeni arap kurt rum bulgar arnavut turk yahudi` | `guven.arap < 35` | `guven arap -8` |
| İl | 68 il (`game/data/map/provinces.json` id'leri) | `tutan.kars = RU` · `sahip.misir = OS` · `asayis.selanik < 40` | `il kars RU` (devir) · `il misir ~IN` (işgal) · `asayis selanik -10` |
| Ordu | `Ordular.md` | `ordu.o3.guc >= 50` · `.moral` · `.ikmal` | `ordu o3 guc -12` · `ordu o3 moral +5` · `ordu o3 kumandan = enver` · `ordu o3 yer = erzurum` |
| Kişi | `Kisiler.md` | `kisi.enver.tutum >= 60` · `kisi.midhat = surgun` | `kisi enver tutum +10` · `kisi midhat = surgun` (`gorevde bosta surgun oldu`) |
| Koltuk | `saray cemiyet ahrar mutareke` | `koltuk = saray` | `koltuk cemiyet` |
| Harp/cephe | `Harpler.md` | `harp.balkan = suruyor` (`yok suruyor bitti`) · `hat.trakya >= 3` · `skor.balkan >= 20` | `harp balkan basla` · `harp balkan dur` · `cephe trakya +10` · `baris londra` (masayı açar) |
| Nüfus | GD 05 tablosu | — | `nufus ermeni -20% @dogu olum` · `nufus turk +150 @anadolu goc` |
| Zaman | — | `yil >= 1900` · `ay = 7` | `sira olay_id +4ay` · `sira olay_id +2yil` |
| Seçim | — | `sec.olay_id = 2` (yalnız aynı perde içinde; perdeler arası **olgu** kullanılır) | — |
| Son | — | — | `son` (son masasını hesapla) |

Koşul işleçleri: `& | ! ( )`, `= != >= <= > <`. Koşullu etki: `eger (hat.trakya >= 3): itibar +5; hazine +4`.

## 3. Olay yazımı

```markdown
### 1882-07 · İskenderiye'nin topları
`id: misir_bombardiman` · `tur: zorunlu` · `yer: misir` · `iplik: misir` · `gorsel: Alexandria 1882.jpg` · `yuva: misir_1882`
`kosul: misir = hidiv`
Olay metni, masada oturana hitaben. İki üç kısa paragraf. [[Mısır]] gibi wiki bağlantıları serbest.
[eğer: koltuk = saray & iliski.IN < 0] Yalnız koşul tutarsa görünen paragraf.
💬 said_pasa: "Danışmanın sözü; bir çıkarı savunur."
💬 [eğer: borc >= 60] galata_bankeri: "…"
> Kaynak: [[Kitap (Yazar)#p. 12|Yazar, *Kitap*, p. 12]] · *Türk kaynağı*
1. **İskenderiye'ye asker gönderin.** (tarihî) [koşul: hazine >= 15]
   `hazine -10; iliski IN -15; olgu misir = osmanli; sira misir_nota +4ay`
   → Kararın ardından ne olduğu; bir iki cümle, somut.
   ◦ iz: Mısır'a asker gönderdiniz.
2. **…**
? Tarihte: tek cümlelik gerçek sonuç, kaynağıyla.
```

- `tur`: `zorunlu` (zaman durur) · `evrak` (süresi `bitis:` ile, cevapsız kalırsa `ihmal:` numaralı seçenek uygulanır) · `tepki` (yalnız `sira` ile gelir) · `girisim` (oyuncunun haritadan başlattığı eylem) · `harekat` (harp turunda açılan kart; `cephe:` alanı ister) · `haber` (seçimsiz, gazetede/köşede akar) · `son_karti`.
- Ek işaretler: `alternatif` · `cipa: Cn` · `yuva:` (aynı anın sürümleri; dosyada **ilk tutan** gelir, sonuncusu koşulsuz).
- Her zorunlu olayda **koşulsuz ve bedeli her zaman ödenebilir en az bir seçenek** vardır. Hazine yetmezse ödeme borca yazılır (`borc`), oyun kilitlenmez.
- 2–4 seçenek; her biri bir şey verir, bir şey alır; "doğru cevap" yoktur. Sırf sayı değiştiren seçenek istisnadır (paket başına en çok %15).
- Etkide kaynak ölçüsü: küçük 3–5, orta 8–12, büyük 15–25.

**Tablo dosyaları** (`Kisiler/Ordular/Harpler/Barislar/Dunya/Sonlar`): `### id · Ad` başlığı, altında `` `alan: değer` `` satırları ve serbest metin; aynı ayrıştırıcı.

## 4. Derlenmiş veri (`oyun/veri/oyun.json`)

`{surum, kaynaklar[], olgular{id:{ad,baslangic,degerler{},aciklama}}, devletler{}, iller[], yerler{}, kisiler{}, ordular{}, harpler{}, cepheler{}, barislar{}, dunya[], olaylar[], sonlar{}, gazete[], nufus{}, sozluk{}}`

- Olay: `{id, y, m, bitis, tur, baslik, metin[{k,t}], gorus[{k,kisi,t}], secenek[{ad,k,etki[],sonuc,iz,tarihi}], kosul, yuva, cipa, yer, iplik, gorsel, alternatif, kaynak[], tarihte, ihmal, cephe}`; `k` koşul ağacı ya da `null`; `t` BBCode.
- Koşul ağacı: `{"op":"and|or","a":[…]}`, `{"op":"not","a":n}`, `{"op":"cmp","c":">=","sol":"iliski.IN","sag":20}`.
- Etki: `{"t":"kaynak","id":"hazine","d":-10}` · `{"t":"olgu","id":…,"v":…}` · `{"t":"iliski|guven|asayis|cephe","id":…,"d":…}` · `{"t":"il","id":…,"v":"RU","isgal":bool}` · `{"t":"ordu","id":…,"alan":…,"d"|"v":…}` · `{"t":"kisi","id":…,"alan":"tutum|durum","d"|"v":…}` · `{"t":"koltuk|harp|baris|son","id":…,"v":…}` · `{"t":"nufus","g":…,"d":…,"yuzde":bool,"hedef":[…],"tur":"olum|goc"}` · `{"t":"sira","id":…,"ay":n}` · `{"t":"eger","k":…,"etki":[…]}`.

## 5. Derleyicinin denetimi

**Hata** (yeşil olmadan paket bitmez): kayıtsız olgu/değer/il/kişi/ordu · kırık `sira`/`baris`/`cephe` hedefi · sonuncusu koşullu `yuva` · koşulsuz seçeneği olmayan zorunlu olay · alternatif olmayan olayda tam bir `(tarihî)` yok · `iz` yok · var olmayan kaynak sayfası · alıntı kitabın o sayfasında yok.
**Uyarı → KPI raporu** (`derle.py --rapor`): konup okunmayan olgu değeri · okunup konmayan değer · yalnız sayı değiştiren seçenek oranı · perdeler arası okuma sayısı · 1908 sonrası bir koltukta boş kalan ay aralığı.
`derle.py --dosya P2a.md` yalnız o paketi hızlı denetler; `oyun.json`'u **yalnız** `derle.py --yaz` yazar (tek kişi çalıştırır).

## 6. Çekirdek arayüzü (GDScript, Godot 4.7)

Her modül `extends RefCounted`; hepsi tek bir `Oyun` nesnesine bağlanır. Autoload yoktur.

```gdscript
# cekirdek/oyun.gd    — kapı; arayüz yalnız bunu tanır
signal degisti; signal olay_geldi(id: String); signal harp_turu(harp: String); signal masa_acildi(baris: String); signal gazete(y: int); signal bitti(son: Dictionary)
var veri: Dictionary; var durum: Durum; var akis: Akis; var harp: Harp; var baris: Baris; var dunya: Dunya
func yukle(yol := "res://oyun/veri/oyun.json") -> bool
func yeni(tohum: int, baslangic_yili := 1873) -> void
func ilerle() -> String            # bir sonraki durağa kadar akar: "olay" | "harp" | "masa" | "gazete" | "son"
func kaydet(yol: String) -> void; func ac(yol: String) -> bool

# cekirdek/durum.gd   — bütün değişken durum, tek sözlükte serileşir
func deger(yol: String)            # "hazine", "iliski.IN", "tutan.kars", "ordu.o3.guc", "misir", "koltuk", "yil"…
func tutar(k) -> bool              # koşul ağacı
func uygula(etkiler: Array, neden: Dictionary) -> Array   # neden = {olay, secenek, iz, y, m}; döndürdüğü: [{yol, eski, yeni}]
func nedenler(k) -> Array          # koşulun okuduğu yolları son değiştiren izler: [{yol, iz, y, m, olay}]
func metin(m) -> String            # {k,t} → BBCode ya da ""

# cekirdek/akis.gd
func acik_olaylar() -> Array; func girisimler(yer := "") -> Array
func secenekler(olay_id) -> Array  # [{i, ad, acik, kilit_nedeni, ipucu, tarihi}]
func sec(olay_id, i) -> Dictionary # {sonuc, degisimler, tarihte}
func ay_ilerlet() -> void

# cekirdek/harp.gd
func suren() -> Array; func cephe(id) -> Dictionary   # {duraklar[], hat, baski, bizim{}, dusman{}, tahmin, harekatlar[]}
func emir(cephe_id, durus: String) -> void            # "tut" | "taarruz" | "oyala"
func ordu_kaydir(ordu_id, cephe_id) -> int            # varış süresi (ay)
func kumandan(ordu_id, kisi_id) -> void; func ikmal_onceligi(cephe_id) -> void
func tur() -> Array                                    # tur raporu: [{cephe, olay, metin, kayip_biz, kayip_dusman}]
func skor(harp_id) -> int

# cekirdek/baris.gd
func masa(id) -> Dictionary        # {karsi, koz, maddeler[{id, ad, israr, bedel_reddet, bedel_yumusat, durum}]}
func karar(madde_id, "kabul"|"yumusat"|"reddet") -> bool; func imzala() -> Dictionary; func kalk() -> Dictionary

# cekirdek/dunya.gd   — oyuncudan bağımsız dünya takvimi (en çok ±6 ay kayar) ve yıllık kurallar
# cekirdek/sonlar.gd  — func hesapla() -> {ad, eksenler{}, kartlar[], zincir[]}
# cekirdek/oto.gd     — bot politikaları: "tarihi" | "rastgele" | "sahin" | "guvercin" | "tutumlu" | "reformcu"
```

## 7. Arayüz

Tek pencere, 1600×900, kabine masası hissi: harita masanın üstünde serili, evrak sağdan **fiziksel bir belge** gibi gelir (tür başına ayrı görünüm: telgraf, irade, nota, gazete, mektup), mühür basılarak cevaplanır. Renk ve yazı `tema.gd`'de; başka dosyada sabit renk yoktur.

| Dosya | Ekran |
|---|---|
| `ana.gd` | Kök; ekran geçişleri, `Oyun` sinyallerini dağıtır |
| `tema.gd` | Palet, yazı tipleri, belge/düğme/çubuk üreticileri, animasyon yardımcıları |
| `harita.gd` | `map_view.gd`'den taşınır: iller, asayiş dokusu, demiryolu, cephe hattı ve ordu taşları; il değişince renk **akarak** değişir |
| `masa.gd` | Üst şerit (6 kaynak, tarih, koltuk), dosya yığını, zaman akışı, köşe haberleri |
| `evrak.gd` | Olay belgesi: metin, danışmanlar, **◂ Çünkü…** satırları, seçenekler, sonuç, "Tarihte ne oldu?" |
| `harp_ekrani.gd` | Cephe duraktarı, ordu kartları, duruş/ihtiyat/kumandan/ikmal, tahmin, harekât kartları, tur raporu |
| `baris_masasi.gd` | Maddeler, koz, haritada önizleme, imza |
| `defter.gd` | Hafıza: iplikler, izler ve **neden-sonuç zinciri** (tıkla: bu neyi doğurdu / bunu ne doğurdu) |
| `payitaht.gd` | Kişiler: tutum, görev, son sözleri |
| `gazete.gd` | Yıl sonu gazetesi (koltuğa göre gazete adı ve dili) |
| `son.gd` | Beş eksen, haritanın son hali, zincir, kartlar |
| `menu.gd` | Yeni oyun, devam, başlangıç yılı, ayarlar |

## 8. Koşu günü ekleri (05:05) — üstteki maddelerle çelişirse BU geçerlidir

**Tablolar JSON'dur** (`Lore/Oyun/*.json`). `kosul` metin, `etki` metin (`;` ile ayrılmış) olarak yazılır; derleyici bu adları gördüğü her yerde koşul ağacına/etki listesine çevirir.
- `Kayit.json` + `Kayit.*.json` (yazar eksik olguyu kendi `Kayit.P4b.json` dosyasına aynı biçimde ekleyebilir; derleyici birleştirir, var olan olguya değer ekleyebilir).
- `Kisiler.json` + `Kisiler.*.json`: `{id:{ad,unvan,gorsel,tutum,durum,savunur,metin,donem:[1873,1919]}}`; `Kisiler.json` içinde ayrıca `"_kabine":[{gorev:"sadrazam|maliye|harbiye|bahriye|hariciye|dahiliye|hukumdar",kisi,y1,m1,y2,m2,kosul}]`.
- `Harpler.json`: `{harpler:{id:{ad,dusman,ay,siddet,tk,tkb,cepheler:[…],baris,azami_tur}},cepheler:{id@harp:{id,ad,harp,bas,ikmal,uzama,derin,sid,ac,kap,duraklar:[{ad,arazi,iller:[],kale:{omur,garnizon,bag}}],takvim:[[guc,"T|S",kis]],konum:[boylam,enlem]}}}`; `Ordular.json`: `{id:{ad,donem,…}}`. Harp id'leri: `rus93 yunan97 trablus balkan buyuk itilaf tarafsiz`; ordu id'leri `o1…o9`. Cephe id'leri: `tuna kafkas93 teselya trablus trakya makedonya arnavutluk kafkas canakkale irak filistin hicaz trakya15 selanik16`.
- `Barislar.json`: `{id:{ad,karsi,harp,kosul,giris,maddeler:[{id,ad,metin,israr,yumusat,iller:[],kosul,etki,yumusak_ad,yumusak_etki,ret_etki}],imza_etki,devril_etki}}`; id'ler: `ayastefanos berlin yunan97 usi londra bukres hesap_maglup hesap_galip hesap_tarafsiz`.
- `Dunya.json`: `{olaylar:[{id,y,m,ad,metin,kosul,etki,kayma}],yillik:[{id,ad,kosul,etki}]}`; `Gazete.json`: `{adlar:[{kosul,ad}],mansetler:[{y1,y2,kosul,t,agirlik}]}`.
- `Sonlar.json`: `{eksenler:{rejim|sinir|egemenlik|toplum|hafiza:[{id,ad,kosul}]},sonlar:[{id,ad,sira,kosul,metin,gorsel}],kartlar:[{id,eksen,kosul,baslik,metin}]}`; listelerde ilk tutan geçer, son satır koşulsuzdur.
- Olay dosyaları: `P*.md`, `Harekat.md`, `Haberler.md`.

**Derlenmiş `oyun.json`:** tablolar aynı adla (`kisiler, kabine, harpler, cepheler, ordular, barislar, dunya, gazete, sonlar`), içlerindeki `kosul`→ağaç, `etki`→liste. Olay biçimi madde 4'teki gibi.

**Arayüzün okuduğu sözlükler:**
```
harp.suren() -> ["rus93"]
harp.bilgi(harp) -> {id, ad, dusman, dusman_ad, tur, azami_tur, skor, kayip_biz, kayip_dusman, cepheler:[id], ihtiyat:[ordu sözlüğü]}
harp.cephe(id) -> {id, ad, harp, duraklar:[{ad, arazi, iller, bizde}], hat, baslangic, baski(-100..100), durus, kis,
   bizim:{guc, moral, ikmal, ordular:[{id, ad, guc, ust, moral, ikmal, kumandan, yol_ay}]}, dusman:{kod, ad, guc, niyet:"T|S"},
   tahmin:{yon:"ileri|tutunma|geri", metin, kayip_biz, kayip_dusman}, kusatmalar:[{ad, kalan}], harekatlar:[olay_id], oncelik, bitti, konum}
harp.tur() -> [{cephe, ad, yon, metin, kayip_biz, kayip_dusman, olaylar:[metin]}]
baris.masa(id) -> {id, ad, karsi, karsi_ad, giris, koz, kalan, maddeler:[{id, ad, metin, israr, bedel_ret, bedel_yumusat, yumusak_ad, iller, durum:"bekliyor|kabul|yumusak|ret"}], imzalanir, devrilme, kapandi}
```
**Akış:** `oyun.ilerle()` bir durağa gelene kadar zamanı yürütür ve durağın adını döndürür: `"olay"` (→ `akis.acik_olaylar()`), `"harp"` (→ emirler, sonra `harp.tur()`), `"masa"` (→ `oyun.acik_masa` id'si), `"gazete"` (→ `oyun.son_gazete`), `"son"` (→ `oyun.son`). Aynı durak kapanmadan tekrar çağrılırsa aynı durağı döndürür.
