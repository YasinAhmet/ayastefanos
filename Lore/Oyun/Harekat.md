# Harekât kartları

Harp turunda, cephesinin sırası gelince açılır. Bu kartlar yalnız orduyu, cepheyi ve kumandanları değiştirir; `sarikamis`, `bogaz`, `plevne` gibi büyük olguların sahibi perde dosyalarındaki sonuç olaylarıdır.

### 1877-09 · Lofça'nın boş kalan yolu
`id: lofca_1877` · `tur: harekat` · `cephe: tuna` · `yer: tuna` · `iplik: rumeli` · `bitis: 1877-11`
`kosul: harp.rus93 = suruyor & hat.tuna >= 3 & hat.tuna <= 5`
Skobelef yirmi bin kişiyle Lofça'nın karşısına çıktı. Kasabadaki garnizon birkaç tabur; ama Balkan geçitlerinden Plevne'ye gelen un, cephane ve sargı bezi oradan geçiyor. Osman Paşa tabyaların arasında at üstünde, dürbünü güneye çevrili: Lofça'ya kuvvet ayırırsa kuzeydeki hendekler boşalacak. Ayırmazsa ordu bir sabah arkasında Kazak bulacak. Kurmaylar karar istiyor, telgraf teli ise iki yerden kesik.
💬 osman_pasa: "Lofça bir kapıdır. Kapıyı kapatmaya yetecek adamım var, tutmaya yok."
> Kaynak: [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 171|Ryan, *Plevne'de Bir Avustralyalı*, p. 171]] · *Avustralyalı kaynağı* · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 89|Ryan, p. 89]] · *Avustralyalı kaynağı*
1. **Garnizon kendi başına dayansın, Plevne'den adam çıkmasın.** (tarihî)
   `ordu o7 ikmal -10; ordu o7 moral +3; cephe tuna -6`
   → Lofça'daki taburlar son nefere kadar vuruştu. Sofya yolundaki kafileler artık geceleri, dağdan geliyor.
   ◦ iz: Lofça'yı kendi garnizonuna bıraktınız.
2. **Osman Paşa on taburla yola çıksın, Skobelef'e yandan vursun.**
   `ordu o7 guc -5; ordu o7 ikmal +8; cephe tuna +6; kisi osman_pasa tutum +4`
   → Kasaba el değiştirdi, geri alındı. Yol açık, ama Plevne'nin kuzey siperlerinde bölükler seyrek.
   ◦ iz: Lofça yolunu açık tutmak için Plevne'den tabur çıkardınız.
3. **Balkan'daki ordudan iki tümen insin, yolu dağdan tutsun.** [koşul: ordu.o5.guc >= 25]
   `ordu o5 guc -7; ordu o7 ikmal +10; cephe tuna +4; kisi suleyman_pasa tutum -6`
   → Süleyman Paşa iki tümeni homurdanarak verdi. Şıpka'nın önü seyreldi, Plevne'nin fırınları yandı.
   ◦ iz: Şıpka'dan aldığınız iki tümenle Lofça yolunu tuttunuz.
? Tarihte: Lofça eylül başında düştü, garnizonu kırıldı; Plevne'nin güney yolu daraldı ([[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 171|Ryan, p. 171]]).

### 1877-09 · Krişin tabyalarında bir gün
`id: krisin_1877` · `tur: harekat` · `cephe: tuna` · `yer: tuna` · `iplik: rumeli` · `bitis: 1877-11`
`kosul: harp.rus93 = suruyor & hat.tuna = 4`
Üçüncü hücum başladı. Yağmur hendekleri diz boyu suyla doldurdu. Skobelef beyaz atıyla Krişin sırtındaki iki tabyaya girdi; oradan şehrin fırınları görünüyor. Sizde kalan toprak tabyalar ve hızlı ateşli tüfekler var; nefer başına yetmiş fişek, hastanede çarşaf yok. Akşama kadar iki tabya geri alınmazsa gece bütün hat çözülür. İhtiyatta altı tabur bekliyor, hepsi iki gündür uykusuz.
💬 osman_pasa: "Tabya toprak işidir, geri alınır. Şehir alınırsa geri alacak kimse kalmaz."
> Kaynak: [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 10|Ryan, *Plevne'de Bir Avustralyalı*, p. 10]] · *Avustralyalı kaynağı* · [[Zabit ve Kumandan ile Hasbihal (Mustafa Kemal)#p. 95|Mustafa Kemal, *Zabit ve Kumandan ile Hasbihal*, p. 95]] · *Türk kaynağı*
1. **Bütün ihtiyat Krişin'e, süngüyle.** (tarihî)
   `ordu o7 guc -6; ordu o7 moral +12; cephe tuna +12; itibar +5`
   → Beşinci hücumda tabyalar geri alındı. Avrupa gazeteleri o akşam şehrin adını doğru yazmayı öğrendi.
   ◦ iz: Krişin tabyalarını süngüyle geri aldınız.
2. **İki tabyayı bırak, gece arkaya yeni hendek kazdır.**
   `ordu o7 guc -2; ordu o7 moral -4; cephe tuna -4; ordu o7 ikmal +4`
   → Sabah Ruslar iki boş tabyayla, arkasında daha uzun bir hendek buldu. Ordu sağ, çember dar.
   ◦ iz: Krişin'i bırakıp arkasına yeni hat kazdırdınız.
3. **Hücumu tabyada karşıla, süvariyle Rus topçusunun arkasına düş.** [koşul: ordu.o7.moral >= 60]
   `ordu o7 guc -8; cephe tuna +16; kisi osman_pasa tutum +6`
   → Süvari iki bataryayı susturdu, yarısı dönmedi. Rus karargâhı muhasaradan başka yol konuşmaya başladı.
   ◦ iz: Plevne'de Rus topçusunun arkasına süvari yolladınız.
? Tarihte: Osman Paşa saldıranların dörtte biri kadar kuvvetle, elverişsiz bir yerde hücumları püskürttü ([[Zabit ve Kumandan ile Hasbihal (Mustafa Kemal)#p. 95|Mustafa Kemal, p. 95]]).

### 1877-11 · Deveboynu'nda sis
`id: deveboynu_1877` · `tur: harekat` · `cephe: kafkas93` · `yer: erzurum` · `iplik: dogu` · `bitis: 1878-01`
`kosul: harp.rus93 = suruyor & hat.kafkas93 <= 2`
Erzurum'un kapısı bir sırttır: Deveboynu. General Heyman ovadan yukarı bakıyor, Ahmed Muhtar Paşa sırttan aşağı. Yazın üç muharebe kazanan ordudan geriye yorgun taburlar kaldı; nefer çarığını iple bağlıyor. Süvari, düşmanın sis içinde çekilir gibi yaptığını söylüyor. Peşine düşmek isteyen genç kumandanlar var. Şehirde ise hekimler, yaralı için boş medrese arıyor.
💬 ahmed_muhtar: "Çekilen düşman arkasına bakmaz. Bu, bakıyor."
> Kaynak: [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 297|Ryan, *Plevne'de Bir Avustralyalı*, p. 297]] · *Avustralyalı kaynağı* · [[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 248|Ryan, p. 248]] · *Avustralyalı kaynağı*
1. **Sırttan inip çekileni kovalasınlar.** (tarihî)
   `ordu o3 guc -9; ordu o3 moral -6; cephe kafkas93 -14`
   → Çekilenler dere yatağında bekliyormuş. Akşam olduğunda sırt Rusların, yaralılar Erzurum'undu.
   ◦ iz: Deveboynu'nda sırttan inip pusuya düştünüz.
2. **Kimse inmesin; sırt taşla ve karla tahkim edilsin.**
   `ordu o3 guc -3; cephe kafkas93 +8; kisi ahmed_muhtar tutum +6`
   → Ruslar iki gün ovada üşüdü, sonra Pasin köylerine kışlığa çekildi.
   ◦ iz: Deveboynu'nda sırtı bırakmadınız.
3. **Sırtı bırak, Erzurum tabyalarına gir, halkı da silahlandır.**
   `cephe kafkas93 -6; ordu o3 ikmal +6; asayis erzurum +4; mesruiyet +3`
   → Şehir kapılarını kapattı. Kadınlar tabyalara su ve ekmek taşıyor; ambarın dibi şubatta görünecek.
   ◦ iz: Erzurum'u şehir halkıyla birlikte savundunuz.
? Tarihte: Muhtar Paşa'nın ordusu şehir önünde ağır yenildi, Erzurum yaralıyla doldu ama teslim olmadı ([[Plevne'de Bir Avustralyalı (Charles S. Ryan)#p. 248|Ryan, p. 248]]).

### 1897-04 · Milona'nın tepeleri
`id: milona_1897` · `tur: harekat` · `cephe: teselya` · `yer: teselya` · `iplik: girit` · `bitis: 1897-06`
`kosul: harp.yunan97 = suruyor & hat.teselya <= 2`
Alasonya'dan Teselya ovasına tek kapı Milona geçidi. Yunan evzonları tepelerde taş siper örmüş; aşağıda redif taburları yağmurda kaput altında bekliyor. Edhem Paşa toplarını tek sıra yolda ilerletebiliyor. Goltz'un yetiştirdiği kurmaylar kolların birlikte yürümesini istiyor, paşalar ise emri birbirinden sonra uyguluyor. Yıldız'dan saat başı telgraf geliyor: Geçit alındı mı, kaça alındı?
💬 edhem_pasa: "Tepeyi alırım. Tepeden sonrası için Yıldız'dan her sabah izin istemeyeyim."
> Kaynak: [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 26|Hochwächter, *Balkan Savaşı Günlüğü*, p. 26]] · *Alman kaynağı*
1. **Cepheden, bütün taburlarla geçidi zorlayın.** (tarihî)
   `ordu o5 guc -4; cephe teselya +12; kisi edhem_pasa tutum +4`
   → İki günlük süngüden sonra geçit açıldı. Ovada Yenişehir'in minareleri göründü.
   ◦ iz: Milona geçidini cepheden zorladınız.
2. **Bir kol keçi yolundan dolaşsın, arkadan insin.** [koşul: ordu_reformu = tam | ordu_reformu = mektep | rumeli_ikmal >= 45]
   `ordu o5 guc -2; ordu o5 ikmal -4; cephe teselya +16; kisi goltz tutum +6`
   → Mektepli bir kaymakam haritayla dağı geçti. Tepedekiler arkalarındaki borazanı duyunca siperi bıraktı.
   ◦ iz: Milona'yı keçi yolundan çevirdiniz.
3. **Bekleyin: redif, un ve top gelsin.**
   `ordu o5 ikmal +10; ordu o5 guc +4; cephe teselya -3; itibar -2`
   → Ordu doydu. Atina'da ise gazeteler geçidin aşılamadığını yazdı, sefirler Yıldız'a akıl vermeye geldi.
   ◦ iz: Milona önünde orduyu toparlamayı seçtiniz.
4. **Berlin'den dönenlerin cetveliyle üç kol aynı saatte yürüsün.** [koşul: berlin_subaylari = gitti | berlin_subaylari = hoca | berlin_subaylari = secme]
   `cephe teselya +14; ordu o5 guc -3; subay +3; kisi goltz tutum +5`
   → Üç kol üç ayrı yoldan çıktı, sekiz dakika arayla tepede buluştu. Paşalardan ikisi hâlâ emrin kendilerine ne zaman geleceğini soruyordu.
   ◦ iz: Milona'yı Berlin'de okuttuğunuz subayların cetveliyle geçtiniz.
? Tarihte: Milona, Velestin, Çatalca ve Dömeke'yle birlikte üç haftada aşıldı; kayıp üç bin kadardı ([[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 26|Hochwächter, p. 26]]).

### 1897-05 · Velestin'de demiryolu düğümü
`id: velestin_1897` · `tur: harekat` · `cephe: teselya` · `yer: teselya` · `iplik: girit` · `bitis: 1897-07`
`kosul: harp.yunan97 = suruyor & hat.teselya >= 2`
Yenişehir alındı; istasyonda Yunanlıların bıraktığı vagonlar duruyor. Velestin'de iki hat birleşiyor: biri Volos limanına, biri Farsala'ya. Smolenski'nin tugayı orada kazılmış, çekilen ordunun tek diri parçası. Naim Paşa'nın kolu ona iki kez çarptı, iki kez geri geldi. Ordunun unu artık Selanik'ten değil, bu istasyondan dağıtılacak; ray elinizde olursa.
💬 edhem_pasa: "Düğümü çözersek ordu trenle yer. Çözemezsek katırla."
> Kaynak: [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 121|Durgun, *Balkan Harbi'nde Ulaştırma*, p. 121]] · *Türk kaynağı* · [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 26|Hochwächter, p. 26]] · *Alman kaynağı*
1. **Bir daha hücum, Volos'la bağı kesilsin.** (tarihî)
   `ordu o5 guc -5; cephe teselya +10; ordu o5 ikmal +5`
   → Üçüncü hücumda Smolenski gemilere çekildi. İlk un treni Yenişehir'e düdük çalarak girdi.
   ◦ iz: Velestin düğümünü hücumla aldınız.
2. **Velestin'i sar, asıl kuvveti Farsala'ya yürüt.**
   `ordu o5 guc -2; ordu o5 ikmal -6; cephe teselya +13`
   → Ordu ovada hızlandı; arkada kalan tugay iki kafilenizi yaktı.
   ◦ iz: Velestin'i arkanızda bırakıp Farsala'ya yürüdünüz.
3. **Yenişehir'de dur; rayı, fırını, hastaneyi kur.**
   `rumeli_ikmal +5; ordu o5 ikmal +12; cephe teselya -4; guven rum +3`
   → Şehrin Rum fırıncıları parasını peşin aldı. Yunan ordusu da Dömeke'de siper kazacak vakti buldu.
   ◦ iz: Yenişehir'i ordunun menziline çevirdiniz.
? Tarihte: Yenişehir harp boyunca ikmal merkezi olarak iyi işledi ([[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 121|Durgun, p. 121]]).

### 1897-05 · Dömeke yokuşu
`id: domeke_1897` · `tur: harekat` · `cephe: teselya` · `yer: teselya` · `iplik: girit` · `bitis: 1897-07`
`kosul: harp.yunan97 = suruyor & hat.teselya >= 3`
Dömeke bir balkon gibi ovaya bakar. Prens Konstantin'in son ordusu orada; arkasında Lamia yolu, onun arkasında Atina. Üç tümen yokuşun altında, güneş tepede. Sefirlerin ateşkes notası yolda, belki yarın sabah gelir. Bugün akşama kadar ne alırsanız masaya onu koyacaksınız; ne kadar kaybederseniz onu da köylere yazacaksınız.
💬 osman_pasa: "Kuşat ki kaçmasın. Yalnız itersen Atina'ya kadar arkasından bakarsın."
> Kaynak: [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 26|Hochwächter, *Balkan Savaşı Günlüğü*, p. 26]] · *Alman kaynağı* · [[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 691|Mantran, *Osmanlı İmparatorluğu Tarihi*, p. 691]] · *Fransız kaynağı*
1. **Cepheden hücum; akşama tepe bizim olsun.** (tarihî)
   `ordu o5 guc -5; ordu o5 moral +8; cephe teselya +12; itibar +4`
   → Akşam ezanında Dömeke'de bayrak vardı. Yunan ordusu gece, dağınık, Lamia'ya aktı.
   ◦ iz: Dömeke'yi cepheden aldınız.
2. **Sol kanadı dağdan dolaştır, Lamia yolunu kes.** [koşul: ordu.o5.moral >= 60]
   `ordu o5 guc -3; ordu o5 ikmal -8; cephe teselya +20; iliski RU -5; iliski IN -4`
   → Ordu kapana girdi. Petersburg ile Londra aynı gün aynı cümleyi yazdı: Yeter.
   ◦ iz: Dömeke'de Yunan ordusunun çekilme yolunu kestiniz.
3. **Hücum etme; ovayı elde tut, notayı bekle.**
   `ordu o5 guc +2; cephe teselya -2; iliski IN +4; iliski FR +3; mesruiyet -4`
   → Sefirler itidalinizi övdü. Yokuşun altındaki nefer ise neden durduğunu sordu.
   ◦ iz: Dömeke önünde ateşkesi beklediniz.
? Tarihte: Harp cephede kazanıldı, masada diplomatik başarıya dönmedi ([[Osmanlı İmparatorluğu Tarihi (Robert Mantran)#p. 691|Mantran, p. 691]]).

### 1897-05 · Yanya kanadında bir köprü
`id: yanya_kanadi_1897` · `tur: harekat` · `cephe: teselya` · `yer: yanya` · `iplik: girit` · `bitis: 1897-07`
`kosul: harp.yunan97 = suruyor`
Asıl ordu Teselya'da yürürken Narda köprüsünde küçük bir harp dönüyor. Yunan kolu Yanya yolunda iki köy yaktı; Tosk beyleri kendi adamlarıyla tüfek istiyor. Yanya valisi iki tabur nizamiye diyor, Edhem Paşa bir bölük bile veremez. Beyler silahı alırsa geri vermeyebilir. Köprü düşerse Yanya'nın çarşısı bir günlük yoldur.
💬 edhem_pasa: "Orada harp kazanılmaz. Ama orada harp kaybedilir."
> Kaynak: [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 26|Hochwächter, *Balkan Savaşı Günlüğü*, p. 26]] · *Alman kaynağı*
1. **Yanya kendi kuvvetiyle dayansın.** (tarihî)
   `asayis yanya -4; cephe teselya +3`
   → Garnizon köprüyü geri aldı, köylerin dumanı bir hafta tüttü.
   ◦ iz: Yanya kanadını kendi garnizonuna bıraktınız.
2. **Arnavut beylerine tüfek ve maaş verin.**
   `guven arnavut +8; asayis yanya -6; cephe teselya +5; hazine -3`
   → Beyler Yunan kolunu dağda dağıttı. Tüfekler kulelerde kaldı.
   ◦ iz: Yanya'da Arnavut beylerine tüfek dağıttınız.
3. **Teselya'dan iki tabur ayırın.**
   `ordu o5 guc -4; asayis yanya +6; guven rum +3; cephe teselya -3`
   → Köprü tutuldu, yağma başlamadan bitti. Rum köyleri nizamiyeyi başıbozuğa tercih etti.
   ◦ iz: Yanya kanadına nizamiye taburu gönderdiniz.
? Tarihte: Yanya da üç haftalık harbin çarpışma yerlerinden biriydi ([[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 26|Hochwächter, p. 26]]).

### 1911-10 · Vahanın kıyısı
`id: kiyi_1911` · `tur: harekat` · `cephe: trablus` · `yer: trablusgarp` · `iplik: trablus` · `bitis: 1912-02`
`kosul: harp.trablus = suruyor & hat.trablus >= 2`
Caneva'nın askeri rıhtımda, zırhlıların topu altında. Şehirden iki saat ötede hurma bahçeleri başlıyor; Neşet Bey'in taburları ve Arap atlıları orada. İtalyanlar kıyı kasabalarını birer birer aldı, içeri adım atmıyor. Kuyu suyu iki yüz kişiye yeter, yanınızda iki bin kişi var. Bu gece bahçelerden sessizce girilebilir; ama gün ağarınca gemiler konuşur.
[eğer: sunusi_elcisi = hediye | silah] Kabile atlılarının başındaki adam, yıllar önce elçinizi kırk gün misafir eden şeyhin yeğeni. Elçinin adını soruyor.
💬 fethi: "Gemi topu vahanın sonuna kadar yetişir. Vahanın sonunda biz başlarız."
> Kaynak: [[Trablusgarp Savaşı ve Türk-İtalyan İlişkileri (Timothy W. Childs)#p. 99|Childs, *Trablusgarp Savaşı ve Türk-İtalyan İlişkileri*, p. 99]] · *Batılı kaynak*
1. **Gece vahadan baskın, gün doğmadan çekil.** (tarihî)
   `ordu o9 guc -2; ordu o9 moral +8; cephe trablus +8; guven arap +5`
   → İtalyan hattı bir gecede bin adım geri gitti. Sabah gemiler vahayı ve içindeki evleri dövdü.
   ◦ iz: Trablus vahasında gece baskını yaptınız.
2. **Çöle çekil, kuyuları tut, onları susuzluğa çağır.**
   `ordu o9 ikmal +6; cephe trablus -4; guven arap -3; ordu o9 guc +2`
   → İtalyanlar kıyıda siper kazdı. Harp uzadı; şehirde kalanlar size küstü.
   ◦ iz: Trablus'ta kıyıyı bırakıp kuyuları tuttunuz.
3. **Şeyhlerle ortak karargâh kur, tüfeği onlar dağıtsın.**
   `guven arap +12; ordu o9 guc +4; cephe trablus +3; hazine -4`
   `eger (sunusi_elcisi = hediye | sunusi_elcisi = silah): {cephe trablus +6; ordu o9 guc +4}`
   → Her aşiretin bayrağı ayrı, emri bir. Kâğıt parayı kabul ettiler, çünkü üstünde mühür vardı.
   ◦ iz: Trablus'ta şeyhlerle ortak karargâh kurdunuz.
? Tarihte: Kıyı kasabaları 21 Ekim'e kadar donanma ateşi altında düştü; iç bölge direndi ([[Trablusgarp Savaşı ve Türk-İtalyan İlişkileri (Timothy W. Childs)#p. 99|Childs, p. 99]]).

### 1912-03 · Derne'nin sırtı
`id: derne_1912` · `tur: harekat` · `cephe: trablus` · `yer: trablusgarp` · `iplik: trablus` · `bitis: 1912-09`
`kosul: harp.trablus = suruyor`
Derne'nin arkasındaki yaylada Enver Bey'in çadırı var; önünde bedevi çocuklarına talim ettirilen bir meydan. Mustafa Kemal Bey haritayı fenerin dibinde, geceleri okuyor. İtalyanlar kasabayı tahkim etti, su yolunu da tuttu. Enver bütün aşiretlerle bir gün hücum etmek istiyor. Mustafa Kemal ise küçük kollarla her gece başka bir sipere vurmayı, suyu kesmeyi öneriyor.
[eğer: derne_yolu = para] Çölden altın geliyor. Mukavva para kalktı; kabileler artık mührü değil, sesini dinliyor.
[eğer: derne_yolu = hekim] Yolladığınız on hekim çadırın yanına hastane kurdu. Bedevi, İtalyan yaralısını da getirip kapıya bırakıyor.
💬 enver: "Bir büyük gün lazım. Bu insanlar bayram gibi bir gün görmeli."
💬 mustafa_kemal: "Bayramdan sonra tabur sayısı kalmıyor, efendim."
> Kaynak: [[Enver (Murat Bardakçı)#p. 113|Bardakçı, *Enver*, p. 113]] · *Türk kaynağı* · [[Enver (Murat Bardakçı)#p. 115|Bardakçı, p. 115]] · *Türk kaynağı* · [[Zabit ve Kumandan ile Hasbihal (Mustafa Kemal)#p. 41|Mustafa Kemal, *Zabit ve Kumandan ile Hasbihal*, p. 41]] · *Türk kaynağı*
1. **Emir Enver'in: talim, para, büyük hücum.** (tarihî)
   `ordu o9 guc -3; ordu o9 moral +8; cephe trablus +5; kisi enver tutum +8; kisi mustafa_kemal tutum -5`
   `eger (derne_yolu = para): {ordu o9 guc +4; cephe trablus +4}; eger (derne_yolu = hekim): {ordu o9 moral +6; cephe trablus +3}`
   → Hücum siperlerin önünde durdu, ama aşiretler dağılmadı. İki kumandan akşam ayrı çadırlarda yedi.
   ◦ iz: Derne'de sözü Enver'e verdiniz.
2. **Mustafa Kemal'in planı: su yolu ve gece kolları.**
   `ordu o9 ikmal +6; cephe trablus +9; kisi mustafa_kemal tutum +12; kisi enver tutum -8`
   `eger (derne_yolu = para): {ordu o9 guc +4; cephe trablus +4}; eger (derne_yolu = hekim): {ordu o9 moral +6; cephe trablus +3}`
   → İtalyanlar suyu gemiden içmeye başladı. Harita, altındaki imzayla Harbiye'ye gitti.
   ◦ iz: Derne'de Mustafa Kemal'in planını seçtiniz.
3. **İkisini de geri çağırın; Rumeli kurmaysız kalmasın.**
   `ordu o9 moral -10; cephe trablus -8; ordu o2 moral +5; ordu o5 moral +4; kisi enver tutum -10; guven arap -5`
   → Vapur İskenderiye'den kalktı. Yaylada bedeviler talim meydanını topladı.
   ◦ iz: Derne'deki kurmayları Rumeli'ye çağırdınız.
? Tarihte: Enver cephenin kumandanıydı, Mustafa Kemal onun emrinde görev yaptı; aralarındaki tatsızlık o günlerden kaldı ([[Enver (Murat Bardakçı)#p. 115|Bardakçı, p. 115]]).

### 1912-10 · Lüleburgaz'da dördüncü gün
`id: luleburgaz_1912` · `tur: harekat` · `cephe: trakya` · `yer: edirne` · `iplik: rumeli` · `bitis: 1913-01`
`kosul: harp.balkan = suruyor & hat.trakya >= 1 & hat.trakya <= 3`
Kırk kilometrelik cephede dört gündür top sesi. Sağda Mahmud Muhtar Paşa'nın kolordusu Pınarhisar'da yerinde duruyor, hatta ilerledi. Solda ve ortada iki gündür ekmek yok; istasyonda erzak dolu vagon bekliyor, indirecek emir yok. Topçu son sandığı açtı. Abdullah Paşa'nın karargâhı bir köy evi, telgrafı çalışmıyor. Bulgar da yorgun, o da bilmiyor kimin önce kalkacağını.
[eğer: rampa_isi = rampa] İstasyonda rampa var. Dolu vagonu indirmek için emir değil, on nefer yeter.
💬 mahmud_muhtar: "Ben buradayım. Solumda kimse kaldı mı, onu söyleyin."
💬 abdullah_pasa: "Orduya kumanda etmiyorum, seyrediyorum."
> Kaynak: [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 27|Hochwächter, *Balkan Savaşı Günlüğü*, p. 27]] · *Alman kaynağı* · [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 123|Durgun, *Balkan Harbi'nde Ulaştırma*, p. 123]] · *Türk kaynağı*
1. **Bütün hat Çatalca'ya çekilsin.** (tarihî)
   `cephe trakya -16; ordu o2 guc -8; ordu o2 moral -10`
   `eger (rampa_isi = rampa): {ordu o2 ikmal +8; cephe trakya +5}`
   → Sağ kanat neden çekildiğini anlamadan yürüdü. Yolda bırakılan toplar yağmurda sayılamadı.
   ◦ iz: Lüleburgaz'dan Çatalca'ya çekildiniz.
2. **Sağ kanat yürüsün: bütün ihtiyat Mahmud Muhtar'a.** [koşul: ordu.o2.guc >= 35]
   `cephe trakya +12; ordu o2 guc -9; kisi mahmud_muhtar tutum +10`
   → Bulgar solu iki köy geri gitti. O gece ilk kez onların muhacir arabaları göründü.
   ◦ iz: Lüleburgaz'da ihtiyatı sağ kanada yığdınız.
3. **Önce vagonları boşaltın: ekmek ve fişek bugün hatta.** [koşul: rumeli_ikmal >= 40]
   `ordu o2 ikmal +12; ordu o2 moral +6; cephe trakya +4; rumeli_ikmal -4`
   `eger (rampa_isi = rampa): {ordu o2 ikmal +8; cephe trakya +5}`
   → Bir istasyon şefi, üç yüz kağnı, bir gece. Beşinci sabah siperlerde sıcak çorba vardı.
   ◦ iz: Lüleburgaz'da orduyu dördüncü gün doyurdunuz.
? Tarihte: Sağ kanat dört gün çarpıştı, merkez ve sol açlık ve cephanesizlikle çözüldü; Bulgarlar takip edemedi ([[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 27|Hochwächter, p. 27]]).

### 1912-12 · Yanya'da kar, İşkodra'da göl
`id: iki_kale_1912` · `tur: harekat` · `cephe: arnavutluk` · `yer: yanya` · `iplik: rumeli` · `bitis: 1913-03`
`kosul: harp.balkan = suruyor & hat.arnavutluk >= 1`
Batıda iki kale kaldı. Yanya'da Esad Paşa'nın, İşkodra'da Hasan Rıza Paşa'nın bayrağı. Aralarında dağ, kar ve bağımsızlık ilan etmiş bir Arnavutluk var. İkisinin de telgrafı aynı: un yirmi gün. İki kalenin birden doyması mümkün değil; tek yol Avlonya'dan gelen katırlar. Avusturya vapuru para isterse İşkodra gölüne çuval bırakabilir.
💬 esat: "Yanya kendini satmaz, ama açlığa kiralanır."
> Kaynak: [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 7|Hochwächter, *Balkan Savaşı Günlüğü*, p. 7]] · *Alman kaynağı* · [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 8|Hochwächter, p. 8]] · *Alman kaynağı*
1. **Herkes elindekiyle dayansın.** (tarihî)
   `ordu o7 guc -4; ordu o7 moral +4; cephe arnavutluk -4; itibar +3`
   → Avrupa gazeteleri iki kalenin adını saygıyla yazdı. İçeride at eti tartıyla dağıtılıyor.
   ◦ iz: Yanya ile İşkodra'yı kendi ambarlarına bıraktınız.
2. **Katırlar Yanya'ya; Esad Paşa'nın topçusu yaşasın.**
   `ordu o7 ikmal +8; cephe arnavutluk +7; kisi esat tutum +10; hazine -3; asayis iskodra -8`
   → Yanya bir ay daha kazandı. İşkodra'dan gelen son telgraf kısaydı.
   ◦ iz: Son katırları Yanya'ya gönderdiniz.
3. **Viyana'ya para ver, göl yoluyla İşkodra'yı besle.**
   `hazine -7; iliski AV +5; iliski SR -5; ordu o7 ikmal +5; cephe arnavutluk +5; guven arnavut +5`
   → Çuvallar gece indi. Karadağ topçusu sabah boş göle ateş etti.
   ◦ iz: İşkodra'yı Avusturya vapuruyla beslediniz.
? Tarihte: Edirne, Yanya ve İşkodra savunmaları o kışın tek tesellisiydi; Yanya martta düştü ([[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 7|Hochwächter, p. 7]]).

### 1914-11 · Köprüköy'de ilk hafta
`id: koprukoy_1914` · `tur: harekat` · `cephe: kafkas` · `yer: erzurum` · `iplik: dogu` · `bitis: 1915-03`
`kosul: harp.buyuk = suruyor & hat.kafkas >= 2`
Rus süvarisi hududu geçti, Köprüköy'de durduruldu. On birinci Kolordu iki gün vuruştu; akşam düşman çekildi, asker onun mevziine girdi ve orada kuru ekmek ile ateş buldu. Hasan İzzet Paşa kışın bu yolun beslemeyeceğini söylüyor. İstanbul'da harita başında oturanlar ilerleyen oku uzatıyor. Gece sıfırın altında on beş, kaput iki nefere bir.
💬 hasan_izzet: "Düşman bir köy geri gitti. Bizim fırın hâlâ Hasankale'de."
💬 hafiz_hakki: "Kaçırmayalım. Çekilen ordu bir daha bu kadar yakın olmaz."
> Kaynak: [[Hafız Hakkı Paşa'nın Sarıkamış Günlüğü (Hafız Hakkı Paşa)#p. 53|Hafız Hakkı Paşa, *Sarıkamış Günlüğü*, p. 53]] · *Türk kaynağı* · [[Hafız Hakkı Paşa'nın Sarıkamış Günlüğü (Hafız Hakkı Paşa)#p. 55|Hafız Hakkı Paşa, p. 55]] · *Türk kaynağı*
1. **Mevzii al ve orada dur.** (tarihî)
   `cephe kafkas +5; ordu o3 guc -3; ordu o3 moral +4; kisi hasan_izzet tutum +3`
   → Hat bir köy ileri gitti. İstanbul'dan gelen telgraf kutlamıyor, neden durulduğunu soruyordu.
   ◦ iz: Köprüköy'de Rus mevziini alıp durdunuz.
2. **Hasankale'ye dön; kar kapanmadan ambar ve kaput.**
   `cephe kafkas -4; ordu o3 ikmal +12; ordu o3 moral -2; kisi enver tutum -6; dogu_ikmal +3`
   → Ordu ilk kez sıcak yemek gördü. Enver Paşa haritadaki oku kendisi çizmeye karar verdi.
   ◦ iz: Köprüköy'den dönüp orduyu kışa hazırladınız.
3. **Kovala, Horasan'a kadar.**
   `cephe kafkas +12; ordu o3 guc -7; ordu o3 ikmal -12; kisi hafiz_hakki tutum +6`
   → Süvari Aras'a vardı. Arkadan gelen piyadenin yarısı çarıksız.
   ◦ iz: Köprüköy'den sonra Rus'u Horasan'a kovaladınız.
? Tarihte: Ordu Rusları durdurdu ama takip etmedi; bir ay sonra kumanda değişti ve çevirme harekâtı başladı ([[Hafız Hakkı Paşa'nın Sarıkamış Günlüğü (Hafız Hakkı Paşa)#p. 53|Hafız Hakkı Paşa, p. 53]]).

### 1914-12 · Dağa vuran iki tümen
`id: allahuekber_1914` · `tur: zorunlu` · `yer: erzurum` · `iplik: dogu`
`kosul: harp.buyuk = suruyor & sarikamis = yok & (sec.sarikamis_karar = 1 | sec.sarikamis_karar = 4)`
Onuncu Kolordu yolunu şaşırdı ya da büyüttü; kimse emin değil. Önünde Allahüekber Dağları, arkasında bir günlük ekmek. Ağırlıklar İd'de kaldı. Dağın öte yanında demiryolu var, Rus'un ambarı da orada. Kılavuz köylü, bu havada koyunu bile çıkarmadığını söylüyor. Bir gece yürünürse şafakta istasyon görünür; yürüyecek adam kalırsa.
[eğer: kaput_sayimi = dikim] Erzurum'un kaputları bu kolorduda. Yürüyüş ağır, sırtlar terli; yine de kimse paltosunu yolda bırakmadı.
💬 hafiz_hakki: "Dağın arkasında ekmek var. Ordu ekmeğe yürür."
> Kaynak: [[Hafız Hakkı Paşa'nın Sarıkamış Günlüğü (Hafız Hakkı Paşa)#p. 20|Hafız Hakkı Paşa, *Sarıkamış Günlüğü*, p. 20]] · *Türk kaynağı* · [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 66|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 66]] · *Alman kaynağı*
1. **Yürüsünler; şafakta istasyonda olsunlar.** (tarihî)
   `ordu o3 guc -4; ordu o3 moral -4; ordu o3 ikmal -3; cephe kafkas +4; nufus turk -10 @dogu olum`
   `eger (kaput_sayimi = dikim): {ordu o3 guc +6; ordu o3 moral +4}`
   → Sabah sırtta oturmuş bölükler vardı. Tüfekleri çatılı, yüzleri doğuya dönük, kimse kalkmadı.
   ◦ iz: İki tümeni kışın Allahüekber Dağları'ndan geçirdiniz.
2. **Vadi yolundan dolaşsınlar, iki gün geç kalsınlar.**
   `ordu o3 guc -5; ordu o3 ikmal -4; cephe kafkas -4; kisi hafiz_hakki tutum -4`
   `eger (kaput_sayimi = dikim): {ordu o3 guc +6; ordu o3 moral +4}`
   → Rus trenleri takviyeyi indirdi. Ama akşam yoklamasında herkes adına cevap verdi.
   ◦ iz: Tümenleri Allahüekber'den değil vadiden yürüttünüz.
3. **Dursunlar: köylere dağılıp ateş yaksınlar.**
   `ordu o3 guc -3; ordu o3 moral +5; cephe kafkas -8; kisi enver tutum -10`
   `eger (kaput_sayimi = dikim): {ordu o3 guc +6; ordu o3 moral +4}`
   → Harekât orada bitti. Enver Paşa telgrafı iki kez okudu, sonra atını istedi.
   ◦ iz: Allahüekber'in eteğinde yürüyüşü durdurdunuz.
? Tarihte: İki tümen dağda kırıldı; harekâttan dönenlerin sayısı üstünde kaynaklar ayrılır ([[Türkiye'de Beş Yıl (Liman von Sanders)#p. 66|Liman von Sanders, p. 66]]).

### 1915-01 · Kanal'a on dört gece
`id: kanal_gecesi_1915` · `tur: harekat` · `cephe: filistin` · `yer: kudus` · `iplik: arap` · `bitis: 1915-03`
`kosul: harp.buyuk = suruyor & hat.filistin >= 3`
Birüssebi'de develer yükleniyor: tombaz, su fıçısı, hurma. Kanal'a üç yüz kilometre kum var, yalnız gece yürünecek. Albay Kress her durağın suyunu litreyle hesaplamış. Cemal Paşa neferle beraber yaya yürüyor, bir marş söyletiyor. Karşı kıyıda gemi projektörleri dönüyor. Tombazlar suya inmeden görülürse bu kadar yol bir gösteriş için yürünmüş olacak.
💬 kress: "Su yeter. Sükût yeterse, geçeriz."
💬 cemal: "Mısır bizi beklemiyorsa bile İngiliz beklesin."
> Kaynak: [[Cemal Paşa Hatıralar (Cemal Paşa)#p. 193|Cemal Paşa, *Hatıralar*, p. 193]] · *Türk kaynağı* · [[Cemal Paşa Hatıralar (Cemal Paşa)#p. 182|Cemal Paşa, p. 182]] · *Türk kaynağı*
1. **Üç koldan yürüyün, tombazları gece indirin.** (tarihî)
   `ordu o4 guc -5; ordu o4 ikmal -8; cephe filistin +6; kisi cemal tutum +4`
   → Üç tombaz karşıya vardı, içindekiler sabaha esirdi. Ordu yine de düzenle çölü geri geçti.
   ◦ iz: Kanal'a tombazla asker indirdiniz.
2. **Hücum yok: kıyıdan top ve mayın, Kanal trafiği dursun.**
   `ordu o4 guc -2; ordu o4 ikmal -5; cephe filistin +4; iliski IN -4; iliski AL +3`
   → İki vapur on gün Kanal'da bekledi. Londra çöl için yeni tümenler ayırdı.
   ◦ iz: Kanal'ı geçmeyip trafiğini topla kestiniz.
3. **Bu kış ray ve kuyu; sefer gelecek yıla.**
   `guney_ikmal +8; ordu o4 ikmal +10; cephe filistin -3; iliski AL -6; kisi kress tutum -6`
   → Meissner Paşa'nın rayları çöle girdi. Berlin, kumda ray değil duman istediğini yazdı.
   ◦ iz: Kanal seferi yerine çöle ray döşediniz.
? Tarihte: Kuvvet şubat başında Kanal'a vardı, birkaç tombaz geçti; Kress başarısızlıktan yıkıldı ([[Cemal Paşa Hatıralar (Cemal Paşa)#p. 193|Cemal Paşa, p. 193]]).

### 1915-03 · Karanlık Liman'a yirmi altı mayın
`id: karanlik_liman_1915` · `tur: harekat` · `cephe: canakkale` · `yer: istanbul` · `iplik: bogaz` · `bitis: 1915-04`
`kosul: (harp.buyuk = suruyor | harp.tarafsiz = suruyor) & hat.canakkale >= 3`
Filo her sabah aynı koyda dönüyor: Karanlık Liman. Tabyaların uzun menzilli mermisi sayılı; dış kaleler sustu. Müstahkem Mevki'nin elinde son mayınlar ve eski bir gemi var: Nusret. Gece, projektörlerin arasından geçip mayını kıyıya paralel dökebilir. Alman topçular mayın yerine cephaneyi saklamayı öğütlüyor. Yarın ya da öbür gün büyük hücum gelecek; denizden gelen telsiz artık şifresiz.
[eğer: bogaz_mayin = gizli] Gizlice döktürdüğünüz hat haritada yok; fırtınadan sonra çoğu yerinde. Bu gece dökülecekler Karadeniz'den toplanmış Rus mayınları. Kaptan bizimkilere çarpmamak için kıyıdan sayarak gidecek.
💬 liman: "Filo geçse bile kıyıyı tutmadan kalamaz. Ama geçmesin."
> Kaynak: [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 87|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 87]] · *Alman kaynağı* · [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 88|Liman von Sanders, p. 88]] · *Alman kaynağı*
1. **Nusret bu gece çıksın.** (tarihî)
   `cephe canakkale +12; ordu o1 moral +6; donanma -1`
   `eger (bogaz_mayin = gizli): {cephe canakkale +8}; eger (bogaz_mayin = ilan): {cephe canakkale +3}`
   → Gemi sabaha karşı ışıksız döndü. Süvarisi rapor yazdı, sonra kalbini tuttu.
   ◦ iz: Karanlık Liman'a mayın döktürdünüz.
2. **Mayını asıl hatta sakla, obüsleri gece yer değiştir.**
   `cephe canakkale +7; ordu o1 ikmal +5`
   `eger (bogaz_mayin = gizli): {cephe canakkale +8}; eger (bogaz_mayin = ilan): {cephe canakkale +3}`
   → Filo her sabah boş mevzileri dövdü. Her öğleden sonra ateş başka bir dereden geldi.
   ◦ iz: Çanakkale'de obüsleri her gece gezdirdiniz.
3. **Kıyı bataryalarını Bolayır'a çek, asıl hücum karadan gelir.**
   `cephe canakkale -8; ordu o1 guc +3; ordu o1 ikmal +4; asayis istanbul -5`
   → Bolayır'da hendekler derinleşti. Payitahtta zenginler Eskişehir treni için sıraya girdi.
   ◦ iz: Çanakkale kıyısını zayıflatıp Bolayır'ı tahkim ettiniz.
? Tarihte: 18 Mart'ta üç büyük gemi mayın ve ateşle battı, filo döndü ([[Türkiye'de Beş Yıl (Liman von Sanders)#p. 88|Liman von Sanders, p. 88]]).

### 1915-04 · Emirsiz yürüyen alay
`id: ariburnu_1915` · `tur: harekat` · `cephe: canakkale` · `yer: istanbul` · `iplik: bogaz` · `bitis: 1915-06`
`kosul: harp.buyuk = suruyor & hat.canakkale >= 2 & kisi.mustafa_kemal != oldu`
25 Nisan şafağı. Kabatepe'nin kuzeyinde, kimsenin çıkarma beklemediği yalıyarlarda Anzaklar tırmanıyor. Kıyıyı bir bölük tutuyordu, fişeği bitti. Liman Paşa Bolayır'da, asıl çıkarmanın orada olacağını düşünüyor. On dokuzuncu Tümen'in kumandanı Yarbay Mustafa Kemal ihtiyatta; Conkbayırı'na bakıyor ve emir beklemenin kaç dakika süreceğini hesaplıyor. Elli Yedinci Alay'ın matarası dolu, talime çıkmak üzereydi.
💬 mustafa_kemal: "Tepe onların olursa yarımada onlarındır. Yürüyorum, emri sonra yazarsınız."
> Kaynak: [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 99|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 99]] · *Alman kaynağı* · [[Çanakkale'yi Almanlar mı Kazandı (Video transcript)#loc. 12|*Çanakkale'yi Almanlar mı Kazandı*, loc. 12]] · *Türk kaynağı, ikincil*
1. **Yürüsün; alay hemen Conkbayırı'na.** (tarihî)
   `cephe canakkale +14; ordu o1 guc -6; kisi mustafa_kemal tutum +10; ordu o1 moral +8`
   → Alay tepeye düşmandan birkaç dakika önce vardı. Akşam defterde o alaydan çok az isim kaldı.
   ◦ iz: Arıburnu'nda Mustafa Kemal'in emirsiz yürüyüşünü onayladınız.
2. **Beklesin; önce asıl çıkarma yeri anlaşılsın.**
   `cephe canakkale -12; ordu o1 guc -2; kisi mustafa_kemal tutum -12; kisi liman tutum +4`
   → Öğlene doğru anlaşıldı. O saatte tepedeki siperleri artık onlar kazıyordu.
   ◦ iz: Arıburnu'nda ihtiyatı öğlene kadar beklettiniz.
3. **Bütün ihtiyatı ona ver, Bolayır boş kalsın.** [koşul: ordu.o1.guc >= 30]
   `cephe canakkale +20; ordu o1 guc -10; kisi mustafa_kemal tutum +15; kisi liman tutum -10`
   → Kıyı şeridi bir hafta içinde el kadar kaldı. Liman Paşa istifa mektubunu yazdı, göndermedi.
   ◦ iz: Arıburnu'nda bütün ihtiyatı Mustafa Kemal'e verdiniz.
? Tarihte: 19. Tümen Arıburnu'ndan ilerleyenleri geri attı ama sahildeki tepeler düşmanda kaldı ([[Türkiye'de Beş Yıl (Liman von Sanders)#p. 102|Liman von Sanders, p. 102]]).

### 1915-11 · Selman-ı Pak'ın kemeri
`id: selmanipak_1915` · `tur: harekat` · `cephe: irak` · `yer: bagdat` · `iplik: arap` · `bitis: 1916-02`
`kosul: harp.buyuk = suruyor & hat.irak <= 4 & tutan.bagdat = OS`
Townshend Dicle boyunca Bağdat'a yürüyor. Arkasında tek nehir yolu, önünde Kisra'nın kemeri ve Nureddin Bey'in kazdırdığı siperler. İki gün önce Anadolu'dan yeni bir tümen indi, ayakları yara. Bağdat'ta memurlar evrakı sandıklıyor, çarşıda sterlin soruluyor. Birinci hat düşebilir; ikinci hat hazır. Soru, ikinci hattan sonra kaçılıp kaçılmayacağı.
💬 nureddin: "Birinci siperi onlara bırakırım. İkincide, nehirden uzakta, susuz konuşuruz."
> Kaynak: [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 154|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 154]] · *Alman kaynağı* · [[Osmanlı Piyadesi 1914-1918 (David Nicolle)#p. 10|Nicolle, *Osmanlı Piyadesi*, p. 10]] · *İngiliz kaynağı*
1. **İkinci hatta karşıla, sonra peşine düş.** (tarihî)
   `ordu o6 guc -6; ordu o6 moral +10; cephe irak +16; kisi nureddin tutum +6`
   → Townshend yaralılarını gemilere doldurup döndü. Yol boyunca bıraktığı çadırları bedeviler topladı.
   ◦ iz: Selman-ı Pak'ta Townshend'i ikinci hatta durdurdunuz.
2. **Bağdat'ı boşalt, orduyu Samarra'da topla.**
   `cephe irak -14; ordu o6 guc +4; ordu o6 ikmal +8; mesruiyet -5; asayis bagdat -10`
   → Şehir yağmalanmadan verildi. Ordu bütün, ama halifelerin şehri artık arkanızda.
   ◦ iz: Bağdat'ı Selman-ı Pak'ta savunmadan boşalttınız.
3. **Aşiretlere altın: nehir yolunu onlar kessin.** [koşul: guven.arap >= 45]
   `ordu o6 guc -3; cephe irak +20; guven arap +4; hazine -5`
   → Mavnalar kuma oturdu. Townshend'in ordusunun yarısı Kut'a bile varamadı.
   ◦ iz: Dicle'yi aşiretlerle birlikte kestiniz.
? Tarihte: İngiliz kolu 22 Kasım'da Ktesiphon'da başarısız oldu ve Kut'a çekildi ([[Türkiye'de Beş Yıl (Liman von Sanders)#p. 154|Liman von Sanders, p. 154]]).

### 1916-01 · Kut'a gelen yardım kolu
`id: fellahiye_1916` · `tur: harekat` · `cephe: irak` · `yer: bagdat` · `iplik: arap` · `bitis: 1916-04`
`kosul: harp.buyuk = suruyor & hat.irak >= 2 & hat.irak <= 4`
İçeride Townshend, dışarıda onu kurtarmaya gelen Aylmer. Siz ikisinin arasında, sırtını sırtına vermiş iki siper hattısınız. Dicle taşıyor, siperlere su giriyor. Halil Bey top sesinin iki yandan geldiği bir çadırda oturuyor. Kut'ta at eti yendiği haberi geldi; içeridekiler aç, dışarıdakiler inatçı. Bir hafta daha tutarsanız kapı kendiliğinden açılır.
💬 halil_kut: "İki taraftan da ateş altındayız. Demek ki tam ortadayız."
> Kaynak: [[Osmanlı Piyadesi 1914-1918 (David Nicolle)#p. 10|Nicolle, *Osmanlı Piyadesi*, p. 10]] · *İngiliz kaynağı* · [[Kısa Türkiye Tarihi (Sina Akşin)#loc. 78|Akşin, *Kısa Türkiye Tarihi*, loc. 78]] · *Türk kaynağı*
1. **Dışarıya karşı dur, içeriyi aç bırak.** (tarihî)
   `ordu o6 guc -6; cephe irak +12; ordu o6 moral +6; kisi halil_kut tutum +6`
   → Yardım kolu bataklıkta dört kez kırıldı. İçeriden beyaz bayrakla bir subay çıktı.
   ◦ iz: Kut önünde yardım kolunu durdurdunuz.
2. **Önce içeriyi bitir: Kut'a genel hücum.**
   `ordu o6 guc -12; cephe irak +8; ordu o6 moral -6`
   → Tuğla fırınının önünde üç tabur eridi. Kapı açılmadı, dışarıdakiler bir siper yaklaştı.
   ◦ iz: Kut'a kuşatmanın ortasında hücum ettiniz.
3. **Hastaları değiş, sivilleri çıkar, sonra kapat.**
   `itibar +6; iliski IN +5; ordu o6 ikmal +4; cephe irak +5; guven arap +3`
   → İki günlük ateşkeste nehirden sedyeler geçti. Sonra iki taraf saatini kurup siperine döndü.
   ◦ iz: Kut'ta hastaları ve sivilleri çıkardınız.
? Tarihte: İngilizler ocaktan nisana kadar kuşatmayı yaramadı; Kut 29 Nisan 1916'da teslim oldu ([[Osmanlı Piyadesi 1914-1918 (David Nicolle)#p. 10|Nicolle, p. 10]]).

### 1916-02 · Erzurum'un donmuş tabyaları
`id: erzurum_1916` · `tur: harekat` · `cephe: kafkas` · `yer: erzurum` · `iplik: dogu` · `bitis: 1916-05`
`kosul: (harp.buyuk = suruyor | harp.tarafsiz = suruyor) & hat.kafkas >= 1 & hat.kafkas <= 3 & tutan.erzurum = OS`
Yudeniç kışın ortasında, kimsenin ordu yürütmediği dağdan geliyor. Merkez çöktü; taburlar tabyalara sığındı, topların kundağı buz. Kumandan İstanbul'da izinli, vekili Abdülkerim Paşa telgraf başında. Şehirde yirmi bin acemi, hastanelerde bir o kadar hasta var. Tabyaların arası boş; iki yanını tutacak nefer yok. Kale tutulursa ordu içinde kalabilir, bırakılırsa altmış kilometre açıkta yürünecek.
💬 vehip: "Tabya duvardır, ordu değil. Orduyu duvarın içine gömmeyin."
> Kaynak: [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 176|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 176]] · *Alman kaynağı* · [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 177|Liman von Sanders, p. 177]] · *Alman kaynağı*
1. **Tabyalarda dayan, düşünce çekil; haberi sakla.** (tarihî)
   `cephe kafkas -14; ordu o3 guc -9; ordu o3 moral -8; mesruiyet -3`
   → Beş gün sürdü. Resmî tebliğ şehrin adını yazmadı; İstanbul haberi Rus gazetesinden okudu.
   ◦ iz: Erzurum'un kaybını tebliğde gizlediniz.
2. **Şehri şimdi boşalt: hasta, halk ve top önce çıksın.**
   `cephe kafkas -10; ordu o3 guc -3; ordu o3 ikmal -4; guven turk +4; nufus turk -20 @erzurum goc`
   → Kızaklar üç gün batıya aktı. Ruslar boş koğuşlarla sıcak sobalar buldu.
   ◦ iz: Erzurum'u hastaları ve halkıyla boşalttınız.
3. **Geri hattaki tümenleri dağdan yandan vurdur.** [koşul: ordu.o3.guc >= 40 & ordu.o3.ikmal >= 45]
   `cephe kafkas +14; ordu o3 guc -8; ordu o3 moral +10; kisi vehip tutum +6`
   → Yudeniç'in sol kolu karda kesildi. Tabyalar o kış düşmedi; şehir ilk kez şubatta davul çaldı.
   ◦ iz: Erzurum önünde Yudeniç'e yandan vurdunuz.
4. **Hastaneden kalkanları tabyaların arasına dizin.** [koşul: bit_ocagi = ocak | erzurum_hastanesi = asker]
   `cephe kafkas +8; ordu o3 guc -5; ordu o3 moral +4; asayis erzurum +3`
   → Ateşi düşmüş üç bin nefer boş aralıklara girdi. Kurduğunuz koğuşlar olmasa bu üç bin kişi mezarlıkta olacaktı. Hat dört gün daha dayandı.
   ◦ iz: Erzurum tabyalarının arasını hastaneden kalkan askerle doldurdunuz.
? Tarihte: Erzurum şubatta düştü; Karargâh kaybı öyle gizledi ki resmî tebliğde bile yer almadı ([[Türkiye'de Beş Yıl (Liman von Sanders)#p. 177|Liman von Sanders, p. 177]]).

### 1916-08 · Muş ovasına inen kolordu
`id: mus_1916` · `tur: harekat` · `cephe: kafkas` · `yer: bitlis` · `iplik: dogu` · `bitis: 1916-11`
`kosul: harp.buyuk = suruyor & hat.kafkas <= 3 & kisi.mustafa_kemal != oldu`
Çanakkale'den gelen kolordunun kumandanı artık paşa: Mustafa Kemal. Silvan'da karargâhı bir taş ev. Karşısında Rus'un uzayan hattı; Bitlis ve Muş'ta küçük garnizonlar. İkinci Ordu aylardır yolda, topu Haydarpaşa'dan gelecek. Yayladaki köyler boş: kimi Rus'tan kaçmış, kimi bir yıl önce sürülmüş. Kar ekimde iner. Şimdi inilirse ova alınabilir, ama kışın kim besleyecek?
💬 mustafa_kemal: "Ovayı alırım. Bana ovada kimin oturacağını da söyleyin."
> Kaynak: [[Atatürk Hakkında Hatıralar ve Belgeler (Afet İnan)#p. 30|Afet İnan, *Atatürk Hakkında Hatıralar ve Belgeler*, p. 30]] · *Türk kaynağı*
1. **İnsin: Bitlis ve Muş geri alınsın.** (tarihî)
   `cephe kafkas +10; ordu o3 guc -5; ordu o3 moral +10; kisi mustafa_kemal tutum +8`
   → Ağustosun ilk haftasında iki şehirde bayrak vardı. Haberi İstanbul gazeteleri küçük puntoyla verdi.
   ◦ iz: Muş ve Bitlis'i Mustafa Kemal'e geri aldırdınız.
2. **Beklesin, bütün ordu toplanınca birlikte.**
   `cephe kafkas +4; ordu o3 ikmal +8; kisi mustafa_kemal tutum -8`
   → Ordu eylülde toplandı, ekimde kar indi. Toplanan ordu kışladı.
   ◦ iz: Muş ovasına bütün orduyu beklettiniz.
3. **Önce yol, fırın, dönenlere tohum; sonra ova.**
   `dogu_ikmal +6; asayis bitlis +6; cephe kafkas +3; hazine -5; guven kurt +5; guven ermeni +2`
   → Bir mevsim geç alındı, ama kışın terk edilmedi. Boş köylerden üçünde baca tüttü.
   ◦ iz: Muş'a ordudan önce yol ve tohum gönderdiniz.
? Tarihte: Muş ile Bitlis 6-7 Ağustos 1916'da geri alındı ([[Atatürk Hakkında Hatıralar ve Belgeler (Afet İnan)#p. 30|Afet İnan, p. 30]]).

### 1917-03 · Gazze'nin kaktüs çitleri
`id: gazze_1917` · `tur: harekat` · `cephe: filistin` · `yer: kudus` · `iplik: arap` · `bitis: 1917-06`
`kosul: harp.buyuk = suruyor & hat.filistin >= 2 & hat.filistin <= 4`
Sisle geldiler. Anzak süvarisi şehri doğudan dolaştı, suya vardı; Gazze'nin kaktüs çitleri arasında Tiller Bey'in bir avuç taburu kaldı. Cemal Paşa hattı bırakmamaya kararlı: geride ihtiyat var, yerini kimse bilmiyor. Kress karşı taarruz istiyor. İngiliz kumandanı ise atlarını sulayacak kuyu arıyor; akşama bulamazsa dönecek.
💬 cemal: "Çölle ekilmiş toprağın sınırı burasıdır. Bir adım geride Kudüs başlar."
💬 kress: "Yorgunlar. Bir kere vurursak Ariş'e kadar dönerler."
> Kaynak: [[Cemal Paşa Hatıralar (Cemal Paşa)#p. 213|Cemal Paşa, *Hatıralar*, p. 213]] · *Türk kaynağı* · [[Cemal Paşa Hatıralar (Cemal Paşa)#p. 214|Cemal Paşa, p. 214]] · *Türk kaynağı*
1. **Hattı bırakma, ihtiyatı sakla.** (tarihî)
   `ordu o4 guc -4; ordu o4 moral +10; cephe filistin +10; kisi cemal tutum +5`
   → Akşam süvari kuyudan döndü, kazandığı sırtı bıraktı. Sekiz ay o çitlerin önünde bekleyecekler.
   ◦ iz: Gazze'de hattı bırakmadınız.
2. **Kress'in karşı taarruzu.**
   `eger (ordu.o4.guc >= 55 & guney_ikmal >= 40): cephe filistin +24; ordu o4 guc -8; kisi kress tutum +8`
   `eger (ordu.o4.guc < 55 | guney_ikmal < 40): cephe filistin -8; ordu o4 guc -15; ordu o4 moral -6`
   → Taburlar siperden çıktı. Bundan sonrasını iki yıl önce döşenen ray ve kazılan kuyu tayin etti.
   ◦ iz: Gazze'de siperden çıkıp karşı taarruza geçtiniz.
3. **Hattı doğuya, Birüssebi'nin kuyularına kadar uzat.**
   `ordu o4 guc -3; ordu o4 ikmal -6; cephe filistin +6; guney_ikmal +4`
   → Otuz kilometre hendek kazıldı. Her kilometreye daha az nefer düşüyor, ama arkadan dolaşılacak kapı kalmadı.
   ◦ iz: Gazze hattını Birüssebi'ye uzattınız.
? Tarihte: Gazze savunması İngilizleri marttan kasıma kadar o hatta durdurdu ([[Cemal Paşa Hatıralar (Cemal Paşa)#p. 213|Cemal Paşa, p. 213]]).

### 1917-10 · Birüssebi'nin kuyuları
`id: birussebi_1917` · `tur: harekat` · `cephe: filistin` · `yer: kudus` · `iplik: arap` · `bitis: 1918-01`
`kosul: harp.buyuk = suruyor & hat.filistin >= 2`
Allenby yeni geldi, on tümeni var. Topçusu günlerdir Gazze'yi dövüyor; ama tayyareler doğuda, Birüssebi'ye doğru toz görüyor. Bir İngiliz subayı atından düşüp çantasını bırakmış; içindeki kâğıtlar asıl hücumun Gazze'den geleceğini yazıyor. Fazla düzgün kâğıtlar. Neferin ekmeği yarıya indi, Yıldırım'ın tümenleri hâlâ Halep'te. Kuyular Birüssebi'de; onu alan suyu alır.
[eğer: toros_vardiya = gece] Gece vardiyasıyla açtırdığınız tünelden üç gündür katar geliyor. Neferin ekmeği yarıya inmişti; bu hafta tama çıktı.
💬 falkenhayn: "Kâğıt Gazze diyor. Yıldırım gelene kadar inanalım."
💬 mustafa_kemal: "Kâğıda değil suya bakın."
> Kaynak: [[İttihadçı'nın Sandığı (Murat Bardakçı)#p. 450|Bardakçı, *İttihadçı'nın Sandığı*, p. 450]] · *Türk kaynağı* · [[Birinci Dünya Savaşı'nda Türkiye (Ahmet Emin Yalman)#p. 309|Yalman, *Birinci Dünya Savaşı'nda Türkiye*, p. 309]] · *Türk kaynağı*
1. **Asıl kuvvet Gazze'de kalsın.** (tarihî)
   `cephe filistin -18; ordu o4 guc -10; ordu o4 moral -8`
   `eger (toros_vardiya = gece): {cephe filistin +6; ordu o4 ikmal +6}`
   → Süvari akşamüstü Birüssebi'ye dörtnala girdi, kuyular sağlamdı. Bir hafta sonra Gazze boştu.
   ◦ iz: Birüssebi'yi değil Gazze'yi tahkim ettiniz.
2. **İhtiyatı Birüssebi'ye kaydır, kuyuları lağımla.**
   `ordu o4 guc -6; cephe filistin +6; ordu o4 ikmal -5; kisi mustafa_kemal tutum +6`
   `eger (toros_vardiya = gece): {cephe filistin +6; ordu o4 ikmal +6}`
   → Susuz kalan süvari üç gün sonra geri döndü. Gazze'de siperler seyrek, ama hat duruyor.
   ◦ iz: Birüssebi kuyularını korudunuz.
3. **İki şehri de bırak, Kudüs dağlarında dar bir hat kur.**
   `cephe filistin -10; ordu o4 guc +4; ordu o4 ikmal +8; mesruiyet -4`
   `eger (toros_vardiya = gece): {cephe filistin +6; ordu o4 ikmal +6}`
   → Allenby boş siperlere hücum etti. Dağ yolunda onu dinlenmiş bir ordu bekliyor.
   ◦ iz: Gazze ve Birüssebi'yi bırakıp Kudüs dağlarına çekildiniz.
? Tarihte: 7 Kasım'da Gazze'den çekilindi, 9 Aralık'ta Kudüs elden çıktı ([[İttihadçı'nın Sandığı (Murat Bardakçı)#p. 450|Bardakçı, p. 450]]).

### 1916-10 · Medine'nin tek rayı
`id: medine_1916` · `tur: harekat` · `cephe: hicaz` · `yer: hicaz` · `iplik: arap` · `bitis: 1917-06`
`kosul: harp.buyuk = suruyor & hicaz = isyan`
Mekke gitti. Medine'de Fahreddin Paşa surları onarıyor, hurma bahçelerini siper yapıyor. Şam'dan gelen tek ray çölde yetmiş yerden kesilebilir; her köprünün başına bir manga gerek. Bu mangalar Filistin'den alınıyor. Alman kurmaylar şehrin askerî değeri kalmadığını yazıyor. Fahreddin Paşa cevabında harita çizmemiş; Ravza'nın kandillerini kimin yakacağını sormuş.
[eğer: serif_hesabi = tren] Rayı tutan, isyandan önce yolladığınız zırhlı tren. Sabah Medine'den çıkıyor, akşam delik deşik dönüyor; ama dönüyor.
💬 fahreddin: "Burası bir mevki değil, bir emanettir. Emanet stratejiyle ölçülmez."
> Kaynak: [[Cemal Paşa Hatıralar (Cemal Paşa)#p. 206|Cemal Paşa, *Hatıralar*, p. 206]] · *Türk kaynağı* · [[Cemal Paşa Hatıralar (Cemal Paşa)#p. 207|Cemal Paşa, p. 207]] · *Türk kaynağı* · [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 285|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 285]] · *Alman kaynağı*
1. **Medine tutulsun, ray sonuna kadar korunsun.** (tarihî)
   `ordu o8 moral +10; cephe hicaz +8; ordu o4 guc -4; guney_ikmal -5; kisi fahreddin tutum +10`
   `eger (serif_hesabi = tren): {cephe hicaz +6; guney_ikmal +3}`
   → Trenler haftada bir, zırhlı vagonla gidiyor. Dönüşte makinist yeni kesilen rayı da kendisi onarıyor.
   ◦ iz: Medine'yi ne pahasına olursa olsun tuttunuz.
2. **Rabığ'a yürü, isyanın limanını kapat.** [koşul: ordu.o8.guc >= 14]
   `ordu o8 guc -5; ordu o8 ikmal -8; cephe hicaz +14; iliski IN -4`
   `eger (serif_hesabi = tren): {cephe hicaz +6; guney_ikmal +3}`
   → Kol kıyıya iki günlük yola kadar indi. İngiliz gemisi projektörünü kumsala çevirdi, su bitti.
   ◦ iz: Fahreddin Paşa'yı Rabığ limanına yürüttünüz.
3. **Mukaddes emanetleri ve garnizonu Şam'a çek.**
   `cephe hicaz -16; ordu o4 guc +8; guney_ikmal +4; mesruiyet -10; guven turk -5; kisi fahreddin tutum -20`
   → Filistin iki tümen kazandı. Son trende sandıklar ve ağlayan bir müezzin vardı.
   ◦ iz: Medine'yi emanetleriyle birlikte boşalttınız.
? Tarihte: Fahreddin Paşa anavatanla bağı kesildikten sonra da direndi, mütarekeden aylar sonra teslim oldu ([[Cemal Paşa Hatıralar (Cemal Paşa)#p. 207|Cemal Paşa, p. 207]]).

### 1915-06 · Meriç'in öbür yakası
`id: meric_1915` · `tur: harekat` · `cephe: trakya15` · `yer: edirne` · `iplik: rumeli` · `alternatif` · `bitis: 1916-06`
`kosul: harp.itilaf = suruyor & hat.trakya15 >= 1`
Bu kez karşınızda Bulgar ile Alman, arkanızda İngiliz cephanesi var. Edirne'nin tabyaları iki yıl önce ağaç kabuğu yenen aynı tabyalar; duvarda o günlerin çentikleri duruyor. Mackensen'in topu Meriç köprüsünü dövüyor. İngiliz irtibat subayı taarruz istiyor, çünkü Gelibolu yerine buraya bakan bir Londra var. Şükrü Paşa'nın eski kurmayları bir tek şey soruyor: ekmek kaç günlük?
💬 mahmud_muhtar: "Bu kaleyi bir kere aç bıraktık. İkincisini tarih yazmaz, çocuklar yazar."
> Kaynak: [[Balkan Savaşı Günlüğü (Gustav von Hochwächter)#p. 42|Hochwächter, *Balkan Savaşı Günlüğü*, p. 42]] · *Alman kaynağı* · [[Balkan Harbi'nde Ulaştırma (Bülent Durgun)#p. 123|Durgun, *Balkan Harbi'nde Ulaştırma*, p. 123]] · *Türk kaynağı*
1. **Kaleye altı aylık un, sonra bekle.**
   `ordu o2 ikmal +12; cephe trakya15 +5; hazine -5; iliski IN -3`
   → Ambar kapıları kapanmadı bile. Alman topçusu iki ay dövdü, fırınlar her sabah tüttü.
   ◦ iz: Edirne'yi bu kez altı aylık unla kapattınız.
2. **Meriç'i geç, Filibe yolunda karşıla.** [koşul: ordu.o1.guc >= 40]
   `cephe trakya15 +16; ordu o1 guc -9; ordu o1 ikmal -8; iliski IN +6; iliski FR +4`
   → Köprübaşı üç köy genişledi. Batı Trakya'nın Müslüman köyleri kapılarına bayrak astı.
   ◦ iz: Meriç'i geçip Filibe yoluna çıktınız.
3. **Kaleyi değil orduyu koru: Çorlu'da derin hat.**
   `cephe trakya15 -10; ordu o1 guc +4; ordu o2 guc +4; mesruiyet -5; guven turk -4`
   → Edirne üçüncü kez boşaldı. Ordu sağ, ama trende kimse konuşmadı.
   ◦ iz: Edirne'yi bırakıp Çorlu'da hat kurdunuz.

### 1916-09 · Vardar ağzında üç bayrak
`id: vardar_1916` · `tur: harekat` · `cephe: selanik16` · `yer: selanik` · `iplik: rumeli` · `alternatif` · `bitis: 1918-06`
`kosul: harp.itilaf = suruyor`
Selanik önünde Fransız, Sırp ve Osmanlı siperleri yan yana. General Sarrail üç dilde emir yazıyor, üçü de geç geliyor. Sıtma kurşundan çok adam düşürüyor. Şehirde doğmuş zabitler akşamları dürbünle eski mahallelerine bakıyor. Sarrail, Vardar boyunca yukarı, Üsküp'e yürümek istiyor; Sırp yarbay o yolu dört yıl önce ters yönde, sizinle dövüşerek yürüdüğünü söylemiyor, yalnız gülümsüyor.
💬 fethi: "Aynı siperde oturmak ittifak değildir. Aynı ekmeği bölüşünce olur."
> Kaynak: [[Balkan Savaşları (Troçki) (Leon Trotsky)#loc. 237|Troçki, *Balkan Savaşları*, loc. 237]] · *Rus kaynağı*
1. **Sarrail'le birlikte Vardar'dan yukarı.** [koşul: ordu.o5.guc >= 20]
   `cephe selanik16 +14; ordu o5 guc -7; iliski FR +7; iliski SR +6`
   → Dobropolje'nin eteğine varıldı. Bir Sırp çavuşu ile bir redif onbaşısı aynı mataradan içti.
   ◦ iz: Vardar'da Fransız ve Sırplarla birlikte yürüdünüz.
2. **Önce bataklık kurusun: kinin, cibinlik, hastane.**
   `ordu o5 guc +6; ordu o5 ikmal +8; cephe selanik16 +3; hazine -4`
   → Sıtma koğuşları boşaldı. Paris, cepheden rakam değil toprak istediğini yazdı.
   ◦ iz: Selanik cephesinde önce hastane kurdunuz.
3. **Yürümeyin; Selanik için yazılı söz alın.**
   `iliski FR -6; iliski YU -8; itibar +4; cephe selanik16 -4; mesruiyet +4`
   → Sarrail kâğıdı Paris'e yolladı. Atina kâğıdın kopyasını ertesi gün okudu.
   ◦ iz: Selanik cephesinde yürümek için yazılı söz istediniz.

### 1916-05 · Boğaz'da altmış saat
`id: ultimatom_1916` · `tur: harekat` · `cephe: canakkale` · `yer: istanbul` · `iplik: bogaz` · `alternatif` · `bitis: 1917-06`
`kosul: harp.tarafsiz = suruyor & hat.canakkale >= 2`
İki yıl kimseye ateş etmediniz. Şimdi filo Boğaz'ın ağzında, amiralin notası masada: altmış saat içinde kılavuz verilmezse tabyalar susturulacak. Karadeniz'de Rus nakliyeleri aynı saati bekliyor. Tabyalarda iki yıllık hazırlık var, ama mermi iki günlük. İstanbul'da tramvaylar işliyor; Galata Köprüsü'nde insanlar gemilere değil saate bakıyor.
💬 rauf: "Notada saat yazmışlar. Demek ki onların da kömürü sayılı."
💬 said_halim: "İlk mermi kimin olursa olsun, ilk söz bizim olmalı."
> Kaynak: [[Türkiye'de Beş Yıl (Liman von Sanders)#p. 87|Liman von Sanders, *Türkiye'de Beş Yıl*, p. 87]] · *Alman kaynağı*
1. **Süre dolmadan bütün mayınları dök, ilk ateşi onlara bırak.**
   `cephe canakkale +12; itibar +7; ordu o1 moral +8; iliski IN -6`
   → İlk mermi denizden geldi; tarafsız elçiler saati not etti. İki gemi akşama kadar karaya oturdu.
   ◦ iz: Boğaz'da ilk ateşi filoya bıraktınız.
2. **Altmışıncı saatten önce sen vur.**
   `cephe canakkale +16; ordu o1 guc -3; itibar -8; iliski IN -12; iliski RU -8`
   → Öncü kruvazör dönerken vuruldu. Ertesi gün bütün gazeteler ilk ateşi kimin açtığını yazdı.
   ◦ iz: Boğaz'da ültimatom dolmadan ateş ettiniz.
3. **Kılavuz ver, ama yalnız buğday gemisine.**
   `iliski RU +8; iliski IN +5; cephe canakkale -6; hazine +5; mesruiyet -5`
   → İlk şilep Marmara'ya girdi. Filo gitmedi; ağızda, ikinci notayı yazarak bekliyor.
   ◦ iz: Boğaz'ı yalnız buğday gemisine açtınız.
