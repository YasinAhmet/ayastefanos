# P1 · Perde 1 · 1873–1878 · yazar brifi

Paketler: **P1a** = 1873–1876 (C1, C2) · **P1b** = 1877–1878 (C3, C4). Her paket §0–§2 ile kendi bölümü okunarak yazılabilir. Sözleşme: `plan/02-SOZLESME.md`; olgu değerleri: `plan/03-KAYIT.json`. Kaynak notlarındaki sayfalar açılıp okunmuştur; "tasarım" yazan yerde kaynak yoktur ve metin bunu olgu gibi sunmaz.

## 0. Okuma anahtarı

- **Koltuk** perdenin tamamında `saray`. Ses değişir: 1873-01…1876-05 Sultan Abdülaziz'e ("Efendimiz"); 1876-06…08 **nazırlar heyetine** (V. Murad tahtta ama hükmedemiyor; `taht` olgusunun Murad değeri yoktur, bu üç ayda `taht` koşulu yazılmaz); 1876-08-31'den sonra Sultan II. Abdülhamid'e.
- **`sec.<olay>`** yalnız perde içinde okunur (P1a kararını P1b `sec.` ile okuyabilir). Perde dışına yalnız olgu, ordu, kişi, ilişki, il ve kaynak çıkar.
- **Sayı ölçüsü:** k = 3–5, o = 8–12, b = 15–25. `borc` yükseldikçe kötüdür. Hazinesi yetmeyen oyuncuda bedel `borc`a yazılır.
- **Sürümler:** çıpa ve yuva olayları aşağıda tek blokta anlatılır; her sürümün id'si, koşulu ve farkı §4'tedir. Sürüm ayrı olay olarak yazılır, seçenekler çoğunlukla ortaktır.

**Önerilen tablo kimlikleri** (Ordular/Kisiler/Harpler/Barislar dosyaları henüz yok; başka ad seçilirse bire bir çevrilir):

| Tür | id | Not |
|---|---|---|
| Ordu | `garp` | Vidin–Plevne; kumandan `osman_pasa` · baş. güç 55, ikmal 45 |
| | `tuna_ordusu` | Şumnu–Rusçuk; `abdulkerim_nadir` · 55 / 45 |
| | `balkan_ordusu` | 1875–76 Hersek ve Karadağ, 1877'de Şıpka; `suleyman_pasa` · 50 / 40 |
| | `anadolu_ordusu` | Kars–Erzurum; `ahmed_muhtar` · 45 / 35 |
| Harp | `rus_93` | cepheler `tuna_93`, `kafkas_93` |
| Durak `tuna_93` | 6 Eflak · **5 Tuna (başlangıç)** · 4 Plevne–Lofça · 3 Balkan geçitleri · 2 Edirne · 1 Çatalca · 0 Ayastefanos | Büyük sayı iyidir. 1878-01'den önce 1'in altına inmesin; `(tarihî)` seçimlerle oynayan bot Ocak 1878'de 0–1'e varmalı |
| Durak `kafkas_93` | 5 Gümrü · **4 sınır (başlangıç)** · 3 Kars · 2 Zivin–Soğanlı · 1 Erzurum · 0 Erzurum'un gerisi | |
| Barış | `ayastefanos`, `berlin` | Madde tabloları §4 |
| Kişi | `midhat namik_kemal mahmud_nedim huseyin_avni hobart hidiv_ismail abdulaziz murad_v redif_pasa osman_pasa ahmed_muhtar suleyman_pasa abdulkerim_nadir saffet_pasa patrik_nerses ali_suavi hayreddin galata_bankeri ignatiyev salisbury` | `midhat` hem kişi hem olgudur; `ilk_kis` dışında birlikte değiştirilir. `yer` için `plevne`, `sipka` il değil yerdir (Harpler yer listesine girer) |

**Kısa koşullar** (olay adları farklı sürümlerde değiştiği için hep bunlar kullanılır):

| Ad | Koşul |
|---|---|
| KAN | `sec.bulgar_ayaklanmasi = 1` |
| M113YOK (padişahın sürgün yetkisi yok) | `sec.kanun_esasi = 2 \| sec.kanun_genis = 1 \| sec.kanun_genis = 3` |
| SEFERBER (ordu terhis edilmedi) | `sec.ignatiyev_ultimatomu = 2 \| sec.ignatiyev_ultimatomu = 3` |
| YILDIZ (harp saraydan yönetiliyor) | `sec.harp_93 = 1 \| sec.harp_93_hazir = 1 \| sec.harp_93_yalniz = 1` |
| KAIME | `sec.harp_akcesi = 1` |
| MECLISHARP (harbi kabine ve meclis yürütüyor) | `sec.harp_93 = 3 \| sec.harp_93_hazir = 3 \| sec.harp_93_yalniz = 3` |
| FILO (İngiliz filosu çağrıldı) | `sec.edirne_mutarekesi = 2 \| sec.mutareke_edirne = 2 \| sec.mutareke_balkan = 2` |
| TELGRAF (imza gecesi Londra'ya haber) | `sec.ayastefanos = 2 \| sec.on_baris_edirne = 2 \| sec.on_baris_balkan = 2` |
| PETERSBURG (Rusya'yla ayrı hesap) | aynı üç olayda `= 3` |
| VIYANA (Avusturya'yla ayrı pazarlık) | `sec.berlin_kongresi = 3 \| sec.berlin_direnen = 3 \| sec.berlin_yalniz = 3` |

Bu yuvalarda seçenek numarası bütün sürümlerde aynı anlamı taşır. Metindeki kısaltma `olay = 2`, `sec.olay = 2` demektir.

## 1. Perdenin sorusu

Oyuncu bu perdede "Rusya'yı yenecek miyim?" diye değil, **"az parayı kimden alıp kime vereceğim ve devleti kiminle paylaşacağım?"** diye karar verir. 1873'te saray, zırhlı, tüfek ve ray aynı keseden ister; 1874'ün aç köyü o kesenin dibidir. İflas, isyan ve hal' gelir; ama kimin ödediği, kimin affedildiği ve yetkinin padişahta mı, kabinede mi, mecliste mi toplandığı oyuncunundur. 1877'de harp bu dört yılın faturasını cephe hattına çevirir: 1874'te dolan ya da boş kalan ambar Şıpka'da, 1876'da terhis edilen ya da tutulan tabur Tuna'da okunur. 1878'de iki masada oyuncu kaybı değil, **kaybın biçimini** seçer: hangi il, kimin garantisi, hangi söz. O sözler sonraki otuz yılın konusudur.

**İplikler**
1. `para` — kese: 1873 bütçesi → kıtlık → iflas → kaime → tazminat → (P2) borç idaresi.
2. `rumeli` — kan ve ray: Hersek → Bulgar 1876 → Tersane → Plevne/Şıpka → muhacir → Berlin.
3. `taht` — söz: Vatan yahut Silistre → softalar → hal' → Kanun-ı Esasi → Midhat → meclisin tatili → Çırağan.
4. `dogu` — söz verilen vilayetler: kıtlıkta ölen develer → Kars/Erzurum → 16. madde → Kıbrıs → 61. madde.

## 2. Girdi / çıktı

**Giren:** Perde oyunun başıdır; Kayıt başlangıçları geçerlidir: `taht = aziz`, `iflas/mesrutiyet/plevne/hat_93/berlin/muhacir = yok`, `midhat = gorevde`, `kibris/elviye = osmanli`, `misir = hidiv`. Önerilen kaynak başlangıcı: `hazine 35 · borc 60 · ordu 45 · donanma 65 · mesruiyet 50 · itibar 45`; gizliler `rumeli_ikmal 35 · dogu_ikmal 25 · guney_ikmal 20 · subay 25 · sanayi 10`. Oyun 1877'den başlatılırsa `(tarihî)` seçeneklerin durumu yüklenir.

| Çıkan olgu | Koyan olay | Sonraki perdede nasıl okunur |
|---|---|---|
| `iflas` = tek_tarafli · anlasmali · ic_kesinti | `iflas_1875` ve sürümleri; `tahvil_sahipleri` yumuşatabilir | P2 `borc_idare`: tek_tarafli → `duyun`/`sert` ağır basar; anlasmali → `yerli` yolu açık; ic_kesinti → saray masrafı kozu |
| `taht` = hamid | `culus` | herkes |
| `mesrutiyet` = acik · kisitli · tatil | `meclis_acilisi`, `meclis_tatili` | P2–P4: `tatil` → 1908 dalgası meşrutiyet ister; `acik/kisitli` → 1908 hükûmet krizi olur |
| `midhat` = surgun · gorevde · itibarli | `midhat_azli`, `ilk_kis` | P2: `taif` yolu; `kisi.abdulaziz = oldu` değilse cinayet davası kurulamaz |
| `plevne` = dustu · huruc · tuttu · yok | `plevne_sonu` | P2 Osman Paşa'nın yeri, P3 1897 kumandası, koz |
| `hat_93` = ayastefanos · edirne · balkan | `edirne_mutarekesi` | P2 Yıldız'ın korkusu, P5–P6 İstanbul müdafaası ve hafıza |
| `berlin` = agir · denge · hafif | `berlin_kongresi` | P2 Doğu Rumeli, P3 Makedonya, P5 itibar |
| `kibris` = kira · reddedildi · osmanli | `kibris_sozlesmesi` | P2 Mısır'da İngiliz hesabı, P5 saf pazarlığı |
| `elviye` = rus · bolunmus · osmanli | `berlin_kongresi` | P3 doğu, P5 Kafkas cephesinin başladığı yer, P6 Brest |
| `muhacir` = basibos · iskan · sinir | `rumeli_muhacirleri` | P2 Anadolu asayişi ve tarım, P4 Rumeli hafızası, P5 1914 |

**Başka perdelerin olguları konmaz:** `donanma_hal`, `istihbarat`, `misir`, `dogu_siyaseti`, `ordu_reformu`, `arnavutluk` P2 ve sonrasınındır. P1 bunlara yalnız **eğim** bırakır: `donanma`, `kisi.hobart.tutum`, `kisi.hidiv_ismail.tutum`, `guven.ermeni/arnavut/bulgar`, `mesruiyet`, `subay`, `rumeli_ikmal`, `dogu_ikmal`.

**Ordular perde sonunda:** güç ve moral olduğu gibi P2'ye geçer. Tarihî oyunda `garp` esir (güç 10'un altı), `balkan_ordusu` 15–25, `tuna_ordusu` 30, `anadolu_ordusu` 25. Hat Balkan'da tutulduysa `garp` ya da `balkan_ordusu` 40'ın üstünde yaşar; bu fark P2–P3'te görünmelidir.
**İlişkiler:** RU her yolda düşer; IN Kıbrıs ve iflasla, AV Bosna'yla, AL kongreyle, SR/BU/RO harp ve bağımsızlıkla değişir.

---

# P1b · 1877–1878 (C3, C4) — 24 olay, sürümlerle 36

Bu paketi tek başına okuyana özet: 1873–76'da oyuncu keseyi bölüştürdü, iflası bir biçimde yaşadı, Bulgar ayaklanmasını bastırdı ya da affetti, Abdülaziz indi, Abdülhamid bir anayasayla (dar, tarihî ya da geniş) tahta çıktı. `sec.*` ve kısa koşullar (§0) bu kararları verir. Harp §0'daki duraklarla oynanır; aşağıdaki `harekat` olayları harp turunda açılan kartlardır, öbürleri zamanı durdurur. Harp 1878-01'den önce bitmez.

### 1877-02 · midhat_azli · Vapur hazır  [zorunlu · saray · — · koşulsuz]
Durum: Konferansın başarısızlığı Midhat'a yazılıyor; şikâyet dosyası kabarık. Meclis bir ay sonra açılacak. Gerilim: Redif Paşa sadrazamın orduda kendi adamlarını tuttuğunu söyler; Saffet Paşa azlin Londra'da nasıl okunacağını; Midhat meclisin açılışını görmek ister.
Seçenekler:
1. Azlet, 113'le sürgüne gönder **(tarihî)** [koşul: !M113YOK] → `olgu midhat = surgun`, `kisi midhat = surgun`, tutum −b; `mesruiyet` +k, `itibar` −k, `subay` −k.
2. Azlet, Suriye'ye vali yap → `olgu midhat = gorevde`, tutum −o; `guven arap` +k, `mesruiyet` −k · P2'de Midhat Şam'da ve ayakta. (M113YOK ise tek azil yoludur; koşulsuz.)
3. Sadarette kalsın, meclise birlikte çıkın → `olgu midhat = itibarli`, `kisi midhat tutum` +b; `itibar` +o, `iliski IN` +k; `kisi redif_pasa tutum` −o, padişahın sözü daralır · okuyan: `meclis_acilisi`, `harp_93` (3. seçenek), `ilk_kis`.
Okur: `tersane_konferansi` (reddi kim savundu), `ramazan_komplosu = 3` (dosya hazır), `culus`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 640]] azil gerekçeleri · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 27]] konferanstan 16 gün sonra azil ve sürgün · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 29]] 1878'de affedilip Suriye valisi oldu (2'nin dayanağı) · [[Enver (Murat Bardakçı)#p. 61]] taahhütname evrakında arandı, bulunamadı.

### 1877-03 · meclis_acilisi · İlk mebuslar  [zorunlu · saray · — · koşulsuz]
Durum: 19 Mart'ta Meclis açılıyor; mebusların önemli kısmı gayrimüslim, dil Türkçe, gündem harp. Gerilim: Ahmed Vefik Paşa disiplin ister; mebuslar valilerin rüşvetini konuşmak; Harbiye nakliyat ve maaşın kürsüde konuşulmasından çekinir.
Seçenekler:
1. Nutku oku, bütçeyi ve idareyi tartışsınlar **(tarihî)** → `olgu mesrutiyet = acik`; `itibar` +k, `guven ermeni` +k, `guven rum` +k, `mesruiyet` +k.
2. Kısa tut: harp ve hariciye kabinede kalsın → `olgu mesrutiyet = kisitli`; `kisi redif_pasa tutum` +k; mebuslar küser (`guven ermeni` −k) · okuyan: `meclis_tatili`.
3. Meclis'ten bir harp ve erzak encümeni kur → `olgu mesrutiyet = acik`; `rumeli_ikmal` +k, `dogu_ikmal` +k, `mesruiyet` +o; serasker hesap verir (`kisi redif_pasa tutum` −o) · okuyan: `harp_akcesi`, `sipka`, `meclis_tatili`.
Okur: kanun sürümü (`kanun_saray` ise 1'in kazancı yarı), `midhat`, `iki_yol = 2` (seçim düzgün yapılmıştır). Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 27]] gayrimüslimler yarıya yakın, olgun ve eleştirel; Akşin 20 Mart der · [[Avrupa ve Biz (İlber Ortaylı)#p. 105]] Arap mebusların dil isteği, Ahmed Vefik'in "dört yılda öğrenirsiniz" cevabı · [[Avrupa ve Biz (İlber Ortaylı)#p. 104]] Ortaylı gayrimüslim oranını üçte bir verir. 3 tasarımdır.

### 1877-03 · londra_protokolu · Son kâğıt  [zorunlu · saray · — · koşulsuz]
Durum: 31 Mart protokolü Tersane'den hafif: ıslahatı elçiler gözetsin, ordu sulh kadrosuna insin. Sırbistan'la barış bir ay önce imzalandı. Gerilim: Meclis onurdan yana; Saffet Paşa bir kâğıdın harbi değil ama yalnızlığı önleyeceğini söyler; Harbiye terhisin baharda intihar olduğunu.
Seçenekler:
1. Reddet, Meclis'e onaylat **(tarihî)** → `mesruiyet` +o, `ordu tuna_ordusu moral` +k; `iliski IN` −o, `iliski RU` −o.
2. Kabul et, terhisi Rusya'nınkiyle eş zamana bağla → `itibar` +o, `iliski IN` +o, `iliski AV` +k; `mesruiyet` −o, `ordu tuna_ordusu guc` −k · C3'te `harp_93_yalniz`.
3. Sırp barışını genişlet: Karadağ'a sınır, Belgrad'a tarafsızlık ödeneği → `iliski SR` +o, `asayis bosna` +k; `hazine` −k, `mesruiyet` −k · Sırbistan 1877 sonunda harbe girmez; okuyan: `plevne_sonu`, `berlin_kongresi`.
Okur: `ignatiyev_ultimatomu = 3` ise 3 yalnız Karadağ içindir (Belgrad'la barış zaten yazıldı); `tersane_konferansi`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 641]] 1 Mart Sırp barışı, 31 Mart protokolü ve ret · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 27]] kararlar yumuşatılmıştı; Meclis reddi onayladı, İngiliz yardımına güvenildi. 2 ve 3 tasarımdır.

### 1877-04 · harp_93 · Doksan üç  [zorunlu · saray · **C3**, yuva `harp_93` · 3 sürüm]
Durum: Rusya 24 Nisan'da Tuna'da ve Kafkasya'da yürüdü. 490.000 kişi silah altında ama çoğu ikincil yerlerde; harp planı bir ay önce yazıldı. Karar: harbi kim yönetecek? Gerilim: Redif Paşa raporların Yıldız'a gelmesini ister; Abdülkerim Nadir Tuna'da bekleyen savunmayı; mebuslar ve mektepliler tek bir baş.
Seçenekler:
1. Yıldız'da Meclis-i Askerî **(tarihî)** → YILDIZ; `mesruiyet` +k, `kisi redif_pasa tutum` +o; `ordu tuna_ordusu moral` −k, `ordu anadolu_ordusu moral` −k: emirler telgrafla döner (harp turunda duruş değişikliği bir tur gecikir) · `harp rus_93 basla`.
2. Serdar-ı Ekrem'e tam yetki, saraya haftada bir rapor → `ordu tuna_ordusu moral` +o, `kisi abdulkerim_nadir tutum` +o, `subay` +k; `mesruiyet` −k · `harp rus_93 basla` · okuyan: `sipka`, `plevne_yolu`.
3. Harbi sadrazam ve Meclis encümeni yürütsün [koşul: `mesrutiyet = acik`] → `itibar` +k, `rumeli_ikmal` +k, `guven ermeni` +k; `kisi redif_pasa tutum` −b, kumandanlar kürsüden çekinir (`ordu tuna_ordusu moral` −k) · `harp rus_93 basla` · okuyan: `sadakat_karari`, `meclis_tatili`.
Okur: SEFERBER, `rumeli_ikmal`, `cerkes_hasan` (serasker kim), `londra_protokolu`; `hazine < 20` ise ek paragraf "hazinede harp ilan edecek para yok" (§4 çıkış yolu). Kaynak: [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]] Yıldız kurultayı, 37.000'den çok telgraf, 490.000 asker, plan bir ay önce · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 54]] Yalman, padişahın kumandanların birleşmesinden çekindiğini yazar · [[The Armenian File (Kâmuran Gürün)#p. 121]] Ermeni mebuslar ilanı coşkuyla alkışladı. Mantran ilanı 19 Nisan'a koyar.

### 1877-05 · harp_akcesi · Kâğıt, bilezik, Mısır taburu  [zorunlu · saray · — · koşulsuz]
Durum: Avrupa kapısı kapalı; gelir giderin yarısını bile karşılamıyor. Gerilim: Maliye yeni kaime basmak ister; mebuslar eşit ve makbuzlu vergi; Hariciye Hıdiv'in 1873 fermanını hatırlatır.
Seçenekler:
1. Kaimeyi bas **(tarihî)** → KAIME; `hazine` +b; `mesruiyet` −k, `ordu garp moral` −k (maaş kâğıtla) · okuyan: `ayastefanos`, `rumeli_muhacirleri`, `ilk_kis`.
2. Meclis eliyle iane ve servet vergisi → `hazine` +o, `mesruiyet` +o [mesrutiyet = acik; değilse +k]; `kisi galata_bankeri tutum` −o, Anadolu yükü taşır (`anadolu_kitligi = 1` ise `dogu_ikmal` −k).
3. Hıdiv'den para ve Mısır tümeni [`kisi.hidiv_ismail.tutum >= 50 \| sec.hidiv_fermani = 3`] → `ordu garp guc` +o, `hazine` +k; `kisi hidiv_ismail tutum` −k, `itibar` −k · P2'de Hıdiv alacaklıdır.
4. Londra'da gümrük karşılığı küçük istikraz [`iflas = anlasmali \| sec.tersane_konferansi = 2`] → `hazine` +o, `borc` +o, `iliski IN` +k · P2'de İngiliz alacaklının sesi yükselir.
Okur: `iflas`, `hidiv_fermani`, `anadolu_kitligi`, `meclis_acilisi`. Kaynak: [[Türkiye'de Milli İktisat (Zafer Toprak)#p. 395]] harple 13 milyon lira ek kaime, toplam 16 milyon; Ayastefanos sırasında altın lira 350 kuruş · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 342]] 1877/78'de gelir giderin %43,4'ü · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 66]] Mısır askeri Vidin'de. 2 ve 4 tasarımdır.

### 1877-06 · tuna_gecisi · Ziştovi'de ateş  [harekat · saray · cephe tuna_93 · hat.tuna_93 >= 5]
Durum: Ruslar aldatma bombardımanından sonra 26 Haziran gecesi Ziştovi'den geçiyor; hattı yedi ihtiyat taburu gözlüyor. Gerilim: Abdülkerim Nadir asıl geçişi Silistre'de bekler; Osman Paşa Vidin'den yürümek için izin ister; Hobart gambotla köprü yakmayı önerir.
Seçenekler:
1. Kalelerde bekle **(tarihî)** → `ordu tuna_ordusu guc` korunur; `cephe tuna_93` −o.
2. Osman Paşa'nın önceden istediği izni ver, köprübaşına yürüsün → `ordu garp yer = plevne`, `cephe tuna_93` +k, `kisi osman_pasa tutum` +o; `ordu garp guc` −k · Niğbolu garnizonu kurtulabilir; okuyan: `plevne_karari`.
3. Nehir filosuyla dubaları vur [`sec.hobart_meselesi = 2`] → `cephe tuna_93` +o, `kisi hobart tutum` +o; `donanma` −o · geçiş haftalarca aksar.
Okur: SEFERBER, YILDIZ (2'nin izni bir tur gecikir), `hobart_meselesi`. Kaynak: [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]] aldatma, yedi tabur, telgrafsız karakollar, ilk 45 günün fırsatı · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 94]] Osman Paşa'nın erken yürüyüş teklifi kabul edilseydi Niğbolu kurtulabilirdi; orada 8.000 kişi esir düştü · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 168]] Sünne'deki zırhlıları nehre sokma fikri geri çevrildi.

### 1877-07 · donanmanin_isi · Bir filo, üç kıyı  [zorunlu · saray · — · koşulsuz]
Durum: Filo aynı ay üç yere gidemez: Arnavutluk'tan Süleyman Paşa'nın ordusunu almak, Kafkas kıyısındaki asker ve halkı kurtarmak, Rus limanlarını vurmak. Gerilim: Serasker Balkan için kırk bin kişiyi bekler; Hobart hücum ister; Batum'dakiler gemisiz tutunamayacaklarını yazar.
Seçenekler:
1. Süleyman Paşa'yı on iki günde Selanik'e taşı **(tarihî)** → `ordu balkan_ordusu yer = edirne`, moral +k; `donanma` −k, `asayis bosna` −k (Karadağ hattı boşalır); kıyı halkı ağustosa kalır.
2. Batum'u ve kıyıyı besle, Sohum'daki halkı al → `ordu anadolu_ordusu ikmal` +o, `cephe kafkas_93` +o; `ordu balkan_ordusu` iki tur geç gelir; `nufus diger` göç `@trabzon goc` · okuyan: `kars_1877`, `berlin_kongresi` (Batum).
3. Sivastopol ve Odesa kıyısını döv → `kisi hobart tutum` +b, `iliski RU` −k, `itibar` +k; `donanma` −o; `cephe tuna_93` +k (Rus ikmali aksar) · ne Balkan ne Batum tam beslenir.
Okur: `hobart_meselesi`, `sirp_harbi = 2` (Karadağ kapalıysa 1'in asayiş bedeli yok), `donanma < 40` ise 3 kilitli. Kaynak: [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 162]] 40.000 kişi, 800 mil, 12 gün · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 17]] 25 Ağustos'ta Sohum'dan asker ve halkın yüklenmesi · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]] karşı görüş: donanma mayın korkusuyla donakaldı, Mersin vapurunda 800 asker teslim oldu.

### 1877-07 · plevne_karari · Dörtte bir kuvvetle  [zorunlu · saray · yer plevne · koşulsuz]
Durum: Osman Paşa Plevne'de durdu; hücumlar geri dönüyor, ama her ordu kuşatılınca acıkır. Gerilim: Osman Paşa toprak tabyaya güvenir; Süleyman Paşa Balkan'da birleşmeyi ister; Yıldız "Avrupa bu adı öğrendi" der.
Seçenekler:
1. Plevne'de kal, tabyayı büyüt **(tarihî)** → `kisi osman_pasa tutum` +o, `ordu garp moral` +b, `itibar` +o; `ordu garp ikmal` −o; `cephe tuna_93` +o · okuyan: `plevne_yolu`, `plevne_sonu`.
2. Kal; ama Lofça ve Sofya yoluna da garnizon koy → `ordu garp ikmal` +o, `ordu garp guc` −o, `itibar` +k; `cephe tuna_93` +k · okuyan: `plevne_yolu` (3. seçenek ucuzlar).
3. Rus kolları toplanmadan Balkan geçitlerine çekil → `ordu garp yer = sipka`, güç korunur, moral −o; `itibar` −k; Tuna boyundaki Müslüman köyleri örtüsüz (`nufus turk` erken göç `@tuna goc`) · `plevne` olgusu `yok` kalır; okuyan: `plevne_sonu` (`balkan_kisi`).
Okur: `tuna_gecisi`, `sirp_harbi = 1` (Aleksinaç'ın şöhreti). Kaynak: [[Zabit ve Kumandan ile Hasbihal (Mustafa Kemal)#p. 95]] elverişsiz mevzi, saldıranların dörtte biri, en parlak örnek · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 178]] toprak tabya ve hızlı tüfek ateşi, hastanenin hali · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 257]] öteki kumandanlar Osman Paşa'nın planına katılmadı.

### 1877-08 · sipka · Üç günlük ekmek  [harekat · saray · cephe tuna_93 · `harp.rus_93 = suruyor`]
Durum: Tahkimli geçidin iki aylık ambarı boş kaldı, garnizonda üç dört günlük erzak vardı; temmuzda bırakıldı. Şimdi Süleyman Paşa'nın redif ve müstahfızları kayalara tırmanıyor. Gerilim: Süleyman Paşa "geçit alınırsa Plevne kurtulur" der; Osman Paşa'nın telgrafı kuvvet ister; Yıldız ikisine de söz vermiştir.
Seçenekler:
1. Geçide cepheden yüklen **(tarihî)** → `ordu balkan_ordusu guc` −b, moral +k, `cephe tuna_93` +k; `kisi suleyman_pasa tutum` +k · Ruslar durur, geçit alınamaz.
2. Geçidi karşıdan kapat, iki tümeni Plevne yoluna çıkar [!YILDIZ] → `ordu balkan_ordusu guc` −k, `ordu garp guc` +o; `kisi suleyman_pasa tutum` −o · okuyan: `plevne_yolu`.
3. Hücumu durdur; ambarı trenle doldurup hattı kışa hazırla → `ordu balkan_ordusu ikmal` +b, `hazine` −k; `mesruiyet` −k, cephe yerinde sayar · okuyan: `plevne_sonu`, `edirne_mutarekesi` (Balkan'da kış hattı). `rumeli_ikmal < 45` ise ikmal kazancı yarı.
Okur: `rumeli_hatti = 2` ya da `butce_1873 = 3` ya da `meclis_acilisi = 3` ise ambar doludur: geçit temmuzda düşmemiştir, metin ve 1'in kaybı değişir (`[eğer: rumeli_ikmal >= 55]`). Kaynak: [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]] 3–4 günlük erzak, dolmayan ambar, Hulusi Paşa'nın 19 Temmuz çekilişi · [[Hafız Hakkı Paşa'nın Sarıkamış Günlüğü (Hafız Hakkı Paşa)#p. 36]] redif ve müstahfızların Şıpka'sı · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 241]] ağır kayıp; Ryan ilerlemeyi karargâhın idaresizliğine bağlar.

### 1877-10 · plevne_yolu · Bir mil uzunluğunda kafile  [harekat · saray · cephe tuna_93 · `sec.plevne_karari = 1 \| sec.plevne_karari = 2`]
Durum: Üçüncü Plevne kazanıldı; Sofya yolu üç yüz arabalık kafileyle açıldı. Çember kapanmadan önce son haftalar. Gerilim: Osman Paşa çekilme emrini ister ama kendi başına vermez; Yıldız Avrupa gazetelerindeki adı bırakmak istemez; hekimler dört bin yaralıyı sayar.
Seçenekler:
1. Kafileyi sok, yaralıyı çıkar, Plevne'de kal **(tarihî)** → `ordu garp ikmal` +k, `itibar` +k · çember kapanır → `plevne_dustu`.
2. Osman Paşa'ya yaz: çember kapanınca çıkış sırası sende → `kisi osman_pasa tutum` +o, `ordu garp guc` +k; `itibar` −k · → `plevne_huruc`.
3. Yol boyuna garnizon ve kış ambarı kur [`rumeli_ikmal >= 45 \| sec.plevne_karari = 2`] → `ordu garp ikmal` +b, `ordu balkan_ordusu guc` −o, `hazine` −o · → `plevne_tuttu`.
Okur: `plevne_karari`, `sipka = 2` (iki tümen yoldadır, 3'ün bedeli yarı), YILDIZ (2'nin metninde emir gecikir). Kaynak: [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 211]] 300 araba, 6.000 taze asker, Rus baskınıyla 30 araba kaybı · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 228]] 4.000 yaralının üçte ikisi Sofya'ya; ardından çember kapandı ([[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 223]]). 2 ve 3 tasarımdır.

### 1877-11 · kars_1877 · Alacadağ'dan sonra  [zorunlu · saray · yer kars · yuva `kars_1877`: `kars_tutuldu` / `kars_1877`]
Durum: Muhtar Paşa yaz boyunca Zivin'de, Gedikler'de, Yahniler'de kazandı; kasım ortasında hat kırıldı, Kars 18 Kasım'da düştü. Gerilim: Muhtar Paşa Erzurum'u tutmak ister; İstanbul onu Rumeli'ye çağırır; şehir eşrafı kalenin son güne kadar savunulmasını.
Seçenekler:
1. Erzurum'a çekil, şehri tut **(tarihî)** → `il kars ~RU`, `ordu anadolu_ordusu yer = erzurum`, güç −o; `kisi ahmed_muhtar tutum` +k; `sira erzurum_kisi +1ay`.
2. Kars'ta garnizonu son mermiye kadar bırak, ordunu kurtar → `il kars ~RU` (iki ay sonra), `ordu anadolu_ordusu guc` −k; garnizon esir (`mesruiyet` −k); `cephe kafkas_93` +k; `sira erzurum_kisi +1ay` · masada bir oturum daha (`berlin_kongresi`).
3. Erzurum için Batum'daki kuvveti çek → `il kars ~RU`, `ordu anadolu_ordusu guc` +k; Batum savunmasız (`il batum ~RU`); `sira erzurum_kisi +1ay` · okuyan: `berlin_kongresi`.
Alternatif sürüm §4. Okur: `anadolu_kitligi` (`dogu_ikmal`), `cerkes_hasan = 3`, `donanmanin_isi = 2`. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 145]] muharebelerin tarihleri, 15 Kasım, 18 Kasım; Erzurum sona kadar dayandı, Batum ancak mütarekeyle açıldı · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 642]] 14 Kasım der. Ortaylı'daki "23 Ekim 1876" tarihi açık yanlıştır, kullanılmaz.

### 1877-12 · erzurum_kisi · Kardan gelen iki bin kişi  [tepki · saray · yer erzurum · yalnız `sira`]
Durum: Ruslar Kars'taki iki bin yaralıyı bir battaniyeyle Erzurum'a yürüttü; 317'si varabildi. Erzurum'da da ekmek azalıyor, sivil kafilesi hazırlanıyor. Gerilim: Kürt İsmail Paşa ağızları azaltmak ister; hekimler kimsenin yola çıkmamasını; tüccar ambarını açmak için senet.
Seçenekler:
1. Bir kısım halkı Erzincan'a çıkar **(tarihî)** → `nufus` ölüm: kafiledeki iki yüz kadın ve çocuk dönmez, erkekler geri döner; `ordu anadolu_ordusu ikmal` +k, `mesruiyet` −k · son kartında sayılır.
2. Kimse çıkmasın; ambarlar ve konaklar ordu ile halka eşit açılsın → `ordu anadolu_ordusu ikmal` −o, `guven ermeni` +k, `mesruiyet` +o; tifüs riski (`ordu anadolu_ordusu guc` −k) · okuyan: `dogu_sozu`.
3. Melikof'la hastalar için kısa bir ateşkes yap → `iliski RU` +k, `itibar` +k; `kisi ahmed_muhtar tutum` −k; yaralılar kızakla gelir, ölüm azalır · okuyan: `ayastefanos` (doğuda konuşulmuş bir kapı).
Okur: `anadolu_kitligi` (3 ise deve kolu vardır), `kars_1877`. Kaynak: [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 261]] 2.000 yaralıdan 317 (Muhtar Paşa'nın ağzından) · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 267]] 400 erkek, 200 kadın ve çocukluk Erzincan kafilesi; hiçbir kadın ve çocuk dönmedi · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 268]] dönen askerlerin çoğu da öldü. 3 tasarımdır.

### 1877-12 · sadakat_karari · Patrikhane'de oylama  [evrak · saray · bitis 1877-12, ihmal 1 · koşulsuz]
Durum: Padişah gayrimüslimleri de vatan hizmetine çağırdı; Ermeni Millet Meclisi 7 Aralık'ta asker vermeye karar verdi. Gerilim: Patrik Nerses kararı savunur ama doğudaki çetelerin ve Rusların ortasında halkının ezilmesinden korkar; Harbiye silahlı Hristiyandan çekinir; Midhat yandaşları 1876'daki karma taburu hatırlatır.
Seçenekler:
1. Kararı kabul et, ama silahı ve rütbeyi sonraya bırak **(tarihî)** → `guven ermeni` +k, `mesruiyet` +k; Plevne düşerse karar 18 Aralık'ta bozulur; etkiyi `mutareke` yuvası işler: `eger (sec.sadakat_karari = 1 & plevne = dustu): guven ermeni -8`.
2. Karma tabur kur; rütbe herkese açık → `guven ermeni` +o, `guven rum` +k, `subay` +k, `ordu anadolu_ordusu guc` +k; `kisi redif_pasa tutum` −o, `mesruiyet` −k · Plevne düşse de tabur dağılmaz; okuyan: `ayastefanos`, `dogu_sozu`.
3. Asker yerine bedel al → `hazine` +o; `guven ermeni` −k, `guven rum` −k · Patrik Rus karargâhına daha erken gider; okuyan: `ayastefanos`.
Okur: MECLISHARP, `meclis_acilisi`, `tersane_konferansi` (Nerses'in Elliot'a sözleri). Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 121]] 7 ve 18 Aralık kararları · [[100. Yılında Jön Türk Devrimi (Sina Akşin)#p. 47]] Midhat'ın karma taburu ve Osmanlılık denemesi.

### 1877-12 · plevne_dustu · Çember  [zorunlu · saray · yer plevne · yuva `plevne_sonu`: 4 sürüm]
Durum (temel sürüm): Beş ay sonra açlık bitirdi; Osman Paşa gece batı hattını yarmayı denedi, yaralandı, teslim oldu. Balkan'ın güneyi açık. Gerilim: Süleyman Paşa kalan orduyu tek elde toplamak ister; saray toplanan bir ordudan çekinir; Çatalca için kürek bekleyen istihkâm subayları.
Seçenekler (temel):
1. Süleyman Paşa'ya güvenme, orduyu parça parça İstanbul'a çek **(tarihî)** → `olgu plevne = dustu`, `kisi osman_pasa = bosta` (esir), tutum +o; `ordu balkan_ordusu guc` −o, `cephe tuna_93` −o, `mesruiyet` +k; `kisi suleyman_pasa tutum` −b.
2. Bütün kalanı Süleyman Paşa'ya ver, Edirne'de topla → `olgu plevne = dustu`, `ordu balkan_ordusu guc` +o, `ordu balkan_ordusu yer = edirne`; `mesruiyet` −k, `kisi suleyman_pasa tutum` +o; `cephe tuna_93` +k · okuyan: `edirne_mutarekesi`, `ciragan_baskini` (harpten itibarla çıkan bir paşa).
3. Rumeli'yi bırak, Çatalca'yı kaz → `olgu plevne = dustu`, `ordu tuna_ordusu yer = tekfurdagi`, ikmal +o; `cephe tuna_93` −k; Edirne'nin muhaciri öne düşer · okuyan: `edirne_mutarekesi`, P4–P5 (Çatalca siperleri hazır: `rumeli_ikmal` +k).
Öteki sürümler §4. Okur: `plevne_yolu`, `sipka`, `cerkes_hasan = 2`, `londra_protokolu = 3` / `ignatiyev_ultimatomu = 3` (Sırplar arkadan gelmez). Kaynak: [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 739]] düşüren yalnız açlıktı; gece yarma girişimi ([[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 740]]) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 642]] 10 Aralık · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]] Abdülhamid'in Süleyman Paşa'ya güvensizliği, yanlış emirler; Süleyman yargılandı, Osman Paşa saraya alındı.

### 1878-01 · edirne_mutarekesi · Kaç günlük yol  [zorunlu · saray · **C4**, yuva `mutareke` · 3 sürüm]
Durum (temel): Ruslar 3 Ocak'ta Sofya'da, 20 Ocak'ta Edirne'de; mütareke isteniyor ama kolları durmuyor. Gerilim: Serasker bir haftalık Çatalca direnişi önerir; Saffet Paşa imzayı; İngiliz elçisi donanmayı teklif eder, bedelini söylemez.
Seçenekler:
1. İmzala **(tarihî)** → `harp rus_93 dur`; `eger (hat.tuna_93 >= 3): olgu hat_93 = balkan`; `eger (hat.tuna_93 = 2): olgu hat_93 = edirne`; `eger (hat.tuna_93 <= 1): olgu hat_93 = ayastefanos`; `mesruiyet` −k.
2. İmzala ve İngiliz filosunu Marmara'ya çağır → aynı olgu işlemi; `iliski IN` +o, `iliski RU` −o; Ruslar karargâhı kıyıya indirir · okuyan: `kibris_sozlesmesi` (bedeli yükselir), `ayastefanos` (koz +).
3. Hattı tut, on beş gün pazarlık et [`ordu.balkan_ordusu.guc >= 30 \| ordu.tuna_ordusu.guc >= 40`] → aynı olgu işlemi, ama `eger (hat.tuna_93 <= 1 & sec.plevne_dustu = 3): olgu hat_93 = edirne` (Çatalca Rusları durdurur); `ordu tuna_ordusu guc` −o, `mesruiyet` +o · tuttuğu her durak kozdur.
Nüfus: Müslüman ölümü ve göçü hatta bağlıdır; bu olayda sessizce işler: `ayastefanos` tam, `edirne` üçte iki, `balkan` üçte bir (`@tuna`, `@dogu_rumeli`, `@edirne`; hedef `@anadolu`, `@istanbul`). Bulgar sığınmacılar ve ölüler de yazılır.
Okur: `plevne_sonu`, `sipka = 3`, `ignatiyev_ultimatomu = 3`, `rumeli_hatti`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 642]] tarihler, 31 Ocak Edirne ateşkesi · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 19]] Ruslar teklifi kabul edip ilerledi; Kuleli boşaltıldı; 7.000 kayıp hesabı · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 740]] 700.000 Müslüman mülkünden ayrıldı, Gurko'nun ricatında 300.000 Bulgar evini terk etti. Video dökümü 400.000 Müslüman ölüsü ve 1 milyon göçmen verir, tartışmalı olduğunu kendisi söyler ([[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]]).

### 1878-02 · rumeli_muhacirleri · Sirkeci  [zorunlu · saray · — · koşulsuz]
Durum: Trenler ve arabalar kar altında muhacir döküyor; camiler ve medreseler dolu, hastalık başladı. Gerilim: Şehremini kafilelerin şehirden çıkarılmasını ister; Harbiye gençleri tabura; İngiliz yardım heyeti yardımını nerede harcayacağını sorar; bir köy imamı köyünün dağıtılmamasını.
Seçenekler:
1. Camileri aç, iane topla, yerleştirmeyi vilayetlere bırak **(tarihî)** → `olgu muhacir = basibos`; `iliski IN` +k, `hazine` −k; salgın ölümleri artar, `asayis hudavendigar` −k.
2. Şimdi bir komisyon kur: köy köy, tren boyuna; hane başına toprak, öküz, tohum → `olgu muhacir = iskan`; `hazine` −o (KAIME ise −b), `borc` +k; `sanayi` +k, ölüm azalır · P2–P3'te Anadolu öşrü.
3. Gençleri tabur, aileleri yeni sınır boyuna → `olgu muhacir = sinir`; `ordu balkan_ordusu guc` +o, `mesruiyet` +k; `guven bulgar` −o, `guven ermeni` −o · P4–P5'te sınır köylerinin hafızası.
Okur: `hat_93` (kafile sayısı), KAIME, `rumeli_hatti = 2/3` (trenler tahliyede çalışır, yol ölümü azalır), `gladstone_risalesi = 2`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 674]] 1876–79 en büyük dalga; 1878'de Muhacirin Komisyonu, demiryolu boyu, doğuda yeni sınır (Mantran komisyonu olgu sayar; oyunda tarihî yol geç ve parçalı iskândır, Kayıt'taki `basibos`) · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 317]] İngiliz yardımı, İstanbul'a dolan hasta ve aç göçmenler · [[İstanbul'da Ramazan (François Georgeon)#p. 81]] 1877'de fitre muhacir için toplandı · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 111]] iskânda hane başına 40–100 dönüm, 1844'te bir aile işletmesi 1.400 kuruş.

### 1878-02 · meclis_tatili · Astarcılar kethüdasının sorusu  [zorunlu · saray · — · koşulsuz]
Durum: İngiliz filosu için çağrılan mebuslardan Naci Ahmed Efendi "neden bizi daha önce sormadınız?" dedi. Gerilim: Said Paşa kürsünün harbi uzattığını söyler; mebuslar barışın sorumluluğunu taşımaya da hazırdır; Ruslar kürsüyü okur.
Seçenekler:
1. Meclis'i tatil et **(tarihî)** → `olgu mesrutiyet = tatil`; `mesruiyet` −o, `kisi suleyman_pasa tutum` −k; saray hızlı karar verir (`hazine` +k); `guven ermeni` −k, `guven rum` −k.
2. Tatil etme; kürsüyü kapalı oturuma al → `olgu mesrutiyet = kisitli`; `mesruiyet` +k, `itibar` +k; her karar gecikir (masada israr +1) · P2'de bütçe meclise gider.
3. Barış encümeni kur, imzaya mebus da koy → `olgu mesrutiyet = acik`; `mesruiyet` +b, `kisi midhat tutum` +k; `kisi redif_pasa tutum` −o, elçiler mebusla ayrı konuşur (`itibar` +k) · `ayastefanos`ta imza yalnız padişahın değildir; C6'nın yolunu değiştirir.
Okur: M113YOK ve `kanun_esasi = 3` (tatilin bedeli iki kat), MECLISHARP, `meclis_acilisi`. Zaten `kisitli` ise 1'in bedeli yarı. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 642]] 13 Şubat, Naci Ahmed'in sözü · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 28]] Akşin bunu meşrutiyetin sonu saymaz: 1880'e kadar sürermiş gibi davranıldı · [[Enver (Murat Bardakçı)#p. 64]] Bardakçı tatili haklı bulur · [[Türkiye'de Hükümetler (İhsan Güneş)#p. 37]] Güneş padişahın harp psikolojisini kullandığını yazar.

### 1878-03 · ayastefanos · Yeşilköy'de imza  [zorunlu · saray · **C4**, yuva `on_baris` · 3 sürüm]
Durum (temel): Karargâh banliyö istasyonunda; önünüze Mukaddemat-ı Sulhiyye kondu: Ege'ye inen Bulgaristan, doğuda üç sancak, tazminat, 16. madde. Patrik Nerses'in karargâhtan bu maddeyi istediği söyleniyor. Gerilim: Saffet Paşa imzayı ve aynı gece Londra'ya telgrafı ister; Harbiye Kars'ı; Maliye tazminatın toprağa çevrilmesinden korkar.
Seçenekler (hepsi `baris ayastefanos` açar):
1. İmzala **(tarihî)** → koz az, masa israrı düşer; `iliski RU` +k, `mesruiyet` −o.
2. İmzala, aynı gece Londra'ya ve Viyana'ya bildir → `iliski IN` +o, `iliski AV` +k, `iliski RU` −o · Berlin'de israrlar bir düşer; okuyan: `kibris_sozlesmesi`.
3. Rusya'yla ayrı hesap: tazminat ve ticaret karşılığı Kars'ı sonraya bırak → `iliski RU` +b, `iliski IN` −b, `borc` +o; `kisi ignatiyev tutum` +o · `kibris_sozlesmesi`nde İngiliz teklifi sertleşir; P2'de Petersburg kapısı açık.
Okur: `sadakat_karari` (16. maddenin tonu: 2 ise Nerses ıslahatı devletten de ister, 3 ise karargâhtan), `erzurum_kisi = 3`, `plevne` (Rus generallerinin saygısı), KAIME. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 643]] şartlar, 3 Mart, "en ufak bir ödün bile" · [[The Armenian File (Kâmuran Gürün)#p. 146]] 16. madde ve Patrik; Gürün, Ermeni kaynaklarının bizzat gidişi yazmadığını not eder · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 20]] şartlar; Erzurum'un da istendiğini söyler (Mantran'da yok) · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 21]] Yeşilköy'deki Rus abidesi. Ermeni yazarlı kaynak yok; söylenir.

### 1878-05 · ciragan_baskini · Ali Suavi  [zorunlu · saray · — · koşulsuz]
Durum: 20 Mayıs'ta Ali Suavi ve muhacirlerden bir kalabalık Murad'ı tahta çıkarmak için Çırağan'ı bastı; Hasan Paşa'nın sopasıyla öldü. Gerilim: mabeyn her konaktan haber ister; Osman Paşa muhacirin öfkesinin açlıktan olduğunu söyler; adliye duruşmayı ister.
Seçenekler:
1. Baskıncıları sür, Murad'ın dairesini kapat, haber alma işini saraya bağla **(tarihî)** → `kisi ali_suavi = oldu`, `kisi murad_v tutum` −o; `mesruiyet` −k, `kisi redif_pasa tutum` +k · P2 `istihbarat = jurnal` yolu açılır.
2. Açık mahkeme; muhacir mahallesine komiser ve aşevi → `kisi ali_suavi = oldu`, `mesruiyet` +o, `itibar` +k; `muhacir = basibos` ise baskının sebebi yazılır (`hazine` −k) · P2 `istihbarat = dar` yolu.
3. Murad'ı Topkapı'ya al, ailesiyle ve hekimleriyle ziyaret hakkı ver → `kisi ali_suavi = oldu`, `kisi murad_v tutum` +o; `kisi redif_pasa tutum` −k, tahtın yanında ikinci bir isim kalır · P3–P4'te Murad'ın çevresi.
Okur: `iki_yol = 3`, `muhacir` (kalabalığın kaynağı), `ramazan_komplosu = 3`, `mesrutiyet` (tatilse bir gerekçe daha). Kaynak: [[Enver (Murat Bardakçı)#p. 72]] Hasan Paşa'nın müdahalesi · [[Enver (Murat Bardakçı)#p. 68]] yirmiden fazla ölü; padişahın vehmini artırdı · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 55]] hafiye teşkilatının mantığı (kuruluşu tarihe bağlamaz). Kalabalığın muhacir olduğu kasada yok: tasarım. `donanma_hal` ve `istihbarat` burada konmaz.

### 1878-06 · kibris_sozlesmesi · Bir ada, bir garanti  [zorunlu · saray · yer kibris · koşulsuz]
Durum: Layard ile Saffet Paşa'nın iki maddesi: Rusya Batum, Kars ve Ardahan'dan öteye geçerse İngiltere silahla yardım edecek; karşılığında ada İngiliz işgaline girecek, doğuda ıslahat İngiltere'ye taahhüt edilecek. Gerilim: Saffet Paşa Berlin'de Salisbury'siz oturulamayacağını; Harbiye "geçici" kelimesine inanılmayacağını; Maliye ada vergisinin yazılmasını.
Seçenekler:
1. İmzala **(tarihî)** → `olgu kibris = kira`, `il kibris ~IN`, `iliski IN` +b, `kisi salisbury tutum` +o; `itibar` −k · okuyan: `berlin_kongresi`, `dogu_sozu`.
2. Ada değil; Magosa'da süreli kömür istasyonu ve Boğaz'da ortak tatbikat [`hat_93 != ayastefanos \| sec.tersane_konferansi = 2`] → `kibris` `osmanli` kalır, `iliski IN` +k, `hazine` +k; garanti yazılı ama silahsız · P2 Mısır, P5 Boğazlar.
3. Reddet → `olgu kibris = reddedildi`, `iliski IN` −b, `mesruiyet` +o; Berlin'e yalnız gidilir · `berlin_yalniz`; ada P5'te İngiliz hesabında kalır.
Okur: FILO, TELGRAF, PETERSBURG, `iflas` (tek_tarafli ise Londra soğuk, 1'in kazancı yarı). Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 154]] 4 Haziran, iki madde, ıslahatın İngiltere'ye taahhüdü; Rusya sonra ıslahatı engelledi · [[Enver (Murat Bardakçı)#p. 63]] "güya geçici, aslında tamamen" · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 644]] desteğin bedeli ada oldu. 2 tasarımdır; hukuken 19. yüzyılda süreli istasyon mümkündür.

### 1878-06 · berlin_kongresi · Bismarck'ın masası  [zorunlu · saray · **C4**, yuva `berlin` · 3 sürüm]
Durum (temel): 13 Haziran; Avusturya seferber, Rusya masaya oturdu. Büyük Bulgaristan bölünecek; sizin söz hakkınız bir oturumla sınırlı. Gerilim: Hariciye Makedonya'yı ister; Harbiye doğunun üç sancağını; Avusturya murahhası Bosna'yı "idare" etmeyi çoktan çantasına koymuştur.
Seçenekler (hepsi `baris berlin` açar):
1. Salisbury'nin arkasında dur, Makedonya'yı kurtar **(tarihî)** → `kisi salisbury tutum` +k; masada Rumeli maddelerinde israr −1, doğu maddelerinde değişmez · tarihî sonuç: `olgu berlin = denge`, `olgu elviye = rus`.
2. Bütün gücü doğuya yığ: Kars'ı değilse Batum'u → doğu israrı −1, Rumeli +1; `iliski RU` −o · başarırsa `olgu elviye = bolunmus` (güçlü oyunda `osmanli`).
3. Viyana'yla ayrı otur: Bosna'yı süreli idareye ver, oyu Rumeli'de al → `iliski AV` +o, `iliski SR` −o; Bosna maddesi düşmeden kabul, Bulgar maddesi israr −1 · okuyan: `berlin_teslimleri`.
Kapanış etkisi (masadan sonra): ayrılan illere göre `berlin` ve `elviye` yazılır (§4 tablosu); `sira dogu_sozu +1ay`; `sira berlin_teslimleri +2ay`.
Okur: `kibris`, `plevne`, `hat_93`, `kars_1877`, `hersek_isyani = 3/4`, `tersane_konferansi = 3`, KAN (Müslüman kurbanlar defteri okununca Avrupa'nın cevabı), `gladstone_risalesi`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 644]] kongre ve maddeler · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 645]] tazminat indirildi; hesabın en büyük payını Osmanlı ödedi · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 28]] küçük Bulgaristan, Filibe merkezli Şarki Rumeli, Makedonya iade · [[Avrupa ve Biz (İlber Ortaylı)#p. 170]] Bosna "geçici olarak işgal ve idare".

### 1878-07 · dogu_sozu · Altmış birinci madde  [tepki · saray · — · yalnız `sira`]
Durum: Kongre 16. maddeyi 61'e çevirdi: ıslahatı Babıâli yapacak, devletler gözetecek. Sözün altını kim dolduracak? Gerilim: Nerses Van'daki haneleri sayar ve ne Rusya'ya ne İngiltere'ye güvenmek ister; İngiltere Kıbrıs sözleşmesindeki ıslahatı hatırlatır; aşiret reisleri jandarmanın dağa çıkmamasını.
Seçenekler:
1. İmzala, dosyayı vilayetlere havale et **(tarihî)** → `guven ermeni` −o, `guven kurt` +k; `itibar` −k · öneri: `olgu dogu_sozu = avrupa`; P2 `dogu_siyaseti` başlangıcı `ihmal`.
2. Kendi programını yaz: karma mahkeme, okul, maaşlı jandarma, Ermeni ve Müslüman memur; mali kontrol merkezde → `guven ermeni` +o, `hazine` −o, `asayis van` +k, `asayis erzurum` +k; `guven kurt` −o · öneri: `dogu_sozu = kendi`; P2'de `islahat`/`jandarma` yolu ucuz, P3'te `dogu_1895 = onlendi` için ilk taş.
3. Islahatı İngiliz subay ve konsoloslarına bırak [`kibris = kira`] → `iliski IN` +k, `itibar` +k; `iliski RU` −k, `guven kurt` −k; Rusya ıslahatı baltalar · öneri: `dogu_sozu = ingiliz`; P2'de konsolos dosyaları.
Okur: `sadakat_karari`, `erzurum_kisi`, `kibris`, `muhacir = sinir` (köyler sınıra yerleşiyorsa 2'nin bedeli artar). Ton: madde ne tehdit ne hediye gibi yazılır; iki halkın da korkusu görünür. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 155]] madde metni; heyet özerklik almadan döndü · [[The Armenian File (Kâmuran Gürün)#p. 149]] Hrimyan ve Narbey, Patrik'e izin verilmedi · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 699]] Amerikan elçi: on yıl sonra uygulanmış hiçbir şey yok · [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 99]] 1878 vaadinin yerelde müdahale gerekçesi okunması, kimliklerin sonradan nasıl seferber edildiği.

### 1878-08 · berlin_teslimleri · Anahtar teslimi  [tepki · saray · — · yalnız `sira`]
Durum: Masadaki çizgiler sahaya iniyor: Avusturya Bosna'ya giriyor, Niş ve Tuna boşaltılıyor; Prizren'de Arnavut ileri gelenleri birlik kurdu. Gerilim: Viyana taburların çekilmesini ister; Prizren reisleri silah; Hariciye imzanın delinirse kongrenin yeniden toplanacağını.
Seçenekler:
1. Maddeleri uygula, Prizren'e göz yum **(tarihî)** → `il bosna ~AV`, `iliski AV` +k, `guven arnavut` +k; memur ve muhacir akını (`hazine` −k). Prizren konusundaki ara hüküm tasarımdır.
2. Prizren'e silah ve maaş ver, sınırı onlar tutsun → `il bosna ~AV`, `guven arnavut` +o, `ordu balkan_ordusu guc` +k; `iliski SR` −k, `iliski AV` −k · P2–P4: Arnavutluk devlete borçlu ama silahlı (`arnavutluk = isyan` ihtimali).
3. Bosna'da ortak idareyi zorla: Osmanlı memuru ve bayrağı kalsın [VIYANA ya da `iliski.AV >= 20`] → `il bosna ~AV`, `iliski AV` −k, `itibar` +o, `mesruiyet` +o; `hazine` −k · P4'te 1908 ilhakına itiraz için delil.
Okur: `hersek_isyani`, `tersane_konferansi = 3`, VIYANA. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 644]] Niş–Pirot, Dobruca, Bosna · [[Osmanlı'da Milletler ve Diplomasi (İlber Ortaylı)#loc. 24]] Arnavut birliği; Ortodoks Arnavutlar da sadakatini açıkladı · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 660]] birlik 1880'den başlayarak dağıtıldı. Bosna'da yerel direnişe dair kasada kaynak yok.

### 1878-11 · ilk_kis · Harpten sonraki kış  [zorunlu · saray · perde kapanışı · koşulsuz]
Durum: Tunuslu Hayreddin Paşa İstanbul'da; imparatorluğun nüfusunun beşte biri gitmiş, kaime elde kalmış, Midhat Avrupa'dan, Şam'dan ya da meclisten yazıyor. Yeni devrin ilk emri ne olacak? Gerilim: Hayreddin hesap veren bir kabine ister; Osman Paşa orduyu; Galata bankeri kaimenin yakılmasını.
Seçenekler:
1. Hayreddin'i sadrazam yap, ama kararı Yıldız'da topla **(tarihî)** → `kisi hayreddin = gorevde`, `mesruiyet` +k; `eger (midhat = surgun): kisi midhat = gorevde` (af ve Suriye valiliği; Kayıt'taki tarihî değer `surgun` olduğu için olgu değişmez, P2 kişinin durumunu okur) · P2 Yıldız düzeniyle açılır.
2. Hayreddin'e hesap soran bir kabine ver → `kisi hayreddin tutum` +b, `itibar` +o, `borc` −k; `mesruiyet` −k (saray daralır) · P2 `borc_idare = yerli` ve meclis yolu güçlenir.
3. Önce ordu: Osman Paşa'yı serasker yap, kalanı mektep ve talime ver [`plevne != yok`] → `kisi osman_pasa = gorevde`, `subay` +o, `ordu` +o; `hazine` −o, `borc` +k · P2 `ordu_reformu` erken başlar.
4. Önce para: kaimeyi topla, iane ve vergiyle yak → `borc` −o, `itibar` +k; `mesruiyet` −k, `ordu` −k · P2'de memur maaşı düzene girer.
Okur: `muhacir`, KAIME (4 yalnız KAIME ise ağır), `mesrutiyet`, `berlin`, `hat_93`; kapanış paragrafı **Çünkü** satırlarıyla dört yılın en ağır üç izini sayar. Kaynak: [[Sultanın Paşaları (Olivier Bouquet)#p. 94]] 210.000 km² ve 5,5 milyon uyruk kaybı; Hayreddin Kasım 1878'den sadrazam (Mantran 1878 bilançosu: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 645]]) · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 29]] Midhat'a 1878 affı, Suriye valiliği · [[Türkiye'de Milli İktisat (Zafer Toprak)#p. 395]] kaime ianeyle toplanıp yakıldı · [[Enver (Murat Bardakçı)#p. 69]] Osman Paşa saraya mabeyn müşiri olarak alındı (3'ün karşıtı).

---

## 3. Paketler arası çapraz okuma denetimi

- P1a kararı → P1b'de okunan: `butce_1873`, `hidiv_fermani`, `anadolu_kitligi`, `hobart_meselesi`, `rumeli_hatti`, `iflas`, `tahvil_sahipleri` (iflas değeriyle), KAN, `softalar` (tutumlar), `iki_yol`, `cerkes_hasan`, `sirp_harbi`, `ramazan_komplosu`, `gladstone_risalesi`, `ignatiyev_ultimatomu`, M113YOK, `tersane_konferansi`, `hersek_isyani`.
- Kaynak/kişi/ilişki dışında hiçbir şeye dokunmayan seçenek bırakılmadı; yazar yeni seçenek eklerse aynı ölçüye uysun (paket başına en çok %15).
- "Doğru cevap" denetimi: Balkan'ı tutmak Kars'ı aç bırakır (filo ve ambar tek), Kıbrıs'ı vermemek Berlin'de yalnızlıktır, 113'ü çıkarmak harpte sarayı yavaşlatır, muhaciri iskân etmek P2 borcunu büyütür.

## 4. Çıpa sürümleri

Sıra önemlidir: derleyici ilk tutanı alır; sonuncu koşulsuzdur. Sürümde yalnız farklar yazılıdır, gerisi temel olayla ortaktır.

### C1 · yuva `iflas_1875` · 1875-10
1. `iflas_anlasma` · alternatif · `sec.dalgali_borc = 2 & iliski.IN >= 0` — Alacaklılar iflası gazeteden değil masadan öğreniyor; defter açık olduğu için Londra beş yılı konuşur. Seçenekler: (1) komisyon Osmanlı reisli, üyeler alacaklı → `iflas = anlasmali`, `itibar` −k, `mesruiyet` −k; (2) anlaş, ama önce saray ve zırhlı kesintisi → `iflas = ic_kesinti`, `donanma` −k; (3) masadan kalk, yarıya indir → `iflas = tek_tarafli`, `iliski IN` −b (söz bozuldu).
2. `iflas_sessiz` · alternatif · `sec.butce_1873 = 4 \| borc < 50` — Borç küçük, ama kıtlık ve isyan taksiti yine yedi: ilan "iflas" değil "tehir" diye çıkar. (1) tehir + iç kesinti → `ic_kesinti`, `itibar` −k; (2) alacaklıyla takvim → `anlasmali`; (3) tek taraflı yarı → `tek_tarafli`, `itibar` −o. **Taşınan güç:** `borc` düşük kaldığı için 1877'de 4. seçenek ve P2'de `yerli` idare gerçek ihtimaldir.
3. `iflas_1875` · koşulsuz — tarihî. **Çıkış yolu:** `hazine < 10` ise ek paragraf: Osmanlı Bankası maaşlar için bir aylık avans verir (`hazine` +o, `kisi galata_bankeri tutum` +k); kapı `tahvil_sahipleri` ile aralık kalır.

### C2 · yuva `hal` · 1876-05
1. `hal_feragat` · alternatif · `sec.softalar = 2` — Midhat söz aldığı için kabine ikiye bölünür; Hüseyin Avni yine kuşatır, ama fetva yerine feragat kâğıdı gelir. (1) feragat, Topkapı'da ailesiyle, can güvencesi yazılı → `kisi abdulaziz = bosta` (yaşar), `mesruiyet` +k; `feriye` ve `cerkes_hasan` **gelmez**, Hüseyin Avni görevde kalır (`culus`ta saraya ağır bir ortak); (2) feragati meclis önünde okumayı şart koş → `kisi midhat tutum` +o, `kisi huseyin_avni tutum` −b, `itibar` +k. P2: cinayet davası yoktur, Midhat'ın düşüşü başka yoldan aranır.
2. `hal_direnis` · alternatif · `sec.softalar = 3` — Medreseler kapandı, ordu küskün; muhafızlarla kuşatanlar arasında ateş açılır. (1) kan dökülmesin, in → `mesruiyet` −k; (2) bir saat direnip in → ölü muhafızlar, `ordu tuna_ordusu moral` −o, `kisi huseyin_avni tutum` −b. İkisi de `sira feriye +1ay`.
3. `hal_1876` · koşulsuz — tarihî. **Çıkış yolu:** en kötü durumda taht krizi ordunun eliyle hızla biter; oyuncu bir günde masanın öbür yanına geçer ve kaybettiği `mesruiyet` cülusla yarıya kadar geri gelir. **Taşınan güç:** `iflas = ic_kesinti` ve `ordu >= 55` ise Rüştü kabinesi orduyu ağustosta Sırp cephesine tam kadro yollar (`ordu garp guc` +k).

### C2 · yuva `kanun` · 1876-12
1. `kanun_genis` · alternatif · `sec.culus = 2` — Namık Kemal'in de oturduğu encümen 113'süz metin getirir. (1) olduğu gibi ilan et → M113YOK, `kisi midhat tutum` +o, `itibar` +o, `mesruiyet` +k; (2) son gece 113'ü geri koy → `kisi midhat tutum` −b, `kisi namik_kemal tutum` −b, `mesruiyet` −k (tarihî metne döner; `sec.kanun_genis = 2` M113YOK değildir); (3) nazırları Meclis'e karşı da sorumlu kıl → M113YOK, `itibar` +o, `kisi midhat tutum` +k; `kisi redif_pasa tutum` −b, `mesruiyet` −k; P1b'de `meclis_tatili` 1'in bedeli iki kat.
2. `kanun_saray` · alternatif · `sec.culus = 3` — Metin saray kâtiplerinden geçer; Midhat sadrazam ama imzası küçük. (1) dar metni ilan et → `kisi midhat tutum` −o, `mesruiyet` +k; (2) Midhat'ın itirazını kabul et, bütçe hakkını geri koy → `kisi midhat tutum` +o, `itibar` +k; (3) ilanı ertele, Tersane'ye anayasasız git → `itibar` −o, `iliski RU` −k (konferansta kalkan yok; meclis yine martta toplanır, P1b `meclis_acilisi` 1'in kazancı yarı).
3. `kanun_esasi` · koşulsuz — tarihî.
**Çıkış yolu:** hangi metin çıkarsa çıksın meclis Mart 1877'de toplanır; borçlu ya da nefret edilen bir padişaha meclis ilk destek kapısıdır. **Taşınan güç:** geniş metin P1b'de `harp_93` 3. ve `meclis_tatili` 3. yolunu ucuzlatır, P2–P4'te 1908'i yumuşatır.

### C3 · yuva `harp_93` · 1877-04
1. `harp_93_hazir` · alternatif · `SEFERBER & rumeli_ikmal >= 45` — Harp ilanı terhis edilmemiş bir orduya geldi; Tuna'daki kollar tam, ama hazine iki kıştır boş. Fark: `ordu tuna_ordusu guc` +o, `ordu garp guc` +k (terhis yok); `cephe tuna_93` +o; `hazine` −o. Seçenekler temel ile aynıdır.
2. `harp_93_yalniz` · alternatif · `sec.londra_protokolu = 2 \| sec.tersane_konferansi = 4` — Rusya protokolü kabul etmiş bir devlete saldırıyor; Londra ve Viyana notaları sert, Bükreş geçiş iznini ancak mayısta veriyor. Fark: `cephe tuna_93` +k (bir ay), `iliski IN` +o, `itibar` +o; ama `ordu tuna_ordusu guc` −k (terhis yarım başladı). Tarihî karşılığı yoktur; dayanağı Rusya'nın devletlerden göz yumma güvencesi toplamasıdır (Mantran p. 641).
3. `harp_93` · koşulsuz — tarihî.
**Çıkış yolu** (`hazine < 20` ya da `ordu < 35`): giriş paragrafında Müslüman ve gayrimüslim mebusların iane defteri ile İngiliz ve Avustralyalı hekimlerin gelişi; `hazine` +k, `ordu garp moral` +k; hattın ilk durağında düşman yavaşlar (kaleler var). **Taşınan güç:** güçlü oyuncu Tuna'da köprübaşını sarsabilir, ama Rusya 1877'de çökmez: hat 6'ya çıkarsa `iliski RO` −b ve Rus kışı uzar, harp yine 1878-01'de mütareke masasına gelir.

### Harp içi yuvalar
`kars_1877`: (1) `kars_tutuldu` · alternatif · `hat.kafkas_93 >= 3 & (dogu_ikmal >= 40 \| sec.donanmanin_isi = 2)` — Kar bastırınca Melikof kuşatmayı kaldırdı. Seçenekler: Muhtar Paşa'yı Gazi ilan et, kış karargâhı Kars → `kisi ahmed_muhtar tutum` +b, `ordu anadolu_ordusu moral` +o; ya da fazlasını Rumeli'ye yolla → `ordu balkan_ordusu guc` +o, `cephe kafkas_93` −k; ya da kışın Ardahan'a yürü → `ordu anadolu_ordusu guc` −o, `il kars` korunur, koz +. `erzurum_kisi` gelmez. (2) `kars_1877` koşulsuz.
`plevne_sonu`: (1) `balkan_kisi` · alternatif · `sec.plevne_karari = 3` — Plevne adı bilinmez; Osman Paşa geçitlerde. Kışı tutmak, Şıpka'yı geri almak ya da bir kolu Edirne'ye indirmek arasında seçilir; `olgu plevne = yok` kalır; `cephe tuna_93` +k. (2) `plevne_tuttu` · alternatif · `sec.plevne_yolu = 3 & ordu.garp.ikmal >= 45` — Kar çemberi değil Rus ikmalini kesti: `olgu plevne = tuttu`, `cephe tuna_93` +o; seçenekler ordunu yerinde kışlat (güç −k, itibar +o), Lofça'ya çıkıp hattı birleştir (güç −o, cephe +o), mütareke iste (hazine +k, koz +). (3) `plevne_huruc` · alternatif · `sec.plevne_yolu = 2` — Osman Paşa çember tamamlanmadan ordusunun yarısını Sofya'ya çıkardı: `olgu plevne = huruc`, `ordu garp guc` 25–35 kalır, `kisi osman_pasa = gorevde`; geride kalan yaralılar metinde kalır. (4) `plevne_dustu` · koşulsuz — tarihî. (Brifte "okuyan: `plevne_sonu`" bu yuvanın bütün sürümleridir.)

### C4 · yuva `mutareke` · 1878-01
1. `mutareke_balkan` · alternatif · `hat.tuna_93 >= 3` — Rus karargâhı Tırnova'da kışlıyor, mütareke geçitlerde imzalanıyor. Seçenekler: (1) imzala, hattı koru; (2) İngiliz filosunu yine çağır; (3) bahara kadar imzalama → `harp` 1878-02'de Bismarck'ın aracılığıyla durur, `ordu balkan_ordusu guc` −o, koz +. Hepsi `olgu hat_93 = balkan`.
2. `mutareke_edirne` · alternatif · `hat.tuna_93 = 2` — Ruslar Edirne önünde; şehirde halk siper kazıyor. `olgu hat_93 = edirne` (3. seçenekle bir durak kazanılabilir).
3. `edirne_mutarekesi` · koşulsuz — tarihî.
**Çıkış yolu:** hat 0'da bile İngiliz nota ve filosu, çarın şehre girmeme sözü ile payitahtı kurtarır; oyuncu yalnız pahalı imzalar. **Taşınan güç:** Balkan'da kalan ordu P2'ye kadroyla geçer.

### C4 · yuva `on_baris` · 1878-03 · masa `ayastefanos`
1. `on_baris_balkan` · alternatif · `hat_93 = balkan` — Murahhaslar Edirne'de oturur, Yeşilköy yazlıkçılara kalır. Ege'ye inen Bulgaristan istenir ama israrı 2; masada asıl kavga tazminat ve doğudur. Olay adı oyunda "Edirne ön barışı" (kasabanın adı bu dünyada bir utancın adı olmaz; `hafiza` için ayrı iz).
2. `on_baris_edirne` · alternatif · `hat_93 = edirne` — Karargâh Edirne'de; Rusların İstanbul'a kaç günde varacağı masanın sessiz maddesi. İsrarlar temel ile arada.
3. `ayastefanos` · koşulsuz — tarihî.
**Masa maddeleri** (Barislar.md; israr 1–5; koz: `hat_93` balkan +3 / edirne +1, `plevne` tuttu +2 / huruc +1, Kars bizde +2, `itibar >= 45` +1, FILO +1):

| Madde | İsrar (temel / Edirne / Balkan) | Kabul edilirse | Yumuşatılırsa |
|---|---|---|---|
| `bagimsizlik` Romanya, Sırbistan, Karadağ | 5 / 5 / 5 | `il romanya RO`, `il sirbistan SR`, `iliski RO/SR` +k | — (yumuşatılamaz) |
| `buyuk_bulgaristan` Ege'ye kadar | 5 / 4 / 2 | `il tuna ~BU`, `dogu_rumeli ~BU`, `manastir ~BU`, `uskup ~BU`, `serez ~BU` | yalnız `tuna ~BU`; geri kalan kongreye |
| `elviye` Kars, Ardahan, Batum | 4 / 4 / 3 | `il kars RU`, `il batum RU` | yalnız `il kars RU` (Kars düşmüşse) ya da hudut düzeltmesi |
| `tazminat` 400 milyon ruble | 3 / 3 / 3 | `borc` +b | `borc` +o, `iliski RU` −k |
| `dobruca` | 4 / 4 / 3 | `il dobruca RO` (Besarabya karşılığı) | — |
| `onalti` Ermeni ıslahatı, tahliyeye bağlı | 3 / 3 / 2 | `guven ermeni` +k, `iliski RU` +k, doğuda işgal uzar | tahliye koşulu düşer |

### C4 · yuva `berlin` · 1878-06 · masa `berlin`
1. `berlin_direnen` · alternatif · `hat_93 = balkan \| plevne = tuttu` — Osmanlı murahhasları ilk oturumda haritayı kendileri açar; Rusya'nın elinde kazanılmış bir harp ama kayıp bir kış vardır. Fark: Doğu Rumeli için "özel idare" değil Osmanlı valisi istenir; seçenek 2 `elviye = osmanli` yolunu açar (Kars düşmediyse). **Taşınan güç:** `olgu berlin = hafif` buradan çıkar; P2 Doğu Rumeli meselesi başka yerde patlar.
2. `berlin_yalniz` · alternatif · `kibris = reddedildi` — İngiliz murahhası yalnız kendi Akdeniz'ini konuşur; Avusturya ve Rusya Rumeli'yi aralarında tartışır. Fark: `buyuk_bulgaristan` yine bölünür (Avusturya istemez) ama Makedonya için israr 4; Bismarck toprağa karşı tazminat takvimi önerir (tasarım). Sonuç çoğu zaman `berlin = agir`. **Çıkış yolu:** Avusturya'yla 3. seçenek burada yarı bedelle gelir.
3. `berlin_kongresi` · koşulsuz — tarihî.
**Masa maddeleri** (koz: önceki masadan artan, `kibris = kira` +3, `kibris = osmanli` +1, `iliski.AV >= 20` +1, `plevne` tuttu/huruc +1):

| Madde | İsrar | Kabul | Yumuşatma / ret |
|---|---|---|---|
| `bulgar_boluk` küçük prenslik + özel statülü Doğu Rumeli | 4 | `il tuna ~BU`, `il dogu_rumeli ~OS`, Makedonya geri | Doğu Rumeli'ne Osmanlı garnizonu (israr 3) |
| `makedonya` iade | — (bizim istek, bedel 2 koz; `kibris = kira` ise 1) | `il manastir OS`, `uskup OS`, `serez OS`, `kesriye OS` | alınamazsa `berlin = agir` |
| `elviye_berlin` Kars, Ardahan, Batum | 4 (Kars bizde ise 2) | `il kars RU`, `il batum RU` | Batum bizde kalır → `elviye = bolunmus` |
| `bosna` Avusturya idaresi | 5 | `il bosna ~AV` | süre ve bayrak kaydı (VIYANA ile) |
| `nis` Niş–Pirot | 4 | `il nis SR` | `iliski SR < -30` ise Rusya bastırır |
| `tazminat_indirim` | 2 | `borc` −o | — |
| `altmisbir` | 4 | `dogu_sozu` olayına gider | reddedilirse dosya Rusya'ya kalır: `guven ermeni` −o, `iliski IN` −o |

**Olgu yazımı:** Makedonya geri ve Batum ya da Kars bizde → `berlin = hafif`; Makedonya geri, üç sancak gitti → `berlin = denge`; Makedonya geri alınamadı → `berlin = agir`. Kars ve Batum ikisi de RU → `elviye = rus`; biri OS → `bolunmus` (Kars bizde/Batum onlarda ya da tersi; metin hangisi olduğunu `tutan.` ile söyler); ikisi OS → `osmanli`. Uluslararası masanın gerçek tavanı: Bosna ve bağımsızlıklar hiçbir oyunda önlenemez.

## 5. Uç dünyalar

1. **En iyi:** 1873'te borç almadı, ambarı ve askerî rayı yaptı, 113'süz anayasa, seferber ordu, Plevne tuttu, hat Balkan'da, Kars bizde. Perde yine Rus harbi ve Berlin'le biter: Romanya, Sırbistan ve Bosna gider, tazminat ödenir. Ama `berlin = hafif`, `elviye = bolunmus/osmanli`, ordu ve meclis yaşar. P2 "yenilmemiş ama yorgun" devletle açılır; borç üç yıllık seferberlikten yükselmiştir.
2. **En kötü:** `hazine < 10`, KAN, tek taraflı iflas, harpte her durak kaybedilmiş, Kıbrıs reddedilmiş, meclis tatil. Hat 0'da çarın sözü ve İngiliz filosu şehri bırakır; `berlin_yalniz` + `agir` çıkar (Makedonya geçici Bulgar idaresinde kalır). Oyun sürer: P2'de `borc_idare = sert`, Doğu Rumeli krizi bu kez Makedonya'da başlar. İflas C1'de zaten yaşandığı için hazine yeniden kilitlenmez; memur maaşı kaimeyle ödenir.
3. **En tuhaf I — "Yaşayan sultan":** `hal_feragat` ile Abdülaziz Topkapı'da sağ, Hüseyin Avni serasker, Midhat sadrazamda kaldı, 113 yok. Çırağan'da iki devrik padişahın adı dolaşır; Yıldız kumandası yerine Hüseyin Avni'nin kabinesi harbi yönetir (`harp_93` 1. metni "Yıldız" değil "Dolmabahçe kurulu" diye uyarlanır). P2 Midhat'ı cinayetle suçlayamaz.
4. **En tuhaf II — "Belgrad'da imza":** `ignatiyev_ultimatomu = 3` + `londra_protokolu = 3`. Sırbistan tarafsız; Ruslar Vidin'i geçemeden Tuna'da oyalanır, ama Kafkas aç kalır ve Kars'ı kaybederiz. Berlin'de Sırbistan bağımsız olur, Niş için bastırmaz; `elviye = rus`, `berlin = denge/hafif`.
5. **Doğu tutuldu, Rumeli çöktü:** `donanmanin_isi = 2`, kıtlık doğru yönetilmiş, `kars_tutuldu`; Plevne'ye yol yok, hat Ayastefanos'ta. Masada Ruslar Kars'ı kâğıtta ister; oyuncu Bulgar maddesine karşı Kars'ı takas edip etmemeye karar verir. `elviye = osmanli` + `berlin = agir` gibi asimetrik ama akla yatkın sonuç mümkündür (Batum, Gürün'e göre ancak mütareke hükmüyle açılmıştı).
6. **Pasif oyuncu:** evraka cevap vermez, ihmal seçenekleri işler. `(tarihî)` akışa yakın, ama `gladstone_risalesi` 3 ve `ramazan_komplosu` 1 ile biraz daha yalnız bir devlet çıkar; hiçbir çıpa koşulsuz sürümden düşmez.

## 6. Önerilen olgu (Kayıt'a girmezse yedekleriyle)

1. **`dogu_sozu`** — "1878 doğu ıslahatı sözü": `yok` · `avrupa` (61. madde, vilayetlere havale; tarihî) · `kendi` · `ingiliz`. Koyan P1 (`dogu_sozu`), okuyan P2 (`dogu_siyaseti`), P3 (`dogu_1895`), P5 (`islahat_1914`). Yedek: `guven.ermeni`, `asayis.van/erzurum` ve `kibris = kira` birlikte okunur.
2. **`bulgar_1876`** — "Bulgar ayaklanması nasıl söndü": `yok` · `kiyim` (tarihî) · `nizami` · `af`. Koyan P1, okuyan P2 (Doğu Rumeli 1885), P3–P4 (Makedonya, Rumeli hafızası). Yedek: `guven.bulgar` eşiği (−b sonrası < 30).
3. **`kumanda_93`** — "Harbi kim yönetti": `yok` · `yildiz` (tarihî) · `serdar` · `meclis`. Koyan P1, okuyan P2 (`istihbarat`, `ordu_reformu`), P3 (1897). Yedek: `subay` ve `kisi.redif_pasa.tutum`.

## 7. Kaynak uyarıları (iki yazara da)

- Tarih farkları: Tersane 19 Aralık (Hobart'ın editörü) / 23 Aralık (Akşin, Mantran); harp ilanı 19 / 24 Nisan; Meclis 19 / 20 Mart; tatil 13 / 14 Şubat; Bulgar ayaklanması nisan (Mantran) / mayıs başı (Akşin). Metin çoğunluk tarihini verir, kaynak satırı farkı anar.
- Mantran p. 642 "ertesi günü Süleyman Paşa da teslim olur" der; video dökümü onu Plevne'den sonra kumandada gösterir. Süleyman Paşa'nın teslim olduğu yazılmaz.
- Video dökümleri ikincildir; yalnız başka kaynakla desteklenen ya da "video dökümüne göre" diye anılan olguda kullanılır.
- Kasada Bulgar, Ermeni, Sırp ya da Rus murahhas gözünden kaynak yok. Karşı tarafın iddiası, onu aktaran yazarın tarafıyla verilir.
- Ölü sayıları: Bulgar 1876 (1.000 / 4.500 / 15.000), Kars yürüyüşü (2.000 → 317), Erzurum kafilesi (200 kadın ve çocuk), 93 Harbi sivilleri (400.000 ölü ve 1 milyon göçmen "tartışmalı"; Cox 700.000 Müslüman ve 300.000 Bulgar yerinden ayrıldı). Sonuç ekranı bunları sayar.
