# 01 · Omurga: yarı doğrusal akış nasıl çalışıyor

Bu dosya **donmuştur**. Perde briflerini ve oyunu yazan herkes buna uyar.

## 1. Kum saati modeli

Oyun bir dizi **çıpa** (kaçınılmaz an) ve aralarındaki **serbest alan**dan oluşur.

- **Çıpa** her oyunda, her koltukta, hemen hemen aynı tarihte gelir. Oyuncu çıpanın *gelmesini* değil, *nasıl bir memlekete geldiğini* belirler.
- Her çıpanın üç parçası vardır: **girdi** (okuduğu durum), **sürümler** (en az 3; en sonuncusu koşulsuz, böylece oyun hiçbir durumda takılmaz) ve **çıktı** (taşınan güç: olgu, ordu, il, ilişki).
- **Serbest alan** çıpalar arasında oyuncunun yön verdiği olaylardır. Dallar burada açılır, bir sonraki çıpada birleşir, ama **izleriyle** birleşir.

> Kural: Hiçbir karar bir çıpayı silemez. Her karar en az bir çıpanın sürümünü, gücünü ya da bedelini değiştirebilir.
> Örnek: Balkan Harbi kazanıldı ve Ruslar tutuldu → 1914 yine gelir. Ama Rumeli orduları dağılmamıştır, Selanik limanı ve Edirne bizdedir, Sofya'nın hesabı değişmiştir, Berlin ve Londra daha yüksek fiyat verir.

## 2. Çıpalar

| Çıpa | Tarih | Kaçınılmaz olan | Oyuncunun değiştirdiği |
|---|---|---|---|
| C1 İflas | 1875-10 | Borç ödenemez | Şartlar, kimin ödeyeceği, 1881 Düyun-u Umumiye'nin ağırlığı |
| C2 Taht krizi | 1876-05…12 | Abdülaziz iner, Kanun-ı Esasi masaya gelir, Abdülhamid çıkar | Meclisin gücü, Midhat'ın yeri, ordunun hali |
| C3 93 Harbi | 1877-04 | Rusya saldırır | Hazırlık, Plevne, Kars, hattın nerede durduğu |
| C4 Ayastefanos/Berlin | 1878-03…07 | Bir barış imzalanır, bedel ödenir | Hangi maddeler, kimin garantisiyle |
| C5 Makedonya düğümü | 1903 | Rumeli ayaklanır, Avrupa müfettiş ister | Kimin elinde patlar, subaylar kime küser |
| C6 1908 dalgası | 1908-07 | Subaylar meşrutiyet ister | İlan, önden ilan, bastırma ya da (meclis hiç kapanmadıysa) hükûmet krizi |
| C7 Trablus | 1911-09 | İtalya saldırır | Hazırlık, direniş, barışın fiyatı |
| C8 Balkan fırtınası | 1912-10 | Balkan devletleri harekete geçer | Kaç devlet, kaç cephe, kazanma ya da bozgun, ordunun kaderi |
| C9 Avrupa harbi | 1914-07/08 | Büyük Harp patlar | Hangi safta, ne zaman, ne fiyata, hangi orduyla |
| C10 Harp kapıda | en geç 1916 | Harp Osmanlı'ya da ulaşır; tarafsızlık sonsuza dek sürmez | Kendi seçtiğimiz gün mü, düşmanın seçtiği gün mü |
| C11 Rusya'nın çözülmesi | 1917-03…11 (en çok ±4 ay) | Çarlık yıkılır | Doğuda kimin nerede durduğu |
| C12 Hesap | 1918-10…1919 | Harp biter, masa kurulur | Masadaki koz, imzanın ağırlığı, son |

## 3. Koltuk

Oyuncu devletin masasında oturur; masada kimin oturduğu değişir. Koltuk ayrı bir hikâye ağacı **değildir**: aynı olayın sesi, danışmanları ve bazı seçenekleri değişir.

- `saray`: Abdülaziz, sonra Abdülhamid. C6 bastırılırsa ya da padişah önden ilan ederse 1908'den sonra da sürebilir.
- `cemiyet`: İttihat ve Terakki (Talat masada).
- `ahrar`: Kâmil Paşa, Gazi Ahmed Muhtar, Sabahaddin çizgisi.
- `mutareke`: 1918 Ekim'inden sonra (Vahdettin'in sarayı ile Anadolu arasında).

1908–1918 arasında koltuk el değiştirebilir (C6, 31 Mart, C8 sonrası Babıâli). 1908 sonrası her zorunlu olay üç koltukta da oynanabilir olmalı: ya ortak yazılır, ya `[eğer: koltuk = …]` paragrafları ve seçenek koşullarıyla ayrılır, ya da `yuva` ile sürümlenir.

## 4. Eylemin izi (hafıza)

Her seçenek bir **iz** cümlesi taşır: "1882'de Urabi'ye asker göndermediniz." Motor, her olguyu son değiştiren seçeneği ve izini saklar. Bir olay, seçenek ya da metin sürümü bir olguyu okuduğunda arayüz bunu kendiliğinden gösterir: **◂ Çünkü 1882'de Urabi'ye asker göndermediniz.** Kilitli seçenek de nedenini böyle söyler. Yazar bunun için ek bir şey yazmaz; olguyu doğru yerde okuması yeter.

Sonuçların dört vadesi vardır ve önemli her kararda en az ikisi bulunur:
1. **Hemen:** sayı, il, ordu, kişi.
2. **Aylar sonra:** `sira` ile gelen tepki olayı.
3. **Yıllar sonra:** olguyu okuyan başka bir perdenin olayı ya da çıpa sürümü.
4. **Sonda:** son kartı ve masadaki koz.

## 5. Harp

Harpler olay metni değil, oynanan bir sistemdir ([prototip](harp/motor.py), kod: `oyun/cekirdek/harp.gd`). Orduların gücü, morali, ikmali ve kumandanı vardır; cephe hattı duraklar boyunca ilerler ya da geriler; oyuncu her harp turunda duruş, ihtiyat, kumandan ve ikmal kararı verir. Demiryolu, tünel, kaput, hastane gibi yıllar önceki kararlar ikmale girer. Harekât kartları (Plevne huruç, Sarıkamış, Çanakkale, Kanal) belirli anlarda açılır.

## 6. Barış masası

Her büyük harp bir masada biter: 1878, 1897, 1912 (Uşi), 1913, 1918–19. Karşı tarafın maddeleri ve ısrarı vardır; oyuncunun **koz**u cephe hattından, itibardan ve dost devletlerden gelir. Koz maddeleri geri çevirmeye, yumuşatmaya ya da takas etmeye harcanır. Koz yetmezse madde kabul edilir ya da masa devrilir (harp sürer, müdahale gelir).

## 7. Sonlar

Son tek bir satır değil, birleşimdir: **rejim × sınır × egemenlik × toplum × hafıza**. Beş eksenin değerleri oyunun durumundan okunur; en belirgin birleşimlerin adı vardır (en az 12 adlı son). Son ekranı nedenler zincirini geriye doğru gösterir: hangi karar hangi yılda bu sona taş koydu.

## 8. Tarihsellik kuralları

- Zemin kasadır: her olayın olgusu `Lore/Converted/` ya da notlardan sayfa bağlantısıyla gelir. Romanlar ve oyunlar kanıt değildir.
- Seçeneklerden **tam biri** `(tarihî)` işaretlidir. Seçimden sonra oyuncu "Tarihte ne oldu?" satırını açabilir. Tarihte olmayan olaylar `alternatif` işaretlidir.
- Alternatif sonuçlar **akla yatkın** olmalı: dönemin imkânı, ordusu, parası ve diplomasisiyle ulaşılabilir. Bunu yazan, dayandığı gerçeği kaynak satırında gösterir.
- Kaynaklar çelişiyorsa taraflar adıyla yazılır.
- 1894–96, 1909 Adana, 1915 tehciri ve muhacir felaketleri ağırlığıyla anlatılır. Kitlesel ölüm hiçbir zaman kazanç, güç ya da "çözüm" olarak ödüllendirilmez; ölüler sayılır, kişilerle görünür, sonda hesabı sorulur. Bunu önleyen yollar gerçek ve oynanabilir olmalıdır.
