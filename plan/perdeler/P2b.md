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

## 3b. P2b · 1887–1895 ilkbaharı

*(P2b yazarı P2a'yı görmeden de yazabilir: giren durum yukarıdaki tablodaki dokuz olgudan ibarettir. Tarihî durum: Mısır İngiliz'de, borç Düyun'da, tütün Reji'de, donanma Haliç'te, Goltz'un raporları rafta, doğuda söz var iş yok.)*

### 1887-02 · gir_ankara · Ankara'nın dilekçesi  [girisim · bitis 1888-08 · iplik kasa · yer ankara · `demiryolu = yok`]
Durum: 1885'ten beri Ankara halkı "toprak işini biz yapalım, travers bizden, yeter ki tren gelsin" diyor. Vali Abidin Paşa yolları açtı. Muhtar Paşa'nın eski güzergâh raporu dolapta.
1. Dilekçeyi sakla, sermayedarı bekle (tarihî) → `kisi abidin_pasa tutum -5; guven turk -3` · kaulla yalnız teklif sahipleriyle gelir.
2. İzmit'ten doğuya toprak tesviyesini amele taburu ve angaryayla başlat → `hazine -10; sanayi +6; asayis ankara -5; dogu_ikmal +5; guven turk +4` (`sec.gir_ankara = 2`) · kaulla'nın "raylar bizden" sürümü.
3. Muhtar Paşa'yı güzergâh komisyonuna getir: Ankara–Sivas–Erzurum → `kisi ahmed_muhtar tutum +8; ordu o4 ikmal +3; iliski RU -4` (`sec.gir_ankara = 3`) · kaulla'da `anadolu` seçeneğini ucuzlatır.
Kaynak: [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 136]] (20 Ekim 1885 dilekçesi, 163.811 mükellef, on iki yılda Bağdat umudu) · [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 142]] (Abidin Paşa'nın yolları) · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 702]] (Muhtar Paşa'nın hat raporu).

### 1887-05 · wolff · Beşinci madde  [zorunlu · iplik misir · yer kahire · yuva misir_1887]
Koşulsuz sürüm `wolff` [`misir = ingiliz` olan akış]: Durum: Wolff'la mukavele imzalandı: İngiliz üç yılda çıkacak, ama karışıklık olursa dönebilecek. Berlin, Viyana, Roma "tasdik"; Paris ve Petersburg "yaparsan bizi kaybedersin". Vükelanın tamamı tasdik ister; mabeyn zarfı mühürlü saklar, sorumluluğu Kâmil'e atmaya hazırdır.
1. Beşinci maddeyi değiştirmek iste, olmazsa tasdik etme (tarihî) → `iliski IN -10; iliski RU +8; iliski FR +8; kisi kamil tutum -8` · Wolff temmuzda gider; 1891'de son kapı.
2. Tasdik et → `iliski RU -15; iliski FR -12; iliski AL +8; iliski IN +8; sira tahliye_gunu +3yil`.
3. Fransa'yı masaya çağır: onun kefaleti, tek taraflı dönüş hakkı yok [`iliski.FR >= 5 | sec.gec_vapurlar = 2 | kibris = kira`] → `iliski FR +8; iliski IN -4; sira tahliye_gunu +3yil; kisi ahmed_muhtar tutum +8` · tahliye_gunu daha sağlam.
Öteki sürümler (`londra_yoklar`: ortak/osmanli; `hidivin_borcu`: hidiv) madde 4'te.
Okur: `iliski.RU` (1880 ve 1885'teki seçimler), Muhtar'ın Kahire raporu. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 443]]–[[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 444]] (5. madde) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 446]] (Montebello, Rus tehdidi, değişiklik teklifi) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 450]] (mühürlü zarf, Wolff'un gidişi).

### 1887-10 · hincak · Cenevre'den gelen harfler  [zorunlu · iplik dogu · yer van · —]
Durum: Cenevre'de altı yedi öğrenci Hınçak'ı kurdu; Van'da Portakalyan'ın talebeleri Armenakan'ı. Program "Bulgar örneği": silah, sonra Avrupa. Patrikhane ve İstanbul tüccarı korkuyor: hem komiteden hem bizden.
1. Gazeteyi yasakla, sınırda ara, Patriğe karışma (tarihî) → `iliski IN -3; asayis van +3; guven ermeni -6` · gazete yine girer.
2. Patrikhane'yle senet yap: okul, kefalet, vergi tahsilinde Ermeni muhtar → `guven ermeni +12; kisi patrik_asikyan tutum +12; guven kurt -5; hazine -4` · kumkapi'da Patrik kürsüde kalır.
3. Van'da toprak ve himaye vergisi davalarını nizamiye hâkimine ver → `olgu dogu_siyaseti = islahat; guven kurt -12; guven ermeni +10; asayis van -5; hazine -6` · dogu_karari'nin ıslahat sürümü.
4. Van'ın genç mebuslarına söz ver [`mesrutiyet != tatil`] → `guven ermeni +10; mesruiyet -3; subay +2`.
Okur: `dogu_siyaseti = jandarma` → "sınırda yakalanan üç kişi" raporu. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 177]] (1885'te gazetenin yasaklanması, Armenakan) · [[The Armenian File (Kâmuran Gürün)#p. 180]] (Ağustos 1887) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 695]] ("Bulgar örneği") · [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 92]] (köylünün toprak ve angarya şikâyeti).

### 1888-06 · viyana_treni · Sirkeci'ye inen Avrupa  [evrak · bitis 1888-10 · ihmal 1 · iplik yildiz · yer istanbul]
Durum: Viyana hattı tamam. Trenle gazete, silah kataloğu, seyyah ve kaçak gelecek; giden de olacak. Rüsumat, Zaptiye ve Harbiye üç ayrı talimat istiyor.
1. Bando çalsın, bavul açılsın: sıkı gümrük (tarihî) → `asayis istanbul +4; subay +3; iliski AV +4`.
2. Mektepliye pasaport kolaylığı, bavula değil kitaba dokunma → `olgu istihbarat = dar; subay -4; iliski FR +4; mesruiyet -4`.
3. Hattın Rumeli kesimine askerî sevk tarifesi koydur → `rumeli_ikmal +8; ordu o2 ikmal +5; ordu o3 ikmal +5; hazine -5; iliski AV -5` · 1897 ve 1912 seferberliği.
Kaynak: [[Değişen İstanbul (Zeynep Çelik)#p. 147]] (1888, "yabancı zihniyetler tarafından fethi") · tarihî şıkkın ayrıntısı tasarım.

### 1888-08 · ziraat_bankasi · Tefecinin defteri  [zorunlu · iplik kasa · yer babiali · —]
Durum: Köylü sandıkları boş: parayı ya ağalar almış ya hazine "askerî masraf" diye çekmiş. Yeni Ziraat Bankası kurulacak; sermayesi köylünün öşrüne eklenen pay. Kime kredi?
1. Merkezî banka, rehin karşılığı kredi (tarihî) → `sanayi +3; hazine +3; guven turk +3` · kredinin çoğu kasabalı toprak sahibine gider.
2. Köy kefaletiyle küçük çiftçiye üst sınır koy → `guven turk +10; hazine -5; asayis konya +5; asayis hudavendigar +5; sanayi +3` · tutun=reji ise kaçakçılık sakinleşir; P3 kıtlık/maaş olaylarında tampon.
3. Sermayeyi tüfek taksitine çevir → `ordu o3 guc +5; ordu o4 guc +5; guven turk -10; borc -3` · P3'te "bankanın kasası boş" izi.
4. İlk krediyi muhacir köylerine ver [`muhacir = basibos | muhacir = sinir`] → `olgu muhacir = iskan; hazine -6; asayis ankara +4; nufus turk +15 @ankara goc` (sayı tasarım).
Okur: `borc_idare = sert` → Düyun sermayeyi teminat sayar, 3 kilitli. Kaynak: [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 199]] (1886'da Hüdavendigâr sandığından 500 bin kuruş; nüfuzlulara giden kredi) · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 200]] (sermaye, kuruluş) · [[19. Yüzyılda Osmanlı Ekonomisi (Tevfik Güran)#p. 207]] (kimin yararlandığı).

### 1888-09 · kaulla · İzmit'ten öteye  [zorunlu · iplik kasa · yer ankara · yuva kaulla]
Durum: Alfred Kaulla Deutsche Bank adına Haydarpaşa–İzmit'i alıp Ankara'ya uzatmak istiyor; her kilometreye teminat ister. İngiliz elçisi White kendi grubunu, Fransızlar Suriye'yi, askerler Erzurum'u gösteriyor.
Koşulsuz sürüm:
1. İmtiyazı Kaulla'ya ver (tarihî) → `olgu demiryolu = alman; iliski AL +15; iliski FR -4; hazine +8; borc +4; guney_ikmal +4` · ankara_gari.
2. White'ın grubuna ver: Ankara, Sivas, Diyarbekir, Bağdat → `olgu demiryolu = ingiliz; iliski IN +15; iliski RU -10; iliski AL -5; hazine +5; borc +5` · Körfez ucu İngiliz'in; 1899'da Kayzer'in eli boş.
3. Üç sermayeyi bir şirkette topla, hiçbirine çoğunluk verme [`itibar >= 40 | borc_idare = yerli`] → `olgu demiryolu = ortak; iliski AL +6; iliski IN +6; iliski FR +6; hazine +3` · yavaş ilerler; 1914'te kimse tek başına kesemez.
4. Kendi hattımız: devlet yapsın, önce Sivas–Erzurum [`sec.gir_ankara >= 2 | hazine >= 25`] → `olgu demiryolu = anadolu; hazine -15; sanayi +8; dogu_ikmal +12; ordu o4 ikmal +8; iliski RU -12`.
Öteki sürümler madde 4'te. Okur: `borc_idare` (teminatı kim tutar), `mesrutiyet` (mebus: "kilometre uzadıkça para uzar"). Not: `demiryolu = alman` burada Anadolu hattıdır; Bağdat adı P3'te imzalanır. Kaynak: [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 136]] (Kaulla imtiyazı) · [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 698]] ve [[Bir Amerikan Diplomatının İstanbul Anıları (Samuel S. Cox)#p. 699]] (İngiliz grubunun Ankara–Sivas–Harput–Diyarbekir–Bağdat projesi) · [[Mahşerin İki Gemisi - Part II (Video transcript)#loc. 4]] (kilometre teminatı, kıvrılan hat; ikincil).

### 1889-05 · tibbiye · Beş talebe bir ağacın altında  [zorunlu · iplik yildiz · yer istanbul · —]
Durum: Askerî Tıbbiye'de beş talebe Namık Kemal okuyor; adları İttihad-ı Osmanî. Kaynakların bildiği kadarıyla bir okuma kulübü. *(Ay tasarım.)* `istihbarat = yok` ise haber, tesadüfen, bir hocadan gelir.
1. Dosyaya koy, büyütme (tarihî; saray ancak 1891'de peşlerine düşer) → `subay +6; kisi ibrahim_temo tutum -3` · P3 `cemiyet`.
2. Mektebi boşalt, beşini Trablus'a sür → `subay +12; ordu -3; kisi ibrahim_temo = surgun; asayis istanbul +5; *mektepler = korku*` · sürgünde ağ kurulur.
3. Hocaları değiştir: kitaplık aç, mektep meclisi kur, Kemal'i müfredata al [`istihbarat != jurnal | mesrutiyet != tatil`] → `subay -4; mesruiyet -5; kisi ibrahim_temo tutum +15; *mektepler = acik*` · P3'te sarayla konuşabilecek bir kuşak.
4. En parlaklarını Berlin'e ihtisasa yolla → `subay +2; iliski AL +5; hazine -4; kisi ibrahim_temo tutum +6; ordu +3`.
Okur: `kisi.midhat = oldu` → duvardaki isim; `ordu_reformu = mektep | tam` → Harbiye'de de okunuyor. Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 30]] · [[Türkiye'de Hükümetler (İhsan Güneş)#p. 37]] (1891 takibi, delilsizlikten salıverme, 1893'te mektep denetimi). *(İtalik olgu önerilendir, madde 6.)*

### 1889-08 · musa_bey · Mutki beyinin davası  [zorunlu · iplik dogu · yer bitlis · —]
Durum: Muş'ta Musa Bey'in bir Ermeni kızını kaçırdığı, dövdüğü söyleniyor. Patrikhane dava istedi; bey İstanbul'da, salonda gazeteciler ve İngiliz elçiliği. Beylerin hepsi sonucu bekliyor.
1. Açık duruşma; beraat etsin, sonra sessizce uzağa sür (tarihî) → `guven ermeni -8; guven kurt -5; iliski IN -5` · iki tarafı da kıran karar; Hınçak'ın ekmeği.
2. Hükmü tanıklara göre ver: mahkûm olsun → `guven ermeni +12; guven kurt -12; kisi musa_bey = surgun; iliski IN +6; asayis bitlis -4` · dogu_karari'nda aşiretler pazarlığı ağırdan alır.
3. Davayı düşür, beye rütbe ver, aşireti yanında tut → `guven kurt +12; guven ermeni -15; iliski IN -10; kisi musa_bey tutum +15; ordu o4 guc +2` · Sason'da bu adamlar kapıda.
Kızın sesi metinde olsun (mahkeme sözü tasarım; kaynak kızın adını vermez, uydurma ad koyma, yokluğunu söyle). Okur: `dogu_siyaseti = islahat | jandarma` → tanıkları kim korudu. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 189]] ve [[The Armenian File (Kâmuran Gürün)#p. 190]] (dava, beraat, sürgün; Türk tarafının anlatımı).

### 1889-11 · kayzer_1889 · Kayzer geliyor  [zorunlu · iplik yildiz · yer dolmabahce · —]
Durum: II. Wilhelm genç, gösterişli, satacak topu var. Bismarck Rusya'ya "turistik" diyor. Goltz tüfek ve kurmay, Maliye taksit, Kâmil "Londra ne der?" diye soruyor.
1. Muhteşem karşılama ve büyük silah siparişi (tarihî) → `iliski AL +12; iliski RU -4; ordu +8; borc +8; subay +3` · 1890 ticaret anlaşması; P3 imtiyaz.
2. Siparişi Goltz'un manevra ve depo planına bağla [`ordu_reformu != yok`] → `olgu ordu_reformu = tam; ordu o2 guc +5; ordu o3 guc +5; hazine -12; borc +5; kisi goltz tutum +12; eger (istihbarat = jurnal): mesruiyet -6`.
3. Siparişsiz ağırla; Mısır için aracılık iste → `iliski AL +6; itibar +5; ordu -2` (`sec.kayzer_1889 = 3`) · kamil_layihasi'nin kapısı.
4. Aynı hafta İngiliz filosunu da Boğaz'a davet et → `iliski IN +8; iliski AL +2; iliski RU -8; donanma +4` · kimsenin adamı değiliz.
Okur: `demiryolu` (alman → kordon; ingiliz → soğuk el sıkışma). Kaynak: [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 62]] · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 699]] (1890 ticaret antlaşması) · [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 83]] (ziyaretten sonra Krupp siparişi). *(Ay tasarım; kitaplar 1889 der.)*

### 1890-05 · tahliye_gunu · Üç yıl doldu  [tepki · alternatif · iplik misir · yer kahire · yalnız wolff 2–3]
Durum: İngiliz alaylarının vapurları İskenderiye'de. Londra beşinci maddeyi cebinden çıkarıyor: "Sudan sınırında karışıklık var, altı ay daha." `[eğer: sec.wolff = 3]` Fransa kefil, altı ay istenemez.
1. "Vakit doldu" de, yerine iki tabur ve Osmanlı zabitleri koy [`sec.wolff = 3 | ordu.o2.guc >= 40 | ordu_reformu = mektep | ordu_reformu = tam`] → `olgu misir = hidiv; il misir ~MI; ordu o5 guc +5; guven arap +8; iliski IN -8; guney_ikmal +6`.
2. Altı ay değil, ortak nezaret öner → `olgu misir = ortak; il misir ~MI; iliski IN +8; hazine +5`.
3. Uzatmayı kabul et → `misir` ingiliz kalır; `iliski IN +5; guven arap -10; borc -5` (vergi peşin ödenir).
Okur: `borc_idare = sert` → kurul 3'ü ister. Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 443]] (üç yıl, tehir şartı) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 442]] (iki tabur meselesi). Gelişmesi alternatiftir.

### 1890-06 · sanasaryan · Mektepte silah var mı?  [zorunlu · iplik dogu · yer erzurum · —]
Durum: Bir ihbar: Erzurum'daki Sanasaryan mektebi ve kilisede silah yapılıyor. Arama emri İstanbul'dan çıkacak. Piskopos Ormanyan "gelin, ama ben yanınızda olayım" diyor.
1. Ara; cemaatin tepkisini vali yönetsin (tarihî) → `asayis erzurum -12; guven ermeni -10; iliski IN -6; guven turk -3` · silah bulunmaz, ertesi gün çarşıda kan. Ölü sayısı: Osmanlı kaydı 8 Ermeni 2 Müslüman; konsolos 12 Ermeni; Hınçak anlatısı yüzden fazla.
2. Kapalı kapı ardında, piskopos ve bir konsolosla ara → `guven ermeni +4; kisi ormanyan tutum +10; iliski IN +3; asayis erzurum +3; mesruiyet -3`.
3. Arama yok; önce ihbar edeni sorgula → `olgu istihbarat = dar; guven ermeni +8; asayis erzurum -4; kisi yusuf_riza tutum -5; subay -2` · jurnal bir süre kesilir.
Okur: `istihbarat = jurnal` → ihbarın üç kopyası var; `= dar` → "ihbar imzasız"; `dogu_siyaseti = jandarma` → 1'in bedeli yarı (karma karakol araya girer), `= islahat` → vali yargılanabilir. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 192]] ve [[The Armenian File (Kâmuran Gürün)#p. 193]] (üç anlatı, sayılar).

### 1890-07 · kumkapi · Kumkapı'dan Yıldız'a  [zorunlu · iplik dogu · yer istanbul · yuva kumkapi]
Sürüm 1 `kumkapi_kursu` [`mesrutiyet = acik | mesrutiyet = kisitli`; alternatif]: Hınçak yürüyüş istiyor ama Ermeni mebuslar meseleyi mecliste konuşuyor. → 1. Doğu encümeni kurdur: `olgu dogu_siyaseti = islahat; guven ermeni +10; guven kurt -8` · 2. Konuşmayı gizli celseye al: `olgu mesrutiyet = kisitli; guven ermeni -5` · 3. Yürüyüşe izin ver, yolu sen çiz: `guven ermeni +8; asayis istanbul -4; itibar +6`.
Koşulsuz: Durum: Komite kilisede padişaha protesto okudu, Patriği zorla arabaya bindirdi, alay Yıldız'a yürüyor. Asker yolda.
1. Alayı dağıt, elebaşını idamdan müebbede çevir (tarihî) → `asayis istanbul +5; guven ermeni -10; iliski IN -6; kisi patrik_asikyan tutum -5` · Patrik iki ateş arasında; 1894'te vurulmak istenir.
2. Alayı durdur ama dilekçeyi Yıldız kapısında kabul et → `guven ermeni +10; mesruiyet -6; kisi patrik_asikyan tutum +10; guven turk -4` · komite büyür mü, kalabalık mı küçülür: yaftalar'da görülür.
3. Tutuklama; suçu yalnız ateş edene yükle, mahalleye asker sokma → `guven ermeni +4; asayis istanbul -5; ordu o1 moral -4; iliski FR +4`.
Okur: sec.hincak = 2 → Patrik korunur; sec.sanasaryan; `dogu_siyaseti`. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 194]] ve [[The Armenian File (Kâmuran Gürün)#p. 195]] (15 Temmuz, Patriğin zorlanması, iki asker, idamın çevrilmesi) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 695]].

### 1890-10 · son_sayfa · Takvim-i Vekayi'nin yanlışı  [zorunlu · iplik yildiz · yer babiali · —]
Durum: Resmî gazetede bir baskı yanlışı padişahı gülünç etti. Mabeyn bütün basına kilit istiyor; Mizancı Murad "eleştiri dosttur" diyor. Matbaacı titriyor. *(Ay tasarım.)*
1. Gazeteyi kapat, birkaç kalemi Yemen'e yolla (tarihî) → `olgu istihbarat = jurnal; subay +6; mesruiyet +3; kisi mizanci_murad tutum -10` · devlet resmî gazetesiz kalır; Avrupa'da gazete çoğalır.
2. Matbuat nizamı yap: ceza hâkimden, sansür yok → `olgu istihbarat = dar; subay -5; itibar +6; mesruiyet -5; kisi mizanci_murad tutum +12`.
3. Kapatma, satın al: her gazeteye ödenek → `hazine -5; kisi mizanci_murad tutum +4; subay +2; guven arap +4` · 1895'ten sonra kim kimin kalemi? (P3)
Okur: `mesrutiyet` (açıksa zabıt gazetesi sorunu), sec.viyana_treni. Kaynak: [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 30]] (1890'da kapatılması) · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 58]] (Yemen'e sürülen gazeteciler) · [[100. Yılında Jön Türk Devrimi (Sina Akşin)#p. 151]] (Mizan 1886).

### 1891-04 · dogu_karari · Doğuyu kim tutacak?  [zorunlu · iplik dogu · yer erzurum · yuva dogu_1891]
Durum: Sınırın öte yanında Kazak alayları, beri yanında vergi vermeyen aşiretler, komiteler, sahipsiz köylüler. Zeki Paşa'nın projesi: her aşirete sancak, reise paşalık. Bedava; ama geri alınamaz. Goltz "disiplinsiz süvari kanun değildir", Maliye "bedava" der.
Koşulsuz sürüm:
1. Hamidiye alaylarını kur (tarihî) → `olgu dogu_siyaseti = hamidiye; guven kurt +18; guven ermeni -12; ordu o4 guc +6; asayis bitlis -8; asayis van -6; iliski RU -4` · sason sürümü V3; P5 Kafkas süvarisi.
2. Karma jandarma, maaşı bankadan → `olgu dogu_siyaseti = jandarma; hazine -15; guven ermeni +10; guven kurt -8; asayis van +8; asayis bitlis +8`.
3. 1880'de yazılan ıslahatı kendin ilan et: nahiye müdürü, seyyar hâkim, toprak davası → `olgu dogu_siyaseti = islahat; hazine -8; guven ermeni +15; guven kurt -14; itibar +10; asayis diyarbakir -6` · beyler İstanbul'a iner.
4. Alay da jandarma da yok; aşiret çocuklarını mektebe al, reisleri maaşa bağla → `dogu_siyaseti` değişmez · `guven kurt +8; guven ermeni -4; hazine -5` · afgani olayında mektep hazır.
Okur: `dogu_siyaseti` (sürüm), sec.musa_bey, `elviye`, `ordu_reformu`. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 696]] (1891, Kazak örneği, amaçlar) · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 261]] (unvan, para, cezasızlık) · [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 91]] (Miran, Milli, Hayderan) · tören: [[Kızıltoprak Anıları (Nezih H. Neyzi)#p. 101]].

### 1891-06 · kamil_layihasi · Kâmil Paşa'nın son layihası  [zorunlu · iplik misir · yer yildiz · yuva misir_1891]
Koşulsuz `sadrazam_degisir` [`misir != ingiliz` akışı; alternatif]: Kâmil yoruldu, Yusuf Rıza takımı baskın; soru Mısır değil kabine: → 1. Cevad Paşa'yı getir: `kisi cevad_pasa = gorevde; kisi kamil = bosta; ordu +3; iliski RU +5` · 2. Kâmil kalsın, hizbi dağıt: `kisi kamil tutum +12; kisi yusuf_riza = bosta; iliski IN +6; iliski RU -8` · 3. Said'i geri çağır: `kisi said_pasa = gorevde; kisi kamil = bosta; mesruiyet +4; kisi said_pasa tutum +10`.
İlk sürüm `kamil_layihasi` [`misir = ingiliz`]: Durum: Kâmil altı yıldır aynı cümleyi yazıyor: "Kayzer'in dostluğunu şimdi kullanın, yoksa Mısır gitti." Fransa bu kez yazılı muvafakat vermeye hazır; Salisbury "vakti geçti" diyecek. Encümen bölünmüş.
1. İrade verme, layihayı beklet, Kâmil'i azlet (tarihî) → `misir` ingiliz kalır · `kisi kamil = bosta; kisi cevad_pasa = gorevde; kisi kamil tutum -15; iliski IN -4`.
2. Kayzer'i hakem yap [`sec.kayzer_1889 = 3 | iliski.AL >= 30`] → `olgu misir = ortak; il misir ~MI; iliski AL +8; iliski FR -5; iliski IN -6; kisi kamil tutum +15; borc +4` · Berlin'e bir borç: P3'te hat, P5'te saf.
3. Fransa'nın mektubuyla Londra'ya git, askerî haktan vazgeç: kâğıtta senet al → `iliski FR +8; iliski IN +8; guven arap +4; guney_ikmal +4; itibar +5` (`misir` ingiliz) · 1906 Taba'da ve 1914'te "elimizde imza var".
Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 460]] (Kayser'in tavassutu teklifi, Fransız muvafakatnamesi, Salisbury'nin cevabı, azil) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 459]] (iradesiz kalan mazbata).

### 1892-02 · serif_huseyin · Mekke'den bir misafir  [zorunlu · iplik yildiz · yer mekke · —]
Durum: Emir Avn er-Refik yeğeni Hüseyin'den şikâyetçi; hafiyeler "itaatsiz, kendi fikri var" diye yazıyor. Ratıp Paşa heyeti "Hicaz'dan çıksın" diyor. Kırkına yakın, gururlu, üç oğlu var.
1. İstanbul'a getir, yalı ve Şûra üyeliği ver, gözden ayırma (tarihî) → `kisi serif_huseyin = surgun; kisi serif_huseyin tutum -10; asayis hicaz +5` · on beş yıl İstanbul, sonra 1908, sonra 1916.
2. Mekke'de bırak, emirle dengede tut → `kisi serif_huseyin = bosta; kisi serif_huseyin tutum +5; asayis hicaz -8; guven arap +4`.
3. Getir ama sahici iş ver: Hicaz için söz sahibi, oğulları Harbiye'ye [`istihbarat != jurnal | guven.arap >= 45`] → `kisi serif_huseyin = gorevde; kisi serif_huseyin tutum +20; hazine -3; guven arap +8` · P6 `hicaz` "anlaşma" yolunun ilk taşı.
Okur: `istihbarat`; `misir` (İngiliz'deyse Cidde konsolosu yakın). Kaynak: [[Irak Kralı I. Faysal (Ali A. Allawi)#p. 57]] ve [[Irak Kralı I. Faysal (Ali A. Allawi)#p. 58]] (suçlama, hafiye notu, Ratıp heyeti, Şubat 1892, yalı, dar bütçe).

### 1892-04 · sina_fermani · Haritadaki çizgi  [zorunlu · iplik misir · yer suveys · —]
Durum: Yeni hıdiv Abbas Hilmi'ye ferman gidecek; içindeki bir cümle Mısır'ın doğu sınırını Süveyş–Ariş'e çekiyor. Muhtar Paşa "Kanal'a yaklaşma kapısı bu", İngiliz memuru "ferman okunmaz" diyor.
1. Akabe'yi Hicaz'a bağla, Sina'yı Mısır idaresinde bırakan telgrafı çek (tarihî) → `asayis hicaz +3; iliski IN +3; guven arap -2` · 1906 Taba.
2. Fermanı harfiyen okut, çizgiyi savun → `guney_ikmal +8; ordu o5 ikmal +5; iliski IN -12; kisi ahmed_muhtar tutum +10` · Kanal'a bir menzil kısa (P5).
3. Çizgiyi bırak; karşılığında Akabe–Maan yoluna İngiliz malzemesi iste → `guney_ikmal +5; asayis suriye +4; iliski IN +6; kisi ahmed_muhtar tutum -6; hazine +3`.
Okur: `misir = ortak | osmanli | hidiv` → pazarlık İngiliz'le değil hıdivle; 1'in yerine "sınırı bir Osmanlı mutasarrıfı çizsin" anlatılır (seçenek aynı, metin farklı). Kaynak: [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 463]] (Muhtar'ın cümlesi) · [[Osmanlı Arap Coğrafyası ve Avrupa Emperyalizmi (Ali Akyıldız)#p. 464]] (telgraf, Akabe, Baring'in cevabı).

### 1892-09 · afgani · Yıldız'ın misafirleri  [zorunlu · iplik yildiz · yer yildiz · —]
Durum: Cemaleddin Afgani sarayın has konuğu; aynı ay aşiret reislerinin çocukları için mektep açılıyor. Halife unvanı Kahire'den Delhi'ye işitilsin isteniyor. Ebülhüda "bu adam ateştir" diyor. *(Ay tasarım.)*
1. Afgani'yi ağırla ve gözle; Aşiret Mektebi'ni aç (tarihî) → `guven arap +5; guven kurt +4; iliski IN -5; kisi afgani tutum -6; hazine -4`.
2. Ona kürsü ve gazete ver: ıslah edilmiş bir halifelik → `guven arap +12; iliski IN -10; iliski FR -8; iliski RU -5; kisi afgani tutum +15; mesruiyet -4; *mektepler = acik*` · P5'te cihat çağrısının sahici dinleyicisi.
3. Misafiri gönder; parayı Arap vilayetlerinde Arapça da okutan idadilere yatır → `guven arap +10; kisi afgani = surgun; asayis suriye +4; asayis beyrut +4; hazine -6` · P5 `arap_siyaseti` rahat yolu.
Okur: sec.dogu_karari = 4 → mektep zaten kurulu. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 664]] (Afgani) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 662]] (Aşiret Mektebi 1892) · çelişki: [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 205]] 11 Temmuz 1885 der.

### 1892-12 · ankara_gari · Rayın ucu  [zorunlu · iplik kasa · yer ankara · yuva ankara_gari]
Sürüm 1 `sivas_yolu` [`demiryolu = anadolu`; alternatif]: Hat Yozgat'ta, para bitti. → 1. Muhaciri amele yaz, Sivas'a var: `olgu muhacir = iskan; dogu_ikmal +10; hazine -8; asayis sivas +4` · 2. Kalanını Kaulla'ya devret: `olgu demiryolu = alman; hazine +12; iliski AL +10; dogu_ikmal +3` · 3. Ordu yapsın: `ordu o4 guc -4; dogu_ikmal +12; iliski RU -8; subay +3`.
Sürüm 2 `korfez_ucu` [`demiryolu = ingiliz`; alternatif]: White'ın grubu Ankara'yı beklemeden İskenderun'dan başlamak istiyor. → 1. İzin ver: `guney_ikmal +12; iliski IN +8; iliski FR -10` · 2. Önce Ankara: `dogu_ikmal +6; iliski IN -5` · 3. İmtiyazı ortaklaştır: `olgu demiryolu = ortak; iliski AL +8`.
Koşulsuz: Durum: Tren Ankara'da. Kaulla "ötesi taş ve zarar" diyor, Konya'nın buğdayını istiyor; Zeki Paşa Erzurum'a bakıyor. Hat boyunda boş toprak, yolda muhacir var.
1. Eskişehir–Konya koluna imtiyaz (tarihî) → `guney_ikmal +10; iliski AL +8; borc +4; sanayi +2` · doğu 1914'te raysız.
2. Teminatı büyüt, Kayseri–Sivas'a zorla → `olgu demiryolu = anadolu; dogu_ikmal +14; borc +10; iliski AL -4; iliski RU -10`.
3. Konya'yı ver ama hat boyunu muhacire ayır → `guney_ikmal +8; olgu muhacir = iskan; hazine -5; guven turk +6; asayis konya +4; iliski AL +3`.
Kaynak: [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 136]] (28 Kasım 1892, Şubat 1893 Konya, Kaulla'nın görüşü) · [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 137]] (kör nokta) · [[Osmanlı'da Değişim ve Anayasal Rejim Sorunu (İlber Ortaylı)#p. 143]] (hat boyuna muhacir).

### 1893-02 · yaftalar · Merzifon'un duvarları  [zorunlu · iplik dogu · yer sivas · —]
Durum: Yedi şehirde duvarlara "padişah acizdir, büyük bir devlet gelecek" yaftası asıldı. Hınçak'ın Merzifon kolu; ama iki Amerikan koleji hocası delilsiz içeride. Amerikan elçisi, vali ve bir babanın dilekçesi masada.
1. Topla, bahar gelince hepsini affet (tarihî) → `guven ermeni +2; mesruiyet -3; asayis sivas -5` · eylülde Merzifon'da bomba, aralıkta Yozgat (köşe haberi).
2. Yalnız delili olanı açık mahkemeye çıkar, kolejle protokol yap → `guven ermeni +8; iliski AB +8; hazine -3; asayis sivas +2; kisi yusuf_riza tutum -5`.
3. Af yok, kolej kapansın → `iliski AB -12; guven ermeni -12; asayis sivas +5; subay -2` · komite şehit bulur.
Okur: sec.kumkapi, `istihbarat` (jurnal → yafta kadar jurnal var), `tutun = reji` → tütün köylerinde yafta tutuyor. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 198]] ve [[The Armenian File (Kâmuran Gürün)#p. 199]] (yaftalar, hocalar, nisan affı, baskın, Yozgat).

### 1893-10 · rumeli_1893 · Selanik'te bir dernek  [zorunlu · iplik yildiz · yer selanik · —]
Durum: Selanik'te Bulgarca konuşan birkaç muallim gizli bir teşkilat kurdu; şimdilik silah yok, kasaba kasaba adam yazıyorlar. Rum metropoliti ile Eksarhlık aynı kilisenin anahtarına asılıyor; Sırplar okul istiyor. Vali "mektep kavgası" diye yazıyor; size daha fazlası ulaştı.
1. Kiliseler birbirini yesin; her birine sırayla ferman (tarihî: varsayım) → `guven rum +3; guven bulgar -5; asayis manastir -6; asayis selanik -4; iliski BU -4` · 1903'e hazır yangın.
2. Rumeli'ye erken ıslahat: öşürde indirim, karma belediye, köy korucusu → `guven bulgar +12; guven rum +4; guven arnavut -5; asayis manastir +6; asayis uskup +5; hazine -10` · C5'te oyuncunun en iyi kozu.
3. Sofya ile konuş: okula izin, çeteye kapı kapalı [`dogu_rumeli = pazarlik | iliski.BU >= 5`] → `iliski BU +12; guven bulgar +8; guven rum -8; iliski YU -8; asayis selanik +5`.
4. Üçüncü Ordu'ya çete takibi bölükleri kurdur → `ordu o3 guc +6; subay +6; guven bulgar -8; asayis manastir +4` · ileride o ordunun subayları (P3–P4).
Okur: `dogu_rumeli` (üç değer üç ayrı Sofya tavrı), sec.meclis_1880 = 3. Kaynak: [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 691]] (1893 iç örgüt) · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 692]] (kilise ve komşu rekabeti) · [[Balkan Savaşları (Troçki) (Leon Trotsky)#loc. 212]] (Matov: 1893–1902'de silahsız örgütlenme).

### 1894-07 · zelzele · Beş saniye daha  [zorunlu · iplik yildiz · yer istanbul · —]
Durum: İstanbul büyük bir depremle sarsıldı; kâgir hanlar yıkıldı, ahşap evler durdu. Kapalıçarşı esnafı sokakta, cemaatler avluda. *(Kitap yalnız "1894" der, ölü sayısı vermez: metne sayı koyma; gazetenin "beş saniye daha sürseydi taş üstünde taş kalmazdı" sözünü kullan. Ay tasarım.)*
1. Saray kesesinden iane komisyonu, başında siz (tarihî: varsayım) → `mesruiyet +8; hazine -8; guven turk +4`.
2. Enkaza askeri ve bahriyeyi sür → `ordu o1 moral +5; donanma +3; asayis istanbul +8; eger (istihbarat = jurnal): mesruiyet -4; subay -4` · halk askeri ilk kez saraydan bağımsız alkışlar.
3. Üç cemaat ve esnaftan karma komisyon kur, parayı onlar dağıtsın → `guven ermeni +8; guven rum +8; guven yahudi +6; guven turk +3; hazine -6; mesruiyet -3` · bir ay sonra Sason haberi gelince şehir bunu hatırlar.
Okur: `donanma_hal` (halic → bahriye boş oturuyor), `muhacir = iskan` → çadır düzeni hazır. Kaynak: [[İstanbul'da Hoş Bir Sada (Anna Grosser-Rilke)#p. 186]].

### 1894-08 · sason · Talori vadisi  [zorunlu · iplik dogu · yer bitlis · yuva sason]
Durum: Sason'da köylü hem devlete hem aşirete vergi veriyor. Hınçaklı Murad (Boyacıyan) "Avrupa gelecek" diyor, aşiret öç, kaymakam asker istiyor. Kadınlar ve çocuklar dağa çıktı. Emir sizden bekleniyor.
Sürümler madde 4'te. Koşulsuz (ihmal) sürüm:
1. Nizamiye taburunu yolla, "nizamı iade et" (tarihî) → `nufus ermeni -2 @bitlis olum; guven ermeni -20; iliski IN -15; iliski FR -8; iliski RU -5; asayis bitlis -10; itibar -12` · sason_tahkik. Kazanç yazılmaz.
2. Önce aşireti çek, köyleri çembere al, Patrikhane'den bir papazla konuş → `guven ermeni -4; guven kurt -8; asayis bitlis -4; ordu o4 moral -4; hazine -4` (ölü yok denmez: çatışmada iki taraftan ölenler metinde) · Murad yakalanır, köy durur.
3. Bu yılın vergisini sil, vali ve kaymakamı değiştir → `guven ermeni +6; guven kurt -5; mesruiyet -5; hazine -4; asayis bitlis +2`.
Ölü sayısını metinde taraflarıyla ver: konsoloslar raporunda adı saptanan 265; İngiliz temsilciye göre en çok 900; Pasdermacyan 3.500; Williams ve Bliss 6.000 ve fazlası; Troçki "kırım" der. Müslüman ölüleri kimsenin saymadığını Gürün yazar. Nüfus etkisindeki "2" (bin) tasarımdır, bu aralığın içindedir.
Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 201]]–[[The Armenian File (Kâmuran Gürün)#p. 203]] · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 696]] ("bastırma şiddetli olur") · [[Balkan Savaşları (Troçki) (Leon Trotsky)#loc. 220]] · [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 89]] (kaçırılan fırsat).

### 1895-01 · sason_tahkik · Erzurum'dan yola çıkan heyet  [zorunlu · iplik dogu · yer erzurum · —]
Durum: İngiltere, Fransa ve Rusya konsolosları tahkikat heyetine katılmak istiyor. Zeki Paşa'nın adı geçiyor. Sıradaki kâğıt bir **ıslahat layihası** olacak; bu perde o kâğıdın gölgesinde biter.
Koşul: hep gelir; `asayis.bitlis >= 45 & guven.ermeni >= 45` ise ton "önlenmiş bir felaketin tahkiki".
1. Yabancı üyeli heyeti kabul et (tarihî) → `iliski IN +5; iliski RU +3; mesruiyet -6; guven ermeni +3; *sason = tahkik*` · P3: üç sefirin layihası.
2. Heyet gelmeden kendi Divan-ı Harb'ini kur, kumandanı yargıla (alternatif) → `guven ermeni +12; kisi zeki_pasa = bosta; ordu o4 moral -8; guven kurt -8; itibar +10; *sason = hesap*` · P3'te "onlendi" yolunun en güçlü taşı.
3. "Asayiş mükemmeldir" de, kumandana nişan ver → `kisi zeki_pasa tutum +12; guven kurt +6; guven ermeni -15; iliski IN -18; iliski FR -10; *sason = ortuldu*` · P3'te kalabalıklar cezasızlığı bilir.
4. Layihayı onlardan önce kendin yaz ve ilan et [`dogu_siyaseti = islahat | dogu_siyaseti = jandarma | mesrutiyet != tatil`] → `olgu dogu_siyaseti = islahat; iliski IN +8; iliski RU -8; guven ermeni +12; guven kurt -10; hazine -6; *sason = hesap*`.
Okur: sason'un sürümü, `dogu_siyaseti`, `istihbarat`. Kaynak: [[The Armenian File (Kâmuran Gürün)#p. 203]] (üç devletin katıldığı tahkikat, 20 Temmuz 1895 raporu, ikinci baskı dönemi). *(Ay tasarım; kitap heyetin yola çıkış ayını vermez.)*

### Fazladan iki girişim (24 olayın dışında, P2b dosyasının sonuna; kısa)
- `gir_halic` · **Haliç'ten çık** [girisim · bitis 1896-12 · yer halic · `donanma_hal = halic`] → 1. Üç gemilik talim filosu: `olgu donanma_hal = kucuk; hazine -12; donanma +6` · 2. Kazanları yak, köprüyü geçme (gösteri): `donanma +3; hazine -4; mesruiyet +2; subay +2`. Alternatif.
- `gir_reji` · **Reji'yi satın al** [girisim · bitis 1912-12 · yer galata · `(tutun = reji | tutun = reji_sinirli) & hazine >= 35`] → 1. Tazminatla: `olgu tutun = milli; hazine -28; iliski FR -5; guven turk +10` · 2. Yalnız kolculuğu satın al: `olgu tutun = reji_sinirli; hazine -10; guven turk +5`. Alternatif.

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
