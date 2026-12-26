---
tags: [game-design]
---
# P7a · 1873–1908 · Girişimler

> Koltuk `saray`. Oyuncunun haritadan kendi başlattığı işler. Bütün kartlar `alternatif`tir: teşebbüs tasarımdır, dayandığı zemin varsa kaynak satırında durur.

### 1873-06 · Galata'daki küçük senetler
`id: gir_galata` · `tur: girisim` · `alternatif` · `bitis: 1875-06` · `yer: galata` · `iplik: kasa`
`kosul: koltuk = saray & iflas = yok`
Büyük borç Londra'da ve Paris'te duruyor. Galata'dakiler küçük, kısa ve pahalı: altı aylık senetler, her yenilemede biraz daha şişen rakamlar. Bir banker bunları sessizce kapatmayı teklif ediyor. Sessizce diyor, çünkü duyulursa herkes aynı sabah kapıya dayanır.
💬 galata_bankeri: "Bugün yarısını öderseniz, yarın bütününü konuşmayız."
💬 maliye_nazir: "Bu para kasadan çıkarsa üç vilayetin maaşı gecikir. Ona da bir sessizlik bulalım."
1. **Senetleri şimdi kapatın.**
   `hazine -12; borc -8; itibar +4; mesruiyet -3; olgu galata_senedi = kapandi`
   → Kâğıtlar bir mangalda yakıldı. Tuna, Edirne ve Konya memurları maaşlarını iki ay geç aldı.
   ◦ iz: Galata'nın kısa senetlerini gizlice kapattınız.
2. **Uzatın, faizini anaparaya yazdırın.**
   `hazine +7; borc +8; olgu galata_senedi = uzadi`
   → Kasa o hafta rahatladı. Banker yeni senedi imzalatırken eskisini de yanında tuttu.
   ◦ iz: Galata'nın kısa senetlerini daha ağır faizle uzattınız.
3. **Şimdilik kalsın.**
   `itibar -1`
   → Banker şapkasını aldı. Teklifi başka bir nezarete de yaptığını sonradan duydunuz.
   ◦ iz: Galata'nın kapatma teklifini geri çevirdiniz.

### 1873-09 · Kars'ın üstündeki sırt
`id: gir_kars` · `tur: girisim` · `alternatif` · `bitis: 1875-12` · `yer: kars` · `iplik: dogu`
`kosul: koltuk = saray & tutan.kars = OS & harp.rus93 = yok`
Kale sağlam görünüyor. Bir mühendis yüzbaşı ise kaleye değil, karşısındaki sırta bakmış: oraya top çıkaran, şehrin fırınını vurur. Krokisine dört yeni tabya çizmiş. Taşı yerinde, amelesi köylerde. Eksik olan para ve sizin emriniz.

Gümrü'deki Rus subayları o sırtı bizden iyi tanıyor.
💬 serasker: "Tuna'da kale dururken Kars'a taş taşımak, evin arka kapısını kilitlemektir. Gerekli midir? Bir gece gerekir."
💬 ahmed_muhtar: "Tabya kadar yolu da isterim. Aç garnizon, yüksek duvarın arkasında da açtır."
1. **Dört tabyayı da taştan yapın.**
   `hazine -14; ordu o3 guc +8; ordu o3 moral +5; iliski RU -8; asayis kars -5; olgu kars_tabya = tas; sira kars_kisi +12ay`
   → Köylüler taşı öküzle çıkardı. Rus konsolosu her pazar aynı sırta karşı atla gezintiye çıkıyor.
   ◦ iz: Kars'ın karşı sırtlarına dört taş tabya yaptırdınız.
2. **Toprak siper kazdırın, parayı ambara verin.**
   `hazine -7; ordu o3 guc +3; dogu_ikmal +8; iliski RU -3; olgu kars_tabya = ambar; sira kars_kisi +12ay`
   → Siperler ilk yağmurda biraz aktı. Ambara altı aylık buğday kondu, kapısına iki kilit vuruldu.
   ◦ iz: Kars'ta taş yerine siper ve buğday istediniz.
3. **Şimdilik kalsın.**
   `ordu o3 moral -2`
   → Kroki dolaba kondu. Yüzbaşı bir kopyasını kendine sakladı.
   ◦ iz: Kars'ın karşı sırtını boş bıraktınız.

### 1874-09 · Kars'ın kışı
`id: kars_kisi` · `tur: tepki` · `alternatif` · `yer: kars` · `iplik: dogu`
[eğer: kars_tabya = tas] Tabyalar bitti. İçlerinde ocak yok. Müteahhit sözleşmeyi gösteriyor: ocak ayrı kalemmiş. İki nöbetçi sabah donmuş bulundu.
[eğer: kars_tabya = ambar] Ambar dolu. Şehirde ise ekmek bitti, yollar kapalı. Kadınlar iki kilitli kapının önünde oturuyor, kimse bağırmıyor.

Kumandan bir cevap istiyor. Telgraf çalışıyor, kar yolu kesti.
💬 serasker: "Harbin malı sulhta yenirse harpte ne yenecek?"
💬 ahmed_muhtar: "Bu şehir bize kışın ne yaptığımızı sorar, yazın ona göre tutar."
1. **Askerin payından şehre verin.**
   `dogu_ikmal -6; asayis kars +10; guven ermeni +4; guven turk +4; mesruiyet +2`
   → Odun ve buğday mahalle mahalle dağıtıldı. Listeyi imam ile papaz birlikte yazdı.
   ◦ iz: Kars'ın kışında askerin ambarını şehre açtınız.
2. **Ambarı kapalı tutun, garnizonu besleyin.**
   `ordu o3 ikmal +6; dogu_ikmal +3; asayis kars -10; guven ermeni -4; guven turk -3`
   → Garnizon baharı sağlam karşıladı. Şehirden yüz kadar hane kar kalkınca gitti; bir kısmı sınırın öte yanına.
   ◦ iz: Kars'ın kışında şehri değil garnizonu beslediniz.
3. **Müteahhitlerden ve tüccardan zorla alın.**
   `hazine +3; asayis kars -4; itibar -3; ordu o3 moral +5; sanayi -2`
   → Üç dükkânın kapısı süngüyle açıldı. Mal çıktı. Ertesi yıl Kars'a kervan getirecek tüccar zor bulundu.
   ◦ iz: Kars'ın kışında tüccarın malına el koydunuz.

### 1874-03 · Tuna boyunca bir tel
`id: gir_tuna_telgraf` · `tur: girisim` · `alternatif` · `bitis: 1876-12` · `yer: tuna` · `iplik: tabur`
`kosul: koltuk = saray & tutan.tuna = OS & harp.rus93 = yok`
Vidin'de bir şey olursa Silistre bunu dört gün sonra öğreniyor. Haber önce İstanbul'a geliyor, sonra nehre dönüyor. Bir mühendis, kaleleri doğrudan birbirine bağlayacak ikinci bir hat çizmiş.

Direkler Bulgar köylerinin tarlasından geçecek. Köylü direği odun, tel hırsızı gümüş, komiteci ise fırsat olarak görüyor.
💬 abdulkerim_nadir: "Bana iki kolordu vermeyin. Birinin nerede olduğunu vaktinde söyleyin, yeter."
💬 nafia_zabiti: "Hattı tarlanın içinden geçirirsek kısa, yoldan geçirirsek uzun olur. Kısa hattın düşmanı çoktur."
1. **Kısa hattı çekin, askere bekletin.**
   `hazine -7; rumeli_ikmal +8; ordu o2 ikmal +5; guven bulgar -7; asayis tuna -4; olgu tuna_teli = asker`
   → Vidin ile Silistre ilk gün hava durumunu konuştu. Her on direğe bir nefer düştü, her nefer köyde yatıyor.
   ◦ iz: Tuna kalelerini askerin beklediği telle bağladınız.
2. **Yoldan geçirin, bekçiliği köylere ücretle verin.**
   `hazine -11; rumeli_ikmal +5; guven bulgar +6; asayis tuna +5; olgu tuna_teli = koy`
   → Tel iki kat uzadı. Bekçiler maaşlarını alınca direkler yerinde kaldı; alamadıkları ay üçü eksildi.
   ◦ iz: Tuna telini köylülerin bekçiliğine verdiniz.

### 1875-01 · Edirne'nin boş hanı
`id: gir_edirne_ambar` · `tur: girisim` · `alternatif` · `bitis: 1876-06` · `yer: edirne` · `iplik: muhacir`
`kosul: koltuk = saray & tutan.edirne = OS`
Edirne'de eski bir han boş duruyor. Vali burayı buğday, battaniye ve kazanla doldurmak istiyor. Hangi felaket için diye soruldu. Kuzeyden ne gelirse, diye yazdı.

Anadolu'daki açlığın mezarları daha taze. Şimdi buğday toplamak, bir vilayetten alıp ötekine kilitlemek demek.
[eğer: tuna_teli = asker | tuna_teli = koy] Tuna'daki yeni telden köylerin huzursuz olduğu her hafta okunuyor.
[eğer: galata_senedi = kapandi] Galata bu defa vadeli mal vermeye razı; eski senetleri ödediğinizi unutmamış.
💬 edirne_valisi: "Dolu ambar bir gün yanlış görünür, ertesi gün eksik."
💬 maliye_nazir: "Fare de iane kabul eder. Defterini kim tutacak?"
1. **Hazineden doldurun.** [koşul: hazine >= 12]
   `hazine -10; rumeli_ikmal +8; asayis edirne +4; olgu edirne_ambari = dolu; sira ambar_kapisi +8ay`
   → Han çatıya kadar doldu. Buğday fiyatı Edirne çarşısında o hafta yükseldi.
   ◦ iz: Edirne'de hazine parasıyla bir felaket ambarı doldurdunuz.
2. **Camiden, kiliseden, havradan iane toplayın.**
   `mesruiyet -3; guven rum -2; guven turk -2; rumeli_ikmal +5; olgu edirne_ambari = iane; sira ambar_kapisi +8ay; eger (galata_senedi = uzadi): itibar -3`
   → Üç cemaat üç ayrı defter tuttu. Toplanan para bir, defterlerin yekûnu ikiydi.
   ◦ iz: Edirne ambarını halkın ianesiyle doldurdunuz.
3. **Şimdilik kalsın.**
   `asayis edirne -1`
   → Hanı bir tütün tüccarı kiraladı. Vali ondan da bir oda istedi.
   ◦ iz: Edirne'deki hanı boş bıraktınız.

### 1875-09 · Hanın kapısı
`id: ambar_kapisi` · `tur: tepki` · `alternatif` · `yer: edirne` · `iplik: muhacir`
Kuzeyden ilk arabalar geldi. Henüz harpten değil; yanmış, soyulmuş, korkmuş köylerden. İçlerinde Müslüman da var, Bulgar da. Han dolu, kapıda ordu müteahhidi duruyor: buğdayı askere yazdırmış.
[eğer: edirne_ambari = iane] İane verenler de orada. Herkes kendi defterini göstererek kendi köylüsünü çağırıyor.
💬 edirne_valisi: "Kapıyı bir kere açarsam bir daha kapatamam. Bunu şikâyet diye yazmıyorum."
💬 serasker: "O buğday bir tümenin iki ayıdır. İki ay sonra kim bilir neredeyiz."
1. **Aç gelen herkese açın.**
   `rumeli_ikmal -7; guven bulgar +6; guven turk +5; asayis edirne +6; olgu edirne_ambari = acildi`
   → Kazanlar sıraya göre kaynadı, dile göre değil. Bahara doğru hanın üçte biri kaldı.
   ◦ iz: Edirne ambarını aç gelen herkese açtınız.
2. **Orduya ayırın.**
   `rumeli_ikmal +5; ordu o5 ikmal +8; asayis edirne -8; guven bulgar -5; guven turk -5; olgu edirne_ambari = ordu`
   → Kapıya nöbetçi dikildi. Aileler hanın duvarına yaslanıp kışladı; on yedi kişi oraya gömüldü.
   ◦ iz: Edirne ambarını açlara değil orduya ayırdınız.

### 1878-10 · Erzurum'da kırk yatak
`id: gir_erzurum_hastane` · `tur: girisim` · `alternatif` · `bitis: 1885-06` · `yer: erzurum` · `iplik: dogu`
`kosul: koltuk = saray & tutan.erzurum = OS & harp.rus93 = bitti`
Harpte Erzurum'un yaralısına yabancı bir yardım komitesi bakmıştı. Doktorlar gitti, birkaç sandık ilaç kaldı. Bir askerî hekim, o sandıkları çürümeden bir hastaneye çevirmek istiyor.

Hesabı kısa: harpte kurşundan önce tifüs öldürür. Şehirde Türk de Ermeni de aynı kuyudan içiyor.
[eğer: kars_tabya = tas | kars_tabya = ambar] Mektubun kenarında bir not var: "Kars'a harcananın yarısı bize yeterdi."
💬 osman_pasa: "Plevne'de ilacım olsaydı çemberi yarmaya daha çok adamla çıkardım."
💬 maliye_nazir: "Hastanenin açılışı ucuzdur. Pahalı olan ikinci yılıdır."
> Kaynak: [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 247|Ryan, *Plevne'de Bir Avustralyalı*, p. 247]] · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 306|Ryan, *Plevne'de Bir Avustralyalı*, p. 306]]
1. **Şehir hastanesi olsun, kapısı herkese açık.**
   `hazine -9; dogu_ikmal +4; asayis erzurum +7; guven ermeni +6; guven turk +4; ordu o3 moral +3; ordu o3 guc -3; olgu erzurum_hastanesi = sehir`
   → İlk yıl iki bin hasta yattı. Kumandan, askerin yatak beklediğinden şikâyet etti.
   ◦ iz: Erzurum'da herkese açık bir hastane kurdunuz.
2. **Askerî hastane olsun, ordu bütçesinden.**
   `hazine -5; dogu_ikmal +9; ordu o3 moral +6; guven ermeni -3; asayis erzurum -3; olgu erzurum_hastanesi = asker`
   → Çarşaflar numaralı, kapı nöbetçili. Tifüs o kış kışlada azaldı, mahallede azalmadı.
   ◦ iz: Erzurum'da yalnız askere bakan bir hastane kurdunuz.
3. **Şimdilik kalsın.**
   `dogu_ikmal -2`
   → Sandıklar açıldığında şişelerin yarısı donup çatlamıştı.
   ◦ iz: Erzurum'daki ilaç sandıklarını sahipsiz bıraktınız.

### 1879-03 · Berlin'e on iki yüzbaşı
`id: gir_berlin` · `tur: girisim` · `alternatif` · `bitis: 1885-12` · `yer: almanya` · `iplik: kisla`
`kosul: koltuk = saray & taht = hamid & harp.rus93 = bitti`
Harbiye'nin en iyi on iki yüzbaşısının adı önünüzde. Berlin onları alaylarına kabul ediyor. Üç yıl kalıp dönecekler; harita okumayı, tren cetveli yapmayı, büyüklerine itiraz etmeyi öğrenecekler.

Sonuncusu programda yazmıyor. Bir jurnal eklemiş.
💬 osman_pasa: "Cesaretimiz yetiyor. Bize saat okuyan zabit lazım."
💬 mabeyinci: "Efendimiz, Avrupa'ya giden zabit iki bavulla döner. İkincisini gümrükte açmıyorlar."
> Kaynak: [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 62|Yalman, *Birinci Dünya Savaşı'nda Türkiye*, p. 62]]
1. **On ikisini de gönderin.**
   `hazine -6; iliski AL +8; iliski RU -4; iliski FR -3; subay +6; olgu berlin_subaylari = gitti; sira berlin_donusu +24ay`
   → Sirkeci'den bindiler. On ikisinin de annesi gardaydı, dört hafiye de.
   ◦ iz: Berlin'e on iki yüzbaşı gönderdiniz.
2. **Yalnız sadakatine kefil bulunanları gönderin.**
   `hazine -3; iliski AL +4; subay +2; ordu o1 moral -4; olgu berlin_subaylari = secme; sira berlin_donusu +24ay`
   → Dört kişi gitti. İkisi paşazade. Listeden düşenler sebebini sormadı, birbirlerine anlattı.
   ◦ iz: Berlin'e yalnız kefili olan subayları yolladınız.

### 1881-03 · Yüzbaşıların bavulu
`id: berlin_donusu` · `tur: tepki` · `alternatif` · `yer: harbiye_mektebi` · `iplik: kisla`
Berlin'dekiler döndü. Raporları kalın ve ağır: ordu kâğıtta var, cetvelde yok. Seferberlik emri çıksa, taburların yarısı istasyonun yerini bilmiyor.
[eğer: berlin_subaylari = gitti] Raporu on ikisi birden imzalamış. Toplu imza, içinde yazandan daha çok konuşuluyor.
[eğer: berlin_subaylari = secme] Dört imzanın ikisi okunaklı. Paşazadeler rapora sonradan "kısmen" yazmış.
💬 osman_pasa: "Acı ilaçtır. İçersek kızarız, içmezsek ölürüz."
💬 mabeyinci: "Bugün taburu sayan, yarın başka şey sayar Efendimiz."
1. **Ordulara dağıtın, dediklerini yapsınlar.**
   `hazine -5; ordu o5 guc +6; ordu o2 guc +4; ordu o5 moral -4; subay +8; iliski AL +4`
   → Alaylı binbaşılar genç yüzbaşılardan emir almamak için hastalandı. Rumeli'de ilk defa bir tatbikat saatinde başladı.
   ◦ iz: Berlin'den dönen subayları ordulara yetkiyle dağıttınız.
2. **Mektebe hoca yapın, kıtadan uzak tutun.**
   `subay +10; ordu o1 moral +3; mesruiyet +2; olgu berlin_subaylari = hoca`
   → Dersleri doldu. Kıtaya karışmıyorlar; kıtaya gidecek herkes onlardan geçiyor.
   ◦ iz: Berlin'den dönenleri Harbiye'ye hoca yaptınız.
3. **Raporu kilitleyin, kendilerini Yemen'e ve Fizan'a tayin edin.**
   `subay -5; ordu o5 guc -3; ordu o9 guc +4; iliski AL -6; mesruiyet -3; olgu berlin_subaylari = surgun`
   → Trablus kumandanı gelen yüzbaşıya haritasını açtırdı, bir daha da bırakmadı. Mektepte adları alçak sesle söyleniyor.
   ◦ iz: Berlin'den dönen subayları çöle tayin ettiniz.

### 1879-06 · Samsun'dan içeri
`id: gir_samsun_yol` · `tur: girisim` · `alternatif` · `bitis: 1888-12` · `yer: sivas` · `iplik: dogu`
`kosul: koltuk = saray & tutan.sivas = OS & harp.rus93 != suruyor`
Samsun iskelesi ile Sivas arasındaki yol kışın yol değil. Kervan çamura giriyor, bahara çıkıyor. Erzurum'daki ordu, denizden gelen peksimeti çoğu zaman haziran ayında yiyor.

Bir şose bunu üç haftadan dokuz güne indirir. Köylüye ya para vereceksiniz ya kazma.
[eğer: erzurum_hastanesi = sehir | erzurum_hastanesi = asker] Erzurum hastanesinin hekimi de yazmış: "Kinin yolda kalıyor. Yol da bir ilaçtır."
💬 abidin_pasa: "Ücretini verin, ordu kadar tüccar da gelir. Angarya derseniz yol biter, köy de biter."
💬 maliye_nazir: "Denizden Samsun'a, Samsun'dan Sivas'a. Rus donanması bir gün o birinci kelimeyi silerse?"
1. **Ücretli ameleyle, taş köprülü yapın.**
   `hazine -15; dogu_ikmal +11; sanayi +4; asayis sivas +6; olgu samsun_yolu = sose; sira yolun_hesabi +10ay`
   → İlk kış altı köprünün beşi dayandı. Han sahipleri yolun nereden geçeceğini mühendisten önce öğrendi.
   ◦ iz: Samsun–Sivas şosesini ücretli ameleyle yaptırdınız.
2. **Her haneden on gün angarya isteyin.**
   `hazine -4; dogu_ikmal +7; asayis sivas -8; guven turk -5; guven ermeni -5; olgu samsun_yolu = angarya; sira yolun_hesabi +10ay`
   → Yol hasat zamanına denk geldi. Taş döküldü, tarlada ekin yattı.
   ◦ iz: Samsun–Sivas yolunu köylüye angaryayla yaptırdınız.
3. **Şimdilik kalsın.**
   `dogu_ikmal -1`
   → Bu kış da Çarşamba'dan sonra yolu soranlara nehri gösterdiler.
   ◦ iz: Samsun–Sivas yolunu çamura bıraktınız.

### 1880-04 · Yolun hesabı
`id: yolun_hesabi` · `tur: tepki` · `alternatif` · `yer: sivas` · `iplik: dogu`
Yoldan ilk geçenler tüccar değil, eşkıya. Tokat'ın altında iki kervan soyuldu. Eskiden çamur koruyordu, şimdi araba da kaçıyor, atlı da yetişiyor.
[eğer: samsun_yolu = angarya] Yakalananlardan ikisi yolun amelesi. Borcumuz vardı, diyorlar; on gün onlara kırk gün olmuş.
[eğer: samsun_yolu = sose] Tüccar vergi vermeye razı, yeter ki yol gece de yol olsun.
💬 abidin_pasa: "Karakol kurun, yanına çeşme yapın. İnsan çeşmenin olduğu yere yerleşir."
💬 kurt_esrafi: "Bizim atlılar o yolu beklesin. Ücreti yoldan alırız."
1. **Karakol ve çeşme yaptırın.**
   `hazine -7; asayis sivas +9; dogu_ikmal +4; guven ermeni +3`
   → On iki karakoldan dokuzu tamamlandı. Üçünün çevresinde kış gelmeden dükkân açıldı.
   ◦ iz: Samsun yoluna karakol ve çeşme yaptırdınız.
2. **Bekçiliği aşiret atlılarına verin.**
   `hazine +3; guven kurt +8; guven ermeni -8; asayis sivas -4; dogu_ikmal +3`
   → Soygun bitti, geçiş parası başladı. Köylü ikisi arasındaki farkı makbuzdan anlıyor.
   ◦ iz: Samsun yolunun bekçiliğini aşiret atlılarına verdiniz.

### 1881-09 · Sofya'da bir dükkân
`id: gir_sofya` · `tur: girisim` · `alternatif` · `bitis: 1888-06` · `yer: tuna` · `iplik: balkan`
`kosul: koltuk = saray & harp.rus93 = bitti`
Bulgar Prensliği kâğıtta bize bağlı. Sofya'da sefirimiz olamaz, çünkü orası yabancı memleket değil. Haberimiz de olmuyor, çünkü yabancı memleket gibi davranıyor.

Bir ticaret memuru gönderilebilir. Gül yağı ve aba fiyatı yazar. Fiyatların arasına başka şeyler de sığar.
💬 said_pasa: "Tüccar gönderirseniz tüccar gibi davransın. Casusun kötü tüccarlığı ilk ayda anlaşılır."
💬 mabeyinci: "Fiyatı herkes yazar Efendimiz. Bize kışlanın ekmek sayısı lazım."
1. **Gerçek bir ticaret memuru gönderin.**
   `hazine -5; iliski BU +10; iliski RU -4; guven bulgar +4; mesruiyet -3; olgu sofya_gozu = tuccar; sira sofya_mektubu +10ay`
   → Çarşıda bir oda tuttu. İlk üç raporu sahiden aba üzerineydi; dördüncüsünde bir nazırla kahve içmişti.
   ◦ iz: Sofya'ya gerçek bir ticaret memuru gönderdiniz.
2. **Tüccar kılığında bir subay gönderin.**
   `hazine -4; rumeli_ikmal +4; ordu o5 ikmal +3; iliski BU -3; olgu sofya_gozu = casus; sira sofya_mektubu +10ay`
   → Bir ayda üç kışlanın mevcudunu yazdı. Sattığı kumaşın kaç arşın geldiğini bir defa yanlış söyledi.
   ◦ iz: Sofya'ya tüccar kılığında bir subay soktunuz.

### 1882-07 · Aba fiyatları
`id: sofya_mektubu` · `tur: tepki` · `alternatif` · `yer: tuna` · `iplik: balkan`
Sofya'daki adamınızdan uzun bir mektup geldi. Rus zabitleri ile Bulgar nazırları aynı masada oturmuyormuş artık. Ordu kimin emrinde olacak diye kavga ediyorlar.
[eğer: sofya_gozu = casus] Mektup iki gün geç geldi ve mührü yeniden yapıştırılmış. Okuyan, bizden önce okumuş.
[eğer: sofya_gozu = tuccar] Mektupla bir de ricası var: bir nazır, gizlice, İstanbul'un kapısının açık olup olmadığını soruyor.
[eğer: dogu_rumeli = bulgar] Filibe'nin adı mektupta geçmiyor. Yalnız "güneydeki mesele" yazıyor.
💬 said_pasa: "Kavga eden iki kişiden zayıfına yazılır. Kuvvetli zaten cevap vermez."
💬 elci_ru: "Prenslikteki zabitlerimiz sizin huzurunuz için oradadır. Merakınız bizi üzer."
1. **Bulgar nazırlarına gizli bir kapı açın.**
   `iliski BU +12; iliski RU -12; guven bulgar +4; guven rum -5; hazine -3`
   → Gümrükte bir kolaylık, mektuplarda bir hitap değişti. Petersburg'un sefiri iki cuma selamlığa gelmedi.
   ◦ iz: Sofya'nın Rus zabitlerinden bıkan nazırlarına kapı açtınız.
2. **Mektubu Rus sefirine gösterin.**
   `iliski RU +12; iliski BU -14; guven bulgar -5; itibar -3; olgu sofya_gozu = yandi`
   → Sefir teşekkür etti, kopyasını istedi. Adamınız ertesi hafta bavulsuz döndü.
   ◦ iz: Sofya'dan gelen sırrı Rus sefirine verdiniz.
3. **Kışla sayılarını kullanın, gerisini saklayın.**
   `ordu o5 guc +5; hazine -5; iliski BU -5; rumeli_ikmal +4`
   → Edirne'de iki tabur yer değiştirdi. Sofya'da yer değiştirdiklerini aynı hafta yazdılar.
   ◦ iz: Sofya raporunu sessizce Rumeli ordusunun hesabına kattınız.

### 1884-02 · Aynı köyde üç mektep
`id: gir_rumeli_mektep` · `tur: girisim` · `alternatif` · `bitis: 1893-12` · `yer: manastir` · `iplik: balkan`
`kosul: koltuk = saray & tutan.manastir = OS`
Manastır'ın bir köyünde üç mektep var. Birinde çocuk Rum, birinde Bulgar, birinde Sırp oluyor. Dördüncüsü bizim olacaktı, duvarı bel hizasında kalmış.

Muallim yetiştirip göndermek mümkün. Hangi dille ders vereceği, kaç çocuğun geleceğini belirler.
💬 abidin_pasa: "Evinde konuştuğu dili yasak ederseniz, çocuk mektebi değil yasağı ezberler."
💬 said_pasa: "Devletin mektebi devletin dilini öğretir. Başkası komşunun mektebidir."
1. **Karma mektep: her dil okutulsun, Türkçe ortak olsun.**
   `hazine -9; guven arnavut +7; guven bulgar +5; guven rum -4; guven turk -4; asayis manastir +4; olgu rumeli_mektebi = karma; sira mektep_duvari +18ay`
   → İlk yıl kırk çocuk geldi. İki papaz ile bir müftü, ilk defa aynı şeyden şikâyet etti.
   ◦ iz: Rumeli'de her dilin okutulduğu karma mektepler açtınız.
2. **Yalnız Türkçe mektep açın, muallimi iyi seçin.**
   `hazine -7; guven turk +6; guven arnavut -6; guven bulgar -3; subay +3; olgu rumeli_mektebi = turkce; sira mektep_duvari +18ay`
   → Sınıflar Müslüman çocuklarla doldu. En zekileri Harbiye'yi soruyor.
   ◦ iz: Rumeli'de yalnız Türkçe okutan mektepler açtınız.
3. **Şimdilik kalsın.**
   `guven turk -1`
   → Bel hizasındaki duvara köylü keçilerini bağladı.
   ◦ iz: Rumeli'deki mektebin duvarını yarım bıraktınız.

### 1885-08 · Yanan sıralar
`id: mektep_duvari` · `tur: tepki` · `alternatif` · `yer: manastir` · `iplik: balkan`
Mektebi gece yaktılar. Çatı çöktü, kimse ölmedi. Muallim sıraları kurtarmış, dersi dut ağacının altında yapıyor.
[eğer: rumeli_mektebi = karma] Duvarda iki dilde aynı tehdit var. İki komite, birbirinden habersiz, aynı mektebi düşman bilmiş.
[eğer: rumeli_mektebi = turkce] Arnavut beyler suçluyu bildiklerini, fakat kendilerine sorulmadığını söylüyor.
💬 said_pasa: "Yeniden yaparız. Yeniden yakarlar. Ya bekçiyi büyütelim ya hevesi küçültelim."
💬 edirne_valisi: "Muallim silah istemedi. Tebeşir istedi."
1. **Daha büyüğünü yapın, köyden bekçi tutun.**
   `hazine -7; guven arnavut +4; guven bulgar +3; asayis manastir +5; mesruiyet +3`
   → Taşın yarısını köylü getirdi. Getirmeyenlerin çocukları da geldi.
   ◦ iz: Yakılan Rumeli mektebini köylüyle birlikte yeniden yaptınız.
2. **Köylere tabur gönderin, yakanı bulun.**
   `asayis manastir -7; guven bulgar -9; guven rum -3; guven turk +5; ordu o5 moral -3; rumeli_ikmal +3`
   → Otuz kişi tutuldu. Muallim, talebelerinden dördünün babasını listede buldu.
   ◦ iz: Yakılan mektep için köylere tabur gönderdiniz.

### 1886-05 · Hac yolunda su
`id: gir_hicaz_kuyu` · `tur: girisim` · `alternatif` · `bitis: 1894-12` · `yer: hicaz` · `iplik: arap`
`kosul: koltuk = saray & tutan.hicaz = OS`
Hac kafilesi Şam'dan çıkarken saydı, Medine'ye varınca yeniden saydı. Aradaki fark, susuzluğun yazdığı sayı.

Eski sarnıçlar kumla dolu. Temizletip yenilerini açabilirsiniz. Fakat o yolda su, başına oturanındır; başında oturan da yüzyıldır orada. Kervan ona para verir, adına koruma denir.
💬 ebulhuda: "Hacıya su veren sultanın adı, hutbeden önce susuzun ağzında dolaşır."
💬 dervis_pasa: "Kuyuyu açmak kolay. Kimin olduğunu söylemek tabur ister."
> Kaynak: [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 91|Emrence, *Osmanlı Ortadoğu'sunu Yeniden Düşünmek*, p. 91]]
1. **Suyu vakfedin, başına asker koyun.**
   `hazine -10; guney_ikmal +8; mesruiyet +6; asayis hicaz -8; ordu o8 guc -3; olgu hicaz_kuyusu = vakif`
   → O yıl kafile daha az eksildi. Bedevi şeyhleri ilk defa kendi kuyularından içmek için sıra bekledi, unutmadılar.
   ◦ iz: Hac yolunun kuyularını vakıf yapıp başına asker koydunuz.
2. **Kuyuyu açın, bekçiliğini şeyhlere maaşla verin.**
   `hazine -13; guney_ikmal +5; guven arap +7; asayis hicaz +6; itibar -2; olgu hicaz_kuyusu = seyh`
   → Su aktı, maaş defteri açıldı. Üçüncü yıl şeyhlerin sayısı kuyuların sayısını geçti.
   ◦ iz: Hac yolunun kuyularını maaşlı şeyhlere emanet ettiniz.
3. **Şimdilik kalsın.**
   `mesruiyet -2`
   → Kafile bu yıl da iki defa sayıldı.
   ◦ iz: Hac yolunun kuru sarnıçlarını bıraktınız.

### 1890-09 · Patrikle aynı arabada
`id: gir_dogu_heyeti` · `tur: girisim` · `alternatif` · `bitis: 1894-12` · `yer: van` · `iplik: dogu`
`kosul: koltuk = saray & dogu_1895 = yok & tutan.van = OS`
Patrikhane'den ve Van'dan aynı köy için iki kâğıt geliyor. Birinde köy yağmalanmış, ötekinde köy huzur içinde. Arada iki ay ve bir imza farkı var.

Bir heyet gönderebilirsiniz: bir hâkim, bir Ermeni memur, bir de aşiretlerin sözünü dinlediği biri. Duyulan her şikâyetin altına sizin de adınız yazılmış olur.
[eğer: samsun_yolu = sose | samsun_yolu = angarya] Yaptırdığınız yol sayesinde heyet Sivas'a kar düşmeden varır.
[eğer: dogu_siyaseti = hamidiye] Şikâyetlerin çoğunda, sancağını sizin verdiğiniz alaylar geçiyor.
💬 ormanyan: "Köylü sefiri dinlemek istemiyor. Sizin kendisini dinlediğinizi görmek istiyor."
💬 kurt_esrafi: "Heyet bizi mahkemeye mi çağıracak, sofraya mı? Ona göre karşılarız."
1. **Heyeti yetkiyle gönderin; mahkeme kurabilsin.**
   `hazine -6; guven ermeni +9; guven kurt -9; iliski IN +4; mesruiyet -3; olgu dogu_heyeti = yetkili; sira heyet_raporu +6ay`
   → Heyet Muş'ta ilk gün altmış dilekçe aldı. İkinci gün bir dilekçecinin ahırı yandı.
   ◦ iz: Doğuya mahkeme yetkisi olan karma bir heyet gönderdiniz.
2. **Yalnız dinlesinler, rapor yazsınlar.**
   `hazine -3; guven ermeni +4; guven kurt -2; olgu dogu_heyeti = dinleyen; sira heyet_raporu +6ay`
   → Köylü anlattı, kâtip yazdı. Giderken herkes aynı şeyi sordu: Biz şimdi ne olacağız?
   ◦ iz: Doğuya yalnız dinleyip yazacak bir heyet gönderdiniz.

### 1891-03 · On bir köyün defteri
`id: heyet_raporu` · `tur: tepki` · `alternatif` · `yer: van` · `iplik: dogu`
Rapor geldi. On bir köy, adıyla sanıyla. Alınan hayvan, el konan tarla, kaçırılan iki kız, öldürülen dokuz kişi. Yapanların adları da var. Üçü rütbeli.
[eğer: dogu_heyeti = yetkili] Hâkim üç kişiyi tutuklatmış, konağın önünde yüz atlı bekliyor.
[eğer: dogu_heyeti = dinleyen] Hâkim kenara yazmış: "Şahitler geri döndüğümüzde burada olmayabilir."
💬 ormanyan: "Bu defteri siz istediniz. Okunduğunu bilmeyen köylü, okuyacak başka birini arar."
💬 kurt_esrafi: "Üçünü verirsek otuzu dağa çıkar. Hayvanı geri verelim, adları kapatalım."
1. **Yargılayın, tarlaları geri verin.**
   `hazine -5; guven ermeni +12; guven kurt -12; asayis van -5; ordu o3 guc -4; iliski RU -4; olgu dogu_heyeti = hukum`
   → Üç mahkûm Trablus vapuruna bindirildi. Köylerden sekizi tarlasına döndü; atlılar o yaz devletin çağrısına gelmedi.
   ◦ iz: Doğu heyetinin yazdığı adları mahkemeye verdiniz.
2. **Hayvanı ve parayı geri aldırın, adları kapatın.**
   `guven ermeni -3; guven kurt +5; asayis van +4; hazine -4; mesruiyet -2; olgu dogu_heyeti = sulh`
   → Sürüler eksik döndü. Kızlardan biri döndü. Rapor kasaya, Yıldız'a gitti.
   ◦ iz: Doğu heyetinin yazdığı adları kapatıp malı iade ettirdiniz.
3. **Raporu yakın.**
   `guven ermeni -14; guven kurt +6; asayis van -8; iliski IN -8; iliski FR -5; olgu dogu_heyeti = yakildi`
   → Patrikhane'deki kopya Londra'da basıldı. Dokuz ölünün adı orada, sizinki kapakta.
   ◦ iz: Dinlettiğiniz on bir köyün raporunu yaktırdınız.

### 1896-06 · Kapıda bekleyen çocuklar
`id: gir_yetim` · `tur: girisim` · `alternatif` · `bitis: 1900-12` · `yer: sivas` · `iplik: dogu`
`kosul: koltuk = saray & (dogu_1895 = katliam | dogu_1895 = mudahale) & tutan.sivas = OS`
Sivas'ta öldürülenlerin defteri kapanmadı. Çocukları ise ortada. Misyonerler iki ev kiraladı, yatak yetmiyor. Kışı kilisenin avlusunda geçirenler var.

Devletin parasıyla bir yetimhane açılabilir. Çocuklar kimin adını, hangi duayı, hangi hikâyeyi öğrenecek? Bunu da siz imzalarsınız.
[eğer: dogu_heyeti = hukum] Birkaç köy sizin mahkemenizi hatırlıyor; çocuklarını memura gösteriyorlar.
[eğer: dogu_heyeti = yakildi] Yakılan raporun köylerinden gelenler memuru görünce saklanıyor.
[eğer: erzurum_hastanesi = sehir] Erzurum'un hastanesi iki hekim yollamaya hazır.
💬 ormanyan: "Onlara ekmek verin. Fakat babalarının nasıl öldüğünü sizin memurunuz anlatmasın."
💬 mabeyinci: "Yetimhane açmak, yetimi kimin bıraktığını sordurur Efendimiz."
1. **Kendi cemaatlerine para verin, işlerine karışmayın.**
   `hazine -8; guven ermeni +8; guven turk -5; mesruiyet -3; asayis sivas +4; olgu yetim_evi = cemaat`
   → Üç yüz kırk çocuk yatağa girdi. Defterin ilk sütununda ad, ikincisinde köy, üçüncüsünde "kimsesi" yazıyor.
   ◦ iz: Sivas'ın yetimleri için kendi cemaatlerine para verdiniz.
2. **Devlet yetimhanesi açın, her dinden çocuk alın.**
   `hazine -10; guven ermeni -4; guven turk +3; iliski IN +4; iliski RU -3; olgu yetim_evi = devlet`
   → Çatı sağlam, çorba sıcak. Ermeni aileler çocukların adlarının deftere nasıl yazıldığını her ay sayıyor.
   ◦ iz: Sivas'ta yetimleri devletin çatısı altında topladınız.
3. **Misyonerlere bırakın.**
   `guven ermeni -5; iliski AB +5; iliski IN +3; itibar -4; olgu yetim_evi = misyoner`
   → Boston'dan battaniye geldi. Çocuklar İngilizce şükretmeyi öğreniyor.
   ◦ iz: Sivas'ın yetimlerini misyonerlere bıraktınız.

### 1897-11 · Çölün şeyhine mektup
`id: gir_sunusi` · `tur: girisim` · `alternatif` · `bitis: 1905-06` · `yer: trablusgarp` · `iplik: arap`
`kosul: koltuk = saray & tutan.trablusgarp = OS`
Trablus'ta valimizin sözü bir günlük yola kadar geçiyor. Ondan ötesi Sünusi zaviyelerinin. Şeyh kervanı durdurabilir, kabileyi barıştırabilir, bir işaretle on bin tüfek çıkarabilir.

Ona bir elçi göndermek, devletin varamadığı yerde kimin hükmettiğini kabul etmektir. Fransızlar güneyden, İtalyan bankerler denizden bakıyor.
💬 ebulhuda: "Şeyhin halifeye duası bedavadır. Halifeden istediği nedir, evvela onu öğrenelim."
💬 [eğer: kisi.recep_pasa != oldu] recep_pasa: "Askerimle sahili tutarım. Çölü ancak onun hatırı tutar."
1. **Ferman, hilat ve zaviyelere vergi affı gönderin.**
   `hazine -5; mesruiyet +4; guven arap +7; asayis trablusgarp +6; iliski FR -4; olgu sunusi_elcisi = hediye; sira colden_cevap +9ay`
   → Elçi kırk gün deve üstünde gitti. Şeyh fermanı başına koydu, vergi affını da oğluna okuttu.
   ◦ iz: Sünusi şeyhine ferman ve vergi affı gönderdiniz.
2. **Gizlice tüfek gönderin.**
   `hazine -8; ordu o9 guc +8; ordu o9 ikmal +5; iliski FR -9; iliski IT -5; asayis trablusgarp -5; olgu sunusi_elcisi = silah; sira colden_cevap +9ay`
   → Sandıkların üstünde "hurma kazanı" yazıyordu. Bingazi'de bunu yutan olmadı; satan oldu.
   ◦ iz: Sünusi zaviyelerine gizlice tüfek yolladınız.

### 1898-08 · Çölden dönen elçi
`id: colden_cevap` · `tur: tepki` · `alternatif` · `yer: trablusgarp` · `iplik: arap`
Elçi zayıflamış, kararmış döndü. Şeyhin cevabı güzel bir yazıyla yazılmış: Halifeye dua eder, komşusu olan Fransız'dan şikâyet eder, valiyi hiç anmaz.
[eğer: sunusi_elcisi = silah] Paris'in notası da masada. Çad yolunda ele geçen bir tüfeğin numarasını yazmışlar. Numara bizim.
[eğer: sunusi_elcisi = hediye] Mektupla birlikte iki yüz deve hurma geldi. Vali bunun vergi mi hediye mi olduğunu soruyor.
💬 [eğer: kisi.recep_pasa != oldu] recep_pasa: "Kabilelerden milis yazayım. Tüfek bizde dursun, adamı onda."
💬 elci_fr: "Sahra'daki dostlarınızın sınırını bilmiyoruz. Siz biliyorsanız haritada gösteriniz."
1. **Zaviyelerle bir milis defteri açın.**
   `hazine -6; ordu o9 guc +8; ordu o9 moral +6; guney_ikmal +3; iliski FR -7; iliski IT -5; guven arap +3`
   → Kabileler defteri mühürledi. Her mühür kendi vadisini savunacağını, komşununkini düşüneceğini söylüyor.
   ◦ iz: Sünusi zaviyeleriyle Trablus için milis defteri açtınız.
2. **Paris'e sınır haritası çizin, Şeyh'i yalnız bırakın.**
   `iliski FR +10; guven arap -8; asayis trablusgarp -8; itibar +2; ordu o9 moral -5; olgu sunusi_elcisi = terk`
   → Harita Paris'te asıldı. Çölde kimse haritayı görmedi, ama hepsi haberini aldı.
   ◦ iz: Sünusi'yi Paris'in sınır haritası karşılığında yalnız bıraktınız.

### 1899-04 · Eksarhın istediği imza
`id: gir_eksarh` · `tur: girisim` · `alternatif` · `bitis: 1905-12` · `yer: uskup` · `iplik: balkan`
`kosul: koltuk = saray & tutan.uskup = OS`
Bulgar Eksarhı üç kasaba için piskopos beratı istiyor. Rum Patriği aynı kasabaları kendisinin sayıyor. Kiliseler aynı, cemaat aynı aile; anahtar bir tane.

Berat verirseniz Bulgar köylüsü derdini komiteciye değil kilisesine anlatabilir. Rum köylüsü de İstanbul'un kendisini sattığını düşünür.
[eğer: rumeli_mektebi = karma] Karma mekteplerin yetiştirdiği bir muallim, iki cemaate ayrı saatte ayin teklif etmiş.
[eğer: sofya_gozu = tuccar] Sofya'daki memurunuz fiyatı yazdı: berat karşılığı, sınırdan geçen çetelere üç ay göz kırpılmaması.
[eğer: sofya_gozu = yandi] Sofya'da artık mektup alacak adamınız yok; Eksarhın sözüne kefil aramayın.
💬 tevfik_pasa: "Bir berat bir mermiden ucuzdur. Fakat iki kişiye birden saplanır."
💬 [eğer: kisi.huseyin_hilmi != oldu] huseyin_hilmi: "Köyde kavga anahtarın kendisi için değil. Kim açarsa çocuk onun oluyor."
> Kaynak: [[Osmanlı'da Milletler ve Diplomasi (İlber Ortaylı)#loc. 23|Ortaylı, *Osmanlı'da Milletler ve Diplomasi*, loc. 23]] · [[Osmanlı'da Milletler ve Diplomasi (İlber Ortaylı)#loc. 24|Ortaylı, *Osmanlı'da Milletler ve Diplomasi*, loc. 24]]
1. **Beratları verin.**
   `guven bulgar +10; guven rum -10; iliski BU +10; iliski YU -8; iliski SR -5; asayis uskup +5; olgu eksarh_fermani = berat; eger (sofya_gozu = tuccar): rumeli_ikmal +4`
   → Üç kasabada çan aynı pazar çaldı. Fener'in kapısına siyah bez asıldı.
   ◦ iz: Bulgar Eksarhına üç piskoposluk beratı verdiniz.
2. **Kiliseyi iki cemaate saatle paylaştırın.**
   `guven bulgar +4; guven rum -3; asayis uskup -4; hazine -3; iliski BU +3; olgu eksarh_fermani = saat`
   → Kapıya bir jandarma ve bir duvar saati kondu. Saat iki defa ileri, üç defa geri alındı.
   ◦ iz: Makedonya'da kiliseyi iki cemaate saatle paylaştırdınız.
3. **İkisini de oyalayın; birleşmesinler.**
   `guven bulgar -5; guven rum -3; iliski BU -4; iliski YU -3; asayis uskup -7; mesruiyet +4; olgu eksarh_fermani = oyala`
   → İki taraf da sizden cevap beklerken birbirine saldırdı. Yıldız'da buna muvazene dendi.
   ◦ iz: Eksarh ile Patriği birbirine karşı oyaladınız.

### 1900-10 · Fener'de bir öğle
`id: gir_patrik` · `tur: girisim` · `alternatif` · `bitis: 1908-05` · `yer: istanbul` · `iplik: balkan`
`kosul: koltuk = saray & harp.yunan97 != suruyor`
Rum Patriğini saraya çağırmak âdetten. Yanında tercüman olmadan konuşmak değil. Konu kilise değil, Ege kıyısındaki dükkânlar ve mektepler; Atina'nın gönderdiği öğretmenler ile sizin göndermediğiniz polisler.
[eğer: eksarh_fermani = berat] Eksarha verdiğiniz beratları konuşmadan başka bir şey konuşmayacağını önceden bildirdi.
[eğer: eksarh_fermani = saat] Kilise saatini de getirecekmiş; şaka mı değil mi anlaşılmadı.
[eğer: eksarh_fermani = oyala] Patrikhane, Eksarhla yazışmalarınızın bir suretini ele geçirmiş.
💬 tevfik_pasa: "Ona mektep hürriyeti verirseniz Atina'ya gitme sebebi azalır. Bütünüyle kalkmaz."
1. **Mektep ve mahkeme imtiyazlarını teyit edin.**
   `guven rum +10; iliski YU +5; guven bulgar -5; guven turk -5; asayis aydin +4; olgu fener_sozu = imtiyaz`
   → Ferman pazar günü bütün kiliselerde okundu. İzmir'de bir hoca, bizim fermanımız ne zaman okunacak diye sordu.
   ◦ iz: Rum Patriğine mektep ve mahkeme imtiyazlarını teyit ettiniz.
2. **Atinalı öğretmenlerin listesini isteyin.**
   `guven rum -7; iliski YU -8; asayis aydin -4; mesruiyet +4; itibar -2; olgu fener_sozu = liste`
   → Liste geldi, yarısı vefat etmişlerin adıydı. Kalan yarısı ertesi hafta tatile çıktı.
   ◦ iz: Rum Patriğinden Atinalı öğretmenlerin listesini istediniz.

### 1901-05 · Kendi kesenizden
`id: gir_hassa` · `tur: girisim` · `alternatif` · `bitis: 1907-06` · `yer: yildiz` · `iplik: yildiz`
`kosul: koltuk = saray & taht = hamid`
Çiftliklerin, madenlerin, iskelelerin geliri Hazine-i Hassa'ya akıyor. Devletin hazinesi ise zabit maaşını dört aydır ödeyemedi. İki kasa arasında bir koridor var; anahtarı sizde.

Kendi paranızı verirseniz herkes ne kadar olduğunu öğrenir.
[eğer: yetim_evi = devlet | yetim_evi = cemaat] Sivas'taki yetimlerin tahsisatı da bu yıl gelmemiş. Aynı dosyaya koymuşlar.
💬 tahsin_pasa: "Efendimiz, bir defa verilen ihsan, ikinci ay maaş sayılır."
💬 [eğer: kisi.riza_pasa != oldu] riza_pasa: "Rumeli'deki mülazım bakkala borçlu. Bakkalın kimin adamı olduğunu da sormuyor artık."
1. **Rumeli zabitinin birikmiş maaşını ödeyin.**
   `mesruiyet +5; itibar -5; hazine -6; ordu o5 moral +9; ordu o3 moral -5; ordu o2 moral -4; olgu hassa_kesesi = maas`
   → Para Selanik'te bir günde dağıtıldı. Erzurum'daki zabitler haberi gazeteden okudu.
   ◦ iz: Rumeli zabitinin maaşını kendi kesenizden ödediniz.
2. **Yetimhanelere ve hastanelere ayırın, adınızı yazdırın.**
   `mesruiyet +7; hazine -5; ordu o5 moral -5; guven ermeni +3; guven turk +3; subay -3; olgu hassa_kesesi = hayir`
   → Kapıların üstüne tuğra kondu. Selanik'te bir mülazım tuğralı kapının resmini duvara astı, altına kaç aylık olduğunu yazdı.
   ◦ iz: Kendi kesenizi maaşa değil hayır işlerine açtınız.
3. **Koridoru kapalı tutun.**
   `ordu o5 moral -3`
   → Tahsin Paşa hesabı size gösterdi, kimseye göstermedi.
   ◦ iz: Kendi hazinenizi zabitin maaşına açmadınız.

### 1904-09 · İmam'ın sofrası
`id: gir_yemen` · `tur: girisim` · `alternatif` · `bitis: 1907-12` · `yer: yemen` · `iplik: arap`
`kosul: koltuk = saray & (yemen = yok | yemen = isyan) & tutan.yemen = OS`
Yemen'e asker gidiyor, tabut bile dönmüyor. Dağda genç bir imam var: Yahya. Kendi kadısını tayin etmek, kendi vergisini toplamak istiyor. Bunu isyan sayıyoruz; o borç sayıyor.

Ona asker yerine bir elçi yollayabilirsiniz.
[eğer: hicaz_kuyusu = seyh] Hicaz yolundaki maaşlı şeyhlerden biri, sofraya kefil olarak oturmayı teklif etti.
[eğer: hicaz_kuyusu = vakif] Hicaz'da kuyuların başına koyduğunuz askerin hikâyesi, dağa sizden önce varmış.
💬 [eğer: kisi.ahmed_izzet != oldu] ahmed_izzet: "Dağı alırız. Ekmeği çıkaramayız, geri ineriz."
💬 ebulhuda: "Zeydî imamla halife aynı sofraya oturursa Mekke'de hangisinin elini öpecekler?"
> Kaynak: [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 96|Emrence, *Osmanlı Ortadoğu'sunu Yeniden Düşünmek*, p. 96]] · [[Osmanlı Ortadoğu'sunu Yeniden Düşünmek (Cem Emrence)#p. 97|Emrence, *Osmanlı Ortadoğu'sunu Yeniden Düşünmek*, p. 97]]
1. **Yetkili bir elçi gönderin; mahkemeyi konuşsun.**
   `hazine -4; mesruiyet -5; kisi imam_yahya tutum +12; guven arap +4; asayis yemen +6; olgu yemen_elcisi = sofra; sira imam_cevabi +5ay; eger (hicaz_kuyusu = seyh): kisi imam_yahya tutum +5`
   → Elçiye bal ve kahve verdiler. Üçüncü gün konuya girildi, on birinci gün hâlâ aynı cümledeydiler.
   ◦ iz: Yemen imamına kadı meselesini konuşacak bir elçi yolladınız.
2. **Elçiyle birlikte rehine isteyin.**
   `hazine -6; mesruiyet +3; kisi imam_yahya tutum -10; asayis yemen -5; ordu o8 guc -3; olgu yemen_elcisi = rehine; sira imam_cevabi +5ay`
   → İki kabile oğullarını verdi. Üçüncüsü elçinin katırını verdi, elçiyi vermedi.
   ◦ iz: Yemen kabilelerinden elçiyle birlikte rehine istediniz.

### 1905-02 · San'a'dan iki katır
`id: imam_cevabi` · `tur: tepki` · `alternatif` · `yer: yemen` · `iplik: arap`
İmam'ın cevabı iki katır yükü. Birincisinde kitaplar: kadı tayininin neden kendisine düştüğü, on dört asırlık delille. İkincisinde İngilizlerin Aden'den ona yazdığı mektupların suretleri.
[eğer: yemen_elcisi = rehine] Üçüncü bir şey daha istiyor: çocukları. Hudeyde'de ikisi hummaya yakalanmış.
[eğer: yemen_elcisi = sofra] Elçiniz sofrada bir şey öğrenmiş: İmam sözünden önce rakiplerinden korkuyor.
💬 [eğer: kisi.ahmed_izzet != oldu] ahmed_izzet: "Suretleri göndermesi tehdittir. Asıllarını saklaması tekliftir."
💬 elci_in: "Aden'in yazışmaları kabilelerin otlak meselesine dairdir. Başka mana aramayınız."
1. **Dağdaki kadıları onun seçmesine göz yumun.**
   `kisi imam_yahya tutum +12; asayis yemen +9; guven turk -4; mesruiyet -5; ordu o8 guc +3; iliski IN -3`
   → Ferman yazılmadı, kimse de sormadı. O kış San'a yolunda iki tabur daha az beklediler.
   ◦ iz: Dağ Yemen'inde kadıları İmam'ın seçmesine göz yumdunuz.
2. **Mektupları kabilelere okutun, İmam'ı lekeleyin.**
   `kisi imam_yahya tutum -15; asayis yemen -8; mesruiyet +4; iliski IN -7; guney_ikmal -3; guven arap -3`
   → Dört kabile İmam'dan ayrıldı, ikisi geri döndü. Geri dönenler yolda bir postamızı da götürdü.
   ◦ iz: İmam'ın Aden'le yazışmasını kabilelere okuttunuz.

### 1906-10 · Selanik'te bir arka oda
`id: gir_selanik` · `tur: girisim` · `alternatif` · `bitis: 1908-02` · `yer: selanik` · `iplik: kisla`
`kosul: koltuk = saray & cemiyet = yeralti & tutan.selanik = OS`
Selanik'ten gelen jurnallerin hepsi aynı kahveyi yazıyor, hiçbiri arka odasını yazmıyor. Zabitler orada masaya bir tabanca, bir kitap koyup yemin ediyormuş. Hafiye bunu kapıcıdan duymuş, kapıcı da yemin etmiş.
[eğer: hassa_kesesi = maas] Ödediğiniz maaşları konuşuyorlar. İyi mi kötü mü, yazan emin değil.
[eğer: berlin_subaylari = hoca] Yemin edenlerin çoğu, Berlin'den dönen hocalarınızın talebesi.
[eğer: fener_sozu = imtiyaz] Kahvede "Rum'a ferman var, bize hafiye var" deniyormuş.
💬 [eğer: kisi.semsi_pasa != oldu] semsi_pasa: "Bana bir gece verin Efendimiz. Kahveyi de odayı da kapatayım."
💬 [eğer: kisi.huseyin_hilmi != oldu] huseyin_hilmi: "Odadakiler ordunuzun en çalışkan zabitleridir. Bunu jurnale yazan olmadı mı?"
> Kaynak: [[100. Yılında Jön Türk Devrimi (Sina Akşin)#p. 67|Akşin, *100. Yılında Jön Türk Devrimi*, p. 67]]
1. **Odanın içine bir adam sokun.**
   `hazine -3; subay -4; ordu o5 moral -5; asayis selanik -3; olgu selanik_dinleme = hafiye; sira selanik_raporu +3ay`
   → Adamınız yemin etti. Artık iki tarafa da rapor yazıyor.
   ◦ iz: Selanik'teki gizli odaya bir hafiye soktunuz.
2. **Hilmi Paşa eliyle ağızlarını arayın.**
   `kisi huseyin_hilmi tutum +8; mesruiyet -4; subay +5; ordu o5 moral +4; olgu selanik_dinleme = temas; sira selanik_raporu +3ay`
   → Paşa iki yüzbaşıyı yemeğe çağırdı. Memleketi konuştular, kahve soğudu, isim geçmedi.
   ◦ iz: Selanik'teki zabitlerin ağzını Hilmi Paşa'ya arattınız.

### 1907-01 · Üç sayfa ve bir isim listesi
`id: selanik_raporu` · `tur: tepki` · `alternatif` · `yer: selanik` · `iplik: kisla`
[eğer: selanik_dinleme = hafiye] Hafiye otuz bir isim yolladı. On biri doğru, beşi alacaklısı, gerisi kahvede sık oturanlar. Kendi adını da yazmış, şüphe çekmesin diye.
[eğer: selanik_dinleme = temas] Hilmi Paşa liste yollamadı. Üç sayfada zabitin istediğini yazdı: vaktinde maaş, hakkıyla terfi, bir de tatildeki meclis.

Sizden ses çıkmasını bekleyen iki kişi var. Biri dağıtmak, öteki konuşmak istiyor.
💬 tahsin_pasa: "Bir kelimesine cevap verirseniz, kalanını da sordular sayılır."
💬 [eğer: kisi.huseyin_hilmi != oldu] huseyin_hilmi: "Meclisi istemekle sizi istememek aynı cümle değildir. Henüz değildir."
1. **Listedekileri başka ordulara dağıtın.**
   `ordu o5 guc -5; ordu o5 moral -8; ordu o4 guc +3; ordu o3 guc +3; mesruiyet +3; subay +3; olgu selanik_dinleme = dagildi`
   → Şam'a, Erzurum'a, Bağdat'a yazıldılar. Fikirleri de aynı vapurla gitti.
   ◦ iz: Selanik'in yeminli zabitlerini başka ordulara dağıttınız.
2. **Terfi ve maaşı düzeltin, meclise hiç değinmeyin.**
   `hazine -9; ordu o5 moral +8; mesruiyet +2; subay -4; kisi tahsin_pasa tutum -5`
   → Kırk mülazım hakkını aldı. Arka odada teşekkür edildi ve toplantı saati değiştirilmedi.
   ◦ iz: Selanik zabitinin terfisini düzeltip meclis isteğini cevapsız bıraktınız.
3. **Hilmi Paşa'ya meclis sözü verdirin.**
   `mesruiyet -7; ordu o5 moral +10; itibar +5; subay +8; kisi huseyin_hilmi tutum +10; kisi tahsin_pasa tutum -10; olgu selanik_dinleme = soz`
   → Söz sözlü verildi. Bir hafta sonra Manastır'da yazılı dolaşıyordu.
   ◦ iz: Selanik zabitlerine Hilmi Paşa eliyle meclis sözü verdirdiniz.
