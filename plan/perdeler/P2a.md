# P2 · 1879–1895 · "Tahtın bekçileri"

> Paketler: **P2a** = 1879–1886 (24 olay) · **P2b** = 1887–1895 ilkbaharı (24 olay). Koltuk bütün perdede `saray` (Abdülhamid); aşağıda tekrar yazılmadı.
> Yazan: olayı bu brifteki kararla yaz, yeniden araştırma yapma. "tasarım" denen yer kaynaksızdır; metinde tarih diye sunma.

## 1. Perdenin sorusu

93 Harbi bitti, devlet ayakta ama parasız, gemisi soğuk, sarayı korkuyor. Oyuncu bu perdede tek tek olaylara değil, **devleti kimin ayakta tutacağına** karar verir: alacaklı mı, jurnalci mi, Alman subayı mı, aşiret reisi mi, meclis mi? Her bekçi bir derdi bugün çözer, yarın kendi başına bir güç olur. En keskin ikilem askerdir: orduyu Kahire'ye, Filibe'ye, Van'a yollamak toprağı kurtarabilir; ama "payitahttan çıkan tabur tahtı korumaz" diyen jurnal her seferinde masada durur. Perdenin sonunda oyuncu bir büyük harp kaybetmiş ya da kazanmış olmayacak; ama 1897'nin, 1908'in ve 1914'ün ordusunu, borcunu, hattını ve düşmanlarını seçmiş olacak.

İplikler (`iplik:` alanı):
- `kasa`: Muharrem Kararnamesi → Reji → Ziraat Bankası → kilometre teminatı.
- `misir`: Hıdivin azli → Urabi → İskenderiye → Wolff → Sina.
- `yildiz`: meclis, Midhat, jurnal, Goltz, donanma, Filibe, Tıbbiye (asker ve söz korkusu).
- `dogu`: konsoloslar → jandarma/ıslahat/alaylar → Erzurum, Kumkapı, Merzifon → Sason.

## 2. Girdi / çıktı

### Giren olgular ve okundukları yer

| Olgu | P2'de nasıl okunur |
|---|---|
| `iflas` | `muharrem` düğümünün sürümünü seçer (anlaşmalı/iç kesinti → `yerli` yolu açılır); `reji`de alacaklının dili |
| `mesrutiyet` | `meclis_1880`; `muharrem` (meclis kefaleti); `kumkapi` (Ermeni mebuslar kürsüde); `son_sayfa`; `yildiz_cadiri` |
| `midhat` | `altilar_notasi` (doğuya umumi vali), `yildiz_cadiri`, `midhat_1884` |
| `plevne` | `goltz` (Osman Paşa'nın yerli kurmay seçeneği); `filibe` danışman sözü |
| `hat_93` | `jurnal_sandigi` (Ayastefanos korkusu), `filibe` (geçit garnizonu) |
| `berlin` | `dogu_heyetleri`, `teselya`, `muharrem`, `filibe` |
| `kibris` | `dogu_heyetleri`, `iskenderiye`, `wolff` (kira → İngiltere'nin sözü tutmadığı koz; reddedildi → Londra soğuk) |
| `elviye` | `halic_1886` (Batum serbest limanı), `dogu_karari` (Kars bizdeyse sınır derinliği) |
| `muhacir` | `teselya`, `ziraat_bankasi`, `ankara_gari` |
| `taht` | `hamid` varsayılır; her olay bununla yazılır, koşul konmaz |

`mesrutiyet`i ilk koyan P1'dir ama P2 onu **değiştirebilir** (`meclis_1880`); `midhat = taif` tarihî olarak ancak burada doğar; `muhacir` iki yerde `iskan`a dönebilir. Kayıttaki "koyan" alanıyla çelişmez: son değiştirenin izi gösterilir.

### Çıkan olgular (hepsi P2'de konur)

| Olgu | Koyan olay (P2) | P2 içinde okuyan | Sonraki perdeye sözümüz |
|---|---|---|---|
| `borc_idare` | muharrem, reji | reji, kaulla, ziraat_bankasi, tahliye_gunu | P3 kilometre teminatı ve 1903 borç birleştirmesi, P4 1910 borçlanması, P6 masa |
| `tutun` | reji, tutun_1884, gir_reji | tutun_1884, ziraat_bankasi, yaftalar | P3 maaş isyanları/kaçakçı, P4 1913 imtiyaz uzatması |
| `misir` | nil_iki_bayrak / gec_vapurlar, iskenderiye, hasan_fehmi, iki_komiser, wolff, tahliye_gunu, kamil_layihasi | iki_komiser, wolff, sina_fermani, kizildeniz | P3 Taba, P5 Kanal, P6 masa |
| `dogu_rumeli` | filibe, filibe_girdik / gecit_camuru | rumeli_1893, kaulla | P3 Makedonya'da Sofya'nın eli, P4 1908 Bulgar istiklali |
| `istihbarat` | jurnal_sandigi, sanasaryan, son_sayfa | goltz, halic_1886, tibbiye, sanasaryan, serif_huseyin | P3 cemiyet, P4 1908 |
| `ordu_reformu` | goltz, kayzer_1889 | halic_1886, dogu_karari, sason, kayzer_1889 | P3 1897, P4, P5 |
| `donanma_hal` | halic_1886, gir_halic | kizildeniz, iskenderiye, zelzele | P3 1897 Haliç çıkışı, P4 Adalar |
| `dogu_siyaseti` | dogu_heyetleri, altilar_notasi, hincak, dogu_karari | altilar_notasi, musa_bey, kumkapi, sason | P3 `dogu_1895`, P4, P5 |
| `demiryolu` | gir_ankara, kaulla, ankara_gari | kaulla, ankara_gari, ziraat_bankasi | P3 1899/1903 imtiyazı, P5 ikmal, P6 |

**Tarihî çıkış:** duyun · reji · ingiliz · bulgar · jurnal · kagitta · halic · hamidiye · alman; `midhat = taif` ve `kisi.midhat = oldu`.
**Ordu/ilişki beklentisi (P3'e giriş bandı):** ordu 30–60, donanma 15–55, `ordu.o2.guc` 35–60, `ordu.o4.guc` 35–60; `iliski.AL` +10…+45, `iliski.IN` −45…+20, `iliski.RU` −20…+20, `iliski.FR` −20…+25; `guven.ermeni` 20–65, `guven.kurt` 25–70; `subay` 15–50; `dogu_ikmal` 15–40, `guney_ikmal` 15–40, `rumeli_ikmal` 30–50.

### Ordu ve kişi id'leri

Ordular: `o1` Hassa (İstanbul), `o2` Edirne, `o3` Selanik–Manastır, `o4` Erzurum–Erzincan, `o5` Şam, `o6` Bağdat, `o7` Yemen. *(Ordular.md farklı id verdiyse yalnız id'yi değiştir.)*
Var olan kişiler: `said_pasa` `kamil` `midhat` `goltz` `hobart` `hasan_husnu` `osman_pasa` `ahmed_muhtar` `maliye_nazir`. **Kisiler.md'ye eklenecek:** `hayreddin` (Tunuslu; sadrazam 1879), `abidin_pasa` (Hariciye 1880; sonra Ankara valisi), `abdurrahman_nurettin` (sadrazam 1882), `cevad_pasa` (sadrazam 1891–95), `yusuf_riza` (mabeyn hizbi, Rusya'ya yakın), `urabi`, `tevfik_hidiv`, `halim_pasa`, `dervis_pasa`, `zeki_pasa` (4. Ordu müşiri), `patrik_asikyan`, `ormanyan` (Erzurum piskoposu), `serif_huseyin`, `afgani`, `mizanci_murad`, `ibrahim_temo`, `musa_bey`, `galata_bankeri`, `elci_in` `elci_fr` `elci_ru` `elci_al`.

**Masada kim var** (danışman seçerken): Hayreddin 1878-12→1879-07 · Arifi →1879-10 · Said →1880-06 · Kadri →1880-09 · Said →1882-05 · Abdurrahman Nurettin →1882-07 · Said →1885-09 · Kâmil →1891-09 · Cevad →1895-06. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 164]].
Danışman çizgileri: Said = devletin hukuku, gerekirse asker; Kâmil = İngiltere'yle anlaş, işi bitir; Osman Paşa = ordu ve gurur; Yusuf Rıza = "Petersburg'u kızdırma"; Maliye = "kim ödeyecek"; mabeyn/jurnalci = "tabur saraydan uzaklaşmasın".

**Yazım kuralları (bu perdeye özgü)**
- `mesrutiyet = acik | kisitli` ise en az on olayda kısa bir "Meclis" paragrafı ya da mebus sözü bulunsun (en azından: muharrem, goltz, filibe, kumkapi, kaulla, son_sayfa, dogu_karari, sason, reji, tutun_1884).
- `istihbarat = jurnal` iken asker sevkeden her seçeneğin sonucuna bir jurnal satırı eklenir ve kumandanın tutumu −5 olur; seçenek **kilitlenmez**.
- Aynı perdede geçen karar `sec.id = n` ile de okunabilir; perdeler arası yalnız olgu, kişi, ordu, ilişki, il.
- Büyük sayılar: küçük 3–5, orta 8–12, büyük 15–25. Aşağıda sayı yazılmadıysa küçük kalsın.

---

## 3a. P2a · 1879–1886

### 1879-02 · dogu_heyetleri · Doğuya giden üç heyet  [zorunlu · iplik dogu · yer van · —]
Durum: Hayreddin Paşa Van'a, Diyarbekir'e, Halep'e içinde birer Ermeni üye bulunan heyetler yolluyor; arkalarından İngiliz askerî konsolosları geliyor. Jandarma lazım, para yok. Hayreddin düzen ister; Maliye "rapor bedava" der; mabeyn konsolosu casus sayar.
Seçenekler:
1. Heyetler rapor yazsın, jandarma sonraya kalsın (tarihî) → `dogu_siyaseti` ihmal kalır · `guven ermeni -4; asayis van -4` · okur altilar_notasi · kâğıttan ibaret söz.
2. Van ve Diyarbekir'de karma jandarma çekirdeği kur → `olgu dogu_siyaseti = jandarma; asayis van +8; guven kurt -6; hazine -10` · maaşı 1880'de sorulur (altilar_notasi sürüm 1).
3. Konsolosları liman şehirlerinde tut, vilayete sokma → `iliski IN -12; iliski RU +8; guven kurt +5` · İskenderiye'de İngiltere'nin sesi sertleşir.
Okur: `kibris = kira` → "adayı ıslahat sözüyle aldılar, şimdi sözü bizden istiyorlar"; `berlin = hafif` → madde yumuşak, 3'ün cezası yarı. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 161]] (heyetler, Ermeni üye, konsoloslar, boş hazine) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 694]] (61. madde, İngiliz temsilciler, Rus itirazı).

### 1879-06 · hidiv_azli · Kahire'nin borcu  [zorunlu · iplik misir · yer kahire · —]
Durum: Fransa ve İngiltere borcunu ödemeyen İsmail Paşa'nın azlini padişahtan istiyor. Mabeyn yerine Mehmed Ali'nin oğlu Halim'i, vükela Tevfik'i ister. Azil fırsatı 1873 fermanındaki geniş imtiyazları da geri almaya yarar.
Seçenekler:
1. İsmail'i azlet, Tevfik'i tayin et, fermana ordu ve borç sınırı koy (tarihî) → `kisi tevfik_hidiv = gorevde; iliski FR -3; itibar +4` (ordu 18 bin, istikraz izne bağlı) · zayıf hıdiv 1881'de asker ister.
2. Halim Paşa'yı gönder, imtiyazı eski hâline döndür (alternatif) → `kisi halim_pasa = gorevde; guven arap +6; iliski FR -12; iliski IN -8` · Vataniler 1881'de hıdivle değil Avrupa'yla kavga eder.
3. Karışma; azil kararını isteyenler versin → `iliski IN +5; iliski FR +5; itibar -8; kisi hayreddin tutum -10` · Mısır'da söz hakkı küçülür: iskenderiye 2'nin masrafı artar.
Okur: `iflas = tek_tarafli` → elçi "siz de ödemediniz" der. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 547]] (Hayreddin'in yoklaması, Halim–Tevfik görüşmesi) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 400]] (18 bin asker, istikraz şartı, ferman tarihi).

### 1880-04 · meclis_1880 · Boş sıralar  [zorunlu · iplik yildiz · yuva meclis_1880]
Durum: İngiltere'de Gladstone kazandı; artık Avrupa'ya "meşrutiyetimiz var" demenin faydası azaldı. Kanunlar hâlâ "meclis toplandığında görüşülmek üzere" çıkıyor. Said Paşa düzenli bütçe ister, mabeyn sessizlik.
Sürümler: `meclis_1880_acik` [`mesrutiyet = acik | mesrutiyet = kisitli`; alternatif] ve koşulsuz `meclis_1880`.
Koşulsuz sürüm:
1. Kanun-ı Esasi salnamede dursun, meclis toplanmasın (tarihî) → `olgu mesrutiyet = tatil; iliski IN -4; kisi said_pasa tutum -5; subay +3` · 1890'da basın, 1889'da Tıbbiye bunu okur.
2. Meclisi yalnız bütçe için topla (alternatif) → `olgu mesrutiyet = kisitli; itibar +8; subay -5; kisi yusuf_riza tutum -10` · muharrem'de "mebuslar kefil" yolu.
3. Meclis yok, ama vilayet meclislerine bütçenin onda birini bırak → `guven arap +6; guven bulgar +4; guven ermeni +4; asayis suriye +5` · Beyrut mitingleri diner; altilar_notasi'nda söz hazırdır.
Açık sürüm (meclis çalışıyor, hesap soruyor): 1. Bütçeyi mebuslara aç → `mesrutiyet = acik; hazine -4; itibar +10` · 2. Hariciye ve askeri kürsüden çıkar → `kisitli` · 3. Kapat → `tatil; subay +8; kisi midhat tutum -15`.
Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 28]] (Nisan 1880'e kadar meclis toplanacakmış gibi davranılması, Gladstone) · [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 203]] (Beyrut'ta 1879–80 mitingleri).

### 1880-07 · altilar_notasi · Altı imza  [zorunlu · iplik dogu · yer babiali · —]
Durum: 11 Haziran'da altı devlet ortak nota verdi: 61. madde ne oldu? Hariciye Nazırı Abidin Paşa Diyarbekir'i gezmiş, rakam biliyor. Elçiler ikinci notayı eylülde verecek; aralarında yalnız İngiltere ısrarlı.
Seçenekler:
1. Nahiye, seyyar mahkeme ve %10 maarif payı vaat et, nüfus oranını yaz (tarihî) → `dogu_siyaseti` değişmez · `iliski IN -5; itibar +3; guven ermeni -5` · 1891'e kadar askıda.
2. Baker Paşa'nın teftişine göre jandarmayı fiilen kur → `olgu dogu_siyaseti = jandarma; hazine -12; iliski IN +8; guven ermeni +8; guven kurt -8` · 1890'da Erzurum'da el altında devlet kuvveti olur.
3. Petersburg'la anlaş: ıslahatı ikimiz de istemiyoruz → `iliski RU +15; iliski IN -10; kisi yusuf_riza tutum +8; guven ermeni -8` · Rusya Filibe'de yanımızda, Wolff'ta karşımızda durur.
4. Midhat Paşa'yı doğuya umumi vali yap [`!(midhat = taif)`; alternatif] → `olgu dogu_siyaseti = islahat; olgu midhat = gorevde; kisi midhat tutum +10; iliski IN +10` · yildiz_cadiri'nda "doğudan geri çağrı" sürümü.
Okur: `dogu_siyaseti = jandarma` ise "maaşı ödenmeyen çekirdek" paragrafı; sec.dogu_heyetleri = 3 ise nota daha sert. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 166]] (5 Temmuz cevabı) · [[The Armenian File (Kâmuran Gürün)#p. 168]] (jandarma, %10 pay) · [[The Armenian File (Kâmuran Gürün)#p. 169]] (Dufferin'in umumi vali talebi). Midhat'ın gönderilmesi tasarımdır.

### 1880-10 · jurnal_sandigi · Yıldız'ın gözü  [zorunlu · iplik yildiz · yer yildiz · —]
Durum: Zaptiye Nezareti kuruluyor; aynı anda saraya düzinelerle jurnal akıyor. Asılsızını cezalandırmak ihbarı keser, ödüllendirmek yalanı büyütür. Çırağan'ı yaşamış bir padişah için bu can meselesi.
Seçenekler:
1. Her jurnal okunsun, asılsızı da cezasız kalsın (tarihî) → `olgu istihbarat = jurnal; mesruiyet -3; subay +5; asayis istanbul +6` · goltz ve halic'te taburu, gemiyi, talimi yavaşlatır.
2. Zaptiye'yi kanuna bağla; imzasız jurnal yırtılsın → `olgu istihbarat = dar; kisi said_pasa tutum +8; hazine -5` · Sanasaryan ihbarı süzgeçten geçer.
3. Hafiye tutma; Hassa ordusunu büyüt, Osman Paşa'yı yanında tut → `istihbarat` yok kalır · `ordu o1 guc +8; ordu o2 guc -4; kisi osman_pasa tutum -8` · Tıbbiye'den haberin olmaz.
Okur: `hat_93 = ayastefanos` → "topları buradan duydunuz"; `mesrutiyet = acik` → mebuslar 2'yi ister. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 657]] (1880 Zaptiye Nazırlığı, saraya bağlı ihbar) · [[Enver (Murat Bardakçı)#p. 68]] (asılsız jurnalin cezasızlığı) · [[Enver (Murat Bardakçı)#p. 69]] (Osman Paşa'nın sarayda tutulması).

### 1881-05 · tunus · Bardo'da bir imza  [zorunlu · iplik misir · yer tunus · —]
Durum: Fransız askeri Tunus'ta; bey himayeyi 12 Mayıs'ta imzaladı. Kaybı önleyecek kuvvet yok; sorulan, **sıradakinin** (Trablus) nasıl korunacağı. İtalya da en az bizim kadar öfkeli.
Her seçenek: `il tunus ~FR`.
1. Protesto et, Trablusgarp garnizonunu artır (tarihî) → `asayis trablusgarp +10; guney_ikmal +5; iliski FR -5; hazine -4` · 1911'in hazırlığına ilk taş.
2. Sus; karşılığında Paris'ten borç masasında destek iste → `iliski FR +12; guven arap -8` · muharrem'de `yerli` yolunu ucuzlatır.
3. Hobart'ın gemilerini Sfaks açığında göster [`donanma >= 40`] → `guven arap +10; iliski FR -15; iliski IT +8; donanma -6; kisi hobart tutum +8` · 1886'da "gemiler çıkabildi" kozu.
Okur: `iflas`: Fransız alacaklının ağırlığı. Kaynak: [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 705]] (himaye, sembolik süzerenlik) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 349]] (Trablus kuvvetinin artırılması; İtalya'nın küsüp İttifak'a kayması).

### 1881-06 · yildiz_cadiri · Yıldız'da bir çadır  [zorunlu · iplik yildiz · yuva midhat_1881]
Durum: Abdülaziz'in ölümü yeniden açıldı; sanık, tahta çıkmanızı sağlayan Midhat Paşa. Saray bahçesindeki çadırda özel mahkeme kurulacak. Mabeyn idam ister; Said hukuku, İngiliz elçisi "Avrupa bakıyor"u söyler. *(Ay tasarım; kitaplar yalnız 1881 der.)*
Sürümler: `cadir_taif` [`midhat = taif`]: P1'den Taif'te geldi → "Taif'ten istida"; aynı dört seçeneğin hafifi · `cadir_itibarli` [`midhat = itibarli`]: iddianame aslında meclise karşı · koşulsuz `yildiz_cadiri` (doğudaysa `[eğer: sec.altilar_notasi = 4]` geri çağrı paragrafı).
1. Çadırda yargıla, idamı Taif'e çevir (tarihî) → `olgu midhat = taif; kisi midhat = surgun; subay +8; iliski IN -6; mesruiyet +4` · midhat_1884.
2. Davayı düşür, istediği gibi Midilli'ye çekilsin → `olgu midhat = surgun; subay -3; kisi yusuf_riza tutum -8` · 1884'te mektubu gelir.
3. Açık mahkemede yargıla, ne çıkarsa çıksın [`mesrutiyet != tatil | istihbarat = dar`] → `eger (mesrutiyet = acik): olgu midhat = itibarli; eger (mesrutiyet != acik): olgu midhat = gorevde; itibar +10; mesruiyet -8` · tahtın cinayetle değil, meclisle tartışıldığı ilk gün.
4. Kaçmasına göz yum → `olgu midhat = surgun; iliski IN +5; iliski FR +5; kisi midhat tutum -20` · Avrupa'da muhalefetin başı olur (P3).
Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 29]] (çadır, uydurma muhakeme, cezanın hafiflemesi) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 651]] · [[Sultanın Paşaları (Olivier Bouquet)#p. 493]] (Midhat'ın 1879'da Midilli'ye çekilme isteği).

### 1881-07 · teselya · Tırhala'nın anahtarları  [zorunlu · iplik yildiz · yer yanya · —]
Durum: Berlin'in sınır maddesi işliyor: Teselya ve Narda Yunanistan'a geçecek. Müslüman köyler yola çıkmaya hazırlanıyor. Muhacirin Komisyonu dolu, kasa boş.
1. Hattı imzala, kafilelere yol parası ver (tarihî) → `il teselya YU; iliski YU +5; nufus turk -20 @teselya goc; nufus turk +20 @selanik goc` (sayı tasarım).
2. Hattı imzala ama vakıf ve tapu için karma komisyon kur → `il teselya YU; iliski YU +12; olgu muhacir = iskan; hazine -8` · 1897'ye daha serin bir Atina.
3. Muhacirleri yeni sınıra, Alasonya ardına yerleştir → `il teselya YU; olgu muhacir = sinir; ordu o3 guc +4; guven rum -8; iliski YU -8` · 1897'de sınır köyleri silahlı.
4. Yalnız Narda'yı ver, Tırhala'yı tut [`berlin = hafif & ordu.o3.guc >= 40`; alternatif] → `il teselya` OS kalır; `iliski YU -18; iliski FR -6; iliski IN -6; ordu o3 moral +6` · P3 `sahip.teselya = OS` okur.
Okur: `muhacir = basibos` → yol kenarındaki eski kafilelerle yenileri karışır. Kaynak: [[Enver (Murat Bardakçı)#p. 64]] (2 Temmuz 1881, Teselya ve Narda) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 674]] (Tesalya'dan göç, Muhacirin Komisyonu, sınıra yerleştirme siyaseti).

### 1881-10 · abidin_meydani · Hıdiv yirmi tabur istiyor  [zorunlu · iplik misir · yer kahire · —]
Durum: Miralay Urabi Abidin Sarayı'nı askerle kuşattı, nazırlar düştü. Hıdiv 15 Eylül'de yirmi tabur istedi, aynı gün vazgeçti. Padişah hıdivi değiştirmek, encümen "azil müşkil" demek istiyor.
1. Ali Nizami Paşa'yı kısa bir heyetle yolla (tarihî) → `kisi tevfik_hidiv tutum -6; iliski FR -5; iliski IN -5` · İskenderiye'ye iki harp gemisi gelir, heyet döner.
2. Urabi'ye gizlice el uzat: Hıdive değil padişaha bağlı bir Mısır → `kisi urabi tutum +30; guven arap +8; iliski IN -12` · iskenderiye'nin Urabi sürümü.
3. Londra'yla önceden anlaş: iş büyürse asker bizden olsun → `iliski IN +10; iliski FR -5; ordu o2 ikmal +10` · taburlar 1882'de rıhtımda hazır.
4. Halim Paşa'yı hıdiv yap [`kisi.halim_pasa != gorevde`; alternatif] → `kisi halim_pasa = gorevde; kisi tevfik_hidiv = bosta; iliski FR -12; guven arap +6`.
Okur: sec.hidiv_azli = 2 → "hıdiv bizim adamımız, isyan Avrupa memurlarına". Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 403]] (yirmi tabur telgrafı, Halim meselesi, encümen) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 404]] (Nizami heyeti, harp gemileri).

### 1881-12 · muharrem · Muharrem Kararnamesi  [zorunlu · iplik kasa · yer galata · **cipa C1'in çıktısı** · yuva muharrem]
Durum: Alacaklılar İstanbul'da. Borç indirilecek; karşılığında tuz, içki, pul, balık, ipek ve tütün geliri yedi kişilik bir kurula geçecek. Maliye "nefes" der, Said "devlet içinde devlet"; banker sırıtır.
Sürümler ve koşullar madde 4'te. Koşulsuz sürümün seçenekleri:
1. Kararnameyi imzala (tarihî) → `olgu borc_idare = duyun; borc -22; hazine +8; itibar +6` · reji, kaulla.
2. Kurulun başkanı Osmanlı olsun, tahsildar Maliye'nin kalsın → `olgu borc_idare = yerli; borc -10; hazine -4; iliski FR -8; iliski IN -6; mesruiyet +6` · krediler pahalı, kilometre teminatı bizim elimizde. [koşul: `iflas = anlasmali | iflas = ic_kesinti | mesrutiyet != tatil | iliski.FR >= 10`]
3. Tütünü masadan çek, kalanını ver → `olgu borc_idare = duyun; borc -14; hazine +3; iliski FR -5` · `sec.muharrem = 3` reji'de milli idareyi ucuzlatır.
4. İmzalama → `hazine +12; ordu +6; itibar -10; iliski FR -12; iliski IN -8` (`borc_idare` yok kalır) · 1883'te alacaklıların filosu (reji sürüm 1).
Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 665]] (280→116 milyon, gelirler, yedi üye; ay: Kasım) · [[Enver (Murat Bardakçı)#p. 65]] (20 Aralık 1881) · [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 37]]. Ay farkını gizleme.

### 1882-01 · filistin_topragi · Yafa rıhtımında aileler  [evrak · bitis 1882-04 · ihmal 1 · iplik kasa · yer kudus]
Durum: Doğu Avrupa'daki kıyımdan kaçan Yahudi aileler Yafa'ya iniyor. Kudüs eşrafı toprak satışından korkuyor; konsoloslar gelenleri himayesine alıyor.
1. Osmanlı tabiiyetiyle her yere yerleşsinler, Filistin'de toprak yasak (tarihî) → `guven yahudi -3; guven arap +5; iliski RU -3` · yasak konsolos himayesiyle delinir.
2. Tabiiyete geçene Filistin'de de toprak ver → `guven yahudi +12; guven arap -10; asayis kudus -6; sanayi +3` · P5'te Kudüs'ün iç dengesi.
3. Selanik ve hat boyundaki boş mirî toprağa davet et → `guven yahudi +8; nufus yahudi +5 @selanik goc; sanayi +4; hazine -4` · Selanik'in ticareti büyür (P4).
Okur: `muhacir = basibos` → "kendi muhacirimiz açıkta" sözü. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 677]] (Kasım 1881 kısıtları, toprak yasağı, sonucu) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 676]].

### 1882-06 · dervis_heyeti · Altı zırhlı ve bir konferans  [zorunlu · iplik misir · yer kahire · —]
Durum: Üç Fransız, üç İngiliz gemisi İskenderiye'de. İki devlet İstanbul'da konferans istiyor; ortalıkta söylenen, müdahale edecek kuvvetin **Osmanlı askeri** olabileceği. Mabeyn konferansı tuzak sayar, Abdurrahman Paşa asker ister, jurnal "ordu toplayıp sizi indirecek" der.
1. Konferansı reddet, Derviş Paşa'yı bol nişanla yolla (tarihî) → `kisi urabi tutum +5; iliski IN -6; iliski FR -4` · konferans bizsiz toplanır.
2. Konferansa gir: Osmanlı askeri, üç ay, masrafı Mısır'dan → `iliski IN +8; iliski AL +5; ordu o2 ikmal +8; mesruiyet -3` · iskenderiye'nin "rıhtım" sürümü.
3. Urabi'yi İstanbul'a rehin al: heyetin gemisiyle getir [`kisi.urabi.tutum >= 20`] → `kisi urabi = bosta; guven arap -6; iliski IN +10` · İskenderiye gerilimi iner ama Vataniler başsız.
4. Abdurrahman Paşa'yı serasker gibi yetkilendir → `kisi abdurrahman_nurettin tutum +15; ordu o2 guc +5; eger (istihbarat = jurnal): mesruiyet -6` · asker bizsiz de yürür.
Okur: `istihbarat` jurnalse 4'te saray telaşı; yoksa telaş yok. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 411]] (konferans teklifi, ret) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 412]] (Osmanlı müdahalesinin şartları) · [[Mahşerin İki Gemisi - Part II (Video transcript)#loc. 15]] (Abdurrahman Paşa jurnali; ikincil).

### 1882-07 · iskenderiye · İskenderiye'nin topları  [zorunlu · iplik misir · yer kahire · yuva misir_1882]
Durum: 11 Temmuz'da İngiliz filosu şehri dövdü. 15 Temmuz'da İngiltere dahil altı elçi padişahı Mısır'a asker sevkine **davet ediyor**. Said "son fırsat"; mabeyn "taburlar İstanbul'dan çıkmasın"; Londra önce "Urabi asidir" ilanı istiyor.
Sürümler madde 4'te. Koşulsuz sürümün seçenekleri:
1. Daveti kabul et ama mukaveleyi imzalama, uzat (tarihî) → `olgu misir = ingiliz; il misir ~IN; guven arap -8; iliski IN -5; ordu o1 moral +4` · 13 Eylül'de Tel el-Kebir.
2. On beş taburu şartsız gönder → `hazine -12; ordu o2 yer = misir; eger (ordu.o2.guc >= 40 & donanma >= 35): sira nil_iki_bayrak +2ay; eger (!(ordu.o2.guc >= 40 & donanma >= 35)): sira gec_vapurlar +2ay`.
3. Urabi'yi asi ilan et, askeri gönderme → `olgu misir = ingiliz; il misir ~IN; iliski IN +12; guven arap -15; kisi urabi = surgun` · hasan_fehmi'de İngiltere yumuşak.
4. Yalnız Kanal ağzına, Port Said'e bir alay çıkar → `sira gec_vapurlar +2ay; guney_ikmal +5; hazine -5; iliski IN -4`.
Okur: `donanma_hal`, sec.abidin_meydani, sec.dervis_heyeti; `kibris = kira` → İngiliz ikmali Kıbrıs'tan (metin). Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 415]] (15 Temmuz daveti, üç ay, masraf) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 416]] (mukavelenin sürüncemesi, 5 Eylül) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 552]] (Rumeli'den on beş tabur).

### 1882-09 · nil_iki_bayrak / gec_vapurlar · Taburlar Mısır'da  [tepki · alternatif · iplik misir · yer kahire]
**nil_iki_bayrak** Durum: Taburlar İngilizlerden önce Kahire'de. Davetin süresi üç ay; İngiliz ordusu Kanal'da. Osman Paşa kalmak, Kâmil hesabı kapatmak ister.
1. İki kuvvet, bir hıdiv: ortak denetim → `olgu misir = ortak; il misir ~MI; iliski IN +4; hazine +5; ordu o2 guc -6`.
2. Kal; İngiliz'e Kanal'ı da boşalttır [`iliski.FR >= 10 | kisi.urabi.tutum >= 40 | ordu.o2.guc >= 50`] → `olgu misir = osmanli; il misir ~OS; iliski IN -20; guven arap +12; ordu o2 guc -10`.
3. Düzeni kur, üç ayda dön → `olgu misir = hidiv; il misir ~MI; iliski IN +10; iliski FR +8; guven arap +4; ordu o2 yer = edirne` · itibarlı ama hıdiv yine zayıf.
**gec_vapurlar** Durum: 13 Eylül'de Urabi iki saatte dağıldı; bizim vapurlar açıkta bekletiliyor. 16 Eylül'de Lord Dufferin "artık lüzum kalmadı" diyor.
1. Geri çağır → `olgu misir = ingiliz; il misir ~IN; guven arap -5; ordu o2 yer = edirne`.
2. Said'in dediği gibi: "Siz kalırsanız biz de kalırız" → `olgu misir = ingiliz; il misir ~IN; iliski IN -8; guney_ikmal +6; kisi said_pasa tutum +8` · Port Said'deki alay 1886–87'de tahliye pazarlığında koz (`sec.gec_vapurlar = 2`).
Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 417]] (Tel el-Kebir, 16 Eylül takriri, Said'in "biz de asker gönderip" fikri). Taburların varışı alternatiftir.

### 1883-03 · goltz · Prusyalı miralay  [zorunlu · iplik yildiz · yer harbiye_mektebi · —]
Durum: Askerî mektepler bir komplo şüphesiyle iki ay kapalıyken Goltz geldi: "Burada ordu yok; dersler kâğıtta." Fransa subay vermeyince Berlin'den istendi. Osman Paşa bizim harpten öğrendiğimizi ister; mabeyn talim eden orduyu tehlikeli bulur; Maliye tüfek parasını sorar.
1. Raporlarını dosyala, mektepte ders versin (tarihî) → `olgu ordu_reformu = kagitta; kisi goltz tutum -5; iliski AL +8; ordu +3`.
2. Mektebi ona teslim et → `olgu ordu_reformu = mektep; iliski AL +12; ordu +6; subay +10; kisi goltz tutum +10` · mektepli kuşak: 1897'de zafer, 1908'de soru.
3. Mektep, manevra, depo: hepsini aç [`hazine >= 15`] → `olgu ordu_reformu = tam; hazine -15; ordu +12; subay +8; ordu o2 guc +6; ordu o4 guc +4; eger (istihbarat = jurnal): mesruiyet -8` · her manevra bir jurnal.
4. Osman Paşa kendi kurmay sınıfını kursun, Almanlar öğretmen kalsın [`plevne = tuttu | plevne = huruc | hat_93 = balkan`; alternatif] → `olgu ordu_reformu = mektep; kisi osman_pasa tutum +15; iliski AL +3; subay +4` · Berlin'e bağımsız okul; P5'te heyet sorusu farklı.
Okur: `istihbarat`; `mesrutiyet = acik` → mebuslar bütçeyi sorar. Kaynak: [[Mahşerin İki Gemisi - Part II (Video transcript)#loc. 14]] (iki ay kapalı mektepler, "ordu diye bir şey yok"; ikincil) · [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 82]] (Fransa'dan yardım alınamaması; Kaehler 1882–85, Goltz heyet başkanı 1886–95) · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 62]] (sultanın karışmaya izin vermemesi ama yetişen subaylar).

### 1883-05 · reji · Tütün kimin?  [zorunlu · iplik kasa · yer galata · yuva reji]
Durum: Osmanlı Bankası, Credit-Anstalt ve Bleichröder grubu tütün tekelini istiyor. Şirket öder, ama kendi silahlı adamlarıyla toplar. Köylü ruhsatsız yaprak kesemeyecek.
Sürüm 1 `reji_filo` [`borc_idare = yok`; alternatif]: iki yıldır imzasız; alacaklıların gemileri İzmir'de. → 1. Genişletilmiş denetime imza: `olgu borc_idare = sert; olgu tutun = reji; hazine +10; itibar -8` · 2. Gümrükte Osmanlı başkanlığında geç komisyon: `olgu borc_idare = yerli; olgu tutun = devlet; hazine -15; iliski FR +4` [`hazine >= 15 | mesrutiyet != tatil`] · 3. Düyun'u tarihteki şartlarıyla kabul et: `olgu borc_idare = duyun; olgu tutun = reji; borc -8`.
Koşulsuz sürüm:
1. İmtiyazı ver, kolcusu da onun olsun (tarihî) → `olgu tutun = reji; hazine +12; guven turk -5; iliski FR +8` · tutun_1884.
2. İmtiyazı ver ama silahı jandarmada tut → `olgu tutun = reji_sinirli; hazine +6; asayis hudavendigar +4; iliski FR -3`.
3. Milli Tütün İdaresi kur [`hazine >= 10 | borc_idare = yerli | sec.muharrem = 3`] → `olgu tutun = milli; hazine -10; sanayi +5; iliski FR -12; guven turk +8` · tutun_1884'te Galata notası.
4. Tekel yok; ruhsat ve bandrolle devlet toplasın → `olgu tutun = devlet; guven turk +5; hazine -3; borc +3`.
Okur: `borc_idare = sert` → 3 kilitli, kurul kararı onda. Kaynak: [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 38]] (kurucu bankalar) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 666]] (1883, silahlı güç) · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 682]] ("doğrudan devletten alsa daha iyi ederdi"; Cox şirketi Avusturyalı sanır).

### 1884-03 · kizildeniz · Kızıldeniz'in boş limanları  [zorunlu · iplik misir · yer mekke · —]
Durum: Mısır askeri Sudan'dan çekiliyor; Londra bu kez "Musavva'dan Zeyla'ya limanları siz tutun, yoksa biz tutarız" diyor. Karşıda Hicaz ve Yemen. Said asker ister, padişah istemez.
1. Yazış, statükoyu savun, asker yollama (tarihî) → `iliski IT -5; iliski IN -4; asayis yemen -5; asayis hicaz -4; guven arap -4` · Zeyla İngiliz'in, Musavva İtalya'nın olur.
2. Musavva ve Sevakin'e üçer tabur çıkar [`donanma >= 35 | hazine >= 15`] → `hazine -8; asayis hicaz +8; guney_ikmal +8; ordu o7 guc +5; ordu o5 guc -4; iliski IT -10; iliski IN +4` · 1911 ve 1916'da Kızıldeniz ikmali.
3. Limanları İtalya'ya karşı Trablus güvencesiyle pazarla → `iliski IT +12; iliski IN +3; guven arap -8; mesruiyet -4` · 1911'de Roma'nın eski imzası.
Okur: `misir = osmanli | misir = ortak` → taburlar Kahire'den gider, 2'nin parası yarı. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 425]] (6 Mart 1884 teklifi) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 428]] (Zeyla, Musavva, Said ve Kâmil'in sözleri). 3. seçenek tasarım.

### 1884-05 · midhat_1884 · Taif'ten bir telgraf  [zorunlu · iplik yildiz · yer mekke · yuva midhat_1884]
Sürümler: `taif_1884` [`midhat = taif`] · `midhat_mektup` [`midhat = surgun`; alternatif] · koşulsuz `midhat_rapor` [alternatif; `gorevde | itibarli`]. *(Ay tasarım; kitaplar 1884 der.)*
**taif_1884** Durum: Muhafız "mahpus ağır hasta, ne buyurulur?" diye soruyor. Herkes cümlenin ne sorduğunu biliyor.
1. "Gereği yapılsın" de, sonra "ecel" yazdır (tarihî) → `kisi midhat = oldu; subay +10; guven turk -5; iliski IN -6; mesruiyet +3` · P3'te Jön Türklerin ilk şehidi.
2. Hekim yolla, muhafızı değiştir, yaşasın → `kisi midhat tutum +5; subay +2; hazine -3` (`midhat = taif` kalır, kişi sağ) · P3'te hapisten mektuplar.
3. Affet, Midilli'ye yolla → `olgu midhat = surgun; itibar +8; kisi yusuf_riza tutum -10; subay -5`.
**midhat_mektup** Durum: Avrupa'dan ya da adadan uzun bir mektup: Mısır'ı ve borcu anlatıyor, "meclisi toplayın" diye bitiyor. 1. Cevapsız bırak → `subay +4; iliski IN -2` · 2. Geri çağır, Suriye'yi ver → `olgu midhat = gorevde; guven arap +10; asayis suriye +8` · 3. Mektubu gazetede yayımlat, altına cevap yaz → `itibar +5; subay -4; kisi mizanci_murad tutum +8`.
**midhat_rapor** Durum: Valiniz Midhat "yetki verin, asayişi vereyim" diyor; ordu müşiri onu dinlemiyor. 1. Müşiri ona bağla → `kisi midhat tutum +12; asayis suriye +10; ordu o5 moral -5` · 2. Yetkiyi yarıda kes → `kisi midhat tutum -12; kisi said_pasa tutum +4` · 3. Merkeze al: meclis açıksa başına, değilse Şûra'ya → `eger (mesrutiyet = acik): olgu midhat = itibarli; kisi midhat tutum +6; mesruiyet -4; itibar +6`.
Kaynak: [[Sultanın Paşaları (Olivier Bouquet)#p. 66]] ("muhtemelen sultanın onayıyla") · [[Avrupa ve Biz (İlber Ortaylı)#p. 99]] ("dedikodulara göre, doğru da olabilir") · [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 202]] (Suriye valiliğinde yetki talebinin özerklik sayılması). Emrin kimden çıktığını kitaplar kesinlemez; metin de kesinlemesin, yalnız oyuncunun kendi cevabı bellidir.

### 1884-10 · tutun_1884 · Bir tabaka tütün  [zorunlu · iplik kasa · yer galata · yuva tutun_1884]
Sürüm 1 `galata_notasi` [`tutun = milli | tutun = devlet`; alternatif]: Banka avansı kesti, Düyun üyeleri "bu gelir bize bağlıydı" diyor. → 1. Geliri teminat göster, idare bizde kalsın: `hazine -6; iliski FR +8; borc -3` · 2. Tekeli şirkete ver: `olgu tutun = reji; hazine +10; guven turk -8` · 3. Diren: `iliski FR -15; hazine -8; mesruiyet +8; sanayi +4` · kaulla'da Fransız kapısı kapalı.
Koşulsuz `kolcular`: Durum: Köylü bir gecede kaçakçı oldu; kolcu evi arıyor, askerin üstünü bile yokluyor; vurulana türkü yakılıyor. Şirket jandarma, vilayet merhamet istiyor.
1. Şirketten yumuşamasını rica et, ne destekle ne durdur (tarihî) → `guven turk -6; asayis hudavendigar -6; asayis trabzon -4; iliski FR +2` · P3'te türkü büyür.
2. Silahı al, arama yetkisini valiye bağla → `olgu tutun = reji_sinirli; iliski FR -8; guven turk +6`.
3. Kolcunun arkasına jandarma ver → `hazine +8; guven turk -12; asayis aydin -8; subay +5; iliski FR +8`.
4. İmtiyazı geri satın al [`hazine >= 35`] → `olgu tutun = milli; hazine -25; iliski FR -5; guven turk +12`.
Okur: `tutun = reji_sinirli` ise metin yumuşak, 2 yerine "bedeli düşür". Kaynak: [[Mahşerin İki Gemisi - Part II (Video transcript)#loc. 7]] (ruhsat, arama, askerin durdurulması, padişahın ricası; ikincil: "40.000 ölü" kitaplarda doğrulanmaz, metne rakam koyma) · [[Mahşerin İki Gemisi - Part II (Video transcript)#loc. 8]] (türküler) · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 681]] (kaçakçı–kolcu çatışması).

### 1885-02 · hasan_fehmi · Londra'da gizli bir layiha  [zorunlu · iplik misir · yer kahire · yuva misir_1885]
Koşulsuz `londra_hesabi` [alternatif; `misir != ingiliz`]: Londra "Mısır'ın borcu bizim halkımızın" diyor. → 1. Borca ortak kefil ol: `hazine -8; iliski IN +8` · 2. Taburu/komiseri çek: `eger (misir != hidiv): olgu misir = hidiv; iliski IN +10; guven arap -6; ordu o2 yer = edirne` · 3. Notayı geri çevir: `iliski IN -12; guven arap +6; ordu o2 guc -4`.
İlk sürüm `hasan_fehmi` [`misir = ingiliz`]: Durum: Fevkalade elçi Hasan Fehmi Paşa'ya mahrem bir layiha verildi: istihkâmlar yıkılsın, Mısır tarafsız olsun, İngiliz çıksın, gerekirse padişahın askeri girsin. Tam o sırada İngiltere ile Rusya Orta Asya'da harbin eşiğinde; dört elçi "elçinizi geri çağırın" diyor.
1. Elçiyi geri çağır, layihayı imzalama (tarihî) → `iliski RU +8; iliski FR +5; iliski IN -6`.
2. İmzala: tarafsız Mısır → `olgu misir = hidiv; il misir ~MI; iliski IN +10; iliski RU -15; iliski FR -10; guney_ikmal -5` · wolff'un "beşinci madde" sürümü.
3. Elçiyi orada tut, Rusya'ya karşı ittifak söylentisini büyüt → `iliski IN +8; iliski RU -12; ordu o4 guc +4` · Filibe'de Rusya düşman, Wolff'ta İngiltere cömert.
Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 433]] (dört elçinin baskısı, layihanın esasları) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 434]] (6. madde, "biz bunu da tasdik etmedik"; yazar evrakta iz bulunmadığını söyler).

### 1885-09 · filibe · Bayram sabahı Filibe  [zorunlu · iplik yildiz · yer filibe · yuva filibe]
Durum: 18 Eylül. Bayram tebriki ertelendi: Filibe'de vali Gavril Paşa tutuklandı, Prens Aleksandr birliği kabul etti. Berlin size Balkan geçitlerinde asker hakkı veriyor. Bulgar ordusu Türk sınırına yığılı, Rus subayları çekildi, Sırp kralı pusuda. Osman Paşa "yirmi dört saat"; Yusuf Rıza "Petersburg da istemiyor, bekleyin"; jurnal "Edirne ordusu yürürse İstanbul'a da yürür".
Sürümler madde 4'te. Koşulsuz sürüm:
1. Kabineyi değiştir, devletlere tamim yolla, sınırda bekle (tarihî) → `olgu dogu_rumeli = bulgar; il dogu_rumeli ~BU; kisi said_pasa = bosta; kisi kamil = gorevde; ordu o2 moral -5; guven turk -4` · prens beş yılda bir "vali" tayin edilir.
2. Berlin hakkını kullan, taburları bugün yürüt → `hazine -8; iliski BU -15; eger (ordu.o2.guc >= 40 & rumeli_ikmal >= 30): sira filibe_girdik +1ay; eger (!(ordu.o2.guc >= 40 & rumeli_ikmal >= 30)): sira gecit_camuru +1ay`.
3. Birliği tanı, bedelini al: haraç, Müslümanlara teminat, Makedonya'ya karışmama → `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; hazine +8; iliski BU +15; iliski RU -8; iliski SR -5` · rumeli_1893, 1912 ittifakı.
Kaynak: [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 709]] (kabine değişimi; askerin gitmemesinin şaşırtması) · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 711]] ("ordu meseleyi geçici çözebilirdi") · [[Balkan Savaşları (Troçki) (Leon Trotsky)#loc. 338]] (Gavril'in asker çağırmaması, prensin gönülsüz onayı, Sırp harbi, valilik formülü). Cox darbeyi prense, Troçki köylü isyanına bağlar; ikisini de söylet.

### 1885-10 · filibe_girdik / gecit_camuru · Edirne'den kalkan trenler  [tepki · alternatif · iplik yildiz · yer filibe]
**filibe_girdik**: Taburlar direnişsiz girdi; Sırbistan arkadan saldırıyor; elçiler "vilayeti geri kurun ama intikam yok" diyor.
1. Özerk vilayeti kur, geçitlerde kal → `olgu dogu_rumeli = osmanli; il dogu_rumeli OS; ordu o2 guc -6; rumeli_ikmal +8; iliski BU -15; itibar +10` · 1908 ve 1912 başka bir hattan başlar.
2. Prensi vali yap, geçit garnizonunu tut → `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; ordu o2 moral +8; iliski BU +5; iliski RU -5`.
3. Sofya'ya kadar yürü → `olgu dogu_rumeli = osmanli; il dogu_rumeli OS; iliski RU -25; iliski AV -10; ordu o2 guc -14; itibar -5` · üç hafta sonra devletlerin tehdidiyle durulur; zafer kazanç değil, korku bırakır.
**gecit_camuru**: Milis geçitlerde önce; ikmal çamurda. 1. Geri çek → `olgu dogu_rumeli = bulgar; il dogu_rumeli ~BU; ordu o2 guc -5; mesruiyet -5` · 2. Yorgun orduyu masa kozuna çevir → `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; hazine +3; iliski BU +5; ordu o2 ikmal +5`.
Kaynak: alternatif; dayandığı olgular [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 710]] (Edirne–Filibe demiryolu, sınırdaki taburlar) · [[Balkan Savaşları (Troçki) (Leon Trotsky)#loc. 338]].

### 1886-01 · iki_komiser · Kahire'de iki komiser  [zorunlu · iplik misir · yer kahire · yuva misir_1886]
Sürüm 1 `nil_kaynagi` [`misir = ortak | misir = osmanli`; alternatif]: Mehdi Hartum'u aldı; Kahire'deki taburlar güneye yürüsün mü? → 1. Dongola'ya yürü: `ordu o2 guc -8; guven arap +8; iliski IN -5; asayis misir +5` · 2. Vadi-i Halfa'da dur, Mısır'ı imar et: `hazine +6; sanayi +3; guven arap -3` · 3. Masrafı İngiltere'ye yükle, ortaklığı kabul et: `olgu misir = ortak; iliski IN +8`.
Koşulsuz `iki_komiser`: Durum: 24 Ekim 1885 mukavelesiyle Kahire'ye biri İngiliz biri Osmanlı iki komiser gidiyor. Bizimki Gazi Ahmed Muhtar. İngiliz Sudan'ı bırakmak, orduya İngiliz zabit koymak istiyor. Kâmil haziranda yazacak: "Ya lüzumu kadar asker, ya komiserle oyalanmak."
1. Muhtar Paşa itiraz etsin, kayıt düşsün (tarihî) → `kisi ahmed_muhtar tutum +5; guven arap +4; iliski IN -4`.
2. Kâmil'in birinci şıkkı: asker gönder, işgali devral [`ordu.o2.guc >= 45 | iliski.IN >= 10 | sec.gec_vapurlar = 2`] → `olgu misir = ortak; il misir ~MI; hazine -10; ordu o2 guc -6; iliski FR -8; kisi kamil tutum +10`.
3. Muhtar'ı gönderme; rütbesi büyük, gözü açık → `kisi ahmed_muhtar tutum -12; iliski IN +5; guven arap -5` (yerine kâtip gider) · Wolff'ta haber alacak kimse yok.
Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 439]] (Muhtar'ın gidişi, Sudan itirazı) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 441]] (Kâmil'in iki şıkkı) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 437]] (iki komiser).

### 1886-07 · halic_1886 · Amiralin cenazesi  [zorunlu · iplik yildiz · yer halic · —]
Durum: Hobart Paşa Milano'da öldü, cenazesi Necid vapuruyla geldi. Aynı hafta Rusya Batum'u serbest liman olmaktan çıkardı; Karadeniz'de bir Rus filosu kuruluyor. Zırhlılar Haliç'te, kazanlar soğuk. Tersanede iki Nordenfelt tahtelbahri var. Hasan Hüsnü ödenek, mabeyn halat ister.
1. Zırhlılar köprünün içinde kalsın (tarihî) → `olgu donanma_hal = halic; donanma -12; hazine +5; mesruiyet +3; kisi hasan_husnu tutum +5` · 1897'de çıkış rezaleti.
2. Büyüğü hurdaya çek, torpidobot ve tahtelbahirle küçük filo kur → `olgu donanma_hal = kucuk; donanma +5; hazine -10; sanayi +4` · 1897 ve 1912'de Boğaz ve Adalar.
3. Donanma Marmara'da talim etsin → `donanma_hal` acikta kalır · `donanma +8; hazine -12; subay +4; iliski RU -5; eger (istihbarat = jurnal): mesruiyet -6`.
Okur: `elviye = rus | bolunmus` → Batum paragrafı; `elviye = osmanli` → "Batum bizde, ama koruyacak gemi yok"; `ordu_reformu = tam` → 3'e Osman Paşa desteği; sec.tunus = 3 → Hobart'ın Sfaks'ı. Kaynak: [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 18]] (ölüm, Necid, 10 Temmuz) · [[Hobart Paşa'nın Anıları (Augustus C. Hobart-Hampden)#p. 310]] (Nordenfelt II ve III, Haliç denemesi; "1880'lerin sonu", tarih esnetildi) · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 213]] (Batum) · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 56]] (donanmanın Haliç'ten çıkarılmaması).

---

## 4. Çıpa ve düğüm sürümleri

01-OMURGA'daki on iki çıpadan hiçbiri 1879–1895'e düşmez; perdenin işi C4'ten C5'e taşımaktır. C1 satırı 1881 borç idaresini açıkça P2'ye bıraktığı için `muharrem`e `cipa: C1` yazılır; öteki beş düğüm `cipa`sız ama **zorunlu ve sürümlü**dür: tarihleri kaçmaz, halleri değişir. Dosyada sürümler aşağıdaki sırayla yazılır; ilk tutan gelir.

### Muharrem (1881-12) `yuva: muharrem`
1. `muharrem_mebus` [`mesrutiyet = acik | mesrutiyet = kisitli`; alternatif] **Taşınan güç:** alacaklının karşısında meclis encümeni var. Seçenekler: Osmanlı başkanlığında komisyon → `borc_idare = yerli; borc -16; hazine +3; mesruiyet +8` · Düyun'u meclis denetimiyle kabul → `duyun; borc -22; hazine +8; itibar +8` · yalnız faizi yarıya indir, idare kurma → `borc -8; hazine +4; iliski FR -8` (1883 filo sürümü).
2. `muharrem_uzlasma` [`iflas = anlasmali | iflas = ic_kesinti`; alternatif] 1875'te masadan kaçmamıştınız; bankerler daha az teminat ister. → `yerli; borc -14` · `duyun; borc -26; hazine +10` · tütünsüz Düyun: `duyun; borc -18` (reji 3 ucuzlar).
3. `muharrem_dar` [`hazine <= 8 | borc >= 80 | berlin = agir`] **Çıkış yolu:** maaş verilemiyor, imza bir can simidi. → "Kapıya geleni al" (tarihî): `duyun; borc -25; hazine +15; itibar -4` · "Denetimi gümrüğe de aç, iki yıl nefes al": `sert; borc -35; hazine +25; mesruiyet -8` · "Rus tazminatını da masaya getir": `duyun; borc -20; iliski RU -10; iliski FR +5; hazine +8`.
4. `muharrem` koşulsuz (tarihî).

### Mısır (1882-07) `yuva: misir_1882`
1. `iskenderiye_rihtim` [`(sec.dervis_heyeti = 2 | sec.dervis_heyeti = 4 | sec.abidin_meydani = 3) & ordu.o2.guc >= 35`; alternatif] **Taşınan güç:** taburlar İzmir'de, mukavele hazır. 1. Bombardıman günü demir al: `hazine -8; ordu o2 yer = misir; sira nil_iki_bayrak +1ay` · 2. İngiliz'le birlikte çıkar: `ordu o2 yer = misir; iliski IN +10; iliski FR -5; olgu misir = ortak; il misir ~MI; guven arap -6` · 3. Son gece vazgeç: `olgu misir = ingiliz; il misir ~IN; kisi abdurrahman_nurettin tutum -15; ordu o2 moral -8; mesruiyet +3`.
2. `iskenderiye_urabi` [`kisi.urabi.tutum >= 35`; alternatif] Urabi istihkâma ay yıldız çekti: "Efendimizin askeriyim." 1. Sahip çık, vali yap: `eger (ordu.o2.guc >= 40): sira nil_iki_bayrak +2ay; eger (!(ordu.o2.guc >= 40)): sira gec_vapurlar +2ay; iliski IN -15; guven arap +15; hazine -8` · 2. Onu İngiliz'e satma ama sus: `olgu misir = ingiliz; il misir ~IN; kisi urabi = surgun; guven arap -5` · 3. Barış için teslim olmasını iste: `kisi urabi = surgun; iliski IN +8; olgu misir = ortak; il misir ~MI; guven arap -12`.
3. `iskenderiye_caresiz` [`hazine <= 5 | ordu <= 25`] **Çıkış yolu:** ne vapur ne para var; elde yalnız hukuk. 1. Protesto et, tahliye sözünü yazdır (tarihî) → `olgu misir = ingiliz; il misir ~IN; itibar +5; kisi said_pasa tutum +5` · 2. İşgali tanı, Mısır vergisini ve borç indirimini al: `olgu misir = ingiliz; il misir ~IN; hazine +15; borc -10; iliski IN +12; guven arap -15` · 3. Bütün devletlere aç: karma beş bayraklı kuvvet (Babıâli 1884'te gerçekten önerdi) → `olgu misir = ortak; il misir ~MI; itibar -5; iliski FR +5; iliski IN -8` [`iliski.FR >= 5 | iliski.AL >= 10`]. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 430]].
4. `iskenderiye` koşulsuz (tarihî).

### Mısır'ın ikinci vadesi (1887-05) `yuva: misir_1887`
1. `londra_yoklar` [`misir = ortak | misir = osmanli`; alternatif] İngiltere Hint yolunu soruyor; Kahire'deki askerin maaşı kimden? 1. Kanal'ın tarafsızlığını imzala: `iliski IN +12; iliski FR +5; guney_ikmal -4` · 2. Yarı yarıya zabit: `olgu misir = ortak; iliski IN +6; ordu o5 guc -3; hazine +4` · 3. "Kahire bizim" de [`ordu.o5.guc >= 40 | ordu.o2.guc >= 45`]: `olgu misir = osmanli; iliski IN -15; guven arap +8; hazine -8`.
2. `hidivin_borcu` [`misir = hidiv`; alternatif] Hıdiv yine ödeyemiyor, İngiliz filosu Malta'da. 1. Kefil ol: `hazine -10; iliski IN +6; guven arap +5` · 2. Osmanlı zabitleriyle orduyu kur: `guney_ikmal +6; ordu o5 guc +4; iliski IN -6; ordu o3 guc -2` · 3. İngiliz'i maliyeye al: `olgu misir = ortak; iliski IN +8; hazine +4`.
3. `wolff` koşulsuz: metni `misir = ingiliz` akışına yazılır (öteki üç değer yukarıda tükendiği için güvenlidir).

### Filibe (1885-09) `yuva: filibe`
1. `filibe_garnizon` [`berlin = hafif | hat_93 = balkan`; alternatif] **Taşınan güç:** geçitlerde sizin karakollarınız var. 1. Garnizonla valiyi kurtar: `olgu dogu_rumeli = osmanli; il dogu_rumeli OS; iliski BU -15; ordu o2 guc -5; rumeli_ikmal +5` · 2. Garnizonu tut, birliği bedelle tanı: `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; hazine +10; iliski BU +10; ordu o2 moral +4` · 3. Garnizonu çek, kan dökme: `olgu dogu_rumeli = bulgar; il dogu_rumeli ~BU; itibar -5; ordu o2 moral -8; iliski RU +5`.
2. `filibe_genis` [`berlin = agir`; alternatif] Bulgaristan zaten büyüktü; prens şimdi "tam birlik" ilan ediyor, Sırp ve Yunan ayakta. 1. Sırp ve Yunan'a göz kırp: `olgu dogu_rumeli = bulgar; il dogu_rumeli ~BU; iliski SR +12; iliski YU +8; iliski BU -12` · 2. Prensle Rusya'ya karşı anlaş: `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; iliski BU +18; iliski RU -15; hazine +5` · 3. Trakya'ya yığınak: `olgu dogu_rumeli = bulgar; il dogu_rumeli ~BU; ordu o2 guc +8; hazine -8`.
3. `filibe_yorgun` [`ordu.o2.guc < 35 & hazine < 12`] **Çıkış yolu:** ordu yürüyemez, ama hak hâlâ kâğıtta. 1. Hakkını sakla, protesto et (tarihî): `olgu dogu_rumeli = bulgar; il dogu_rumeli ~BU; itibar +3; kisi kamil = gorevde; kisi said_pasa = bosta` · 2. Hakkı sat: on yıllık haracı peşin iste: `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; hazine +15; iliski BU +10; guven turk -8` · 3. Müslüman köyler için karma mahkeme ve göç hakkı iste: `olgu dogu_rumeli = pazarlik; il dogu_rumeli ~BU; guven turk +5; nufus turk +20 @edirne goc` (sayı tasarım).
4. `filibe` koşulsuz (tarihî).

### Demiryolu (1888-09) `yuva: kaulla`
1. `raylar_bizden` [`sec.gir_ankara = 2`; alternatif] **Taşınan güç:** İzmit'ten ötede hazır toprak var. 1. Kendin bitir: `olgu demiryolu = anadolu; hazine -10; dogu_ikmal +12; sanayi +8; iliski RU -10` · 2. Hazır tesviyeyi Kaulla'ya pahalıya sat: `olgu demiryolu = alman; hazine +15; borc +2; iliski AL +12` · 3. Üç ortaklı şirkete sermaye koy: `olgu demiryolu = ortak; sanayi +4; hazine -4; iliski FR +5; iliski IN +5; iliski AL +5`.
2. `teminat_kimde` [`borc_idare = sert`] **Çıkış yolu:** teminatı kurul veriyor, siz yalnız yönü söyleyebiliyorsunuz. 1. Kurulun seçtiği Alman grubu (tarihî): `olgu demiryolu = alman; iliski AL +10; borc +6` · 2. Fransız ve İngiliz üyeleri birbirine düşür: `olgu demiryolu = ortak; itibar -3; borc +4; iliski AL -4` · 3. İmza yok: `demiryolu` yok kalır; `borc -4; mesruiyet +4; dogu_ikmal -3` (ankara_gari'nda ikinci davet: koşulsuz sürüm "raylar İzmit'te durdu" paragrafıyla gelir ve 1–2 yine hattı kurar).
3. `kaulla` koşulsuz (tarihî).

### Doğu (1891-04) `yuva: dogu_1891`
1. `dogu_kurulu` [`dogu_siyaseti = jandarma | dogu_siyaseti = islahat`; alternatif] **Taşınan güç:** on yıllık bir çekirdek var; Zeki Paşa onun yerine alay istiyor. 1. Büyüt: `olgu dogu_siyaseti = jandarma; hazine -10; asayis van +8; asayis bitlis +8; guven ermeni +6; guven kurt -5` · 2. Islahata çevir, aşirete iskân toprağı ver: `olgu dogu_siyaseti = islahat; guven kurt +4; guven ermeni +8; hazine -12` · 3. Dağıt, alayları kur: `olgu dogu_siyaseti = hamidiye; guven kurt +15; guven ermeni -18; hazine +5; iliski IN -10`.
2. `dogu_parasiz` [`hazine <= 8`] **Çıkış yolu:** jandarma maaşı yok. 1. Alaylar bedava (tarihî): `olgu dogu_siyaseti = hamidiye; guven kurt +15; guven ermeni -10; ordu o4 guc +5` · 2. Alay kur ama yalnız sınır hattında, köy basana ceza: `olgu dogu_siyaseti = hamidiye; guven kurt +5; guven ermeni -3; asayis van +3; ordu o4 guc +3; kisi zeki_pasa tutum -8` · 3. Hiçbirini kurma, iki vilayeti Dördüncü Ordu'ya ver: `dogu_siyaseti = ihmal; ordu o4 guc -4; asayis van +4; asayis bitlis +4; subay +4`.
3. `dogu_karari` koşulsuz (tarihî).

### Sason (1894-08) `yuva: sason`
1. `sason_hakim` [`dogu_siyaseti = islahat`; alternatif] **Önlenir:** seyyar hâkim iki aydır köyde; himaye vergisi davası açık. 1. Hükmü uygulat: aşiretten iade: `guven ermeni +10; guven kurt -8; asayis bitlis +6` · 2. Davayı uzat, kışa bırak: `guven ermeni -5; guven kurt +3; asayis bitlis -4` · 3. İki tarafı da silahtan arındır: `ordu o4 guc -3; asayis bitlis +10; guven kurt -6; guven ermeni -2; hazine -5`. Murad kaçar; ölen azdır ve adıyla anılır.
2. `sason_karakol` [`dogu_siyaseti = jandarma`; alternatif] Karma karakol arada kaldı, telgrafla soruyor. 1. Köyü koru, aşireti durdur: `guven ermeni +8; guven kurt -12; asayis bitlis -3; ordu o4 moral +3` · 2. Tabur yolla ama jandarma binbaşısının emrine ver: `guven ermeni -5; asayis bitlis +5; iliski IN -3` · 3. Karakolu çek: `nufus ermeni -1 @bitlis olum; guven ermeni -18; asayis bitlis -12; iliski IN -12; itibar -8`.
3. `sason_alay` [`dogu_siyaseti = hamidiye`] En ağır sürüm: aşiret süvarisi askerle aynı safta. 1. Zeki Paşa'ya "gereğini" bırak (tarihî): `nufus ermeni -3 @bitlis olum; guven ermeni -22; iliski IN -18; iliski FR -10; itibar -15; asayis bitlis -12` · 2. Alayları dağdan indir, yalnız nizamiye: `nufus ermeni -1 @bitlis olum; guven kurt -10; guven ermeni -12; iliski IN -10; asayis bitlis -6` · 3. Emri geri çek, genel af ve vergi terkini: `guven ermeni +4; guven kurt -6; mesruiyet -6; kisi zeki_pasa tutum -15; hazine -5`.
4. `sason` koşulsuz (ihmal).
Hiçbir sürüm ölümü güç, para ya da asayiş kazancıyla ödüllendirmez; bastırmanın `asayis` etkisi hep eksidir.

---

## 5. Uç dünyalar

1. **En iyi:** meclis açık, Midhat mecliste, hat Balkan'da, barış hafif, iflas anlaşmalı. 1881 `muharrem_mebus`, 1885 `filibe_garnizon`, 1890 `kumkapi_kursu` gelir; borç yerli, Filibe elde kalabilir. Perde yine de durmaz: açık meclis bütçeyi ve hariciyeyi sorgular, Hınçak ve Selanik teşkilatı yine kurulur, İngiltere yine Kanal'a bakar, Alman yine imtiyaz ister. Bedel: her kazanç bir düşman (`iliski.IN`, `iliski.RU`) ve yüksek bakım. P3'e "zengin ama kıskanılan" devlet girer.
2. **En kötü:** Ruslar Ayastefanos'ta, barış ağır, hazine 0, ordu 25. Dört "çıkış yolu" sürümü art arda gelir (`muharrem_dar`, `iskenderiye_caresiz`, `filibe_yorgun`, `dogu_parasiz`); her biri haktan para ya da para yerine zaman verir. Hiçbiri ödenemez değildir, `borc`a yazılır. 1888 imtiyazı ve 1889 siparişi borçla nefes açar. P3'e yaşayan ama ipoteğe bağlı devlet girer.
3. **Şahin Osmanlı:** Kahire'de asker, Filibe'de asker, Musavva'da asker. `ordu.o2.guc` üç yerde birden harcanır; 1887 `londra_yoklar`, 1891 `dogu_parasiz` bunun faturasıdır. `iliski.IN` −40'a iner; Sason'da İngiliz notası sertleşir. Gerçek kazanç: P5'te güney ikmali ve Arap güveni; gerçek kayıp: Rumeli'de yorgun ordu.
4. **Kapalı kutu:** her soruya "bekle". Tarihe en yakın yol; olgular tarihî değerlerde, `subay` 40'ı aşar, `guven.ermeni` 25'in altına iner. Takılma yok; ama P3 en sert sürümleriyle başlar. Oyuncu bunun bedelini "◂ Çünkü" satırlarında kendi susuşlarında görür.
5. **Tuhaf:** Mısır Osmanlı'da, meclis kapalı, doğu Hamidiye'de, hat İngiliz'de. Kayzer 1889'da yine gelir ama satacak yalnız topu vardır; Kâmil'in 1891 layihası `sadrazam_degisir`e döner; `sina_fermani` hıdivle pazarlık olur. İngiltere hem hat ortağı hem Mısır rakibidir: Sason tahkikinde Londra'nın sesi kısılır, Paris'inki yükselir (`iliski` okuyan paragraflarla).
6. **Midhat doğuda umumi vali:** ıslahat gerçekten uygulanır, Hınçak'ın dili boşa düşer, beyler İstanbul'a iner. 1881'de geri çağrılırsa ıslahat onsuz çürür: `guven.kurt` düşükken 1891'de `dogu_kurulu` 3. seçeneği (dağıt) ciddi bir ayartmadır.

## 6. Önerilen olgu (en çok 3; kayıt donmuşsa yazar italik etkileri atlar, akış bozulmaz)

1. `sason` · "Sason'un hesabı" · `yok` / `ortuldu` / `tahkik` (tarihî) / `hesap` · koyan P2 (`sason_tahkik`), okuyan P3 (`dogu_1895` düğümü: cezasızlık kalabalığı büyütür, yargılama küçültür), P5–P6 (1915'te "hesap sorulmuştu" emsali). Yedek: P3 bunu `kisi.zeki_pasa` durumu + `guven.ermeni` + `asayis.bitlis` ile okuyabilir.
2. `mektepler` · "Yetişen kuşak" · `yok` / `korku` / `acik` · koyan P2 (`tibbiye`, `afgani`), okuyan P3 (`cemiyet` temas yolu), P4 (1908'de kiminle konuşulacağı). Yedek: `kisi.ibrahim_temo.tutum` + `subay`.

## 7. P3'e teslim (P3 yazarı bunları okusun)

- **1895 layihası**: `dogu_siyaseti` + Sason'un sürümü + `iliski.IN/RU/FR`. Islahat/jandarma varsa sefirler "genişletin", hamidiye varsa "dağıtın" der.
- **1897**: `ordu_reformu`, `donanma_hal`, `ordu.o3.guc`, `sahip.teselya`, `muhacir = sinir`, `rumeli_ikmal`.
- **C5 1903**: `dogu_rumeli`, `guven.bulgar`, `asayis.manastir`, sec yerine kalan iz: rumeli_1893'ün ordu/güven etkileri.
- **1898–1903 hat**: `demiryolu` + `iliski.AL` + `borc_idare`; `yok` kaldıysa Kayzer teklifi ilk teklif olarak gelir.
- **Cemiyet**: `istihbarat`, `kisi.midhat`, `kisi.mizanci_murad.tutum`, `kisi.ibrahim_temo.tutum`, `subay`.
- **P5–P6**: `misir`, `guney_ikmal`, `dogu_ikmal`, `kisi.serif_huseyin.tutum`, `guven.arap`.

Kaynak çelişkileri (metinde taraf adıyla yaz): Kararname'nin ayı (Mantran Kasım, Bardakçı 20 Aralık 1881) · Goltz'un gelişi (1883: [[100. Yılında Jön Türk Devrimi (Sina Akşin)#p. 661]]; heyet 1882, başkanlık 1885–86: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 700]], Durgun) · Filibe'yi kimin yaptığı (Cox/Troçki) · Aşiret Mektebi (1885/1892) · Reji'nin uyruğu (Cox "Avusturya", Mantran "esas olarak Fransız") · Bardakçı p. 64'te Doğu Rumeli yerine "Doğu Trakya" yazar, dil sürçmesidir.
