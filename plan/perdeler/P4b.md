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

## 3b. Paket P4b · 1911 – 1912 Eylül

**Girerken:** Koltuk `cemiyet` (tarihî: Hakkı Paşa kabinesi, arkada Talat), `ahrar` ya da `saray` olabilir. Ordu Arnavut dağlarında, Yemen'de, Havran'da ufalanıyor. **Çıkarken:** Trablus'un hâli, Rumeli'de kaç taburun silah altında kaldığı, Balkan ittifakının tam mı çatlak mı kurulduğu ve masada kimin oturduğu bellidir. Bu paketin her kararı ekimde sayılır; metinlerde "bu tabur bir gün aranacak" demeyin, sayıyı ve yeri söyleyin, gerisini P4c gösterir.
**Ses:** kuru, yorgun, haritaya bakan. **Danışmanlar:** Mahmud Şevket (Avrupa toprağı önce, Trablus sonra) · Talat · Cavid (iki harbin parası yok) · Noradunkyan (1912 yazından sonra; masada zaman kazanır) · Kâmil (Londra) · Goltz (İmam'la anlaş, savunmada kal) · İsmail Kemal · Enver ve Mustafa Kemal (kışladan iki ayrı ses).
**C7 açılışındaki iki sayı** önceki olaylardan gelir: `ordu.o_trablus.guc` (başlangıç 30) ve `iliski.IT` (başlangıç 0).

### 1911-01 · yemen_1911 · Otuz bin asker  [zorunlu · hepsi · koşulsuz]
Durum: İmam Yahya San'a'yı, İdrisi Asir'i sıkıştırıyor. Harbiye otuz bin kişi istiyor; en yakın hazır tümen Trablus'ta. Gerilim: Mahmud Şevket "Trablus'a kimse dokunmaz"; Goltz "İmam'la anlaşın"; Roma'daki ataşemiliter İtalyan manevralarını yazıyor.
Seçenekler: **1 Trablus tümenini Yemen'e gönderin (tarihî)** → `ordu o_trablus guc -18`, asayis yemen +12, `kisi ahmed_izzet = gorevde` (Yemen'de) · tepki C7 metni · bedel: hazine −8. **2 İmam'la şimdi anlaşın: dağ onun, liman bizim** → `kisi imam_yahya = gorevde`, guven arap +10, asayis yemen +6, `ordu o_trablus` yerinde · bedel: mesruiyet −4; Mekke ve Necid bu fermanı okur (`arap_kongresi`). **3 Askeri Suriye'den ve Rumeli'den toplayın, Trablus kalsın** → `ordu o3 guc -6`, guney_ikmal −6, guven arap −8, asayis yemen +8 · bedel: Havran yeniden ayaklanır (haber).
Okur: `kosova_1910`, `cavid_borc` 3. Kaynak: {CH:45} 30.000 asker, Trablus'un tek tümeninin gönderilmesi, savaşta 3.400 mevcut · {SA:50} dört tabur ve cephanenin Yemen'e gitmesi · {CH:308} Goltz'un İmam'la anlaşma tavsiyesi (30 Eylül 1911; burada öne alınır).

### 1911-04 · subay_siyaset · Kulüpte mi, kışlada mı?  [zorunlu · hepsi · koşulsuz]
Durum: Subaylar gündüz tabur, gece kulüp yönetiyor. Miralay Sadık Bey'in hizbi Cemiyet'i içeriden yarıyor. Selanik'ten Mustafa Kemal Bey'in iki yıldır söylediği cümle yine masada: subay ya orduda kalsın ya siyasette. Gerilim: Enver "Cemiyet'i Cemiyet yapan subaydır"; Mahmud Şevket disiplin; Talat elindeki kılıcı bırakmak istemez.
Seçenekler: **1 Kanun: üniforma ya da kulüp, iki tarafa da** → `kisi mustafa_kemal tutum +15`, enver tutum −12, `ordu o2 moral +6`, `ordu o3 moral +6` · `halaskar*` küçülür · bedel: [cemiyet] iktidar kılıcını kınına sokar (mesruiyet −4). **2 Kongrede kabul, kışlada göz yumma (tarihî)** → `kisi mustafa_kemal tutum -8`, `kisi sadik_bey = gorevde` · tepki `halaskar` 1912-07. **3 Muhalif subayları dağıtın** → `kisi sadik_bey = surgun`, enver tutum +8, `ordu o3 moral -10` · tepki `halaskar`; Manastır'da dağa çıkan on iki subay.
Okur: `mart_31`, `hareket_ordusu` 2. Kaynak: {SA:52} Mustafa Kemal'in 1909 kongresindeki uyarısı, uygulanmaması, Temmuz 1912 yasağı · {SA:49} Hizb-i Cedid ve Sadık Bey · {MA:735} Mahmud Şevket ile Cemiyet arasındaki siyaset kavgası.

### 1911-06 · malisor_1911 · Karadağ'dan gelen tüfekler  [zorunlu · hepsi · koşulsuz]
Durum: İşkodra dağlarında Katolik Malisörler ayakta; silah Karadağ'dan, para Çetine'den. Avlonya'da bir komite "dört vilayet tek Arnavutluk" diyor. Gerilim: Turgut Paşa sınırı geçmek ister; İsmail Kemal pazarlık; Viyana Katoliklerin hamisi olarak nota yazar.
Seçenekler: **1 Dağlara sefer, sınıra tabur** → `arnavutluk = isyan`, `ordu o3 guc -6`, iliski RS −12 AV −5, guven arnavut −8 · bedel: Karadağ C8'de daha erken ve kızgın. **2 Ağustosta uzlaşın: silah geri verilsin, mektep, yol parası (tarihî)** → guven arnavut +8, asayis iskodra +10, `kisi ismail_kemal tutum +5`; `arnavutluk` değişmez · tepki `arnavut_1912` · bedel: hazine −5. **3 Padişahı Rumeli gezisine çıkarın** [koşul: `mesruiyet >= 40`] → guven arnavut +10 rum +4 bulgar +4, `eger (arnavutluk = isyan & guven.arnavut >= 45): olgu arnavutluk = sadik`, `ordu o3 moral +5` · bedel: hazine −6; vaat edilen tutulmazsa `arnavut_1912` ağır gelir.
Okur: `kosova_1910`, `taht`. Kaynak: {MA:746} 1911'de Karadağ'ın kaçak silahı, Avlonya komitesi, ağustosta boyun eğme · {CH:44} bastırma siyaseti. 3. seçenek için kasada kaynak yok: tasarım.

### 1911-08 · trablus_uyari · Roma'dan üçüncü rapor  [evrak · hepsi · koşulsuz · bitis 1911-09 · ihmal 3]
Durum: Roma sefareti ve ataşemiliter aynı şeyi yazıyor: filo hazırlanıyor. Banco di Roma toprak topluyor; yeni vali fosfat için Amerikan sermayesi çağırdı. Gerilim: Hakkı Paşa "İtalya bunu yapmaz"; Mahmud Şevket Rumeli'ye bakar; Bahriye bir vapur ister.
Seçenekler: **1 *Derne* vapurunu şimdi gönderin: tüfek, mermi, eski milis yeniden kurulsun** → `ordu o_trablus guc +14 ikmal +12`, guven arap +4, iliski IT −8 · `c7_hazir` · bedel: hazine −5. **2 İtalya'ya iktisadî imtiyaz önerin: liman, demiryolu, banka** → iliski IT +14, guven arap −5, `kisi ibrahim_hakki tutum +8` · `c7_pazarlik` · bedel: mesruiyet −4. **3 Dosyalayın, eylül sonunda bakarsınız (tarihî)** → tepki `c7_saldiri`; vapur 21 Eylül'de yola çıkar (`ordu o_trablus guc +5`).
Okur: `yemen_1911`. Kaynak: {CH:45} ataşemiliter uyarıları · {CH:47} haziranda gelen uyarı, *Derne*: 20.000 mavzer, 2 milyon mermi · {MA:744} Banco di Roma, Mart 1910 Amerikan sermayesi, milisin 1908'den sonra dağıtılması.

### 1911-09 · c7_hazir · Kıyıda bekleyen tüfekler  [zorunlu · hepsi · C7 / yuva c7_1911 · `ordu.o_trablus.guc >= 35` · alternatif]
Durum: İtalya 24 saatlik ültimatom verdi ve harp ilan etti. Filosu Ege'nin sahibi; ama Trablus'ta tümen yerinde, *Derne*'nin tüfekleri kabilelerde. Gerilim: Mahmud Şevket uzun harp istemez; Enver gitmek ister; Said Paşa masa kokusu alır.
Seçenekler: **1 Kıyıyı savunun, sonra tepelere çekilin** → `harp trablus basla`, `cephe trablus +15`, `ordu o_trablus moral +10`, guven arap +10 · tepki `gonulluler`. **2 Kıyıyı boş bırakın, asker çölde aşiretle birleşsin** → `harp trablus basla`, `cephe trablus +8`, `ordu o_trablus ikmal +8`, `kisi enver tutum +8` · bedel: şehirler savaşmadan gider. **3 Direnişi koz yapıp hemen masa isteyin** → `harp trablus basla`, iliski IT +6 · tepki `lozan_1912` öne çekilir (1912-01) · bedel: mesruiyet −6.
Okur: `yemen_1911`, `trablus_uyari`. Kaynak: {CH:47} silahlanan aşiretlerin İtalyanları kıyıda tutması · {SA:50} İtalya'nın kıyıdan içeri girememesi.

### 1911-09 · c7_pazarlik · Theodoli'nin çantası  [zorunlu · hepsi · C7 / yuva c7_1911 · `iliski.IT >= 10` · alternatif]
Durum: Ültimatom yine geldi: İtalyan kamuoyu imtiyazla yetinmiyor. Ama Roma'da kapı açık: Düyun'daki İtalyan delege aracı. Gerilim: Said Paşa bedelle kurtulmak; Paris sefiri "dört şart isteyin: gümrük, kapitülasyon, para, şeref"; Enver ve gençler ihanet der.
Seçenekler: **1 Dört şartla devredin: egemenlik kâğıtta padişahın, para ve gümrük bizim** → `trablus = satildi`, `il trablusgarp ~IT`, hazine +18 borc −6, iliski IT +15, `kisi enver tutum -20`, `harp trablus basla` ve ardından `harp trablus dur` (İtalyan filosu yine gelir, asker yine çıkar; harp üç hafta sürer) · bedel: mesruiyet −14, guven arap −15 · `gonulluler`, `beyrut_1912`, `bogaz_1912`, `lozan_1912`, `usi_1912` gelmez; bütün kurmaylar Rumeli'dedir. **2 Şartlar reddedilince harp** → `harp trablus basla`, iliski IN +4, `cephe trablus +3` · tepki `gonulluler`. **3 Masayı devirin, boykot ilan edin** → `harp trablus basla`, iliski IT −25, guven arap +8 turk +4, sanayi +3 · tepki `gonulluler`.
Okur: `trablus_uyari` 2. Kaynak: {CH:98} Theodoli ve Karasu'nun teması: işgal hakkı, 10 milyon liret, dostluk antlaşması; ret hâlinde Arap direnişi ve boykot · {CH:104} Rıfat Bey'in dört şartı, 400 milyon frank. Tarihte İtalya kabul etmedi; burada imtiyaz yolu açıldıysa mümkündür (tasarım).

### 1911-09 · c7_saldiri · Yirmi dört saat  [zorunlu · hepsi · C7 / yuva c7_1911 · koşulsuz (son sürüm)]
Durum: 23 Eylül nota, 28'inde ültimatom, 29'unda harp. Trablus'ta üç bin küsur asker var; Mısır yolu İngiliz'in, deniz İtalyan'ın. Gerilim: Mahmud Şevket'in süngüsü düşük; Bahriye "bir gün dayanırız"; genç kurmaylar kapıda izin bekliyor. [saray & `devrim_1908 = bastirildi`: Fizan'daki sürgün subaylar "bizi gönderin" diye telgraf çeker.]
Seçenekler: **1 Resmen susun, subaylar "izinli" gitsin (tarihî)** → `harp trablus basla`, `kisi ibrahim_hakki = bosta`, `kisi said_pasa = gorevde` · tepki `gonulluler`. **2 Filoyu çıkarın** [koşul: `donanma >= 55 & donanma_hal != halic`] → `harp trablus basla`, donanma −15, `ordu o_trablus ikmal +10`, `ordu o_trablus guc +6`, guven arap +6 · bedel: `averof_1912`'de filo eksik. **3 Sürgünleri affedip Trablus kumandasını verin** [koşul: `kisi.enver = surgun`] → `harp trablus basla`, `kisi enver = gorevde` (tutum +20), `ordu o_trablus kumandan = enver`, `ordu o_trablus moral +15` · bedel: kahraman bir gün geri döner (`babiali_saray`).
Okur: `yemen_1911` ("Trablus'un tümenini Yemen'e gönderdiniz"), `c6_bastir`, `donanma_hal`. Kaynak: {SA:50} nota, Hakkı Paşa'nın istifası, Mısır engeli · {EN:113} ablukalar, izinli sayılan subaylar · {CH:45} 3.400 mevcut.

### 1911-10 · gonulluler · İzinli subaylar  [tepki · hepsi · `harp.trablus = suruyor`]
Durum: Kılık değiştiren kurmaylar Mısır'dan ve Tunus'tan geçiyor. Her giden, Rumeli'de bir alayın aklı. Derne'de Enver mukavvaya mühür basıp para dağıtıyor. Gerilim: Enver "yüz subay daha"; Goltz ve Ahmed İzzet "Rumeli'nin kurmayı çölde olmaz"; Maliye altını Mısır'dan geçiremez.
Seçenekler: **1 Hepsine izin, gizli tahsisat (tarihî)** → `ordu o_trablus guc +14 moral +12`, `ordu o_trablus kumandan = enver`, `kisi mustafa_kemal = gorevde` (Derne), `ordu o3 moral -5`, `ordu o3 guc -4`, enver tutum +10 · C8'de "kurmaylar çölde" · bedel: hazine −7. **2 Enver ve bir avuç subay gitsin; Mustafa Kemal ile Fethi Rumeli'de kalsın** → `ordu o_trablus guc +7`, `ordu o_trablus kumandan = enver`, `kisi mustafa_kemal = gorevde` (3. Ordu; tutum −5), `ordu o3 moral +4` · `harekat_kumanova` 2 güçlenir. **3 Yasaklayın** → enver tutum −20, `cephe trablus -15`, `ordu o3 guc +3`, guven arap −10 · tepki `lozan_1912` zayıf masa.
Okur: `c7_*`, `subay_siyaset`. Kaynak: {EN:113} yollar, bedevi eğitimi, kâğıt para · {EN:104} Balkan Harbi çıkınca dönüş, yetişememe · {MA:745} Sünusilerle ittifak · {HO:88} Yemen, Trablus, Havran, Arnavutluk'un yuttuğu insan gücü.

### 1911-10 · carikov · Çarikov'un teklifi  [zorunlu · hepsi · koşulsuz]
Durum: Rus sefiri teklif getirdi: Rus harp gemileri Boğazlar'dan geçsin, doğuda demiryoluna izin çıksın; Petersburg da Balkanlar'da statükoyu tutsun. Gerilim: Said Paşa yalnızlıktan kurtulmak; Kâmil "bir devlete değil, birkaçına"; Harbiye Boğaz'ın anahtarını vermez.
Seçenekler: **1 Rusya'yla gizli müzakereyi yürütün** → iliski RU +18 IN −12 AL −6 AV −6 · `balkan_kapi`'da Sofya ve Belgrad'a Rus freni (`sofya_esik` eşiği düşer) · bedel: mesruiyet −6, dogu_ikmal'de Rus payı (P5 okur: `iliski.RU`). **2 Yalnız Rusya'yla olmaz; çok devletli bir düzen önerin (tarihî)** → iliski RU −3 IN +3, `kisi said_pasa tutum +5`; kimse yanaşmaz · yalnızlık sürer. **3 Teklifi Londra'ya ve Viyana'ya gösterin** → iliski IN +8 AV +6 RU −14 · bedel: Rus elçileri Sofya'da ve Belgrad'da ittifakı hızlandırır (`balkan_kapi` pahalı).
Okur: `demiryolu`, `hat_93`. Kaynak: {CH:97} Neratov'un şartları: Boğazlar, doğu demiryolu, gümrük · {CH:98} Said ve Asım'ın tek devlet yerine birkaç devletle anlaşma isteği · {CH:180} Rus elçilerinin Sırp-Bulgar antlaşmasını teşviki.

### 1911-11 · hurriyet_itilaf · Bir oy farkla  [zorunlu · hepsi · koşulsuz]
Durum: Bütün muhalefet tek çatıda: Hürriyet ve İtilaf. İstanbul'daki ara seçimi bir oyla aldılar. [cemiyet: size karşı · ahrar: sizin fırkanız, ama Damat Ferid ile birlikte geliyor · saray: hanedandan destekçisi var.] Gerilim: Talat erken seçim; Kâmil (ahrar) "bir oy bir halk değildir"; Mahmud Şevket kabineye fırkacı sokmaz.
Seçenekler: **1 35. maddeyi değiştirip Meclis'i feshettirin (tarihî)** → `mesrutiyet = kisitli`, `kisi damat_ferid tutum -10` · tepki `secim_1912` +3ay · bedel: iliski IN −4. **2 Üç nezaret verin, harp kabinesi kurun** → `kisi damat_ferid = gorevde`, `mesrutiyet = acik`, mesruiyet +10, guven arap +5 arnavut +5, `kisi talat tutum -8` · tepki `secim_1912` 3 ucuz; `halaskar*` yumuşar. **3 Fırkayı kapatın** → `kisi sadik_bey = surgun`, `kisi damat_ferid = bosta`, guven arap −6 arnavut −8, subay +10 · tepki `halaskar` ağır.
Okur: `subay_siyaset`, `tahtin_hesabi` 2. Kaynak: {SA:51} 21 Kasım, 11 Aralık'ta bir oyla kazanılan seçim, fesih · {JT:94} 35. madde değişikliği, Lütfi Fikri'nin sözü · {MA:746} fırkanın eleştirileri.

### 1912-01 · donanma_programi · Altı dretnot  [zorunlu · hepsi · koşulsuz]
Durum: Meclis beş yılda on sekiz milyon liralık programı onayladı: altı dretnot, yirmi muhrip, altı denizaltı. Halk iki milyon altın topladı. Tersanemiz yok; her tekne Avrupa'nın izniyle. Gerilim: Bahriye dretnot; Harbiye Edirne hattına ikinci ray; Cavid iki harbin ortasında gülmüyor.
Seçenekler: **1 Dretnotları İngiltere'ye ısmarlayın (tarihî)** → `donanma_hal = dretnot`, iliski IN +8 YU −10 · P5: İngiltere'de yapılan iki gemi · bedel: hazine −14; hiçbiri 1912'ye yetişmez. **2 Küçük ve çabuk: muhrip, denizaltı, Çanakkale'ye mayın** → `donanma_hal = kucuk`, donanma +9, `ordu o1 ikmal +5` · `bogaz_1912` ve `averof_1912`'de işler · bedel: hazine −9. **3 Halkın parasını denize, devletinkini raya: Edirne hattına rampa** → rumeli_ikmal +14, `kisi bahriye_nazir tutum -15`, `ordu o2 ikmal +8` · bedel: hazine −8, donanma −4.
Okur: `averof_1909`, `c7_*`. Kaynak: {DU:239} 6 Ocak 1912 programı, iki milyon altın · {HO:87} yıllarca ne hat, ne yol, ne köprü yapılması · {HO:88} tek hat, yetersiz rampa.

### 1912-02 · secim_1912 · Sandık ve sopa  [zorunlu · hepsi · koşulsuz]
Durum: Seçim harp içinde. Valiler kimi seçeceğini soruyor; Arnavut beyleri mebusluğunu, Mekke şerifi iki oğlunu bekliyor. Gerilim: Talat "kaybedersek harbi de kaybederiz"; muhalefet açık sandık; valiler emir.
Seçenekler: **1 Vilayetlere sopa gösterin (tarihî)** → `mesrutiyet = kisitli`, guven arnavut −14, `kisi ismail_kemal tutum -20` · tepki `arnavut_1912`, `halaskar` · 270 mebustan 6'sı muhalif. **2 Sandığa dokunmayın** → `mesrutiyet = acik`, guven arnavut +6 arap +6, mesruiyet +10, `eger (koltuk = cemiyet & mesruiyet < 45): koltuk ahrar` · bedel: kabineyi kaybedebilirsiniz. **3 Harp bitene kadar erteleyin** → `mesrutiyet = tatil`, `kisi damat_ferid tutum -8`, mesruiyet −8 · tepki `halaskar`: "Meclis nerede?" · [`hurriyet_itilaf` 2 seçildiyse bedel yarıya iner].
Okur: `hurriyet_itilaf`, `serif_1908` (Hüseyin'in oğulları Meclis'te). Kaynak: {SA:51} 270/6, "sopalı" · {MA:747} basın ve cemiyet kanunlarının kullanılması · {AL:85} Abdullah Mekke, Faysal Cidde mebusu · {JT:477} seçilmesi engellenen mebusların Arnavut isyanına önderliği.

### 1912-02 · beyrut_1912 · Beyrut limanında iki gemi  [zorunlu · hepsi · `harp.trablus = suruyor`]
Durum: İtalyan filosu Beyrut'ta iki küçük gemimizi batırdı, kıyıdaki evler vuruldu, siviller öldü. Osmanlı şehirlerinde yaşayan İtalyan tebaası ise yerinde duruyor. Gerilim: Asım Bey ölçülü cevap; Talat iktisadî harp; Şam valisi "halk konsolosluğa yürüyor".
Seçenekler: **1 Suriye, Beyrut, Halep ve Kudüs'teki İtalyanlar on beş günde çıksın (tarihî)** → iliski IT −12, guven arap +5; din adamları ve öteki vilayetler hariç · masada küçük koz. **2 Bütün İtalyanlar çıksın, kapitülasyonları İtalya'ya karşı kaldırın** → `eger (iliski.FR >= 0): iliski FR -8`, iliski IT −25, sanayi +6, guven turk +6 · `usi`'de kapitülasyon maddesi kozunuz olur · bedel: hazine −5, borsa. **3 Sınır dışı yok; öfkeyi Trablus'a tahsisata çevirin** → `ordu o_trablus ikmal +10`, `cephe trablus +5`, iliski FR +5, guven arap +2 · bedel: hazine −6, sokak "zayıf" der.
Okur: `bosna_1908` 1 (boykot tecrübesi), `gonulluler`. Kaynak: {CH:150} 24 Şubat baskını, 26 Şubat kısmî sınır dışı, 15 gün · {CH:124} boykot, imtiyazların feshi, memurların çıkarılması.

### 1912-04 · bogaz_1912 · Çanakkale'nin topları  [zorunlu · hepsi · `harp.trablus = suruyor`]
Durum: 18 Nisan: İtalyan filosu tabyaları dövdü, geçemedi; ardından Rodos ve On İki Ada. Boğaz kapalı, Rus tahılı bekliyor, bütün Avrupa bağırıyor. Gerilim: Harbiye kapalı kalsın; Kâmil ticaret gemisi geçsin; Bahriye adalara.
Ortak etki: `il oniki_ada ~IT` (2 tutarsa yarısı).
Seçenekler: **1 Boğaz'ı bütün gemilere kapatın, sonra ticarete açın (tarihî)** → iliski RU −8 IN +4, `ordu o1 ikmal +4` · Boğaz'ın kapanabildiği görüldü (P5 `bogaz` okur: `ordu.o1.ikmal`). **2 Filoyu Rodos'a çıkarın** [koşul: `donanma_hal = kucuk | (donanma >= 60 & donanma_hal != halic)`] → donanma −12, `eger (donanma >= 60): il oniki_ada OS`, guven rum +3, `kisi rauf tutum +10` · bedel: kasımda Yunan'a karşı eksik tekne. **3 Adaları bırakın; Boğaz'a mayın, ağır top, projektör** → donanma +4, `ordu o1 ikmal +10`, `kisi mahmud_sevket tutum +5` · bedel: hazine −6; adalar rehin (`usi`).
Okur: `donanma_programi`, `averof_1909`, `donanma_hal`. Kaynak: {CH:164} 18 Nisan, tabyalar hasarlı, geçilemedi; Boğaz bütün gemilere kapandı · {CH:165} Rus ve İngiliz tepkisi · {CH:171} On İki Ada nisan sonu–mayıs.

### 1912-06 · lozan_1912 · İki liman ve bir prens  [zorunlu · hepsi · `harp.trablus = suruyor`]
Durum: Said Halim Paşa Lozan'da, çantasında tek kelime: özerklik. Sadrazamın dört maddesi hazır: İtalya'ya iki liman, gerisi Müslüman bir prense. Gerilim: Cavid "her ay bir tümen parası"; Cemiyet'in kulüpleri "bırakan yıkılır"; Mahmud Şevket Balkan'ı imkânsız görür.
Seçenekler: **1 Özerklik deyip zaman kazanın (tarihî)** → harp sürer, `ordu o_trablus moral +4`, iliski FR −3 · tepki `usi` (1912-10) · bedel: hazine −8. **2 Dört maddeyi kabul ettirin** [koşul: `hat.trablus >= 2`] → `harp trablus dur`, `trablus = direnis`, `il trablusgarp ~IT`, iliski IT +10, `kisi enver = gorevde` (dönüyor), guven arap −4 · deniz açılır: C8'de asker gemiyle taşınır, kurmaylar yetişir · bedel: mesruiyet −8. **3 Bedelle bırakın, adaları ve subayları geri alın** → `harp trablus dur`, `trablus = satildi`, `il trablusgarp IT`, `il oniki_ada OS`, hazine +12, `ordu o3 guc +5`, enver tutum −15, guven arap −14 · bedel: mesruiyet −12; Aziz Ali gibi Arap subaylar küser (`arap_kongresi`).
Okur: `hat.trablus`, `gonulluler`, `c7_*`. Kaynak: {CH:193} dört madde: iki liman, Müslüman prens, imtiyaz · {CH:194} "özerklik kelimesi" · {CH:197} İtalyan karşı talepleri · {SA:53} Cemiyet'in Trablus'u bırakan imzadan kaçması.

### 1912-07 · halaskar_saray · Yıldız'a gelen mektup  [zorunlu · saray · yuva halaskar_1912 · `koltuk = saray` · alternatif]
Durum: Manastır'da on iki subay dağda; imzasız bir mektup sarayın içinden padişahın masasına bırakıldı: "Meclis, hesap, yeni hükûmet." 1908'de bastırılan ya da önden kesilen soru geri geldi. Gerilim: Mabeyinci tutuklama; Kâmil Paşa "beni çağırın"; Serasker kimin sadık olduğunu bilmiyor.
Seçenekler: **1 Seçimi ilan edin, Kâmil Paşa'yı çağırın** → `mesrutiyet = acik`, `koltuk ahrar`, `kisi kamil = gorevde`, subay −12, mesruiyet +8. **2 Mektubun sahibini arayın** → `ordu o3 moral -14`, `kisi talat = surgun`, `istihbarat = jurnal`, subay +12 · tepki `babiali_saray` ağır. **3 Maaş, terfi, manevra: orduyu işle meşgul edin** → `ordu o2 moral +8`, `ordu o3 moral +8`, `kisi goltz = gorevde`, subay −6 · bedel: hazine −12; manevrada tanışan subaylar.
Okur: `devrim_1908`, `mart_31`, `subay_siyaset`. Kaynak: {SA:52} on iki subayın dağa çıkması, beş subaylık örgütün çok subay adına konuşması · {NI:19} manevra korkusu. Sarayda geçen sürüm tasarımdır.

### 1912-07 · halaskar_ahrar · Sizi kurtarmaya geldiler  [zorunlu · ahrar · yuva halaskar_1912 · `koltuk = ahrar` · alternatif]
Durum: Halaskâr Zabitan sizin için mektup yazıyor: Meclis kapansın, Cemiyet'in kulüpleri dağılsın. Destekleri hoş, usulleri 1908'in aynısı. Gerilim: Sadık Bey kabul; Ahmed Muhtar "bugün sizi kurtaran yarın beni indirir"; Talat kulislerde uzlaşma arar.
Seçenekler: **1 Mektubu geri çevirin, yazanları emekli edin** → `kisi sadik_bey = surgun`, mesruiyet +10, `ordu o3 moral -4`, `kisi talat tutum +10` · `babiali`'de Talat pazarlığa açık. **2 İsteklerini yapın: Cemiyet'i kapatın** → `kisi talat = bosta`, `kisi enver tutum -20`, `mesrutiyet = kisitli`, iliski IN +5 · tepki `babiali`. **3 Büyük Kabine: Gazi Muhtar sadarete, Cemiyet'ten iki nazır** → `kisi ahmed_muhtar = gorevde`, `kisi huseyin_hilmi = gorevde`, `kisi talat = gorevde`, `ordu o2 moral +6` · bedel: her karar üç gün gecikir (rumeli_ikmal −4).
Okur: `subay_siyaset`, `hurriyet_itilaf`. Kaynak: {CH:200} grubun istekleri: subay ya ordu ya siyaset · {SA:52} Büyük Kabine'nin adları · {SA:53} meclisin feshi için 48 saatlik ültimatom.

### 1912-07 · halaskar · Kurtarıcı Subaylar  [zorunlu · cemiyet · yuva halaskar_1912 · koşulsuz (son sürüm)]
Durum: Meclis 194'e 4 güven verdi, sadrazam yine de istifa ediyor: Rumeli'deki subaylar emri dinlemiyor, dört paşa Harbiye'yi geri çevirdi, Trablus'u bırakacak imza kapıda. Gerilim: Talat "çekilelim, imzayı onlar atsın"; Hüseyin Cahid sonuna kadar; Nâzım Paşa ordunun tamamını ister.
Seçenekler: **1 Çekilin; Büyük Kabine kurulsun (tarihî)** → `koltuk ahrar`, `kisi ahmed_muhtar = gorevde`, `kisi nazim_pasa = gorevde`, `kisi mahmud_sevket = bosta`, `kisi said_pasa = bosta`, `mesrutiyet = tatil` (ağustos feshi) · bedel: Cemiyet yeraltına döner. **2 Nâzım'a ordunun kumandasını verip masada kalın** → `kisi nazim_pasa = gorevde`, `ordu o2 kumandan = nazim_pasa`, `kisi mahmud_sevket = bosta`, `ordu o3 moral +4` · bedel: harekât planı artık onun (`harekat_kirkkilise`'de 2 zorlaşır). **3 Sopalı Meclis'i kendiniz feshedin, temiz seçim vaat edin** → `mesrutiyet = acik`, mesruiyet +10, guven arnavut +8, `kisi enver tutum -8` · bedel: kasım seçimi harbe denk gelir. **4 Subay ya ordu ya siyaset: kanunu iki tarafa da uygulayın** [koşul: `sec.subay_siyaset = 1`] → `kisi mustafa_kemal tutum +10`, `ordu o2 moral +6`, `ordu o3 moral +6`, koltuk kalır.
Okur: `secim_1912`, `subay_siyaset`, `hareket_ordusu`. Kaynak: {SA:52} Halaskâr, 15 Temmuz 4'e karşı 194, istifa · {SA:53} Trablus imzasından kaçış, ağustos feshi · {CH:200} Mahmud Şevket'in ikilemi · {CH:201} Nâzım'ın ordunun kumandasını şart koşması.

### 1912-08 · arnavut_1912 · Dört vilayetin listesi  [zorunlu · hepsi · `arnavutluk != kayip`]
Durum: İsyancılar Üsküp yolunda; ağustosta liste geldi: Arnavutça mektep, yerli memur, askerlik yurdunda, eski nazırlar divan-ı harbe. Eylülde cevap bekliyorlar. [`arnavutluk = sadik` ise liste silahsız, mebusların imzasıyla gelir.] Gerilim: Ahmed Muhtar verin bitsin; Talat "nazırları mı yargılatacaksınız"; Belgrad ve Çetine listeyi bizden dikkatli okuyor.
Seçenekler: **1 Hepsini kabul edin (tarihî)** → `arnavutluk = ozerk`, guven arnavut +18, `ordu o3 guc +5` (dağdaki taburlar iner), `kisi talat tutum -10` · bedel: iliski SR −10 RS −8 YU −6: paylaşacakları toprak "Arnavut" olmadan acele ederler. **2 Mektep ve memur evet, birleşik vilayet hayır** → guven arnavut +8, `ordu o3 guc +2`, `kisi ismail_kemal tutum -5`, `eger (arnavutluk = isyan & guven.arnavut >= 40): olgu arnavutluk = sadik` · bedel: hazine −4. **3 Taburları bir kez daha dağa** → `arnavutluk = isyan`, `ordu o3 guc -8 moral -8`, guven arnavut −15 · bedel: C8'de Garp Ordusu'nun arkası düşman.
Okur: `kosova_1910`, `malisor_1911`, `secim_1912`. Kaynak: {CH:226} 9 Ağustos talepleri, 4 Eylül kabulü, nazırların divan-ı harbi · {MA:749} "hemen hemen bağımsız" · {SA:54} Arnavut siyasetinin bozgundaki payı.

### 1912-06 · balkan_kapi · "İmanım kadar eminim"  [zorunlu · hepsi · koşulsuz]
Durum: Hariciye Nazırı Balkanlar'dan imanı kadar emin; haziranın ikinci yarısında Sırp-Bulgar ittifakının haberi geliyor. Belgrad Sofya'sız, Atina filosuz kimseye yaramaz: ittifakın iki menteşesi var ve ikisine birden para yetmez. Gerilim: Kâmil Sofya; Cavid (Selanikli) Girit'i verip Atina'yı alın; Harbiye en ucuz diplomasinin silah altında tabur olduğunu söyler.
Seçenekler: **1 Sofya'ya gizli murahhas: Makedonya'da Bulgar mektebi, kilise, af; Trakya sınırına güvence** → iliski BU +14, guven bulgar +8 rum −6 · tepki `sofya_esik` +3ay · bedel: hazine −5, mesruiyet −4. **2 Atina'ya Girit'i ve bir adalar statüsünü verin, filosunu evinde tutsun** → `girit = yunan`, `il girit YU`, iliski YU +16, guven rum +6 · tepki `sofya_esik` +3ay · bedel: mesruiyet −8, guven turk −5. **3 Islahat sözüyle oyalayın (tarihî)** → `balkan_ittifak = tam`, iliski IN +3 RU +2. **4 Bükreş'e yaslanın: Bulgaristan'ın sırtına bir Romen ordusu** → `balkan_ittifak = tam`, iliski RO +16 BU −6 AV +4 · C8'de Bulgarlar kuzeyde tümen bırakır (`cephe trakya +6`); 1913'te Romanya daha erken yürür · bedel: hazine −4.
Okur: `makedonya`, `girit`, `dogu_rumeli`, `harp_1897`, `carikov`. Kaynak: {DU:17} Asım Bey'in "imanı kadar emin" oluşu · {CH:180} mart ve mayıs antlaşmaları, haberin haziran sonunda gelmesi · {MA:751} Venizelos'un Nisan 1911 önerisi, tarafların ayrı hesapları · {CH:231} Karadağ'ın parayla katılması. Tek devletin koparılması tasarımdır; dayanağı ittifakın ikili ve geç kurulmasıdır.

### 1912-09 · terhis_1912 · Yüz yirmi tabur  [zorunlu · hepsi · koşulsuz]
Durum: Eylül. Mahmud Şevket'in yıl boyu silah altında tuttuğu yetmiş bin eğitimli er evine gitmek istiyor; hazine maaşı ödeyemiyor; elçiler de gerginliğin düşmesini istiyor. Gerilim: Maliye terhis; Goltz savunma planı için sayı ister; Nâzım (ya da Mahmud Şevket) tereddütlü.
Seçenekler: **1 Terhis edin (tarihî)** → `rumeli_ordusu = terhis`, `ordu o2 guc -12`, `ordu o3 guc -12`, hazine +10 · üç hafta sonra aynı adamlar yanlış kıtaya döner (rumeli_ikmal −6). **2 Yarısını gönderin, tüfek ve elbise taburda kalsın** → `rumeli_ordusu = tam`, `ordu o2 guc -4`, `ordu o3 guc -4`, `ordu o3 moral -4` · bedel: hazine −5. **3 Hiçbirini göndermeyin, Trakya'da manevra yapın** → `rumeli_ordusu = tam`, `ordu o2 moral +8 ikmal +6`, `eger (ordu_reformu = mektep): olgu ordu_reformu = tam`, iliski BU −4 · bedel: hazine −15.
Okur: `ordu_reformu`, `cavid_borc` 3 (yedek yok: 2 ve 3'te guc etkisi yarım), `lozan_1912` (harp bittiyse para var). Kaynak: {DU:17} 120 tabur = 70.000 er · {DU:43} Arnavutluk ve Trablus'un yükü · {DU:138} eylülde terhis, 24 Eylül'de yeniden çağrı, Trakya'da 20.000 kişi bile kalmaması · {DU:60} erlerin kendi kıtasına gönderilememesi.

### 1912-09 · sofya_esik · Eşikteki imza  [tepki · hepsi · yalnız `balkan_kapi` 1 ya da 2'den · alternatif]
Durum: Murahhas son metinle döndü. Sofya (ya da Atina) iki şeye bakıyor: Rumeli'de kaç tabur silah altında, İtalya'yla harp bitti mi. Petersburg'un elçisi aynı koridorda bekliyor. Gerilim: Kâmil imza; Talat "verdiğimizi kimseye anlatamayız"; Harbiye sayıyı gösterir.
Seçenekler: **1 İmzalayın** [koşul: `rumeli_ordusu = tam & (iliski.BU >= 5 | iliski.YU >= 5 | iliski.RU >= 10)`] → `balkan_ittifak = catlak`; `eger (sec.balkan_kapi = 1): iliski BU +10; makedonya = islahat`; `eger (sec.balkan_kapi = 2): iliski YU +10` · C8 `c8_catlak` · bedel: hazine −6. **2 Şart yükseltin: önce onlar seferberliği durdursun** → `eger (rumeli_ordusu = tam & iliski.RU >= 10): olgu balkan_ittifak = catlak`, değilse `balkan_ittifak = tam`, mesruiyet +4. **3 Masadan kalkın, metni gazetelere verin** → `balkan_ittifak = tam`, iliski SR −4, müttefikler arasında kuşku: `cephe makedonya +5` · bedel: verilen (Girit, mektep) geri gelmez.
Okur: `terhis_1912`, `carikov`, `balkan_kapi`. Kaynak: {CH:231} Bulgar konseyinin 26 Ağustos kararı, eylülde askerî antlaşma · {CH:256} Rusya ve Avusturya'nın son dakikada seferberlikten vazgeçirme çabası. Olay tasarımdır.

**Köşe haberleri:** Temmuz 1911 gazeteci Zeki Bey sokakta vuruldu ({YA:77}) · Mart 1912 Türk Ocağı ({MA:748}) · Mayıs 1912 Faysal Bey Cidde mebusu olarak İstanbul'da ({AL:86}) · Ağustos 1912 Makedonya'da Bulgar komitacılarının eylemleri ({SA:53}).

---
