# Perde 4 · 1908 Temmuz – 1913 Eylül · yazar brifi

Üç paket: **P4a** 1908 Temmuz–1910 (24 olay) · **P4b** 1911–1912 Eylül (22) · **P4c** 1912 Ekim–1913 Eylül (24). Her paket tek başına okunabilir; ama önce §0–§2 ile §4'ü okuyun. Kaynak notundaki olgu, verilen sayfada görülmüştür; "tasarım" yazan yerde kasada karşılığı yoktur, tarihî gerçek gibi yazmayın.

## 0. Ortak kimlikler ve kurallar

- **Ordular** (Ordular.md başka id verirse karşılığını kullanın): `o1` İstanbul · `o2` Edirne–Trakya (1912'de Şark Ordusu) · `o3` Selanik–Manastır (1912'de Garp Ordusu) · `o4` Erzincan · `o_trablus` Trablus–Bingazi garnizonu ve gönüllüler.
- **Harpler:** `trablus` (cephe `trablus`), `balkan` (cepheler `trakya`, `makedonya`). **Barışlar:** `usi`, `londra`.
- **Hat okuması** (yüksek = iyi; Harpler.md'deki duraklara uyarlayın): `trakya` 0 İstanbul · 1 Çatalca · 2 Çorlu–Lüleburgaz · 3 Edirne–Kırkkilise · 4 sınır. `makedonya` 0 Arnavut dağları · 1 Manastır · 2 Selanik–Üsküp · 3 Kumanova · 4 sınır. `trablus` 0 çöl · 1 vahalar · 2 kıyı ardındaki tepeler · 3 kıyı.
- **Kişiler:** `abdulhamid mehmed_resad kamil talat enver niyazi mahmud_sevket huseyin_hilmi ibrahim_hakki said_pasa tevfik_pasa ahmed_muhtar mahmud_muhtar nazim_pasa ahmed_izzet cemal cavid mustafa_kemal rauf goltz said_halim salih_pasa maliye_nazir bahriye_nazir` eskiden var. Kisiler.md'ye eklenecekler: `sabahaddin ahmed_riza huseyin_cahid ismail_kemal serif_huseyin ali_haydar imam_yahya sadik_bey damat_ferid semsi_pasa sukru_pasa abdullah_pasa tahsin_pasa noradunkyan zahravi hochwachter fethi suleyman_askeri`.
- **`sec.x = n`** yalnız bu perdede geçerlidir; seçenek numaraları bağlayıcıdır, sıralarını değiştirmeyin. Sonraki perdeye geçecek her şey olgu, kişi, il, ordu ya da ilişkiyle taşınır.
- **Koltuk:** `cemiyet`'te anlatıcı Talat'a, `ahrar`'da Kâmil ya da Ahmed Muhtar Paşa'ya, `saray`'da padişaha seslenir. "hepsi" yazan olayda ortak metin + en az bir `[eğer: koltuk = …]` paragrafı + koltuğa göre değişen bir danışman sözü olsun.
- `alternatif` işaretli olayda `(tarihî)` aranmaz; ötekilerde tam bir tanedir.
- Her olayda koşulsuz, parası her zaman ödenebilir en az bir seçenek vardır (hazine yetmezse borca yazılır).

## 1. Perdenin sorusu

Memleketi *kim* ve *hangi güçle* tutacak? 1908'de anayasa gelir ya da ertelenir; asıl karar, iktidarın Meclis'te mi, kışlada mı, sarayda mı oturduğudur. Oyuncu beş yıl boyunca aynı kıt şeyi dağıtır: taburu, subayı, parayı ve sözü. Yemen'e giden tabur Trablus'ta, Trablus'a giden kurmay Kumanova'da, Arnavut'a verilmeyen söz Kosova'da eksik çıkar. Balkan fırtınası önlenemez; ama karşısında kaç devlet, ardında hangi ordu, içeride hangi hükûmet olacağı oyuncunun elindedir. Perde "kazandın/kaybettin" ile değil, 1914'e hangi orduyla, kimin hükûmetiyle, kaç küskünle girildiğiyle kapanır.

**İplikler**
1. **Kışla ve Meclis:** `c6_*` → `alaylilar` → `kamil_dusus` → `mart_*` → `subay_siyaset` → `halaskar*` → `babiali*` → `suikast_1913`.
2. **Bir tabur kaç yerde olur:** `kosova_1910` → `yemen_1911` → `c7_*` → `gonulluler` → `lozan_1912` → `terhis_1912` → `c8_*`.
3. **Averof ve deniz:** `averof_1909` → `donanma_programi` → `bogaz_1912` → `averof_1912` → adalar (P5'te dretnotlar, Çanakkale).
4. **Verilen söz:** Adana ve Taşnak (`adana_*`, `tasnak_1909`) · Arnavutluk (`kosova_1910`, `malisor_1911`, `arnavut_1912`, `arnavut_bagimsiz`) · Mekke ve Araplar (`serif_1908`, `arap_kongresi`).

## 2. Girdi ve çıktı

### Giren olgular ve nasıl okunduğu
| Olgu | Okunduğu yer |
|---|---|
| `mesrutiyet` | `acik`/`kisitli` → `c6_hukumet`; `tatil`/`yok` → öteki C6 sürümleri |
| `cemiyet` | `dagitildi` → `c6_bastir` · `temas` → `c6_onden` · `yeralti` → `c6_ilan` |
| `istihbarat` | `jurnal` → `c6_ilan`'da redif seçeneği, `kamil_dusus` metni; `dar` → `adana_uyari` raporu daha erken ve açık |
| `makedonya` | `islahat`/`sakin` → `tek_vali` yumuşar, `balkan_kapi` Sofya seçeneği ucuzlar; `ates` → C8'de `cephe makedonya -10` |
| `dogu_rumeli` | `osmanli`/`pazarlik` → `bosna_1908` üçüncü seçenek açılır; Sofya'nın hesabı değişir |
| `girit` | `ozerk` → `bosna_1908`'de Yunanistan'a; `osmanli`/`ozerk` → `balkan_kapi`'da Atina'ya koz |
| `harp_1897` | `kazanc` → Atina Osmanlı'dan çekinir (`balkan_kapi` 2 ucuzlar); `bos_zafer` → "zafer masada erir" korkusu `hesap_zafer`'de |
| `ordu_reformu` | `kagitta` → `alaylilar` sert; `mektep`/`tam` → `terhis_1912` 3 manevraya döner, C8'de seferberlik hızlı |
| `donanma_hal` | `halic` → `bogaz_1912` ve `averof_1912`'de filo çıkamaz; `kucuk`/`dretnot` açar |
| `dogu_siyaseti`, `dogu_1895` | `adana_uyari`, `tasnak_1909` paragrafları ve güven başlangıcı |
| `borc_idare`, `tutun` | `cavid_borc` (Paris'in teminat isteği), `ikinci_balkan` (Reji'nin avansı) |
| `muhacir` | `basibos` → `muhacir_1912` "93'ün camileri" paragrafı; `iskan` → komisyon hazır, 2. seçenek ucuz |
| `taht` | `hamid`/`resad` metinleri; `tahtin_hesabi` yalnız `hamid`'de |
| `hicaz_hatti` (ek okuma) | `serif_1908` üçüncü seçenek |

### Çıkan olgular
| Olgu | Koyan olaylar | Tarihî |
|---|---|---|
| `devrim_1908` | `c6_*` | ilan |
| `mart_31` | `mart_*`, `hareket_ordusu` | hareket |
| `taht` | `tahtin_hesabi`, `babiali_saray` | resad |
| `mesrutiyet` | `c6_*`, `secim_1912`, `halaskar*`, `babiali*` | tatil (Ağustos 1912 feshi) |
| `arnavutluk` | `kosova_1910`, `malisor_1911`, `arnavut_1912`, `arnavut_bagimsiz` | kayip |
| `trablus` | `c7_pazarlik`, `lozan_1912`, `usi` masası | italya |
| `balkan_ittifak` | `balkan_kapi`, `sofya_esik` | tam |
| `rumeli_ordusu` | `terhis_1912`, `hesap_*` | dagildi |
| `balkan_sonuc` | `hesap_*`, `ikinci_balkan` | edirne |
| `babiali` | `babiali*` | basildi |
| Yan olgular | `ordu_reformu` (`alaylilar`, `terhis_1912`) · `donanma_hal` (`averof_1909`, `donanma_programi`) · `dogu_siyaseti` (`alaylilar`, `tasnak_1909`) · `makedonya` (`bosna_1908`, `tek_vali`) · `dogu_rumeli`, `girit` · `muhacir` (`muhacir_1912`) · `tutun` (`ikinci_balkan`) · `cemiyet` (`c6_*`) · `arap_siyaseti` (`arap_kongresi`; asıl sahibi P5, burada yalnız `rahat`) | |

**Ordu ve ilişki izi:** `o2/o3` güç ve morali 1914 ordusunun çekirdeğidir. Tarihî yolda perde sonu kabaca `o1 45 · o2 35 · o3 15`; en iyi yolda `o3 55`+. `iliski.BU` (hangi devlet dışarıda kaldı), `iliski.YU` (adalar), `iliski.AL/IN/RU` (1914 pazarlığı) P5'e gider. Kişi durumları: `mahmud_sevket` (sağ mı?), `enver`, `kamil`, `serif_huseyin`/`ali_haydar`, `ismail_kemal`.

---

## 3a. Paket P4a · 1908 Temmuz – 1910

**Girerken:** Oyuncu saraydadır (`koltuk = saray`). Mart 1908'de Londra Makedonya'ya tek vali istedi, Haziran'da Reval'de Çar ile İngiltere Kralı buluştu. Selanik'teki cemiyetin hâli (`cemiyet`) hangi C6 sürümünün geleceğini belirler. **Çıkarken:** masada kimin oturduğu, tahtta kimin durduğu, Adana'nın önlenip önlenmediği ve Averof'un kimin bayrağını çektiği bellidir.
**Ses:** hızlı, kalabalık, telgraf dili. Adana olaylarında süs yok; ölüler sayıyla ve adıyla.
**Danışmanlar:** Kâmil Paşa (İngiltere'ye yaslan, subayı kışlaya sok) · Talat (Cemiyet olmadan Rumeli tutulmaz) · Mahmud Şevket (ordu bütçesi pazarlık konusu değildir) · Cavid (borç şartsız alınmalı) · Ahmed Rıza (her şey Meclis'te) · Mabeyinci (saray seçeneği).

### 1908-07 · c6_hukumet · Meclis'in kapısındaki subaylar  [zorunlu · saray→hepsi · C6 / yuva c6_1908 · `mesrutiyet = acik | mesrutiyet = kisitli` · alternatif]
Durum: Meclis otuz yıldır kapanmadı; Reval haberi üzerine Manastır ve Selanik subayları dağa değil Meclis'in kapısına geldi: "Makedonya'yı satan hükûmet düşsün." Gerilim: Talat kabineyi ister; Kâmil Paşa "kılıçla gelen hükûmet kılıçla gider" der; Mabeyinci saraya sadık bir sadrazam arar.
Seçenekler: **1 Kabineyi Cemiyet'e verin** → `devrim_1908 = hukumet`, `koltuk cemiyet`, `mesrutiyet = acik`, `kisi talat = gorevde`, `ordu o3 moral +8` · tepki `alaylilar` · bedel: mesruiyet −6, iliski IN −5. **2 Kâmil Paşa'yı getirin, vilayetlere yetki sözü verin** → `hukumet`, `koltuk ahrar`, `mesrutiyet = acik`, `kisi sabahaddin = gorevde`, guven arnavut +8 arap +5 · tepki `kamil_dusus` · bedel: talat tutum −15, o3 moral −6. **3 Sarayın adayını güven oyuna çıkarın** → `hukumet`, `koltuk saray`, `mesrutiyet = kisitli`, enver tutum −15 · tepki `mart_isyan` metni · bedel: subay +12.
Okur: `mesrutiyet` ("1878'de Meclis'i kapatmadınız"), `makedonya`. Kaynak: {MA:713} Reval Haziran 1908, paylaşma korkusu · {JT:476} Kâmil, Selanik'ten çok Manastır merkezine yakındı · {SA:36} İngiltere'nin 3 Mart genelgesi. Meclis'in açık kaldığı dünya tasarımdır.

### 1908-07 · c6_bastir · Liste elinizde  [zorunlu · saray · C6 / yuva c6_1908 · `cemiyet = dagitildi` · alternatif]
Durum: Selanik'teki örgütün listesi yıllardır Yıldız'da. Niyazi dağa çıktı ama ardından gelecek kimse kalmadı. Gerilim: Serasker "bunlar Harbiye'nin en iyileri, tabur subaysız kalır"; Mabeyinci "af, ikinci Niyazi'yi doğurur".
Seçenekler: **1 Tutuklayın, Fizan'a sürün** → `devrim_1908 = bastirildi`, `kisi enver = surgun`, `kisi talat = surgun`, `ordu o3 guc -15`, `ordu o_trablus guc +5` (sürgün subaylar orada) · tepki `tek_vali` +5ay · bedel: subay +20, iliski IN −8. **2 Elebaşları sürün, genç subayları Erzincan'a ve Yemen'e dağıtın** → `bastirildi`, `kisi talat = surgun`, `kisi enver = bosta`, `ordu o3 guc -6`, `ordu o4 guc +6`, `cemiyet = yeralti` · tepki `tek_vali` · bedel: subay +8. **3 Listeyi yakın, Meclis'i kendiniz açın** → `devrim_1908 = onden`, `mesrutiyet = acik`, `cemiyet = temas`, mesruiyet +15 · tepki `masa_1908` +1ay · bedel: istihbarat ağı çöker (`istihbarat = dar`).
Okur: `cemiyet`, `istihbarat`. Kaynak: {EN:93} soruşturmada önderlerin ortaya çıkması "an meselesi", Fizan korkusu · {NI:19} gelecek vaat eden subaylara şüphe, yıllarca manevra yok.

### 1908-07 · c6_onden · Cuma selamlığı  [zorunlu · saray · C6 / yuva c6_1908 · `cemiyet = temas | (mesruiyet >= 55 & subay < 40)` · alternatif]
Durum: Manastır'dan telgraflar geliyor ama Rumeli henüz hürriyeti kendi ilan etmedi; söz hâlâ sarayda. Gerilim: Said Paşa "sizden gelirse lütuf, onlardan gelirse zafer olur"; Serasker "iki tabur daha gönderelim".
Seçenekler: **1 Selamlıkta Kanun-ı Esasi'yi ilan edin** → `devrim_1908 = onden`, `mesrutiyet = acik`, mesruiyet +15, `kisi niyazi = gorevde` · tepki `masa_1908` · bedel: saray sadrazamı artık yalnız atayamaz. **2 Yarım ilan: seçim olsun, nazırları padişah seçsin** → `onden`, `mesrutiyet = kisitli`, `ordu o3 moral -6` · tepki `mart_isyan` · bedel: subay +10. **3 Şemsi Paşa'yı Manastır'a gönderin** → `devrim_1908 = ilan`, `mesrutiyet = acik`, `kisi semsi_pasa = oldu`, mesruiyet −10 · tepki `masa_1908` · bedel: ilan sizden zorla alınmış olur.
Okur: `cemiyet`, `taht`. Kaynak: {SA:36} Said Paşa birkaç gün önce sadarete getirilmişti, 24 Temmuz duyurusu · {EN:96} Şemsi Paşa 7 Temmuz'da Manastır postahanesi önünde vuruldu · {JT:441} "Kanun-ı Esasi ilanı aleyhinde değilim".

### 1908-07 · c6_ilan · Altmış yedi telgraf  [zorunlu · saray · C6 / yuva c6_1908 · koşulsuz (son sürüm)]
Durum: 23 Temmuz: Rumeli'nin büyük merkezleri aynı gün hürriyeti ilan etti, saraya 67 telgraf geldi; Firzovik'te Arnavutlar besa verdi; Şemsi Paşa vuruldu, Osman Fevzi Paşa dağa kaldırıldı. Gerilim: Said Paşa "ilan"; Serasker "Anadolu redifleri yolda"; Mabeyinci tahtı düşünür.
Seçenekler: **1 İlan edin (tarihî)** → `devrim_1908 = ilan`, `mesrutiyet = acik`, `cemiyet = temas` · tepki `masa_1908` +1ay · bedel: mesruiyet −8. **2 Önce 3. Ordu'nun birikmiş maaşını ve dağdakilerin affını irade edin, sonra ilan edin** → `ilan`, `mesrutiyet = acik`, `ordu o3 moral +10`, `kisi enver tutum +10`, `kisi niyazi = gorevde` · bedel: hazine −10. **3 Redifleri yürütün** [koşul: `istihbarat = jurnal`] → `ilan`, `mesrutiyet = acik`, `ordu o1 moral -12`, `kisi enver tutum -20`; taburlar yolda cemiyete katılır · tepki `tahtin_hesabi`'nda 2. seçenek kapanır · bedel: mesruiyet −18.
Okur: `mesrutiyet = tatil` ("otuz yıl önce tatil ettiniz"), `cemiyet`, `makedonya`. Kaynak: {SA:36} 67 telgraf, 200 sivil 200 asker · {JT:474} Firzovik, Necib Draga, besa · {JT:475} Anadolu'dan toplanan kuvvetler harekete kazanıldı · {SA:35} subay maaşı iki ayda bir.

### 1908-08 · masa_1908 · Sadaret kimin?  [zorunlu · saray→hepsi · `devrim_1908 = ilan | devrim_1908 = onden`]
Durum: Cemiyet Rumeli'nin sahibi ama yaşı genç, unvanı yok. "Padişah iyi, etrafı kötü" deniyor; o etraf yüklü bağışlarla canını kurtarıyor. Gerilim: Talat "biz dışarıdan bakarız, o imzalar"; Kâmil "bakan göz kışlada olursa hükûmet olmaz"; Ahmed Rıza açık sorumluluk ister.
Seçenekler: **1 Kâmil Paşa sadrazam, Cemiyet perde arkasından denetlesin (tarihî)** → `koltuk cemiyet`, `kisi kamil = gorevde`, `kisi said_pasa = bosta` · tepki `kamil_dusus` +6ay · bedel: sorumluluk kimsede değil (mesruiyet −3). **2 Kâmil Paşa gerçekten yönetsin; kulüpler kışladan çıksın** → `koltuk ahrar`, `kisi kamil = gorevde`, `ordu o3 moral -5`, talat tutum −12, iliski IN +8 · tepki `kamil_dusus`. **3 Talat ve Cavid nazır olsun** → `koltuk cemiyet`, `kisi talat = gorevde`, `kisi cavid = gorevde`, `kisi kamil = bosta` · bedel: mesruiyet −8 (gençlerin başa geçmesi yadırganır), iliski IN −6. **4 Sadrazamı padişah seçsin: Tevfik Paşa** [koşul: `devrim_1908 = onden`] → `koltuk saray`, `kisi tevfik_pasa = gorevde`, `mesrutiyet = kisitli` · tepki `mart_isyan`.
Okur: `devrim_1908`. Kaynak: {SA:37} "denetleme iktidarı", "etraf" kuramı, gençliğin yadırganması · {GN:38} Said Paşa 3 Ağustos'ta istifa, Kâmil 7 Ağustos · {JT:476} Kâmil'in Manastır'ı Selanik'e yeğlemesi.

### 1908-10 · bosna_1908 · Aynı hafta üç kayıp  [zorunlu · hepsi · koşulsuz]
Durum: Viyana Bosna'yı ilhak etti, Sofya bağımsızlık ilan etti, Girit Yunanistan'a katıldığını duyurdu. Erkân-ı Harbiye reisi "ordu harbe girecek durumda değil" diyor. Gerilim: Talat liman hamallarıyla boykot; Kâmil konferans; Harbiye Doğu Rumeli'de bir gösteri.
Ortak etki (her seçenekte): `il bosna AV`; `eger (dogu_rumeli = bulgar | dogu_rumeli = pazarlik): il dogu_rumeli BU`; `il tuna BU`; `eger (girit = ozerk): olgu girit = yunan`.
Seçenekler: **1 Boykot ve tazminat pazarlığı (tarihî)** → iliski AV −12, guven turk +5, sanayi +3 · tepki `bosna_bedeli` +3ay. **2 Londra'ya ittifak önerin, konferans isteyin** → iliski IN +6 AV −4, `kisi kamil tutum +10`; Londra oyalar · tepki `bosna_bedeli` · bedel: mesruiyet −6. **3 Taburları Doğu Rumeli'de geçitlere çıkarın** [koşul: `dogu_rumeli = osmanli & ordu.o2.guc >= 45`] → `dogu_rumeli = osmanli` korunur, iliski BU −20 RU −8, `ordu o2 moral +6 ikmal -8` · C8'de Bulgar cephesi bir durak ileride başlar. **4 İlhakı tanıyın; karşılığında Avrupa Makedonya'dan müfettişlerini çeksin** → `makedonya = islahat`, iliski AV +8, guven turk −8 · bedel: mesruiyet −10.
Okur: `dogu_rumeli`, `girit`, `makedonya`. Kaynak: {CH:41} ilhak, boykot, ordunun harbe hazır olmadığı raporu · {GU:235} 5 Ekim Avusturya ve Bulgaristan, 6 Ekim Girit · {MA:742} Ekim 1908'de Londra'ya boşuna ittifak önerisi · {MA:737} liman loncaları Cemiyet'in elinde.

### 1908-11 · serif_1908 · Mekke Emirliği  [zorunlu · hepsi · koşulsuz]
Durum: Şerif Ali azledildi, yerine geçen öldü; hac mevsimi yakın. Hüseyin yıllardır İstanbul'da göz önünde; Ali Haydar Cemiyet'in adayı ama Mekke'de tabanı yok. Gerilim: Mabeyinci Hüseyin; Talat Ali Haydar; Harbiye raylara güvenir.
Seçenekler: **1 Şerif Hüseyin (tarihî)** → `kisi serif_huseyin = gorevde`, `kisi ali_haydar = bosta`, guven arap +5, asayis hicaz +8 · yıllar sonra: `hicaz` (P6). **2 Ali Haydar** → `kisi ali_haydar = gorevde`, `kisi serif_huseyin = bosta` (tutum −25), asayis hicaz −12 · bedel: hazine −5 yıllık para ve asker. **3 Hüseyin, ama Medine'ye trenle bir muhafız fırkası** [koşul: `hicaz_hatti = iane`] → `kisi serif_huseyin = gorevde` (tutum −12), guney_ikmal +5 · bedel: `ordu o1 guc -4`; Şerif trenle gelen askeri sayar.
Okur: `hicaz_hatti`, `koltuk`. Kaynak: {AL:70} iki aday, Ali Haydar'ın zayıflığı, 24 Kasım fermanı · {EM:120} Şerif, Mekke'ye rayı siyasî intihar sayar.

### 1908-12 · tek_vali · Üç vilayete tek vali  [zorunlu · saray · `devrim_1908 = bastirildi` · alternatif]
Durum: İhtilal bastırıldı; onu doğuran talep yerinde duruyor: Londra ve Petersburg Makedonya'ya tek vali ve daha az asker istiyor. Gerilim: Hüseyin Hilmi Paşa "kendi ıslahatımızı kendimiz yapalım"; Mabeyinci Berlin; Maliye "vali onların, vergi de onların".
Seçenekler: **1 Kabul edin** → `makedonya = mufettis`, `ordu o3 guc -8`, iliski IN +12 RU +8, guven turk −10. **2 Hüseyin Hilmi Paşa umumi vali: jandarma, okul, vergi bizim** → `makedonya = islahat`, `kisi huseyin_hilmi = gorevde`, guven bulgar +8 · bedel: hazine −10. **3 Berlin'e yaslanın, notayı bekletin** → `makedonya = ates`, iliski AL +12 IN −12 RU −10 · tepki `balkan_kapi`'da Sofya pahalılaşır.
Okur: `makedonya`, `cemiyet`. Kaynak: {SA:36} 3 Mart genelgesi: tek vali, daha az asker · {SA:35} Almanya Makedonya planına katılmamıştı; Hüseyin Hilmi umumi müfettişti.

### 1909-01 · alaylilar · Bin dört yüz subay  [zorunlu · hepsi · koşulsuz]
Durum: Mektepliler alaylı subayların kadrodan çıkmasını istiyor; yalnız 1. Ordu'da 1.400 kişi. Gerilim: Talat "ordu mekteplinindir"; Kâmil "bin dört yüz düşman"; Mahmud Şevket okur yazar tabur ister.
Seçenekler: **1 Bir hamlede çıkarın (tarihî)** → `ordu_reformu = mektep`, `ordu o1 moral -14`, `ordu o3 moral +5` · tepki `mart_isyan` (nisan). **2 Üç yılda, maaşlarıyla emekli edin** → `kisi mahmud_sevket tutum -6`, `ordu o1 moral -3`; reform yavaş (`ordu_reformu` değişmez) · bedel: hazine −9 · 31 Mart'ın küçük sürümünü açar. **3 Alaylıları jandarmaya ve redif depolarına verin** → `eger (dogu_siyaseti = ihmal | dogu_siyaseti = hamidiye): olgu dogu_siyaseti = jandarma`, rumeli_ikmal +4, `ordu o1 moral -5` · bedel: guven kurt −6, taşrada okuması kıt zabit. **4 Dokunmayın** [koşul: `koltuk = saray`] → `ordu_reformu = kagitta`, `ordu o1 moral +8`, `ordu o3 moral -8`, subay +10.
Okur: `ordu_reformu`, `devrim_1908`. Kaynak: {SA:39} 1.400 alaylı, lütufla subaylık, tasfiyenin 31 Mart'taki payı · {SA:42} kışkırtıcılar arasında kadro dışı alaylılar. 3. seçenek tasarımdır.

### 1909-01 · bosna_bedeli · Kaybın faturası  [tepki · hepsi · yalnız `bosna_1908` 1 ya da 2'den]
Durum: Viyana ilhak ettiği toprak için para vermeye razı oldu. Sofya parayı reddedip harple tehdit edince Petersburg araya girdi: 93 Harbi tazminatının yarıdan fazlasını silecek. Gerilim: Maliye parayı alır; Cavid para yerine gümrük ister; boykotçular Hereke fesini öne sürer.
Seçenekler: **1 Parayı ve Rusya'nın formülünü alın (tarihî)** → hazine +12, borc −8, iliski RU +8 AV +5, `kisi kamil tutum +8`; boykot biter. **2 Para değil: gümrüğe yüzde dört zam ve kapitülasyon sözü** → `kisi cavid tutum +12`, iliski IN −4 AV +3, sanayi +5 · `cavid_borc` bunu koz olarak okur · bedel: hazine boş kalır. **3 Reddedin, boykot sürsün, yerli dokuma korunsun** → sanayi +8, iliski AV −12 RU −4, `kisi kamil tutum -10` · C8'de Viyana Arnavutluk'ta daha sert.
Okur: `bosna_1908` seçimi, `berlin`. Kaynak: {CH:41} Avusturya'yla 26 Şubat, Rusya'yla 15 Mart 1909 antlaşması · {JT:345} fes yırtılırken Hereke fesinin de ayak altında kalması.

### 1909-02 · kamil_dusus · Avcı taburları  [zorunlu · cemiyet ve ahrar · `kisi.kamil = gorevde`]
Durum: Kâmil Paşa Harbiye ve Bahriye nazırlarını sormadan değiştirdi, Rumeli'den getirilen avcı taburlarını geri göndermek istiyor. Meclis hesap soruyor, kapıda subaylar bekliyor. Gerilim: Hüseyin Cahid gensoru; Kâmil "bu oylama kılıçların oylamasıdır"; Talat taburlar olmadan İstanbul'da nefes alamaz.
Seçenekler: **1 Güvensizlik; Hüseyin Hilmi Paşa gelsin (tarihî)** → `koltuk cemiyet`, `kisi kamil = bosta`, `kisi huseyin_hilmi = gorevde`, iliski IN −8 · bedel: Meclis'in askerle düştüğü izlenimi (mesruiyet −5). **2 Kâmil kürsüye çıkıp hesap versin, nazırlar geri dönsün** → koltuk değişmez, `kisi ahmed_riza tutum +10`, mesruiyet +6 · bedel: talat tutum −6. **3 Avcı taburları Rumeli'ye dönsün, Kâmil kalsın** → `koltuk ahrar`, `ordu o3 guc +4`, `ordu o1 guc -4`, enver tutum −10 · 31 Mart'ın küçük sürümünü açar (isyanı başlatan tabur artık Selanik'tedir).
Okur: `masa_1908`, `istihbarat`. Kaynak: {SA:38} nazır değişikliği, gensoru, 13 Şubat, 53 çekimser · {GN:41} avcı taburlarının çıkarılması söylentisi ve Kâmil'in yazısı · {GN:43} 207 mebustan 196'sı güvensizlik.

### 1909-03 · adana_uyari · Barut fıçısı  [evrak · hepsi · koşulsuz · bitis 1909-04 · ihmal 3]
Durum: Konsolos ve jandarma raporları aynı şeyi söylüyor: iki taraf da silahlanıyor, eşraf ailesini şehirden çıkarıyor, "yarın katliam olacak" sözü çarşıda dolaşıyor; vali iyi niyetli ama âciz. Gerilim: Dahiliye "abartı"; Ermeni mebuslar kumandan ister; Maliye "bir tabur daha mı?"
Seçenekler: **1 Valiyi ve kumandanı bugün değiştirin; sıkıyönetim, iki taraftan da silah** → `kisi cemal = gorevde` (Adana), asayis adana +15, guven ermeni +4 turk −3 · `adana_sustu`'yu açar · bedel: hazine −5, `ordu o1 guc -2`. **2 Müftü, piskopos ve ağalarla ortak heyet gönderin; hasat işçisine güvence** → guven ermeni +6, asayis adana +5 · `adana_sustu`'yu yalnız `guven.ermeni >= 45` ise açar · bedel: silahlar evlerde kalır. **3 Rapor dosyada kalsın (tarihî)** → tepki `adana_kan`.
Okur: `dogu_1895` (`katliam` → "on dört yıl önceyi herkes hatırlıyor"), `istihbarat`. Kaynak: {CE:391} vali Cevad Bey'in aczi, eşrafın ailesini göndermesi, "böyle bir hükûmet yoktu" · {GU:235} İngiliz raporu: şehir barut fıçısı · {GU:236} Cemal'e göre çare: sıkıyönetim. Cemal'in suçu Muşeg'e yüklemesi bir taraf görüşüdür, öyle yazın.

### 1909-04 · mart_saray · Kazanın başında  [zorunlu · saray · yuva mart_1909 · `devrim_1908 = bastirildi` · alternatif]
Durum: İhtilal yok, Meclis yok; ama Taşkışla'da maaşsız erler kazanı devirdi. "Şeriat" diye değil, "maaş" diye bağırıyorlar; sürgün subayların yeri boş. Gerilim: Serasker kurşun; Mabeyinci bahşiş; Tevfik Paşa "bir Meclis bunu kürsüde konuşurdu".
Seçenekler: **1 Maaşları ödeyin, çavuşları bağışlayın** → `mart_31 = yok`, `ordu o1 moral +10` · bedel: hazine −12; Rumeli'deki ordu da ister (`o3 moral -5`). **2 Sınırlı bir Meclis vaat edin** → `mart_31 = uzlasi`, `mesrutiyet = kisitli`, `kisi tevfik_pasa = gorevde`, subay −12 · tepki `secim_1912`. **3 Dağıtın** → `mart_31 = yok`, `ordu o1 guc -10`, mesruiyet −10, `kisi mahmud_sevket tutum -10` · `babiali_saray`'da ordu kapıyı açar.
Okur: `devrim_1908`, `alaylilar`. Kaynak: {JT:440} Mart 1908'de Rumeli'de erlerin toptan hak isteyen ayaklanması · {YA:56} İstanbul'un maaşı düzenli, taşranınki değil. Olay tasarımdır.

### 1909-04 · mart_kucuk · Meydanda bir tabur  [zorunlu · hepsi · yuva mart_1909 · `sec.alaylilar != 1 & sec.kamil_dusus != 1` · alternatif]
Durum: *Serbesti* başyazarı Hasan Fehmi köprüde vuruldu; cenazesi büyüdü. Ama kışladaki öfke dağınık: bir tabur Sultanahmet'e indi, ötekiler bekliyor. Gerilim: Ahmed Rıza Meclis'i toplar; Harbiye "bir saatte dağıtırım"; [saray] Mabeyinci balkonu gösterir.
Seçenekler: **1 Katili bulup yargılayın, erleri bağışlayın** → `mart_31 = uzlasi`, mesruiyet +8, `kisi talat tutum -8` · bedel: Cemiyet'in fedaileri ortaya dökülür. **2 Meydanı boşaltın, sıkıyönetim ilan edin** → `mart_31 = hareket`, `kisi mahmud_sevket = gorevde`, `ordu o1 guc -4`, mesruiyet −4. **3 Balkona çıkın, Meclis'i tatil edin** [koşul: `koltuk = saray & taht = hamid`] → `mart_31 = karsi`, `mesrutiyet = tatil`, `ordu o3 moral -15` · tepki `hareket_ordusu` +0ay.
Okur: `alaylilar`, `kamil_dusus`. Kaynak: {SA:39} Hasan Fehmi 6 Nisan, köprünün iki ucunda karakol, katil yok; cinayetin sonradan İttihatçılara çıkması · {SA:41} muhalefet disiplinli bir gösteri ummuştu.

### 1909-04 · mart_isyan · "Şeriat isteriz"  [zorunlu · hepsi · yuva mart_1909 · koşulsuz (son sürüm)]
Durum: 4. Avcı Taburu subaylarını bağladı, kışlalar Sultanahmet'e aktı; iki günde yirmiden fazla kişi öldü, Adliye Nazırı da. İstekleri af, hükûmetin ve Ahmed Rıza'nın istifası. İttihatçılar saklanıyor, Meclis yeter sayıyı bulamıyor. Gerilim: Tevfik Paşa af; Ahmed Rıza "Selanik hesap sorar"; muhalefet Kâmil ile Nâzım'ı ister.
Seçenekler: **1 İstekleri kabul edin: Tevfik Paşa sadarete, askere af (tarihî)** → `kisi tevfik_pasa = gorevde`, `kisi huseyin_hilmi = bosta`, `ordu o3 moral +5` (öfke) · tepki `hareket_ordusu`. **2 Af yok; mebusları gece Meclis'te toplayın** → `kisi ahmed_riza tutum +15`, mesruiyet +8, `ordu o1 moral -6` · tepki `hareket_ordusu` (uzlaşı kapısı açık). **3 Muhalefetin formülü: Kâmil sadrazam, Nâzım Harbiye'ye** [koşul: `koltuk != cemiyet`] → `mart_31 = karsi`, `koltuk ahrar`, `kisi kamil = gorevde`, `kisi nazim_pasa = gorevde`, iliski IN +8 · tepki `hareket_ordusu`. **4 1. Ordu'yla kendiniz bastırın** [koşul: `ordu.o1.moral >= 50`] → `mart_31 = hareket`, `ordu o1 guc -8`, `kisi mahmud_muhtar = gorevde`; Selanik ordusu gelmez, Mahmud Şevket "ağabey" olmaz · tepki `tahtin_hesabi`.
Okur: `alaylilar`, `kamil_dusus`, `devrim_1908`. Kaynak: {SA:39} istekler · {SA:40} yetki boşluğu, Tevfik ve Edhem Paşa, balkon · {SA:41} yirmiden fazla ölü, Ali Kabuli'nin linci; kimin çıkardığı tartışmalı (Cemiyet / saray / Sabahaddin'in muhalefeti: Akşin üçüncüyü savunur).

### 1909-04 · hareket_ordusu · Ayastefanos'ta ikinci ordu  [tepki · hepsi · `mart_31 = yok | mart_31 = karsi`]
Durum: Selanik'ten ve Edirne'den trenler Yeşilköy'e asker boşaltıyor; geri çevirmeye giden mebus heyetleri orada kalıp Meclis'i orada topluyor. Bu istasyona otuz bir yıl önce Ruslar inmişti. Gerilim: Mahmud Şevket şartsız girer; Tevfik Paşa kan dökülmesin; Mabeyinci muhafız taburlarını sayar.
Seçenekler: **1 Direnmeyin (tarihî)** → `mart_31 = hareket`, `kisi mahmud_sevket = gorevde` (tutum +10), `ordu o1 guc -5` · tepki `tahtin_hesabi` · bedel: üç yıllık sıkıyönetim. **2 Meclis adına şartlı giriş: üç ay sıkıyönetim, taht konuşulmayacak** [koşul: `mesruiyet >= 45`] → `mart_31 = uzlasi`, `kisi mahmud_sevket tutum -8`, `kisi ahmed_riza tutum +8`; ordu siyasetten uzak kalır (`subay_siyaset` 1 ucuzlar). **3 Şehri savunun** [koşul: `ordu.o1.moral >= 55`] → `eger (ordu.o1.guc >= 50): olgu mart_31 = karsi; ordu o3 guc -12; koltuk saray`, değilse `mart_31 = hareket`, `koltuk cemiyet` · tepki: tutmadıysa `tahtin_hesabi` · bedel: iki ordunun birbirine sıktığı kurşun Balkan'da eksiktir.
Okur: `hat_93` (`ayastefanos` paragrafı), `alaylilar`, `mart_isyan`. Kaynak: {SA:42} ordunun kuruluşu, heyetlerin Ayastefanos'ta kalması · {SA:43} Meclis-i Umumi-i Milli, 24 Nisan giriş, direnmeme emri · {SA:44} üç yıllık sıkıyönetim, Mahmud Şevket'in "ağabey" oluşu.

### 1909-04 · tahtin_hesabi · Fetva  [tepki · cemiyet/ahrar/saray · `taht = hamid & mart_31 = hareket`]
Durum: Ayan ile mebuslar tek mecliste; Şeyhülislam'ın fetvası hazır. Kimin çıkardığı belirsiz isyanın hesabını kimin ödeyeceği soruluyor. Gerilim: Talat hal; Mahmud Şevket ordunun taht indirmediğinin yazılmasını ister; Tevfik Paşa "otuz üç yılı bir gecede silmeyin".
Seçenekler: **1 Hal: Mehmed Reşad tahta, Abdülhamid Selanik'e (tarihî)** → `taht = resad`, `kisi abdulhamid = surgun`, `koltuk cemiyet`, hazine +8 (Yıldız'ın serveti) · bedel: guven arap −5, arnavut −5. **2 Tahtta kalsın, yetkisi bitsin** [koşul: `mesruiyet >= 40 & sec.c6_ilan != 3`] → `mesrutiyet = acik`, `kisi abdulhamid tutum -20`, guven arap +5 arnavut +5 · bedel: enver tutum −15; saray muhalefetin umudu kalır (`hurriyet_itilaf`). **3 Hal, ama hükûmeti Tevfik Paşa ile muhalefet kursun** → `taht = resad`, `koltuk ahrar`, `kisi tevfik_pasa = gorevde`, iliski IN +8 · bedel: mahmud_sevket tutum −12.
Okur: `mart_31`, `c6_ilan` 3, `devrim_1908`. Kaynak: {SA:43} fetva, Reşad, servete el koyma, padişah yetkisinin kısılması · {SA:42} sorumlunun belirsiz kalmasının Cemiyet'in işine gelmesi.

### 1909-04 · adana_sustu · Dükkânlar açık  [zorunlu · hepsi · yuva adana_1909 · `sec.adana_uyari = 1 | (sec.adana_uyari = 2 & guven.ermeni >= 45)` · alternatif]
Durum: İstanbul'dan isyan haberi geldiği gün Adana'da çarşı kapandı, asker köprüyü tuttu; ertesi gün dükkânlar açıldı. Şehir bir gece korktu, katliam olmadı. Gerilim: Cemal Bey iki tarafın kışkırtıcısını birlikte yargılamak ister; eşraf "biz bir şey yapmadık ki".
Seçenekler: **1 İki tarafın kışkırtıcılarını açık mahkemeye verin** → `kisi cemal tutum +8`, guven ermeni +8 turk −4 · `tasnak_1909` güçlenir. **2 Silahları toplayın, dosyayı kapatın** → asayis adana +8, guven ermeni +3 · söylentiler sürer.
Okur: `adana_uyari`. Kaynak: {CE:393} hükûmetin önceden tedbir almamakla sorumlu tutulması · {CE:388} vilayetin nüfusu ve uzun ortak hayat. Önlenmiş hâl tasarımdır; ölü sayısı uydurmayın.

### 1909-04 · adana_kan · Adana  [zorunlu · hepsi · yuva adana_1909 · koşulsuz (son sürüm)]
Durum: 14 Nisan'da başladı; üç gün sokaklarda, sonra köylerde, on bir gün sonra gelen askerle yeniden şehirde. Bir mutasarrıf "her Türk silahını kapıp koşsun" diye telgraf çekti. Ölü: Cemal'e göre 17.000 Ermeni, 1.850 Müslüman; Patrikhane 21.300; Babikyan raporu 21.001. Gerilim: Cemal Bey kim olursa olsun yargı; Dahiliye suçu komitelere yükler; Babikyan raporunun Meclis'te okunmasını ister.
Ortak etki: `nufus ermeni -21 @adana olum`, `nufus turk -2 @adana olum`, guven ermeni −15. Hiçbir seçenek kazanç yazmaz.
Seçenekler: **1 Cemal Bey'i gönderin: divan-ı harp, yanan evler için kredi (tarihî)** → `kisi cemal = gorevde`, guven ermeni +8, iliski FR +4 · tepki `tasnak_1909` · bedel: hazine −8. **2 Dosyayı kapatın, komiteleri suçlayın** → `kisi cemal = bosta`, iliski FR −10 IN −10, guven ermeni −10 · P5'te `islahat_1914` daha ağır gelir. **3 Babikyan'ın raporu Meclis'te okunsun; mutasarrıf ve vali de yargılansın** → `mesrutiyet = acik` pekişir, guven ermeni +12, `kisi ahmed_riza tutum +8` · bedel: mesruiyet −8, guven turk −6, taşra memuru küser.
Okur: `adana_uyari` ("raporu dosyada bıraktınız"), `dogu_1895`. Kaynak: {CE:392} telgraf, ikinci olay · {CE:394} sayılar, 200.000 liralık kredi · {CE:395} 47 Müslüman ve 1 Ermeni idamı · {GU:238} Patrikhane ve Babikyan sayıları, raporun görüşülmemesi · {TP:26} Talat suçu komitelere yükler. Kasada Ermeni yazarlı kaynak yoktur; metinde söyleyin.

### 1909-09 · tasnak_1909 · *Tanin*'deki anlaşma  [zorunlu · hepsi · koşulsuz]
Durum: Taşnaklar meşrutiyeti birlikte koruma metnini getirdi; asıl istedikleri doğuda Kürt beylerinin el koyduğu araziler. Ocak'ta kurulan teftiş heyeti mebusların itirazıyla yola bile çıkamamıştı. Gerilim: Talat imza; doğu mebusları "valinin hakkına tecavüz"; Harbiye aşiretten çekinir. [saray: muhatap Patrikhane'dir.]
Seçenekler: **1 İmzalayın, yayımlayın; arazi sonra (tarihî)** → guven ermeni +8, `kisi talat tutum +5`; söz havada (P5 okur: `guven.ermeni`). **2 İmzayla birlikte arazi heyetini yola çıkarın** → `dogu_siyaseti = islahat`, guven ermeni +15 kurt −12, `kisi cemal tutum +5` · bedel: hazine −6, asayis bitlis −8 van −8. **3 İmzalamayın; yalnız Meclis'te muhatap alın** → guven ermeni −8 kurt +6, `eger (dogu_siyaseti = hamidiye): asayis van +4`, iliski RU −3 · Taşnaklar Avrupa'ya yazar.
Okur: `dogu_siyaseti`, `adana_*`, `dogu_1895`. Kaynak: {GU:260} 3 Eylül 1909, *Tanin* · {CE:385} öteki komiteler yanaşmadı · {CE:386} heyetin Meclis'te takılması. Öneri: olgu `tasnak` (§6).

### 1909-10 · averof_1909 · Livorno'daki satılık gemi  [zorunlu · hepsi · koşulsuz]
Durum: İtalyanların vazgeçtiği yeni bir zırhlı kruvazör Livorno tezgâhında duruyor. Biz parayı ayarlarken Atina, Averof adlı bir zenginin vasiyetiyle kapıya geldi. Gerilim: Bahriye "Ege bu geminindir"; Maliye "on sekiz yaşında iki Alman zırhlısı yarı fiyatına"; Mahmud Şevket parayı toplara ister.
Seçenekler: **1 Gemiyi alın: ianeyi ve Yıldız'dan çıkan parayı yatırın** → `donanma_hal = kucuk`, donanma +12, iliski YU −8, `kisi mahmud_sevket tutum -8` · **`averof_1912`'de gemi bizimdir** · bedel: hazine −16. **2 Pazarlığı bırakın; gelecek yıl Almanya'dan iki eski zırhlı (tarihî)** → iliski AL +8, donanma +5 · Averof Yunan bayrağıyla döner · bedel: hazine −7. **3 Denizden vazgeçin, parayı Edirne hattına rampa ve ikinci hatta verin** → rumeli_ikmal +14, `kisi goltz tutum +6`, donanma −4 · C8'de seferberlik trenleri yetişir · adalar baştan kayıp sayılır.
Okur: `donanma_hal`, `tahtin_hesabi` (Yıldız parası). Kaynak: {TO:162} Osmanlı pazarlığı, Averof vasiyeti, 30 Ekim 1909 sözleşmesi, 1910'da iki eski Alman zırhlısı · {DU:240} heyet gemiyi beğenmedi · {SA:48} Harbiye'nin el koyduğu 550.000 lira.

### 1909-12 · lynch · Fırat'ta iki vapur  [zorunlu · hepsi · koşulsuz]
Durum: İngiliz Lynch şirketinin nehir imtiyazı bitiyor; hükûmet Hamidiye vapurlarıyla yarı yarıya, 75 yıllık ortaklık öneriyor. Bağdat mebusları ayakta. Gerilim: Hüseyin Hilmi (ya da Kâmil) Londra'yı kazanmak ister; Mahmud Şevket ve Bağdatlılar "nehir bizim"; Cavid parayı sorar.
Seçenekler: **1 Ortaklığı imzalayın** → iliski IN +15, guven arap −8, `kisi huseyin_hilmi = gorevde` · `cavid_borc`'ta Londra kapısı açık · bedel: Irak'ta İngiliz bayrağı kökleşir (P5–P6 Basra). **2 İmtiyaz yenilenmesin; Hakkı Paşa kabine kursun, Mahmud Şevket nazır olsun (tarihî)** → `kisi huseyin_hilmi = bosta`, `kisi ibrahim_hakki = gorevde`, iliski IN −12 AL +5, guven arap +4. **3 Şirket devletin, yarı hisse Bağdatlılara** → guven arap +10, iliski IN −6, sanayi +4 · bedel: hazine −8.
Okur: `demiryolu`, `koltuk`, `kamil_dusus`. Kaynak: {SA:48} ortaklık önerisi, ezici güvenoyuna rağmen istifa, Hakkı Paşa kabinesi · {MA:743} İngiltere'yle soğuma · {AK:38} Lynch ile Hamidiye vapurlarının rekabeti.

### 1910-04 · kosova_1910 · Kosova'da silah toplamak  [zorunlu · hepsi · koşulsuz]
Durum: Yeni vergi, nüfus sayımı ve Arap harfli mektep Kosova'yı ayağa kaldırdı; bunlar iki yıl önce besayla size (ya da Meclis'e) telgraf çeken aynı adamlar. Gerilim: Mahmud Şevket sefer; Erkân-ı Harbiye reisi itiraz ediyor; İsmail Kemal Latin harfli mektep ister.
Seçenekler: **1 Sefer; köylerden silah toplayın (tarihî)** → `arnavutluk = isyan`, guven arnavut −18, `ordu o3 guc -6`, asayis kosova +6 · tepki `malisor_1911`. **2 Kendi harfleriyle mektep, yerli memur, vergiyi bekletin** → `arnavutluk = sadik`, guven arnavut +12, `kisi ismail_kemal tutum +10`, `kisi mahmud_sevket tutum -8` · bedel: hazine −4; Araplar da ister (guven arap +3, `arap_kongresi` okur). **3 Eski usul: beylere nişan, silah kalsın** → `arnavutluk = sadik`, guven arnavut +4, asayis kosova −12 · bedel: mesruiyet −4; C8'de silahlı ama başına buyruk köyler.
Okur: `c6_ilan` (Firzovik), `ordu_reformu`. Kaynak: {MA:745} Arnavutların beklentisi, 1910 Kosova isyanı · {MA:746} silahsızlandırma ve alfabe tepkisi · {CH:44} Mahmud Şevket'in Erkân-ı Harbiye reisine rağmen sert bastırması · {JT:476} dört yıllık isyan zinciri.

### 1910-07 · cavid_borc · Paris'in şartları  [zorunlu · hepsi · koşulsuz]
Durum: Harbiye bütçesi mecliste beş milyon daha büyüdü; borç gerek. Paris parayı Düyun teminatı, Osmanlı Bankası denetimi ve silah siparişiyle verir; Londra Paris'in arkasında. Berlin hazır. Gerilim: Cavid "eşit devlet gibi borçlanırız"; Mahmud Şevket Berlin; Kâmil Londra'yı küstürmeyin.
Seçenekler: **1 Berlin'den alın (tarihî)** → iliski AL +12 FR −10 IN −5, `kisi cavid tutum -5`, hazine +14 borc +10 · P5'te Berlin'in alacağı olur. **2 Paris'in denetimini kabul edin** → `eger (borc_idare = yerli | borc_idare = yok): olgu borc_idare = duyun`, iliski FR +12, hazine +14 borc +8, `kisi cavid tutum -15` · bedel: mesruiyet −6. **3 Borç almayın; Harbiye bütçesini Sayıştay'a sokun, orduyu küçültün** → `kisi mahmud_sevket tutum -20`, `ordu o2 guc -5`, `ordu o3 guc -5`, `kisi cavid tutum +15`, borc −3 · bedel: `terhis_1912`'de elde yedek yok. **4 Londra'yla paket: Kuveyt limanı İngiliz, gümrük zammı bizim** [koşul: `iliski.IN >= 10`] → iliski IN +12 AL −6, hazine +10 · bedel: guven arap −3; Körfez'de söz İngiliz'in (P6 Irak cephesi).
Okur: `borc_idare`, `lynch`, `bosna_bedeli` 2, `demiryolu`. Kaynak: {SA:48} bütçe kavgası, 5 milyon ek, Paris'in reddi, Berlin · {MA:743} Fransız şartları · {AK:111} Temmuz 1910 Londra görüşmesi, Kuveyt limanı.

**Köşe haberleri (seçimsiz, `haber`):** Ağustos 1908 limanlarda grev, yaz–güz arası 100.000 kadar grevci, 8 Ekim'de Tatil-i Eşgal kanunu ({JT:560}) · 17 Aralık 1908 Meclis açıldı: 147 Türk, 60 Arap, 27 Arnavut, 26 Rum, 14 Ermeni, 10 Slav, 4 Yahudi mebus ({MA:739}; `mesrutiyet = acik | kisitli`) · 1909 güzünde ilk büyük manevra ({CH:43}) · Haziran 1910 gazeteci Ahmed Samim Bahçekapı'da vuruldu ({JT:155}).

---
