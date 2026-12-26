# P5 · 1913 Ekim – 1916 Aralık · Harp kapıda

> Yazar brifi. Paketler: **P5a** (1913 Ekim–1914 Ekim), **P5b** (1914 Kasım–1915), **P5c** (1916). Her paket §0–2 ile birlikte tek başına okunur. Çıpalar: **C9** Avrupa harbi, **C10** Harp kapıda.
> Doğrulama: "Kaynak"taki her sayfa açılıp okundu; olgu notu o sayfadandır. "kaynak yok, tasarım" = kasada karşılığı bulunmayan, dönemin imkânından türetilen seçenek.

## 0. Okuma anahtarı (üç paket için ortak)

**Koşul kısaltmaları** (yazar açık hâlini yazar):

| Kısaltma | Açık hâli |
|---|---|
| `ALMAN` | `ittifak = alman & harbe_giris != yok` |
| `İTİLAF` | `ittifak = itilaf & harbe_giris != yok` |
| `BEKLER` | `harbe_giris = yok` (hangi safa söz verilmişse verilsin, silah patlamadı) |

- `sec.<id> = n` bu perdenin üç paketi arasında da okunur (aynı perde); P6 yalnız **olgu**, il, ordu, kişi, ilişki okur. Bu yüzden seçenek **numaraları değişmez**.
- **Yuva kuralı:** aynı anın sürümleri; ilk tutan gelir, sonuncu koşulsuzdur. Koşulsuz sürüm "savaşta olmayan" oyuncuya da anlamlı bir olay verir (boş evrak değil). Tek başlık altında verilen her sürüm (S1, S2…) ayrı olay olarak yazılır; id'si parantezdedir.
- **Ordular:** `o1` İstanbul–Trakya, `o2` Boğaz'ın Anadolu yakası/ihtiyat, `o3` Erzurum, `o4` Suriye, `o5` Çanakkale (1915-03'te kurulur), `o6` Irak. **Cepheler:** `kafkas canakkale kanal irak trakya`; harp id'si `cihan`. 04-HARP.md'de ad ya da durak sayısı farklıysa oradaki geçerlidir.
- **Harekât kartı ile olay ayrımı:** Sarıkamış, Kanal, Çanakkale kartları yalnız cephe ve orduyu değiştirir. Olguyu (`sarikamis`, `bogaz`) **buradaki sonuç olayı** koyar; tek sahip budur.
- **Yazım:** `RU −15` = `iliski RU -15`; tek başına `+` / `−` = küçük oynama (3–5), yazar ölçekler; "hazine −12" bedeldir, kasa yetmezse `borc`a yazılır. `(tarihî)` işareti olmayan sürümler `alternatif`tir.
- **Koltuk:** `cemiyet` için varsayılan ses yazılır; `ahrar` (Gazi Ahmed Muhtar / Said Halim'siz kabine) ve `saray` (Abdülhamid) için `[eğer: koltuk = …]` paragrafı. Ahrar ve sarayda Enver Harbiye Nazırı değildir: 1912–13'ten kalma ünlü bir kaymakamdır, orduda taraftarı vardır; sözünü Ahmed İzzet Paşa söyler. "Beyefendi / Paşam / Efendimiz".
- **Gereken kişiler:** `talat enver cemal cavid said_halim ahmed_izzet mustafa_kemal liman goltz fahreddin mehmed_resad abdulhamid ahmed_muhtar` (var) · `halil_mentese souchon wangenheim hasan_izzet hafiz_hakki vehip faysal serif_huseyin kara_kemal ismail_hakki rahmi cevdet_van zohrab ahmed_riza yakup_cemil cemil_topuzlu yusuf_izzeddin esat kress nureddin halil_kut mallet giers` (yeni).

## 1. Perdenin sorusu

Balkan Harbi'nden çıkan devletin parası, zamanı ve dostu yoktur; üçünü birden isteyen bir harp gelir. Oyuncu "harbe girelim mi"ye değil, **kimin adına, hangi gün, hangi orduyla ve kimlerin sırtından** gireceğimize karar verir. İkinci soru daha ağırdır: harp olağanüstü yetki verir; o yetki kendi tebaana karşı kullanılacak mı, kullanan durdurulacak mı? Üçüncüsü sessizdir: cephe açken payitahtta kim zenginleşiyor ve bunu kim örtüyor?

| İplik | Başladığı yer | Düğüm | Çıktığı yer |
|---|---|---|---|
| **saf** · iki gemi ve bir imza | `liman_heyeti`, `sultan_osman` | `goeben` → `harp_kapida` → `ekim_gecesi` | `mayis_1915`, `agustos_1916`, P6 masası |
| **dogu** · kış, ıslahat, kafileler | `yenikoy`, `erzurum_kisi` | `sarikamis_karar`; `mayis_kanunu` → `kafileler` | `dogu_1916`, `tahkik`, P6 hesap |
| **arap** · Şerif ile Cemal arasında | `vehip_mekke`, `arap_subayi` | `faysal_babiali`, `aliye_1`, `serif_telgrafi` | `hicaz_haziran`, P6 güney cephesi |
| **ekmek** · vagon, un, vesika | `avrupa_ates` (harman), `istanbul_ekmegi` | `ekmek_kavgasi` | `vagon_defteri`, `kacaklar`, P6 toplum ekseni |

## 2. Girdi / çıktı

**Giren olgular ve okunduğu yer**

| Olgu | Nasıl okunur |
|---|---|
| `balkan_sonuc`, `rumeli_ordusu`, `balkan_ittifak` | Açılış yuvası; İtilaf'ın bizi isteyip istemediği (`harp_kapida` 4. seçenek); C9'un fiyatı; `bulgar_karari`; `ocak_1916`'da yedek ordunun büyüklüğü |
| `babiali`, `mart_31`, `devrim_1908`, `taht` | Koltuk paragrafları; `harbiye_1914` (Enver nazır mı); `yakup_cemil`; `veliaht` yalnız `taht = resad` |
| `ordu_reformu` | `liman_heyeti` 4. seçenek; `corlu_teftisi`; `kafkas_kisi` zafer/sınırlı eşiği |
| `donanma_hal` | `sultan_osman`, `el_konan_gemiler`, `goeben`; `dogu_1916`'da Trabzon'un denizden savunulması |
| `dogu_siyaseti`, `dogu_1895`, `berlin` | `yenikoy` seçenek koşulu ve danışman sözleri; `bitlis_1914`; `van_1915` hangi sürümle gelir; `mayis_kanunu`'nda "bunu bir kez daha mı" paragrafı (`dogu_1895 = katliam`) |
| `demiryolu`, `hicaz_hatti` | `erzurum_kisi`, `sarikamis_karar` ikmal hesabı (`anadolu`); `vehip_mekke`, `faysalin_izni`, `hicaz_haziran` (`yarim` ise Medine tutulamaz) |
| `elviye`, `hat_93` | `sarikamis_karar`: Kars bizdeyse harp Kars önünde başlar; abide/1878 hatırası `ekim_gecesi` |
| `misir`, `kibris` | `kanal_1915` yuvası; `kasim_1914` (İngiltere Kıbrıs'ı ilhak eder mi); `gelibolu`'nda üs meselesi |
| `trablus`, `arnavutluk` | `mayis_1915` S4 (İtalya); `halifenin_sozu` danışman sözü |
| `muhacir` | Açılış ve `ege_kiyisi`; `dogu_muhacirleri` |

**Çıkan olgular**

| Olgu | Koyan olay | Değerler | P6'da neye yarar |
|---|---|---|---|
| `ittifak` | `gizli_ittifak`, `harp_kapida`, `ekim_gecesi`, `bogaz_1915`, `agustos_1916` | alman (tarihî) · itilaf · tarafsiz | masadaki taraf |
| `harbe_giris` | `ekim_gecesi` baskin (tarihî) · `kasim_1914`/`mayis_1915` vaktinde · `bogaz_1915`/`bulgar_karari`/`agustos_1916` saldiri | 1916 sonunda **yok kalamaz** | suçlama: "harbi kim açtı" kozu |
| `islahat_1914` | `yenikoy` | imza (tarihî) · kendi · red | doğu masası |
| `sarikamis` | `kafkas_kisi` (gerekirse `mayis_1915`) | felaket (tarihî) · sinirli · ertelendi · zafer; yok = o kış harp yoktu | 1917 doğu hattı |
| `bogaz` | `kasim_1914`, `bogaz_1915`, `gelibolu`, `agustos_1916` | gecilmedi (tarihî) · gecildi · acik · kapali | Rusya'nın çözülme hızı, masa kozu |
| `tehcir` | `mayis_kanunu`, `kafileler`, `tahkik` | genel (tarihî) · sinirli · durduruldu; yok = karar verilmedi | sonda hesap |
| `arap_siyaseti` | `arap_subayi`, `aliye_1`, `serif_telgrafi`, `aliye_2` | daragaci (tarihî) · merkez · rahat · ozerk | güney cephesi |
| `hicaz` | `hicaz_haziran` | isyan (tarihî) · sadik · anlasma | Medine, Filistin |
| `muhacir`, `donanma_hal`, `dogu_siyaseti`, `rumeli_ordusu`, `ordu_reformu` | açılış, `sultan_osman`, `bitlis_1914`, `rumeli_faturasi`, `liman_heyeti` | var olan değerler güncellenir | iskân, gemi, ordu |

> **P6 yazarına not:** kayıtta `hicaz`'ın koyanı P6 yazılı; olayın tarihi 1916 Haziran'ı olduğu için **ilk değeri P5c koyar**, P6 yalnız sonradan değiştirir (anlaşma bozulur, isyan yatışır).

**Ordu ve ilişki bilançosu (perde çıkışında beklenen aralık):** tarihî yol `o3` güç 20–30, `o5`'in artığı üç yere dağılmış, IN/FR/RU −60 altı, AL +40; tarafsız yol `o1+o3` neredeyse tam mevcut ama `hazine` dipte, iki tarafla da −10…+15; İtilaf yolu `o1` Trakya'da yıpranmış, Boğaz açık, RU'ya güvensizlik.

**Değişmez kural (1915):** 01-OMURGA madde 8. Tehcirin hiçbir seçeneği ordu, ikmal, asayiş, hazine ya da mesruiyet **kazandırmaz**; aksine `o3` ikmali ve `itibar` düşer. Durdurmanın bedeli siyasîdir (Merkez-i Umumi, Enver, valiler) ve gerçektir; "durdurursak cephe çöker" diye oyun bilgisi olarak yazılmaz, yalnız o görüşte olan kişinin ağzında durur. Ölüm sayısı evreler hâlinde işler (`mayis_kanunu` → `kafileler` → `tahkik`), böylece her durdurma **gerçekten insan kurtarır**.

---

# P5a · 1913 Ekim – 1914 Ekim (23 olay)

Paketin yayı: iyileşme umudu (para, heyet, gemi, ıslahat) → Temmuz'da yarım kalan her işin fiyatı iki katına çıkar → bir imza, iki gemi, bir gece. Harpten önce yapılan her hazırlık P5b'de adıyla geri gelir.

### 1913-10 · Açılış yuvası `perde5_acilis`  [zorunlu · her koltuk · yuva]
**S1 (`rumeli_faturasi`) · Kazanan ordunun faturası** · koşul `balkan_sonuc = zafer | balkan_sonuc = beraberlik` · alternatif
Durum: Rumeli orduları dağılmadı; Selanik ya da Edirne bizde, ama yüz binlik ordu kışlada maaş bekliyor, komşular rövanş için borç arıyor. Gerilim: Harbiye silahı bırakmak istemez; Cavid "zaferin maaşı barışta ödenir" der; Talat hudut köylerini ister.
Seçenekler: 1 **Kolorduları hudutta tut** → `rumeli_ordusu = saglam`, `ordu o1 guc +8`, BU −8, SR −5 · tepki `avrupa_ates` S1 fiyatı yükselir · hazine −12. 2 **Yarısını terhis et, hattı kısalt** → `rumeli_ordusu = terhis`, `ordu o1 guc -10`, BU +8 · `harp_kapida`'da İtilaf kapısı daralır · hazine +6. 3 **Bulgar'la hudut ve ticaret mukavelesi** → BU +18, YU −8, `asayis serez +10`, `rumeli_ordusu = saglam` · tepki `bulgar_karari` S2'de Sofya bizimle konuşur · Enver tutum −8.
Okur: C8 sonucu. Kaynak: 1913 Eylül'ünde Türk–Bulgar ittifakı gerçekten görüşüldü, protokol parafe edildi: {C:75}.
**S2 (`muhacir_kisi`) · Camilerde yatan üç yüz bin** · koşulsuz
Durum: Balkan Harbi'nden sonra 339.074 muhacir geldi; 145.320'si Aydın vilayetinde, 81.542'si Edirne'de. Kış başlıyor. Gerilim: Dahiliye boş Rum köylerini gösterir; Cavid "Ege'nin üzümünü toplayan elleri korkutursak vergiyi kimden alırız"; Harbiye hudut ister.
Seçenekler: 1 **Ege kıyısına, bulunan yere** (tarihî) → `muhacir = basibos`, `guven rum -10`, `asayis aydin -8`, YU −8 · tepki `ege_kiyisi` ağır gelir · ucuz. 2 **Demiryolu boyuna planlı köyler** → `muhacir = iskan`, `asayis konya +6`, `guven turk +4` · `avrupa_ates`'te harman eksik kalmaz · hazine −12. 3 **Trakya hududuna** → `muhacir = sinir`, `asayis edirne +5`, BU −8, `ordu o1 moral +3` · `bulgar_karari`'nda ilk ezilecek köyler bunlardır · hazine −6.
Okur: `muhacir`in 1878'deki değeri ("babaları da böyle gelmişti"). Kaynak: {TE:24} vilayet vilayet sayılar; {TE:26} yıllara dağılımı (1329'da 177.352).

### 1913-11 · liman_heyeti · Birinci Kolordu'nun yeni kumandanı  [zorunlu · her koltuk]
Durum: Mahmud Şevket "danışmanla olmuyor, orduyu fiilen Almanlara verelim" demişti; General Liman von Sanders'le beş yıllık sözleşme hazır: İstanbul'daki 1. Kolordu, bütün mektepler, terfi imtihanları. Gerilim: Ahmed İzzet orduyu, Said Halim Petersburg'u, Cavid Paris'ten istenen borcu düşünür.
Seçenekler: 1 **Tam sözleşme** (tarihî) → `ordu_reformu = mektep` (tam ise değişmez), `ordu o1 guc +6`, `kisi liman = gorevde`, AL +12, RU −15 · tepki `denge_notasi` +1ay · hazine −5. 2 **Yalnız mektepler ve talimgâhlar** → AL +4, RU −3, `subay +5`, `kisi liman = gorevde`; heyetin kumanda hakkı yok → `harp_kapida`'da Alman ağırlığı hafif. 3 **Üç bayraklı ıslahat:** orduya Alman hoca, donanma ve gümrüğe İngiliz, jandarmaya Fransız → IN +8, FR +8, AL −3, `ordu_reformu` değişmez, `asayis van +3` · `cemal_pariste` ve `harp_kapida` 4 kolaylaşır · üç amir, üç usul: `ordu o1 ikmal -4`. 4 **Kendi kurmayımız yeter** [koşul `ordu_reformu = tam | balkan_sonuc = zafer`] → `ordu o1 moral +8`, `kisi enver tutum +8`, AL −10 · Ağustos'ta teknik cephanesi kıt.
Okur: `ordu_reformu`, `balkan_sonuc`. Kaynak: {K:66} sözleşme, kolordu ve Şura üyeliği; {Y:84} önce İngiltere'den istendi, olmadı.

### 1913-12 · denge_notasi · İzmir, Beyrut, Trabzon  [tepki · `liman_heyeti` 1'den · her koltuk]
Durum: Rusya "denge" için İngiltere'nin İzmir'i, Fransa'nın Beyrut'u, kendisinin Trabzon'u almasını önerdi. Berlin'in bulduğu yol: Sanders'i mareşal yapıp kolordudan düşürmek. Gerilim: Harbiye geri adımı hakaret sayar; Said Halim formülü sever; Karadeniz tüccarı titrer.
Seçenekler: 1 **Mareşal formülü** (tarihî) → RU +6, AL +4, `kisi liman tutum +4`; genel müfettiş kalır. 2 **Kolordu onda kalacak** → RU −12, AL +8, `ordu o1 guc +4`, `asayis trabzon -6` · `yenikoy`'de Rus şartı ağırlaşır. 3 **Trabzon'a demiryolu ve liman imtiyazı ver, sus** → RU +10, FR +4, `iliski AL -6`, `asayis trabzon +5` · 1916'da Rusların kullanacağı liman (P5c `dogu_1916` metni okur).
Kaynak: {K:66} üç şehirlik öneri ve mareşallik.

### 1914-01 · Harbiye yuvası `harbiye_1914`  [zorunlu · yuva]
**S1 (`enver_nazir`) · Otuz üç yaşında** · koşul `koltuk = cemiyet`
Durum: Enver 3 Ocak'ta mirliva, 8 Ocak'ta Erkân-ı Harbiye reisi oldu; şimdi nezareti istiyor. Listesinde emekliye ayrılacak bin yüz kadar subay var. Gerilim: Ahmed İzzet "bozgunun hesabı yaşa sorulmaz"; Cemal kendini de aday görür; Liman, sözleşmede adı geçen Harp Şurası'nın kalmasını ister.
Seçenekler: 1 **Nezaret ve tasfiye** (tarihî) → `kisi enver = gorevde`, tutum +12, `subay +10`, `ordu o1 moral +5`, `kisi ahmed_izzet = bosta`, tutum −15 · Enver'e "dur" demenin bedeli bütün perde boyunca +. 2 **Nezaret, ama Şura kalsın, liste yarıya insin** → `kisi enver = gorevde`, tutum −8, `kisi liman tutum +10` · `sarikamis_karar`'da 2. ve 3. seçeneğin eşiği düşer. 3 **İzzet kalsın; Enver'e 3. Ordu'da kolordu** → `kisi ahmed_izzet = gorevde`, `kisi enver tutum -20`, `ordu o3 moral +5` · `harp_kapida`'da kabine çoğunluğu ılımlılarda; `yakup_cemil`'de Enver küskünleri kalabalık.
**S2 (`izzetin_listesi`) · İzzet Paşa'nın listesi** · koşulsuz (ahrar, saray) · alternatif
Durum: Genç subaylar tasfiye ister, yaşlı paşalar koltuğu bırakmaz; Enver'in adı kışlada dilden düşmüyor. Seçenekler: 1 **Gençleştir, ama imtihanla** → `subay +8`, `kisi ahmed_izzet tutum +10`. 2 **Paşalara dokunma** → `subay -8`, `mesruiyet` +, `kisi enver tutum -10` · `yakup_cemil`. 3 **Enver'i Berlin'e ataşe gönder** → `kisi enver = surgun`, AL +5 · Ağustos'ta oradan gizli tel çeker (`gizli_ittifak` S2 danışmanı).
Okur: `babiali`, `balkan_sonuc`. Kaynak: {B:105} terfi takvimi; {K:69} yaşlı mektepliler, Sanders'e göre 1.100; {S:21} Şura'nın habersiz lağvı.

### 1914-02 · corlu_teftisi · Ödünç elbise  [evrak · bitis 1914-04 · ihmal 2]
Durum: Çorlu'da 8. Tümen: subay altı sekiz aydır maaşsız, şeref kıtasının kimi yalınayak. Raporu yazan tümen kumandanı emekliye sevk edildi. Liman öğreniyor ki teftişten önce yeni elbise dağıtılıp sonra toplanıyormuş; Kayzer'in hediye mutfakları Selimiye'de beş yıldır sandıkta. Gerilim: Levazım'dan İsmail Hakkı "resmi bozmayalım"; Liman "doğruyu söyleyen azledilirse gideyim".
Seçenekler: 1 **Kumandanı geri al, birikmiş maaşları öde, sandıkları aç** → `ordu o1 ikmal +8`, `ordu o3 ikmal +4`, `kisi liman tutum +8`, `kisi ismail_hakki tutum -8` · `sarikamis_karar`'da menzil müfettişi **doğru** rakam verir (60 gün yiyecek, 22 gün arpa) · hazine −10. 2 **Kumandan dönsün, gerisi kalsın** (tarihî) → `ordu o1 moral +3`; ordu raporları yine süslüdür: `sarikamis_karar` tahmini olduğundan iyi görünür. 3 **Teftişleri Harbiye yapsın** → `kisi enver tutum +6`, `kisi liman tutum -12`, `ordu o3 ikmal -4` · aynı kör rapor.
Kaynak: {S:21} 8. Tümen, maaş, yalınayak kıta, Ali Rıza Bey'in emekliliği; {S:22} geri alınması, elbise ve hasta saklama, sandıktaki mutfak.

### 1914-02 · yenikoy · Altı vilayet, iki müfettiş  [zorunlu · her koltuk]
Durum: Gulkeviç'le anlaşma: doğu iki mıntıka, başlarında tarafsız devletten birer umumi müfettiş; memur azledecek, arazi davalarını görecek, Hamidiye alayları silahı depoda duran ihtiyat süvarisi olacak. Rusya tek bir "Ermeni vilayeti" istemişti. Gerilim: Said Halim "daha azına razı ettik"; Talat "yabancı gözetiminde ıslahat, kopmanın ilk adımıdır"; Kürt mebuslar silahı; Zohrab Efendi "müfettiş gelmezse çete gelir".
Seçenekler: 1 **İmza** (tarihî) → `islahat_1914 = imza`, RU +8, `guven ermeni +12`, `guven kurt -10`, `mesruiyet` − · tepki `mufettisler` +3ay. 2 **Kendi programımız: İngiliz jandarma subayı, sulh hâkimi, arazi komisyonu** [koşul `dogu_siyaseti = jandarma | dogu_siyaseti = islahat | iliski.IN >= 10`] → `islahat_1914 = kendi`, IN +8, RU −10, `guven ermeni +8`, `guven kurt -4` · hazine −10, her yıl jandarma maaşı · `van_1915` S1. 3 **Reddet; seferlik söz de verme** → `islahat_1914 = red`, RU −18, `guven ermeni -12`, `guven kurt +6`, `mesruiyet` + · Kafkas'ta gönüllü kaydı büyür (`erzurum_kisi` metni).
Okur: `berlin` (61. madde), `dogu_1895`, `dogu_siyaseti`. Kaynak: {G:251} Rus tasarısı; {G:254}–{G:255} imza ve müfettiş yetkileri; {G:256} Hamidiye maddesi; {Y:85} "bölgenin kopmasının ilk adımı" sayılması; İngiliz jandarma isteği gerçekti: {G:250}.

### 1914-02 · vehip_mekke · Mekke'ye ray  [zorunlu · her koltuk]
Durum: Yeni vali ve kumandan Vehip Paşa emirin yetkisini kısacak, hattı Mekke'ye uzatacak. Bedevi yolları kesti, Cidde'de erzak azaldı. Şerif'in oğlu Abdullah dönüşte Kahire'ye uğruyor. Gerilim: Vehip azil ve iki fırka ister; Said Halim yumuşaklık; hac idaresi emniyet.
Seçenekler: 1 **Hattı uzat, emri kıs** (tarihî) → `guven arap -8`, `kisi vehip tutum +8`, `kisi serif_huseyin tutum -15`, `asayis hicaz -10` · Vehip'in "öldürelim" yazışması P5b'de Şerif'in eline geçer (`faysal_babiali`). 2 **Talat'ın teklifi: hat gelirinin üçte biri, emirlik ailede kalsın** → `kisi serif_huseyin tutum +8` (reddeder ama kapı açık), `guven arap +4` · `serif_telgrafi`'nda ilk iki şartı zaten verilmiş olur · hazine −4. 3 **Vehip'i geri çek, hattı Medine'de bırak** → `kisi vehip = bosta`, `kisi serif_huseyin tutum +18`, `asayis hicaz +10`, `mesruiyet` − · Hicaz fırkası 1915'te Kanal'a gelmez.
Okur: `hicaz_hatti` (`yarim` ise 1 kilitli: "Medine'ye bile varmadı"). Kaynak: {A:94} Vehip'in vazifesi; {A:95} kesilen yollar, Cidde; {A:96} üçte bir gelir ve irsî emirlik teklifi, Storrs'un "karışmayız" cevabı; {C:308} azil için iki fırka hesabı.

### 1914-03 · arap_subayi · Aziz Ali Bey'in davası  [zorunlu · her koltuk]
Durum: Bingazi kahramanı, el-Ahd'ın kurucusu Aziz Ali tutuklandı; iddia yirmi bin lira. Kahire ve Londra gazeteleri yazıyor, Arap subaylar susuyor. Gerilim: Enver'le şahsî hesabı var; Said Halim Arap vilayetlerine verilen sözün sınandığını söyler; Beyrut mebusu Arapça mahkeme ve üç nazır ister.
Seçenekler: 1 **Mahkûm et, sonra affedip Mısır'a yolla** (tarihî) → `arap_siyaseti = merkez`, `guven arap -8`, IN −4 · el-Ahd'da gizlilik; 1915'te cepheden İngiliz'e geçen subay bunu anlatır (`faysal_babiali`). 2 **Davayı düşür; 1913 sözlerini kanun yap: Arapça mektep, mahkeme, yerinde askerlik** → `arap_siyaseti = rahat`, `guven arap +12`, `kisi enver tutum -10`, `ordu o4 moral +6`. 3 **Vilayet meclislerine bütçe ve zabıta** [koşul `koltuk != cemiyet | guven.arap >= 45`] → `arap_siyaseti = ozerk`, `guven arap +18`, `mesruiyet` −, hazine −8; `ordu o4 guc -5` (asker yerinde kalır) · Cemal'in 1915 yetkisi dar olur (`aliye_1` 3).
Okur: `arnavutluk` ("Arnavut'a da kanun göndermiştik"). Kaynak: {MA:764} Aziz Ali'nin tutuklanması, el-Ahd, 20.000 lira; aynı sayfada verilen Arap sözleri; {K:69} Arapça mektep ve mahkeme.

### 1914-04 · paris_borcu · Dokuz yüz milyon frank  [zorunlu · her koltuk]
Durum: Cavid Paris'te. Borç var, şartı da: Hicaz idaresi Suriye'de yeni ray döşemeyecek, Yafa–Hayfa–Trablusşam limanları Fransız sermayesine, silah yalnız Fransa'dan; kapitülasyon kalkmaz, gümrük %11'den %14'e. Gerilim: Cavid "canımızı istiyorlar ama kasamız boş"; Cemal donanma taksitini bekler; Suriye valisi "limanları verirsek askerimizi de onlar indirir".
Seçenekler: 1 **İmzala** (tarihî) → hazine +22, borc +15, FR +12, AL −5, `asayis beyrut -3`; Suriye limanlarında Fransız konsoloslarının dostları: `aliye_1` dosyası kalınlaşır. 2 **Yarısını al, limanları verme** → hazine +10, borc +7, FR +3, `guven arap +3` · Eylül'de kasa erken boşalır (`harp_kapida` metni). 3 **Deutsche Bank'a git** → hazine +12, borc +9, AL +12, FR −10 · `cemal_pariste` kapanır (seçenek 1 kilitli).
Okur: `borc_idare` üzerinden değil, P2'nin borç hâli `borc` düzeyiyle. Kaynak: {C:99} şartların ilk yedisi; {C:100} dokuz yüz küsur milyon, silah şartı, %11→%14.

### 1914-04 · bitlis_1914 · Bitlis'e inen atlılar  [zorunlu · her koltuk]
Durum: Müfettiş haberi doğuda silah toplama haberi diye yayıldı; Rus konsolosunun kışkırttığı bir ayaklanma Bitlis'e girdi, söndü. Şimdi aşiretlere ne yapılacak? (Önderin adı kasada yok: "ayaklananların şeyhi" yazılsın.) Gerilim: Dahiliye darağacı; aşiret mebusu af ve üniforma; Ermeni murahhası "bizi hedef gösterip kaçtılar".
Seçenekler: 1 **Alayları nizamiye zabitine bağla, silahı depoya** (tarihî) → `dogu_siyaseti = islahat` [eğer `islahat_1914 = red`: `hamidiye`], `guven kurt -8`, `guven ermeni +5`, `ordu o3 ikmal -3` · seferberlikte alaylar geç toplanır. 2 **Af ve maaş; atlılar hudutta dursun** → `dogu_siyaseti = hamidiye`, `guven kurt +12`, `guven ermeni -10`, `asayis bitlis -6`, `ordu o3 guc +4` · `kafileler`'de yol kesenler bu alaylardır. 3 **Karma jandarma: Türk, Kürt, Ermeni** → `dogu_siyaseti = jandarma`, `guven ermeni +10`, `guven kurt -3`, `asayis bitlis +10`, `asayis van +10` · hazine −12, `ordu o3 guc -4` · `van_1915` S1'i açar, `kafileler`'de emri dinleyen bir kuvvet olur.
Okur: `dogu_siyaseti`, `yenikoy`. Kaynak: {Y:262} Bitlis İsyanı ve konsolosun tahriki; {G:256} alayların ihtiyat süvarisi olması.

### 1914-05 · mufettisler · Binbaşı Hoff yolda  [evrak · koşul `islahat_1914 = imza` · bitis 1914-07 · ihmal 2]
Durum: 25 Mayıs'ta sözleşme imzalandı: Van–Bitlis–Harput–Diyarbekir'e Norveç ordusundan Binbaşı Hoff, Trabzon–Erzurum–Sivas'a Westenenk (Gürün onu Belçikalı yazar). Yetkileri kâğıtta geniş; maiyet, bina, jandarma soruyorlar. Gerilim: Talat "gezsinler, rapor yazsınlar"; Zohrab "ilk iş arazi davaları"; Erzurum valisi maiyetine kimseyi istemez.
Seçenekler: 1 **Hemen Van ve Erzurum'a; harp çıksa da kalsınlar** → `guven ermeni +12`, `guven kurt -6`, `asayis van +8`, RU +4, `mesruiyet` − · `van_1915` S1, `kafileler`'de bağımsız göz, `mayis_kanunu`'nda yabancı imzalı rapor · hazine −5. 2 **İstanbul'da beklesinler** (tarihî) → `guven ermeni -4`; harp çıkınca 31 Aralık'ta azledilirler. 3 **Yalnız birini, yalnız arazi davası için** → `guven ermeni +6`, `asayis erzurum +5`, `guven kurt -3`; `van_1915` S2 ama arabulucu var (3. seçenek açık).
Kaynak: {G:257}–{G:258} adlar, mıntıkalar, sözleşme, 31 Aralık'ta azil; {G:255} yetkiler, arazi davaları.

### 1914-06 · ege_kiyisi · Boşalan köyler  [zorunlu · her koltuk]
Durum: Ayvalık'tan Çeşme'ye Rumlar adalara kaçıyor; muhacir çeteleri, boykot, birkaç yakılan köy. Venizelos "katliam" diye bağırıyor, harp kokuyor. Gerilim: Talat sefaret baştercümanlarını alıp yerinde göstermek ister; Cavid ihracatı; Cemal "gemi gelene kadar Yunan'ı oyala"; İzmir valisi Rahmi Bey çeteleri dizginleyebileceğini söyler.
Seçenekler: 1 **Birlikte tahkikat ve gönüllü mübadele** (tarihî) → `nufus rum -90 @aydin goc`, YU +6, `guven rum -6`, `asayis aydin +4`; Atina mübadeleyi görüşmeyi kabul eder. 2 **Çeteleri topla, dönenleri evine koy** → `guven rum +12`, `kisi rahmi tutum +10`, `guven turk -4`, `asayis aydin +8`, `muhacir` değişmez; hazine −8 · 1915'te Rahmi emre direnecek kadar güçlü (`mayis_kanunu`, `kafileler`). 3 **Görme; kıyı boşalsın** → `nufus rum -160 @aydin goc`, `guven rum -20`, YU −18, IN −6, `asayis aydin -10`; hazine −6 (ihracat) · `sultan_osman` daha acil, `agustos_1916` Yunanistan paragrafı.
[eğer: `tutan.ege_adalari = OS`] Kaçacak ada yok; kafileler Pire'ye gider, Venizelos'un eli zayıftır.
Okur: `muhacir_kisi`. Kaynak: {C:98} yakılan köyler, baştercümanlarla tahkikat, mübadele görüşmesi (Cemal'in savunması olarak yazılsın); {Y:263} kıyı tehciri askerî gerekçeyle ve kısmen.

### 1914-06 · sultan_osman · İki top eksik  [zorunlu · her koltuk · koşul `donanma_hal != halic | hazine >= 25`]
Durum: Halkın bağışıyla alınan Sultan Osman İngiliz tezgâhında neredeyse hazır; on dört topundan ikisi yetişmedi. Rauf Bey yazıyor: "İngilizler her gün yeni bir bahane buluyor." Reşadiye'ye altı ay var. Gerilim: Cemal iki topu İstanbul'da taktırmaya razı; Amiral Limpus "Yunan denizaltısı yolda batırır, bekleyin"; Cavid son taksidi sorar.
Seçenekler: 1 **Tecrübeleri bekle, tam teslim al** (tarihî) → hazine −10; gemi Ağustos'ta tezgâhtadır → `el_konan_gemiler` S2. 2 **İki top eksik, hemen denize** [koşul `iliski.IN >= 5 | sec.liman_heyeti = 3`] → `donanma_hal = dretnot`, `kisi rauf = gorevde`, YU −12, IN −4, hazine −14 · `el_konan_gemiler` S1; Yunan önleme harbini konuşur. 3 **Gemiyi sat, parayı kıyı topuna, mayına ve altı muhribe ver** → `donanma_hal = kucuk`, hazine +8, YU +8, `guven turk -8` (bağışçılar), `ordu o2 guc +4`, `cephe canakkale +8` · öfke Londra'ya değil hükümete yönelir; `goeben`'e muhtaçlık artar.
Okur: `donanma_hal` (`halic` ise bu olay gelmez; `goeben` metni "bir tek yürüyen gemimiz yok" der). Kaynak: {C:122} teslim takvimi ve Yunan hesabı; {C:123} Limpus'un uyarısı; {C:133}–{C:134} Rauf'un sözü, iki top; satış: kaynak yok, tasarım.

### 1914-07 · cemal_pariste · Quai d'Orsay'de bir oda  [evrak · her koltuk · bitis 1914-07 · ihmal 3]
Durum: Fransız donanma manevrasına çağrılan Bahriye Nazırı ([eğer koltuk != cemiyet] Paris sefiri) Dışişleri'nde teklifi masaya koyacak: "Adalar için bir çare bulun, bizi ittifakınıza alın, Rusya'dan koruyun; Doğu'da kuvvetli bir müttefikiniz olsun." Gerilim: Said Halim "adaları sor, ittifakı sezdir"; Cavid destekler; Enver aynı hafta Wangenheim'la konuşuyor.
Seçenekler: 1 **Açıkça ittifak iste; Adalar'a Osmanlı hâkimiyetinde özerklik öner** (tarihî) → FR +6; cevap: "Müttefiklere sormadan olmaz" → `kisi cemal tutum -4` (kırgın döner). [eğer `balkan_sonuc = zafer | rumeli_ordusu = saglam` ve `iliski.FR >= 15`] cevap yazılı gelir: `harp_kapida` 4 açılır. 2 **Adalar'dan vazgeç, karşılığında imza iste** → FR +12, YU +15, `guven turk -8`, `il ege_adalari YU` (hukuken) · `harp_kapida` 4 eşiği düşer. 3 **Yalnız manevrayı seyret** → `kisi cemal tutum +4`, AL +4; `gizli_ittifak`'ta "denemediniz bile" sözü.
Okur: `paris_borcu`, `liman_heyeti`. Kaynak: {C:135}–{C:136} teklif ve ada formülü; {C:137} "tek başına hiçbir teşebbüste bulunamaz".

### 1914-08 · C9 yuvası `avrupa_ates` · Harman yerinden çağrılanlar  [zorunlu · çıpa C9 · yuva]
Ortak karar: Saraybosna'dan beş hafta sonra Avrupa ateşte; seferberlik emri yirmiyle kırk beş yaş arasını üç gün içinde, yanında üç günlük yiyecekle şubeye çağıracak. Ekin ayakta.
Ortak seçenekler: 1 **Genel seferberlik, Boğazlar kapalı** (tarihî) → bütün ordular guc +10, `ordu o1 moral +4`, `asayis ankara -5`, `asayis sivas -5`; `istanbul_ekmegi` ağır gelir · hazine −12. 2 **Önce doğu: 3. Ordu'yu doldur** → `ordu o3 guc +14`, `ordu o3 ikmal +6`, `ordu o1 guc +3`, RU −8 · `sarikamis_karar` eşiği iyileşir, `bogaz_1915` zayıf başlar · hazine −9. 3 **Kademeli: harman kalksın, sonra çağır** → bütün ordular guc +5, `ordu o1 ikmal +4`, `guven turk +5`, `asayis ankara +4`, `kisi enver tutum -10` · `istanbul_ekmegi` ve `kacaklar` hafif; Ekim'de ordu "hazır değil" (harp_kapida 1'in bedeli +).
**S1 (`ates_guclu`)** koşul `balkan_sonuc = zafer | rumeli_ordusu = saglam`: iki sefir aynı gün gelir; ordu dağılmamıştır, terhis edilen yoktur → seçeneklere ek "**İki sefire de fiyat sor**" (`iliski IN +5; iliski AL +5; itibar +6`). **S2 (`ates_yildiz`)** `koltuk = saray`: Abdülhamid 1878'i bilir; 3. seçenek "yalnız Boğaz ve hudut" diye okunur. **S3 (`ates_ahrar`)** `koltuk = ahrar`: kabine tek seslidir ama ordu onlara güvenmez (1'de Enver taraftarları güçlenir). **S4 (`ates_agustos`)** koşulsuz, tarihî.
Okur: `muhacir_kisi`/`iskan`, `rumeli_ordusu`. Kaynak: {Y:142} emir, üç günlük yiyecek, şubelerde bir milyon kişi; {Y:143} kademeli çağrı teklif eden mülkiyelilerin azli; {Y:101} 1 Ağustos imzaları; {S:44} seferberliğin sıkıntısız tamamlandığı görüşü (Alman tarafı, Yalman'la çelişir: iki taraf adıyla yazılsın).

### 1914-08 · `gizli_ittifak` yuvası · Yalıda gece yarısı  [zorunlu · yuva]
**S1 (`yali_imzasi`)** koşul `koltuk = cemiyet`
Durum: Said Halim'in yalısında bir metin: Rusya karışırsa Almanya'yla birlikteyiz; harpte Liman heyetinin "işler bir nüfuzu" olacak; 1918 sonuna kadar geçerli. Kabinede bilen üç kişi. Gerilim: Enver imza; Cavid "Alman emellerine alet oluruz, İngiltere'ye karşı da çıplak kalırız"; Cemal sonradan duyunca gurur duyacaktır.
Seçenekler: 1 **İmzala, kabineden gizle** (tarihî) → `ittifak = alman`, AL +15, `kisi enver tutum +10`, `kisi cavid tutum -12`, `mesruiyet` − · `ekim_gecesi`'nde dört nazır istifa eder. 2 **Şerhle imzala: Bulgaristan yürümeden, Romanya emin olmadan girilmez** → `ittifak = alman`, AL +8, `kisi cavid tutum +8`, `kisi enver tutum -4` · `harp_kapida` 2 kolaylaşır, `ekim_gecesi`'nde dayanılacak bir kâğıt vardır. 3 **İmzalama; Sofya'yla Bükreş'i yokla** → `ittifak` yok kalır, AL −12, BU +8, RO +6, `kisi enver tutum -15`, `kisi said_halim tutum -6` · `goeben` yine gelir ama Enver izni **senden** ister.
**S2 (`wangenheim_yildizda`)** koşulsuz (ahrar, saray) · alternatif. Durum: Alman sefiri aynı metni getirir; kabinede Enver yok, ama kışlada var. Seçenekler: 1 **Reddet, tarafsızlığını ilan et** → AL −12, IN +8, FR +6. 2 **Gizli savunma ittifakı** → `ittifak = alman`, AL +15, `mesruiyet` −. 3 **Metni Londra'ya sızdır, fiyat iste** → IN +5, FR +5, AL −8 · `cavid_teminat` daha cömert.
Okur: `cemal_pariste`, `liman_heyeti`. Kaynak: {Y:96}–{Y:97} metin, kimin bildiği; {Y:98} Talat'ın kumar hesabı; {E1:257} Cavid'in değişiklikleri ve "Bulgaristan hareket etmeden" kararı; {G:259} teklifi Enver'in götürdüğü görüşü.

### 1914-08 · `el_konan_gemiler` yuvası  [zorunlu · yuva]
**S1 (`sultan_osman_modada`)** koşul `donanma_hal = dretnot & sec.sultan_osman = 2` · alternatif: gemi Moda'da; Londra "geri kiralayalım" diyor, Reşadiye'ye el koydu. 1 **Boğaz'da tut** → `cephe canakkale +10`, IN −8, YU −8. 2 **Kira ve ada garantisi karşılığı geri ver** → IN +20, hazine +15, `donanma_hal = kucuk`, `guven turk -10` · `harp_kapida` 4. 3 **Karadeniz'e çıkar, göster** → RU −12, `ordu o3 moral +4`; `goeben`'i almaya gerek kalmaz (goeben 3 ve 4 bedeli düşer).
**S2 (`makbuzlar`)** koşulsuz. Durum: İngiltere iki zırhlıya el koydu; bağış makbuzları halkın elinde. [eğer `sec.sultan_osman = 3`] El konan yalnız Reşadiye'dir. 1 **Makbuzları gazetelere ver** (tarihî) → IN −15, AL +8, `guven turk +5`, `mesruiyet` +; İtilaf'a dönmek pahalı (`harp_kapida` 4 eşiği +10). 2 **Parayı ve harpten sonra gemiyi yazılı iste** → IN +4, hazine +8, `guven turk -4`, `kisi cemal tutum -6`; `cavid_teminat`'ta alacaklı otururuz. 3 **Mürettebatı İngiltere'den çağır, sus** → `kisi rauf = gorevde`, `donanma_hal` değişmez; eğitimli Osmanlı mürettebatı döner → `goeben` 2 mümkün olur.
Okur: `sultan_osman`. Kaynak: {Y:98}–{Y:99} halkın payı ve etkisi; {C:124} el koyma; {C:154} iki geminin satış bildirisine bağlanması; {E1:262} geri dönen mürettebat bahanesi.

### 1914-08 · goeben · Bir oğlumuz dünyaya geldi  [zorunlu · her koltuk]
Durum: 11 Ağustos gecesi Enver gülerek girer: Goeben ve Breslau Boğaz'dan geçti, İngilizler peşinde. Tarafsızsak ya yirmi dört saatte çıkacaklar ya silahları sökülecek. Sefir Wangenheim köpürür: "Rusya'yla anlaşır, sizi paylaşırız." Gerilim: Enver; Cavid ve Talat "satın alalım"; Limpus "bizim adam üç yılda kullanır".
Seçenekler: 1 **Satın aldık de; Souchon donanmanın kumandanı olsun** (tarihî) → `kisi souchon = gorevde`, AL +12, RU −12, IN −10, `mesruiyet` + · bayrak süs, kumanda Berlin'de → `ekim_gecesi` S1/S2. 2 **Satın al, mürettebatı bir ayda değiştir** [koşul `sec.el_konan_gemiler = 3 | donanma_hal = kucuk | donanma_hal = dretnot`] → `donanma_hal = kucuk` (daha kötüyse yükselir), AL +4, RU −6, IN +2, `kisi enver tutum -8` · gemi yarım güçte ama bizim; `ekim_gecesi` S3. 3 **Silahları sökülsün, Haliç'te beklesin** → AL −15, IN +10, FR +8, `guven turk -6`, `kisi enver tutum -12`. 4 **Yirmi dört saat** [koşul `ittifak != alman`] → AL −25, IN +15, `itibar +5`; gemiler çıkarken batar ya da Yunan sularına kaçar; Berlin bunu `agustos_1916`'da hatırlar.
[eğer: `koltuk != cemiyet`] İzni Enver değil, Boğaz kumandanı kendi başına vermiştir.
Okur: `el_konan_gemiler`, `donanma_hal`, `gizli_ittifak`. Kaynak: {C:152} "Bir oğlumuz dünyaya geldi", kurallar; {C:153}–{C:154} sefirin reddi, sahte satış, Souchon şartı; {E1:258} taksim tehdidi; {C:155} Limpus'un üç beş yıl raporu.

### 1914-08 · cavid_teminat · Üç devletin kâğıdı  [zorunlu · her koltuk]
Durum: Üç sefir ortak notayı verdi: tarafsız kalırsak toprak bütünlüğümüz yazılı teminat altında, iktisadî ve adlî istekler "dostane" incelenecek. İstedikleri: Alman mürettebat gitsin, Boğaz ticarete açık kalsın. Gerilim: Cavid "elime bir silah verin, kabineyi tutayım"; Talat Almanların daha çok verdiğini söyler; Said Halim "1856'da da teminat vermişlerdi".
Seçenekler: 1 **Uzat: önce kapitülasyonlar** (tarihî) → IN +2, AL +2, `kisi cavid tutum +4`; üç ay kazanılır, kâğıt boş kalır. 2 **Kâğıdı al: Alman mürettebat evine** [koşul `sec.goeben != 1 | kisi.enver.tutum < 45`] → IN +15, FR +12, RU +8, AL −18, `kisi enver tutum -15` · `harp_kapida` 3'ün bedeli yarı, `agustos_1916`'da teminat metni masaya çıkar. 3 **Kâğıdı Berlin'e göster, altın iste** → AL +8, hazine +10, borc +8, IN −8 · Ekim'de "başka engel icat etme" derler (`harp_kapida` 2 zorlaşır). 4 **Tarafsızlık yetmez, sizinle harbe girelim** [koşul `sec.cemal_pariste != 3`] → RU −4, FR +6; cevap: "istemiyoruz" [güçlü ordu + FR ≥ 15 ise "konuşalım"] · istememelerinin sebebi metinde açık: Rusya'nın İstanbul hesabı.
Okur: `kapitulasyon` öncesi bütün IN/FR ilişkileri. Kaynak: {E1:268}–{E1:269} nota metni ve tarihi; {E1:270} "bu silahı kendilerinden istedim"; {E1:273} Londra'nın taslağı ve Boğaz şartı; {C:158} bizi müttefik istememeleri; {E1:150} teminatlara güvensizlik.

### 1914-09 · kapitulasyon · Üç yüz yıllık imza  [zorunlu · her koltuk]
Durum: Avrupa harpte, kimse gemi gönderemez. İrade hazır: yabancının vergisi, mahkemesi, postanesi biter. En çok bağıran müttefikimiz Wangenheim olacak; İtilaf yalnız protesto eder. Gerilim: Cavid iki saat sefirle dövüşür; Galata bankeri kredi kapısını hatırlatır; Hüseyin Cahit manşeti dizdirmiştir.
Seçenekler: 1 **Hepsini, tek taraflı, bugün** (tarihî) → `mesruiyet` +, `guven turk +8`, AL −8, IN −6, FR −6, `sanayi +4`; hazine hemen dolmaz · harpten sonraki masada ilk madde budur (Önerilen olgu 1). 2 **Pazarlıkla: önce iktisadî, adlî sonra, üç devletin imzasıyla** [koşul `iliski.IN >= 0 | sec.cavid_teminat = 2`] → IN +6, FR +4, hazine +6, `mesruiyet` −; imzalı olduğu için harpten sonra ayakta kalır. 3 **Harpten sonra** → AL +4, IN +4, `guven turk -8`, `kisi cavid tutum -6`, borc −3.
Okur: `cavid_teminat`. Kaynak: {T:197} 9 Eylül iradesi, 1 Ekim yürürlük; {E1:270}–{E1:271} Alman sefirinin öfkesi, "zamanını tayin bizim hakkımız"; {E1:274} "iktisadî kabul edilirse adlî ertelenir"; {Y:103} az tepki.

### 1914-09 · erzurum_kisi · Tek kalem para  [zorunlu · her koltuk]
Durum: Doğuya ray yok; Ulukışla'dan sonra beş yüz kilometre araba. Kale bakımsız, kaput eksik, ambar defteri şişkin, Kızılkilise'de kar iki metre. Boğaz tabyaları da cephane ister. Bir kaleme para var. Gerilim: Liman menzil, Hasan İzzet kaput, Enver "taarruz edecek ordu kaleye gömülmez", Cemal Çanakkale.
Seçenekler: 1 **Kaput, çarık, çadır; ambarlar hemen dağıtılsın** → `ordu o3 ikmal +12`, `ordu o3 moral +8`, `dogu_ikmal +8` · `kafkas_kisi` felaket dışı sürümlerin ana kapısı · hazine −12. 2 **Kale ve Erzincan–Erzurum yolu** → `dogu_ikmal +12`, `cephe kafkas +8`, `ordu o3 ikmal +4` · `dogu_1916` S2'nin kapısı · hazine −10. 3 **Bit ve su: sabit hastane, etüv, sıcak yemek** → `ordu o3 ikmal +5`, `asayis erzurum +4`, `guven turk +3` · `tifus`'ta can kurtarır, `kisi hafiz_hakki` yaşayabilir · hazine −8. 4 **Önce Boğaz** (tarihî: seçim tasarım, sonuç tarihî) → `cephe canakkale +12`, `ordu o1 ikmal +5`, `ordu o3 ikmal -6` · `bogaz_1915` S1 güçlü, `kafkas_kisi` ağır · hazine −8.
[eğer: `demiryolu = anadolu`] Hat Sivas'tan doğuya uzanmıştır: 1 ve 2 yarı fiyatına, ikmal +6. [eğer: `tutan.kars = OS`] Depo Kars'tadır.
Okur: `demiryolu`, `corlu_teftisi`, `islahat_1914 = red`. Kaynak: {S:154} 500 km kara menzili; {S:64} Posseldt'in raporu; {TO:32} iki metre kar; {H:107} ambarda 11 bin kaput; {S:22} bit, hamamsız kışla.

### 1914-10 · harp_kapida · Tarabya'da öğle yemeği  [zorunlu · çıpa C10 · her koltuk]
Durum: 11 Ekim'de Wangenheim'ın sofrasında para meselesi de çözüldü: altın yolda, "artık başka bir engel icat etme". Ertesi gece iki teklif: hemen girmek; ya da Halil Bey'le Hafız Hakkı'yı Berlin'e yollayıp altı ay istemek. Marne'da Alman durmuş, Galiçya'da Avusturya çekiliyor. Said Halim ilk kez susuyor. Gerilim: Enver "galiplerle oturmalıyız"; Cavid "yenersek esir, yenilirsek yok oluruz"; Rifat Paşa'nın Bordeaux teli "tarafsız kalın"; Bulgar sefiri Toşef "biz de girmiyoruz".
Seçenekler: 1 **Souchon Karadeniz'e çıksın** (tarihî) [koltuk ahrar/saray: `iliski.AL >= 10`] → `ittifak = alman`, AL +8, hazine +15, borc +12, `kisi enver tutum +8` · `ekim_gecesi` S1. 2 **Berlin'e heyet: altı ay daha** [koşul `ittifak = alman`] → AL −6, `kisi enver tutum -8`, `kisi halil_mentese = gorevde`, `ordu o3 ikmal +6` · [`sec.goeben = 1` ise `ekim_gecesi` S2: gemiler beklemez] · `mayis_1915` S1. 3 **Silahlı tarafsızlık: Alman mürettebat ve heyet evine** (koşulsuz) → `ittifak = tarafsiz`, AL −18, IN +10, RU +6, `kisi enver tutum -20`, hazine −8 (altın geri çevrilir) · [`sec.goeben = 1` ise yine S2]. 4 **İtilaf'a imza** [koşul `(balkan_sonuc = zafer | rumeli_ordusu = saglam | sec.cavid_teminat = 2 | sec.cemal_pariste = 2) & iliski.IN >= 15`] → `ittifak = itilaf`, IN +12, FR +10, AL −30, RU +4, `kisi enver = bosta` · eski gizli imza varsa `itibar -8` · `kasim_1914` S2.
Kilit metni oyuncuya nedenini söyler: "Londra dağılmış bir orduyu müttefik istemedi."
Okur: perdenin bütün ilişki kararları. Kaynak: {C:164}–{C:165} Tarabya yemeği, iki teklif; {C:166}–{C:167} gemilerin sorumluluğu Başkumandanlığa; {Y:104}–{Y:105} 60 bin sterlin, Rifat Paşa'nın telleri, Toşef; {MA:770} 21 Ekim'de altın sandıkları; {Y:100}–{Y:101} Enver'in Rus sefirine şartlı ittifak teklifi.

### 1914-10 · C10 yuvası `ekim_gecesi`  [zorunlu · çıpa C10 · yuva]
**S1 (`karadeniz_baskini`)** koşul `ittifak = alman & sec.harp_kapida = 1`
Durum: Bayram arifesi. Donanma Odesa'yı, Sivastopol'u bombalamış; kapalı zarflar Boğaz dışında açılmış. Said Halim muayede resmine gelmiyor; Rus sefiri pasaportunu, Fransız sefiri tek bir şey istiyor: Alman heyetleri gitsin. Gerilim: Cavid "Souchon'u azlettiğimizi bu akşam bildirin"; "Kayzer'e soralım" diyenler; Talat "İstanbul Alman topunun altında".
1 **Oldubittiyi kabul et** (tarihî) → `harbe_giris = baskin`, `harp cihan basla`, RU −40, IN −35, FR −35, AL +10, `kisi cavid = bosta` · hazine 0 ek. 2 **Soruşturma ve tazminat teklif et, ordu yerinde dursun** → `harbe_giris = baskin`, `harp cihan basla`, `itibar +5`, IN −25, `kisi enver tutum -8`, `ordu o3 ikmal +5` (kış savunması) · `sarikamis_karar`'da 3 kolaylaşır; harp yine gelir. 3 **Souchon'u azlet, iki heyeti trene bindir** [koşul `sec.gizli_ittifak = 2 | sec.goeben = 2 | kisi.cavid.tutum >= 65`] → `ittifak = tarafsiz`, `harbe_giris` yok kalır, AL −40, RU −10, IN +12, `kisi souchon = surgun`, `kisi enver tutum -30`, `asayis istanbul -15` · Alman topçusuyla bir gecelik sokak gerginliği; hazine −15 (tazminat).
**S2 (`bogazda_namlu`)** koşul `sec.goeben = 1` (izin verilmedi, gemiler yine istim tutuyor) · alternatif. 1 **Tabyalar ateşe hazır; çıkan batar** → `ittifak = tarafsiz`, AL −35, IN +10, `kisi souchon = surgun`, `ordu o1 moral +6`, `kisi enver tutum -20`. 2 **Bırak gitsinler** → `ittifak = alman`, `harbe_giris = baskin`, `harp cihan basla`, RU −40, IN −30, FR −30. 3 **Kömürü kes: Derince deposu kapalı** → gemiler bir ay bağlı; AL −15, `donanma_hal` değişmez, `ittifak` değişmez · `kasim_1914` S3'te mesele yine masada.
**S3 (`sakin_karadeniz`)** koşulsuz · alternatif. Durum: Aynı gece Karadeniz'de yalnız fırtına var; sefirler bayram ziyaretine geldi. Bir milyon asker silah altında ve harp yok. 1 **Hudutta tut** → `ordu o3 guc +5`, hazine −8, RU −5. 2 **Kışlaya çek, yarısını harmana sonraya bırak** → `ordu o1 guc -5`, `guven turk +6`, `asayis ankara +5`, hazine +4. 3 **Sofya, Bükreş, Atina'ya tarafsızlar bloku teklif et** → BU +8, RO +10, YU +4, `itibar +6` · `bulgar_karari` S3 okur.
Okur: `goeben`, `gizli_ittifak`, `hat_93` ("Yeşilköy'deki abide yerinde"). Kaynak: {E1:278} kapalı zarflar, Fransız sefirinin şartı; {E1:281} Cavid'in teklifi ve Kayzer itirazı; {E1:260} "çıkarlarsa tabyalar ateş etsin"; {Y:106} toplantılar, dört istifa, Talat'ın sözü; {C:152} Derince kömürü; {E1:31} tarafsızlığımızın Balkanlar'ı da tuttuğu görüşü.

---
