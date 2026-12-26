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
