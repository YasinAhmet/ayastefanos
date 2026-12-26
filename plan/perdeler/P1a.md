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

# P1a · 1873–1876 (C1, C2) — 24 olay, sürümlerle 30

Yazım notu: her olayda en az bir danışman kendi çıkarını savunur; "Maliye", "Harbiye" gibi kurum sesi yerine olabildiğince kişi konuşur. 1876 kıyımlarında ölü sayıları tarafıyla verilir, bastırma hiçbir seçenekte kazanç dili taşımaz.

### 1873-01 · butce_1873 · Dört kapı, bir kese  [zorunlu · saray · — · koşulsuz]
Durum: Yılın son istikrazı ancak iki kapıya yeter: saray, tezgâhtaki zırhlılar, redif tüfekleri, Rumeli hattı. Gerilim: Hobart gemi taksitini bırakmanın parayı denize atmak olduğunu söyler; Serasker "asker Rumeli'ye yayan gider" der; Galata bankeri yeni borç satmak ister, çünkü komisyonu ondandır.
Seçenekler:
1. Saray ve tezgâhlar bölüşsün **(tarihî)** → `donanma` +o, `kisi abdulaziz tutum` +; `borc` +o, `itibar` −k · okuyan: `iflas_1875`, `softalar`.
2. Redife tüfek ve talim → `ordu balkan_ordusu guc` +o, `ordu tuna_ordusu guc` +k, `subay` +k; `donanma` −k, saray küser (`mesruiyet` −k).
3. Rumeli rayına devlet payı → `rumeli_ikmal` +o, `kisi galata_bankeri tutum` +; ordu bir yıl bekler (`ordu tuna_ordusu moral` −k) · okuyan: `rumeli_hatti`, `sipka`.
4. Bu yıl yeni borç yok; dört kapı da kısılsın → `borc` −o, `kisi galata_bankeri tutum` −o, `kisi hobart tutum` −, `mesruiyet` −k · C1'in `iflas_sessiz` sürümünü açar.
Okur: — (açılış). Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 25]] borçların azı demiryoluna, çoğu saray lüksüne ve silaha; donanma tonilatoda Avrupa ikincisi; saraya resmen 1/14, gerçekte 1/7 denir · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 600]] aynı borç mektep, idare ve orduya da yaradı; 1855–75 arası on dört istikraz, faiz %4–9.

### 1873-04 · vatan_piyesi · Vatan yahut Silistre  [zorunlu · saray · — · koşulsuz]
Durum: Piyesten çıkan kalabalık sokakta gösteri yapıyor; padişaha değil "vatan"a sadakat fikri dolaşıyor. Gerilim: Zaptiye yasak ister (veliaht Murad'ın adı da bağırılıyor); Midhat, kalemi içeride tutmanın dışarı sürmekten güvenli olduğunu söyler.
Seçenekler:
1. Oyunu yasakla, Namık Kemal'i Magosa'ya sür **(tarihî)** → `kisi namik_kemal = surgun`, tutum −b; `mesruiyet` +k, `subay` +k (mektepte elden ele) · okuyan: `softalar`, `kanun_esasi`.
2. Oyunu kapat, yazarı Şûra-yı Devlet'te görevlendir → `kisi namik_kemal = gorevde`, tutum −k; `kisi midhat tutum` +k · okuyan: `kanun_genis`.
3. Oynasın; sokağı zaptiye tutsun → `kisi namik_kemal tutum` +o; `mesruiyet` −k, `itibar` +k, `guven rum` −k · okuyan: `softalar`, `iki_yol`.
Okur: —. Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 23]] sahneleme, sokak gösterileri, yasak ve Magosa · [[Avrupa ve Biz (İlber Ortaylı)#p. 105]] kalabalık "Allah Murad'ımızı versin" der; Ortaylı bunu 1875 kışına koyar, Akşin 1873'e. Ay tasarımdır; piyesin metni kanıt olarak kullanılmaz.

### 1873-06 · hidiv_fermani · Hıdiv'in fermanı  [evrak · saray · bitis 1873-10, ihmal 1 · koşulsuz]
Durum: İsmail Paşa hediyeleriyle geldi; kanun yapma, ticaret sözleşmesi ve dış borç izni istiyor. Gerilim: Valide Sultan dairesi hediyeden yana; Hariciye "borç izni Kahire'ye konsolos sokar" der; Serasker bir harpte Mısır'dan kaç tabur geleceğini sorar.
Seçenekler:
1. Fermanı istediği gibi ver **(tarihî)** → `hazine` +o, `kisi hidiv_ismail tutum` +o; `itibar` −k · sonuç: P2'de Mısır borcu.
2. Ver, ama dış borç Babıâli'nin iznine bağlansın → `kisi hidiv_ismail tutum` −k, `iliski FR` −k, `iliski IN` −k; `hazine` +k · P2'de Mısır iflası daha hafif başlar.
3. Ver; karşılığında harpte sefer kuvveti ve yıllık talim yazılsın → `kisi hidiv_ismail tutum` +k, `guney_ikmal` +k; hediye hazineye girmez · okuyan: `harp_akcesi` (Mısır tümeni seçeneği).
Okur: —. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 22]] hediyelerle alınan 1873 fermanı; borç izni Mısır'ı iflasın eşiğine götürdü · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 66]] 1877'de Mısır askeri Vidin'de iyi dövüştü. Üçüncü seçeneğin sözleşme biçimi tasarımdır.

### 1874-02 · anadolu_kitligi · Aç vilayetler  [zorunlu · saray · — · koşulsuz]
Durum: Ankara köylerinde insanlar açlıktan ölüyor; Konya'da sürüler ve develer kırılıyor. Gerilim: Maliye taksit gününü gösterir; Midhat ambarların açılmasını ister ve Tuna'daki memleket sandığını örnek verir; Serasker'in derdi devedir: doğuda cephane onların sırtında gider.
Seçenekler:
1. Öşür ve bakaya toplansın **(tarihî)** → `hazine` +o; `nufus turk` küçük kayıp `@anadolu olum`, `dogu_ikmal` −o, `mesruiyet` −k · Hersek'te aynı emir uygulanır (`hersek_isyani` metni).
2. Ambarları aç, öşrü bir yıl ertele → `hazine` −o, `borc` +k; `mesruiyet` +o, `ordu anadolu_ordusu moral` +k, kayıp yarıya iner · okuyan: `iflas_1875`, `harp_akcesi`.
3. Zahireyi Tuna'dan gemiyle, içeriye deve kiralayarak getir → `hazine` −k, `dogu_ikmal` +k, `rumeli_ikmal` −k; Rumeli köylüsü yükü çeker (`guven bulgar` −k) · okuyan: `hersek_isyani`, `erzurum_kisi`.
Okur: `butce_1873 = 4` ise ambar için para vardır (2'nin bedeli yarı). Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 25]] Ankara'da açlıktan ölümler, kıtlık iflası çabuklaştırdı · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 149]] 1874 Konya kıtlığında 2 milyondan çok koyun ve çok sayıda deve öldü · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 97]] ulaşım yüzünden bolluk olan yerden darlık olan yere tahıl taşınamıyordu. İnsan kaybı sayısı kaynakta yok: metinde sayı verilmez. 1. seçeneğin Ankara'ya uygulanması varsayımdır; bakayanın topluca istendiği bilgisi Hersek içindir (Mantran p. 633).

### 1874-05 · hobart_meselesi · İki bahriyenin adamı  [evrak · saray · bitis 1874-09, ihmal 1 · koşulsuz]
Durum: Londra, Hobart Paşa'yı subay listesinden sildi; o İstanbul'da kalıp İngiliz subaylarıyla talim kurmak istiyor. Gerilim: Hobart açık deniz ister; Tuna kumandanları nehir filosunu kendilerine bağlı sayar; Osmanlı zabitleri yabancının maaşına bakar.
Seçenekler:
1. İngiliz subayları gelsin, talimi Hobart yönetsin **(tarihî)** → `kisi hobart tutum` +o, `donanma` +k, `iliski IN` +k; `hazine` −k · okuyan: `donanmanin_isi`, `tersane_konferansi`.
2. Hobart'a Tuna filosunu ver: sığ gambot, torpido, mayın → `kisi hobart tutum` +k, `ordu tuna_ordusu ikmal` +k; açık deniz filosu küçülür (`donanma` −k) · okuyan: `tuna_gecisi` 3. seçeneği.
3. Teşekkür et, donanmayı Bahriye Mektebi'nin zabitlerine bırak → `kisi hobart = bosta`, `subay` +o; `donanma` −k, `iliski IN` −k · P2 `donanma_hal` için yerli kadro.
Okur: `butce_1873 = 4` ise Hobart kırgın başlar. Kaynak: [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 15]] Yunan şikâyetleriyle 1874'te silindi; Woods, Morris, Conelly onun aracılığıyla geldi · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 164]] 1877'de Tuna'daki kumandanlar önerilerini dinlemedi. Yalnız kendi anlatısıdır; metin bunu belirtsin.

### 1874-07 · rumeli_hatti · Sarayın bahçesinden geçen tren  [zorunlu · saray · — · koşulsuz]
Durum: Hat İstanbul'dan Sofya'ya açılıyor; Yeşilköy artık bir istasyon. Gerilim: şirket kendi tarifesini ister; Serasker harpte vagonlara el koyma hakkını; Galata bankeri imtiyaza dokunulursa kimsenin bir daha ray döşemeyeceğini söyler.
Seçenekler:
1. İşletme şirketin, tarife şirketin **(tarihî)** → `hazine` +k, `kisi galata_bankeri tutum` +k; `rumeli_ikmal` +k.
2. Şartnameye askerî madde: seferberlikte hat ordunundur, istasyonlara ambar → `rumeli_ikmal` +b, `hazine` −o, `kisi galata_bankeri tutum` −k · okuyan: `sipka`, `plevne_yolu`, `rumeli_muhacirleri`.
3. Hattı kıtlık vilayetlerinin tahılına bağla: indirimli zahire tarifesi → `rumeli_ikmal` +k, `mesruiyet` +k, `guven bulgar` +k; şirkete sübvansiyon (`hazine` −k, `borc` +k) · okuyan: `rumeli_muhacirleri`.
Okur: `butce_1873 = 3` ise 2'nin bedeli yarı. Kaynak: [[Değişen İstanbul (Zeynep Çelik)#p. 147]] 1874 açılışı, Dedeağaç kolu, Hirsch'in şirketi, 1875'te Yeşilköy istasyonu · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 100]] 1875'te Anadolu'da yalnız 180 km kadar ray; Rumeli için metin 1.300, tablo 1.132,5 km verir. Askerî madde ve zahire tarifesi tasarımdır.

### 1875-02 · dalgali_borc · Gelirin beşte dördü  [zorunlu · saray · — · koşulsuz]
Durum: Taksit ve faiz gelirin çoğunu yutuyor; üstüne Galata'ya kısa vadeli dalgalı borç var. Gerilim: banker "üç ay daha" der; Osmanlı Bankası bütçeyi görmeden para vermez; Mahmud Nedim hesabı padişaha söylemekten kaçar.
Seçenekler:
1. Galata'dan üç aylık yenile **(tarihî)** → `hazine` +o, `borc` +o, `kisi galata_bankeri tutum` +k · C1 en sert biçimde gelir.
2. Osmanlı Bankası'na bütçe defterini aç, dalgalı borcu uzun vadeye çevir → `borc` −o, `iliski FR` +k, `iliski IN` +k; `mesruiyet` −k, `kisi mahmud_nedim tutum` −o · C1'in `iflas_anlasma` sürümünü açar.
3. Mahmud Nedim'e hesabı yazdır, sadaret mührünü al → `kisi mahmud_nedim = bosta`; `itibar` +k, `kisi midhat tutum` +k; bankerler vadeyi kısar (`hazine` −o) · okuyan: `softalar` (Rusçu sadrazam yok, kalabalık başka hedef arar).
Okur: `butce_1873`, `anadolu_kitligi` (rakamların büyüklüğü). Kaynak: [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 36]] 1874'te ödenecek borç gelirin %80'i; 1875'te 25 milyonluk bütçeye 13 milyon taksit ve faiz, ayrıca 17 milyon dalgalı borç · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 347]] 1875/76 bütçesinde borç gelirin %62,7'si (hesap yöntemi farklı; ikisi de tarafıyla verilir).

### 1875-07 · hersek_isyani · Tahsildarın yolu  [zorunlu · saray · — · koşulsuz]
Durum: Kötü hasattan sonra bütün bakaya istenince Hersek köylüsü ayaklandı; Karadağ'dan ve Avusturya'dan silah geliyor, iki yanda da kıyımlar var. Gerilim: Ahmed Muhtar Paşa tabur ister; Bosna ağaları tek kuruş vergi indirimine karşıdır; Hariciye Viyana'nın hem kışkırttığını hem arabulucu olmak istediğini söyler.
Seçenekler:
1. Taburları gönder **(tarihî)** → `ordu balkan_ordusu guc` −o, `kisi ahmed_muhtar tutum` +k, `asayis bosna` +k; `iliski AV` −k, `itibar` −k · okuyan: `bulgar_ayaklanmasi` (nizamiye Hersek'te bağlı).
2. Tahsildarı geri çek, bakayayı sil → `asayis bosna` +o, `hazine` −o; Karadağ çeteleri kalır (`iliski SR` −k), ordu dağılmaz (`balkan_ordusu` güç korunur) · okuyan: `andrassy_notasi`.
3. Köylüye toprağı satın alma hakkı tanı → `asayis bosna` +k; ağalar küser (`mesruiyet` −o), `iliski AV` +k · Andrássy'nin en ağır maddesini önceden boşaltır; okuyan: `andrassy_notasi`, `berlin_kongresi`.
4. Viyana'dan sınırı kapatmasını iste → `iliski AV` +o, silah akışı azalır (`asayis bosna` +k); karşılığı 1878'de istenir · okuyan: `berlin_kongresi`, `berlin_teslimleri`.
Okur: `anadolu_kitligi = 1` ise emir aynı emirdir; `= 3` ise Rumeli zahiresi alınmıştır. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 633]] 1874 hasadı, tahsildarlar, iki yanlı kıyımlar, dışarıdan silah · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 25]] Akşin isyanı Avusturya'nın kışkırttığını yazar. İki açıklama da metinde adıyla dursun.

### 1875-10 · iflas_1875 · Tenzil-i Faiz  [zorunlu · saray · **C1**, yuva `iflas_1875` · 3 sürüm]
Durum: Borcun faizi ödenemiyor; Londra ve Paris'te binlerce küçük tasarruf sahibi kupon gününü bekliyor. Gerilim: Mahmud Nedim yarıya indirip ilan etmek ister; Osmanlı Bankası önce alacaklıyla oturmayı; Valide Sultan saray tahsisatına dokunulmamasını.
Seçenekler:
1. Beş yıl faizin yarısı, kalanına %5 tahvil; ilan et **(tarihî)** → `olgu iflas = tek_tarafli`, `hazine` +o; `itibar` −b, `iliski IN` −o, `iliski FR` −o; `sira tahvil_sahipleri +4ay`.
2. Alacaklı temsilcisini çağır, geliri birlikte bölüş → `olgu iflas = anlasmali`, `hazine` +k; `itibar` −k, `mesruiyet` −o (kapitülasyon korkusu); `sira tahvil_sahipleri +4ay`.
3. Faizi kıs, ama önce saray ve tezgâhları kapat → `olgu iflas = ic_kesinti`, `donanma` −o, `kisi abdulaziz tutum` −o, `kisi hobart tutum` −k; `itibar` −k, `hazine` +o · okuyan: `softalar`, `hal_1876`; `sira tahvil_sahipleri +4ay`.
Okur: `butce_1873`, `dalgali_borc`, `anadolu_kitligi` (sürüm ve gerekçe). Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 25]] 6 Ekim 1875; tasarruf sahiplerinin geliri %50 düştü, Avrupa kamuoyu "adam olmaya çalışan" devletten "barbarlığın simgesi"ne geçti · [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 37]] 1875'te yarısı, ertesi yıl tamamı durduruldu; sonunda 1881 kararnamesi.

### 1875-12 · andrassy_notasi · Üç imparatorun kâğıdı  [zorunlu · saray · — · koşulsuz]
Durum: Nota: iltizam kalksın, ayin serbest olsun, karma meclisler kurulsun, köylü toprağı satın alabilsin. Gerilim: Ahmed Muhtar kış bitmeden dağları almak ister; Midhat ıslahatın elçiyle değil fermanla gelmesini; ağalar maddelerin hiçbirini.
Seçenekler:
1. Islahatı vaat et, sahada bastırmayı sürdür **(tarihî)** → `ordu balkan_ordusu guc` −k, `asayis bosna` +k; `itibar` −k, `iliski AV` −k · sığınmacılar Karadağ, Sırbistan ve Avusturya'ya akar: okuyan `sirp_harbi`.
2. Vaadi gerçekten uygula: karma meclis ve Müslüman-Hristiyan jandarma → `asayis bosna` +o, `iliski AV` +o, `guven bulgar` +k; `hazine` −o, `mesruiyet` −k · okuyan: `bulgar_ayaklanmasi`, `tersane_konferansi`.
3. Notayı geri çevir, bütün vilayetler için kendi fermanını yayımla → `kisi midhat tutum` +o, `mesruiyet` +k; `iliski AV` −o, `iliski RU` −k, devletler denetim ister · okuyan: `kanun_genis`, `tersane_konferansi`.
Okur: `hersek_isyani = 3` ise nota zayıflar (2'nin bedeli yarı); `= 2` ise bastıracak isyan küçülmüştür. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 633]] 30 Kasım notası ve maddeleri · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 634]] 13 Şubat 1876 vaadi; Ahmed Muhtar'ın temizliği, binlerce sığınmacı.

### 1876-02 · tahvil_sahipleri · Kupon kuyruğu  [tepki · saray · — · yalnız `sira`]
Durum: Alacaklı komiteleri elçileri sıkıştırıyor; hazine ikinci taksiti de bulamıyor. Gerilim: Londra elçisi temsilci kabulünü önerir; Mahmud Nedim (ya da halefi) susmayı; Galata bankeri tuz ve damgayı kendine rehin ister.
Seçenekler:
1. Bu yıl ödemeyi bütünüyle durdur **(tarihî)** → `hazine` +o; `iliski IN` −o, `iliski FR` −k; `eger (iflas = anlasmali): olgu iflas = tek_tarafli` · okuyan: `gladstone_risalesi`.
2. Tuz, damga ve bir vilayetin ipek öşrünü Osmanlı memurunun eliyle karşılık göster → `borc` −k, `iliski FR` +k, `iliski IN` +k; `hazine` −o; `eger (iflas = tek_tarafli): olgu iflas = anlasmali` · P2 `borc_idare = yerli` kapısı.
3. Karşılığı Galata'ya ver, içeride öde → `kisi galata_bankeri tutum` +b, `hazine` +k; `mesruiyet` −k · P2'de ilk kapıyı Galata çalar.
Okur: `iflas` değeri. Kaynak: [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 37]] ertesi yıl tam durdurma, sert tepki; 1881'de tuz, tütün, pul, müskirat ve ipek öşrü devredildi · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 47]] borcun büyük kısmı saray ve gösterişe gitti. 2 ve 3 tasarımdır; dayanağı 1881'de gerçekten devredilen gelirlerdir.

### 1876-04 · bulgar_ayaklanmasi · Filibe ve Pazarcık  [zorunlu · saray · — · koşulsuz]
Durum: Ayaklanma Müslüman köylerinde ölümlerle başladı; yakındaki kuvvet Çerkes çeteleri ve başıbozuk. Gerilim: Edirne valisi hız ister; Midhat, Tuna'yı tanıyan biri olarak, çetenin girdiği köyün bir daha devletin olmayacağını söyler; Serasker nizamiyenin Hersek'te olduğunu.
Seçenekler:
1. Çeteleri ve başıbozuğu sal **(tarihî)** → `asayis dogu_rumeli` +k; `guven bulgar` −b, `itibar` −b, `iliski IN` −o; `nufus bulgar` ve `nufus turk` ölümleri (aşağıdaki tarafların alt sınırı) `@dogu_rumeli olum` · okuyan: `gladstone_risalesi`, `tersane_konferansi`, `berlin_kongresi`.
2. Çeteyi durdur; yalnız nizamiye, trenle → `ordu balkan_ordusu guc` −o, `rumeli_ikmal` −k, `asayis dogu_rumeli` −k; `guven bulgar` −k; ölü sayısı azalır ama yok olmaz.
3. Af ve Midhat Paşa: silah bırakan köye dokunulmasın → `kisi midhat tutum` +o, `guven bulgar` +o; `asayis dogu_rumeli` −o, Müslüman köyleri himayesizlikten yakınır (`mesruiyet` −o) · okuyan: `softalar`, `tersane_konferansi`.
Okur: `hersek_isyani` ve `andrassy_notasi` (nizamiyenin yeri; 2'nin bedeli), `rumeli_hatti = 2` (2. seçenekte tren hazır). Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 26]] Türk kaynakları 1.000 Türk'e karşı 4.500 Bulgar, Batılılar 15.000 Bulgar ölüsü der · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 634]] nisan; Çerkes çeteleri ve başıbozuk; Avrupa'da kıyım, Türkiye'de Müslüman kurbanlar konuşuluyor · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 573]] Midhat'ın Tuna valiliği. Kasada Bulgar yazarlı kaynak yok; metin bunu söylesin. 3. seçenek tasarımdır.

### 1876-05 · softalar · Medreseler meydanda  [zorunlu · saray · C2 kapısı · koşulsuz]
Durum: 11 Mayıs'ta softalar Babıâli'ye yürüdü; Şeyhülislam Hasan Fehmi ile Mahmud Nedim'in azlini istiyorlar. Gerilim: padişah direnmek ister; Hüseyin Avni askerin softaya ateş etmeyeceğini söyler; Midhat bu kalabalığın bir anayasa için de yürüyebileceğini düşünür.
Seçenekler:
1. Önce yalnız Şeyhülislamı ver, ertesi gün sadrazamı da **(tarihî)** → `kisi mahmud_nedim = bosta`, `kisi huseyin_avni = gorevde`, `kisi midhat = gorevde`; `mesruiyet` −o, `kisi huseyin_avni tutum` −o · → `hal_1876`.
2. İkisini de azlet ve Midhat'a meclis sözü ver → `kisi midhat tutum` +b, `kisi mahmud_nedim = bosta`; `kisi huseyin_avni tutum` −k; saray kırgın (`mesruiyet` −k) · → `hal_feragat`.
3. Medreseleri kuşat, elebaşıları sür → `kisi huseyin_avni tutum` −b, `subay` −k; `mesruiyet` −b, `itibar` +k · → `hal_direnis`.
Okur: `dalgali_borc = 3` ise Mahmud Nedim zaten gitmiştir, hedef yalnız Şeyhülislam ve yeni sadrazamdır; `vatan_piyesi` (1 ise kalabalık sürgünü sayar, 3 ise Namık Kemal'in kalemi onların yanındadır); KAN. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 635]] 11–12 Mayıs, önce Şeyhülislam sonra sadrazam; Rüştü kabinesi, padişahın "Halk size sahip olmayı istediği için bu makamdasınız" sözü · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 636]] Midhat, Abdülaziz'den anayasa koparabileceğini umarak hal'de duraksadı (2'nin dayanağı).

### 1876-05 · hal_1876 · Dolmabahçe'nin iki kapısı  [zorunlu · saray · **C2**, yuva `hal` · 3 sürüm]
Durum: 30 Mayıs sabahı saray karadan taburlarla, denizden donanmayla kesildi; fetva hazır. Abdülaziz iner; soru nasıl ve nereye. Gerilim: Hüseyin Avni öç korkusuyla sıkı gözetim ister; Midhat kan dökülmemesini; Valide Sultan oğlunun yanından ayrılmamayı.
Seçenekler:
1. Fetvaya boyun eğ, Feriye'ye git **(tarihî)** → `kisi abdulaziz = surgun`, `mesruiyet` −k; `sira feriye +1ay`.
2. Topkapı'da, annen ve kendi muhafızınla kalmayı şart koş → `kisi abdulaziz = surgun`, `kisi huseyin_avni tutum` −o; `sira feriye +1ay` (o olayda 2. seçenek ucuzlar).
3. Muhafız taburlarına haber sal → `ordu tuna_ordusu moral` −k, `kisi huseyin_avni tutum` −b, `mesruiyet` −o; taburlar gelmez; `sira feriye +1ay`.
Okur: `iflas` (ic_kesinti ise fetvada iflas gerekçesi zayıf: `mesruiyet` kaybı yok), `butce_1873 = 1` ("kuşatan gemiler sizin geminiz"), `softalar`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 636]] kuşatma (29 Mayıs der), fetva, Murad'ın biati · [[Enver (Murat Bardakçı)#p. 60]] darbeye Hüseyin Avni önderlik etti; Topkapı, sonra Feriye · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 141]] rivayet: pencereden kendisine çevrili topları görüp annesine yarattığı gücü gösterir (rivayet diye verilir).

### 1876-06 · feriye · Makas  [tepki · saray (nazırlar) · — · yalnız `sira`]
Durum: Abdülaziz 4 Haziran'da bilekleri kesik ölü bulundu. Nazırlar bir şey ilan etmek zorunda. Gerilim: Hüseyin Avni dosyanın o gün kapanmasını ister; Midhat hekimlerin açıkça rapor vermesini; saraylılar "cinayet" diye fısıldar.
Seçenekler:
1. Hekim raporuyla intihar ilan et, kapat **(tarihî)** → `kisi abdulaziz = oldu`; `mesruiyet` −k; `sira cerkes_hasan +1ay` · P2: dosya beş yıl sonra Midhat'a karşı açılabilir.
2. Yabancı hekimlerin de bulunduğu açık tahkikat → `kisi abdulaziz = oldu`, `kisi midhat tutum` +k, `kisi huseyin_avni tutum` −o, `itibar` +k; `sira cerkes_hasan +1ay` · P2: davanın delili zayıflar (`kisi.midhat.tutum` ve tahkikat izi okunur).
3. Nöbetçileri ve saray kapısını sorguya çek → `kisi abdulaziz = oldu`, `kisi huseyin_avni = bosta`, `mesruiyet` +k; ordu huzursuz (`ordu tuna_ordusu moral` −o) · Çerkes Hasan'ın öfkesi hedefsiz kalır, `cerkes_hasan` gelmez.
Okur: `hal_1876` seçimi (2 ise muhafız tanıklığı vardır, 2. seçeneğin bedeli yarı). Kaynak: [[Enver (Murat Bardakçı)#p. 60]] 4 Haziran; Bardakçı iki bileğin birden makasla kesilemeyeceğini söyleyip cinayet der · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 26]] Akşin intihar der · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 29]] Midhat 1880'lerde bu ölümden suçlanıp Taif'te boğuldu. Üç anlatı yan yana durur; oyun hüküm vermez.

### 1876-06 · iki_yol · Meclis mi, kukla padişah mı  [zorunlu · saray (nazırlar) · — · koşulsuz]
Durum: Murad'ın sinirleri bozuluyor; yetkinin kimde kalacağı kabinede tartışılıyor. Gerilim: Midhat seçilmiş meclis ister, sarayın israfını o durdurur; Hüseyin Avni padişahı imzaya indirip yetkiyi kabineye almak ister; Rüştü Paşa beklemeyi.
Seçenekler:
1. Yetki kabinede kalsın **(tarihî)** → `kisi huseyin_avni tutum` +o, `kisi midhat tutum` −k; `ordu tuna_ordusu moral` +k, `mesruiyet` −k · okuyan: `culus`.
2. Seçim nizamnamesini şimdiden yazdır → `kisi midhat tutum` +o, `itibar` +k; `kisi huseyin_avni tutum` −o; `kisi namik_kemal = gorevde` · okuyan: `kanun_esasi`, `meclis_acilisi`.
3. Murad'ı bekle, büyük kararı dondur → `kisi murad_v tutum` +o, `mesruiyet` +k; Rumeli kararsız kalır (`asayis bosna` −k, `asayis dogu_rumeli` −k) · okuyan: `ciragan_baskini` (Murad'a bağlı bir çevre oluşur).
Okur: `softalar`, `hal_feragat` (Abdülaziz sağsa kabine daha temkinli). Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 26]] iki görüş; hükümet önce Hüseyin Avni'ninkini benimsedi · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 636]] Murad liberal, aşırı sinirli.

### 1876-06 · cerkes_hasan · Bayezid'deki konak  [tepki · saray (nazırlar) · — · yalnız `sira`]
Durum: Yüzbaşı Çerkes Hasan toplantıyı bastı; Serasker Hüseyin Avni ve Hariciye Nazırı Râşid Paşa öldü. Harp kapıda, ordu başsız. Gerilim: saray Redif Paşa'yı ister, çünkü sözden çıkmaz; mektepliler Süleyman Paşa'yı; Midhat seraskerin kabineye değil anayasaya bağlı olmasını.
Seçenekler:
1. Seraskerlik Redif Paşa'ya **(tarihî)** → `kisi huseyin_avni = oldu`, `kisi redif_pasa = gorevde`; `subay` −k, `mesruiyet` +k · okuyan: `harp_93` (Yıldız kumandası ağırlaşır).
2. Süleyman Paşa'ya → `kisi huseyin_avni = oldu`, `kisi suleyman_pasa tutum` +o, `subay` +o; alaylı paşalar küser (`ordu tuna_ordusu moral` −k) · okuyan: `sipka`, `plevne_sonu`.
3. Ahmed Muhtar Paşa'yı Hersek'ten çağır → `kisi huseyin_avni = oldu`, `kisi ahmed_muhtar tutum` +o; `ordu anadolu_ordusu guc` +k, Hersek kumandansız (`asayis bosna` −o) · okuyan: `kars_1877`.
Okur: `feriye` (1–2). Kaynak: [[Enver (Murat Bardakçı)#p. 61]] 15 Haziran, Midhat'ın konağı; iki gün sonra idam; Murad'ın hali kötüleşti · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 18]] harpte serasker, alaylı Redif Paşa'ydı. Atama ayı ve öteki adaylar tasarımdır.

### 1876-07 · sirp_harbi · İki prens harp ilan ediyor  [zorunlu · saray (nazırlar) · — · koşulsuz]
Durum: Sırbistan ve Karadağ 2 Temmuz'da harp açtı; Sırp ordusunun başında Rus Çernayev. Gerilim: Osman Paşa Zayçar'dan vurmak ister; Karadağ hattındakiler takviye; Maliye harbi üç aydan uzun besleyemez.
Seçenekler:
1. Asıl yığınak Sırp cephesine **(tarihî)** → `ordu garp guc` +k, `ordu garp moral` +o, `kisi osman_pasa tutum` +o; `hazine` −o · Aleksinaç zaferi; okuyan: `ignatiyev_ultimatomu`, `plevne_karari`.
2. Önce Karadağ: deniz yolunu ve Hersek'i kapat → `asayis bosna` +o, `ordu balkan_ordusu guc` +o; `garp` zaferi küçülür (moral +k) · okuyan: `donanmanin_isi` (Arnavutluk'taki ordu serbesttir).
3. Savunmada kal, sınırı tut, Sırbistan'ı saldırgan diye devletlere götür → `itibar` +o, hazine korunur; `ordu garp moral` −k, `mesruiyet` −k · okuyan: `tersane_konferansi`.
Okur: `andrassy_notasi = 1` (sığınmacılar Sırp propagandasında), `cerkes_hasan` (serasker). Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 637]] 26 Mayıs bağlaşması, 2 Temmuz ilanı · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 638]] Çernayev, ağustos sonunda Osman Paşa'nın Aleksinaç zaferi · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 54]] Rus gönüllüleri olmasa Sırp direnci çok önce kırılırdı. Video dökümü ilanı 30 Temmuz'a koyar.

### 1876-08 · culus · Paşaların şartı  [zorunlu · saray · **C2** · koşulsuz]
Durum: Murad cuma selamlığına çıkamıyor; paşalar gizlice veliaht Abdülhamid'e geldi. Tahtın fiyatı Kanun-ı Esasi. Gerilim: Midhat söz ister; saray çevresi "vekâleten" kabulün ileride tahtı sallayacağını; Galata bankeri yalnız istikrar.
Seçenekler:
1. Sözü ver: anayasa ilan edilecek **(tarihî)** → `olgu taht = hamid`, `kisi murad_v = surgun`, `kisi midhat = gorevde`, `kisi midhat tutum` +k; `mesruiyet` +o · → `kanun_esasi`.
2. Sözü yazıya dök, taslak encümenine Namık Kemal'i de al → `olgu taht = hamid`, `kisi murad_v = surgun`, `kisi midhat tutum` +b, `kisi namik_kemal = gorevde`; `itibar` +k, saray yetkisi daralır (`mesruiyet` +k) · → `kanun_genis`.
3. Tahtı şartsız iste → `olgu taht = hamid`, `kisi murad_v = surgun`, `kisi midhat tutum` −b, `mesruiyet` −k; ordu ve saray kadrosu bağlanır (`kisi redif_pasa tutum` +o) · → `kanun_saray`.
Okur: `iki_yol` (1 ve Hüseyin Avni yaşıyorsa 3. seçeneğin bedeli artar; 2 ise taslak hazırdır), `vatan_piyesi` (2. seçenek metni). Kaynak: [[Enver (Murat Bardakçı)#p. 61]] gizli görüşmeler, 31 Ağustos; vekâlet ve taahhütname yalnız **söylentidir** · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 26]] veliaht Midhat'a meşrutiyet sözü verdi · [[Türkiye'de Hükümetler (İhsan Güneş)#p. 36]] Yeni Osmanlıların şartı.

### 1876-09 · gladstone_risalesi · Altmış dört sayfa  [evrak · saray · bitis 1876-11, ihmal 3 · KAN]
Durum: Gladstone'un risalesi Londra'da elden ele; tahvil sahiplerinin öfkesi Bulgar haberleriyle birleşti. Gerilim: Hobart gazetecileri köylere götürmek ister; Midhat çete reislerinin yargılanmasını; Çerkes ve başıbozuk reisleri devletin kendilerini satmasından korkar.
Seçenekler:
1. Gazetecileri kabul et, Müslüman köylerini de göster **(tarihî)** → `kisi hobart tutum` +k, `iliski IN` +k; `itibar` +k, `guven bulgar` −k.
2. Karma tahkik heyeti, çete reislerine açık mahkeme → `guven bulgar` +o, `itibar` +o, `iliski IN` +o; `asayis dogu_rumeli` −k, `mesruiyet` −o · okuyan: `tersane_konferansi`, `rumeli_muhacirleri`.
3. Cevap verme → `mesruiyet` +k; `iliski IN` −o · Salisbury önyargıyla gelir (`kisi salisbury tutum` −o).
Okur: `tahvil_sahipleri = 1` (öfkenin parası), `hobart_meselesi` (Hobart yoksa 1'in ağırlığı yarı). KAN değilse yerine `haber` akar: "Londra'da risale yazılmadı; Gladstone tahvilden konuşuyor" (tasarım). Kaynak: [[Neden Biz (Video transcript)#loc. 11]] 5 Eylül 1876, 64 sayfa · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 26]] Gladstone tahvil öfkesinden yararlandı · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 16]] Abdülhamid Hobart eliyle mektup yayımlattı, gazetecileri kabul etti (Hobart'ın editörü bunu harp yıllarına koyar; burada öne alınmıştır).

### 1876-10 · ramazan_komplosu · Duvardaki ilanlar  [evrak · saray · bitis 1876-12, ihmal 1 · koşulsuz]
Durum: Ramazanda yüksek ulemadan bir çevre anayasaya ve Midhat'a karşı hutbe ve ilanla halkı kışkırtıyor. Gerilim: Midhat sürgün ister; padişah bu çevreyi yarın kendine siper olarak da görür; Şeyhülislam makamı ulemanın cezalandırılmasından utanır.
Seçenekler:
1. Elebaşıları taşraya sür **(tarihî)** → `kisi midhat tutum` +k, `mesruiyet` −k · mayısta kabineyi getiren meydan bu kez sustu.
2. Hükmü açık bir meşveret meclisine bırak → `mesruiyet` +o, `kisi midhat tutum` +o, `itibar` +k; ilan ay kaybeder (`kisi ignatiyev tutum` −k) · okuyan: `kanun_esasi` (2. seçenek ucuzlar), `meclis_acilisi`.
3. Komployu sessizce koz yap: listeyi sakla → `kisi midhat tutum` −o, `kisi redif_pasa tutum` +k; `mesruiyet` +k · okuyan: `midhat_azli` (azil gerekçesi hazır), `ciragan_baskini`.
Okur: `softalar` (aynı medreseler). Kaynak: [[İstanbul'da Ramazan (François Georgeon)#p. 119]] 20 Eylül–19 Ekim; anayasa ve Sırp mütarekesi söylentileri, liberallere ve Midhat'a karşı komplo, sürgünler; hükümdarlığın ilk komplosu · [[İstanbul'da Ramazan (François Georgeon)#p. 58]] o yıl dinî heyecan iki katına çıktı.

### 1876-10 · ignatiyev_ultimatomu · Kırk sekiz saat  [zorunlu · saray · — · koşulsuz]
Durum: Belgrad yolu açıkken Rus elçisi kırk sekiz saatte mütareke istedi. Gerilim: Osman Paşa durursa zaferin eriyeceğini söyler; Maliye seferberliğin her gününü sayar; Hariciye Rusya'nın kışın yürüyemeyeceğini.
Seçenekler:
1. Kabul et, taburları terhis et **(tarihî)** → `hazine` +o, `iliski RU` +k; `ordu garp guc` −k, `ordu tuna_ordusu guc` −o · C3'te eksik kadro.
2. Mütareke imzala, seferberliği bozma → ordular güçlerini korur, `ordu tuna_ordusu ikmal` +k; `hazine` −b, `borc` +k · C3'te `harp_93_hazir` yolu.
3. Reddet, Belgrad'a gir ve barışı orada yaz → `ordu garp moral` +b, `iliski SR` −b, `iliski RU` −b, `iliski AV` −o; `ordu garp guc` −k · Sırbistan 1877'de Rusya'nın yanına giremez (`plevne_sonu` ve `edirne_mutarekesi` okur), Tersane sertleşir; C3'te `harp_93_hazir` yolu.
Okur: `sirp_harbi` (1 değilse 3. seçeneğin bedeli artar). Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 638]] 31 Ekim ültimatomu; kasım başında terhis · [[Mahşerin İki Gemisi - Part I (Video transcript)#loc. 17]] video kabulü "büyük bir hata" sayar (ikincil) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 642]] Sırbistan ve Karadağ 1877 sonunda yeniden harbe girdi.

### 1876-12 · kanun_esasi · Yüz bir pare  [zorunlu · saray · **C2**, yuva `kanun` · 3 sürüm]
Durum: Tersane'de murahhaslar toplanırken Midhat'ın metni imza bekliyor. Meclis bütçeyi oylayacak; padişah atar, azleder, fesheder; 113. madde sakıncalı gördüğünü sürer. Gerilim: Midhat topların bugün atılmasını ister, madde tartışmasını yarına bırakır; saray 113'ü şart koşar; Namık Kemal (görevdeyse) o maddeyle yapılan anayasanın sürgün kâğıdı olduğunu söyler.
Seçenekler:
1. 113. maddesiyle ilan et **(tarihî)** → `itibar` +k, `mesruiyet` +o, `kisi redif_pasa tutum` +k; padişahın sürgün yetkisi sürer · okuyan: `midhat_azli`.
2. 113'ü çıkar, geri kalanı ilan et → M113YOK; `kisi midhat tutum` +o, `itibar` +o; saray gücü daralır (`mesruiyet` +k, `kisi redif_pasa tutum` −k) · okuyan: `midhat_azli`, `meclis_tatili`, `ciragan_baskini`.
3. Seçimi ilan et, metni Meclis'in onayına bırak → `mesrutiyet` ileride `acik` olur, `kisi midhat tutum` −k, `mesruiyet` +o; Tersane'ye kalkan yetişmez (`itibar` −k) · okuyan: `tersane_konferansi`, `meclis_tatili` (metni kendi yazan meclis kolay dağılmaz).
Okur: `culus`, `ramazan_komplosu`, `iki_yol`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 639]] metnin dengesi ve toplar · [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 254]] 113. madde ve Midhat'ın onunla sürülmesi · [[Osmanlı'da Milletler ve Diplomasi (İlber Ortaylı)#loc. 112]] Rus diplomatı: "bizi parlamentosuz son Avrupa devleti olarak bırakma gayretini pahalıya ödeyecekler".

### 1876-12 · tersane_konferansi · "Gündeme geçelim"  [zorunlu · saray · — · koşulsuz]
Durum: Murahhaslar anayasayı çocuk oyuncağı saydı; Bosna-Hersek'e ve iki Bulgar eyaletine özerklik, uluslararası denetim istiyorlar. Gerilim: Midhat her maddeye "Kanun-ı Esasi'de var" cevabını savunur; Saffet Paşa elçiler giderse harp geleceğini; Hobart Londra'nın son bir kez yoklanmasını.
Seçenekler:
1. Reddet **(tarihî)** → `mesruiyet` +o; `iliski RU` −o, `iliski IN` −k; `kisi midhat tutum` +k · okuyan: `midhat_azli` (başarısızlığın yükü), `londra_protokolu`.
2. Hobart'ı Salisbury'ye gönder, denetimi Osmanlı-İngiliz komisyonuna çevir → `iliski IN` +o, `kisi hobart tutum` +k; `iliski RU` −k, `mesruiyet` −k; plan yine düşer · okuyan: `harp_akcesi`, `kibris_sozlesmesi`.
3. Bosna için evet, Bulgar eyaletleri için hayır → `iliski AV` +o, `asayis bosna` +k; `iliski RU` −o, `guven bulgar` −k · okuyan: `berlin_kongresi`, `berlin_teslimleri`.
4. Planı geçici olarak kabul et, denetçiler gelsin → `itibar` +o, `iliski IN` +o, `guven bulgar` +o; `mesruiyet` −b, `ordu tuna_ordusu moral` −k · C3'te `harp_93_yalniz` yolu.
Okur: KAN (yoksa 2 ve 3 ucuz), `gladstone_risalesi`, `andrassy_notasi = 2` (uygulanmış ıslahat örnektir), `kanun_esasi` sürümü, `ignatiyev_ultimatomu = 3`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 640]] her istek aynı cevaba çarptı; 20 Ocak 1877'de dağıldı · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 16]] Hobart'ın girişimine Salisbury ve Elliot olumlu cevap vermedi · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 228]] iki eyalet planı · [[The Armenian File (Kâmuran Gürün)#p. 120]] Patrik Nerses konferanstan önce Elliot'a aynı ayrıcalıkları istedi (Türk yazar, İngiliz raporu).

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
