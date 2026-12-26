export const meta = {
  name: 'w-motor',
  description: 'Derleyici, çekirdek, harp, barış ve bütün arayüz: 8 paralel modül, birleştirme, görsel cila',
  phases: [
    { title: 'Modüller', detail: '8 ajan, dosya sahipliği ayrık' },
    { title: 'Birleştirme', detail: 'tek ajan, uçtan uca oynanır hale getirir' },
    { title: 'Cila', detail: 'ekran görüntüsüne bakarak' },
  ],
}
const ORTAK = `Proje kökü: /home/user/ayastefanos. "Ayastefanos Utancı" (Godot 4.7, GDScript, GL Compatibility; Osmanlı 1873–1919) bu saatte baştan kuruluyor; 25 ajan aynı anda çalışıyor. Saat çok dar: \`date\` ile bak.
Önce oku: plan/01-OMURGA.md, plan/02-SOZLESME.md (arayüz imzaları madde 6, 7 ve özellikle 8; aynen uy).
Örnek veri: oyun/veri/ornek.json. Gerçek oyun/veri/oyun.json gelene kadar bununla çalış; yükleyici oyun.json yoksa ornek.json'u açar. (ornek.json'daki harpler/cepheler/barislar/dunya/sonlar eski biçimdedir; madde 8 biçimi geçerlidir, kodun ikisinde de çökmesin.)
Kurallar: YALNIZ sana verilen dosyaları yaz; başkasının dosyasında hata görürsen raporunda söyle. git komutu yok. Eski game/ klasörünü değiştirme ama işe yarar kodunu oradan taşı.
Godot'yu yalnız plan/kosu/godot.sh ile çağır (aynı anda en çok 3 süreç; kuyruk olabilir). class_name kullanma, preload ile bağla. Kimlik adları ASCII. Tipli GDScript; Variant'tan := çıkarımı yapma (4.7'de hata verir), tipini yaz.
Bağımlı olduğun modül henüz yoksa bekleme: sözleşmedeki imzaya göre kodunu bitir, sonra dene. Az araç çağrısı, büyük dosya yazımları. Çalışan ilk sürüm UTC 02:11'de diskte, işin UTC 02:17'de bitmiş olsun.
Son mesajın en fazla 8 satır: ne çalışıyor, ne eksik, sözleşmeden sapma.`
const M = [
  ['derleyici', `oyun/araclar/derle.py. ÖNCELİK SENDE: on dört yazar seni bekliyor; ilk çalışan sürüm (ayrıştırma + --dosya denetimi) UTC 02:08'de diskte olsun. game/tools/build_events.py'nin koşul ayrıştırıcısını, bağlantı/alıntı denetimini ve görsel kopyalamasını taşı. 02 madde 2–5'in tamamı; Lore/Oyun/*.md dosyalarını tarar; --dosya, --yaz, --rapor (KPI'lar), --rapor --json. Hata iletileri dosya:satır ve düzeltme önerisi versin. Bir dosyadaki hata ötekilerin derlenmesini durdurmasın (--yaz --eksik-tamam hatalı olayı atlar). JSON tabloları madde 8'e göre okunur, son ekliler birleştirilir. Yazarların küçük biçim farklarına hoşgörülü ol (fazla boşluk, 'eğer/eger', 'koşul/kosul', Türkçe harfli alan adı, etkilerin ayrı satırda ya da aynı satırda olması, 'adalar' gibi il öbekleri: @anadolu @dogu @rumeli @arap). --cikti <yol> ve --rapor --json olsun. Kaynakları metin olarak BBCode'suz kısa etiket ('Akşin, Kısa Türkiye Tarihi, loc. 25') yap. Kullanılan görselleri 1024px'e küçültüp oyun/gorsel/olay/ altına kopyala (yalnız --yaz ile), CREDITS'i oyun/gorsel/KUNYE.md'ye yaz.`],
  ['cekirdek', `oyun/cekirdek/oyun.gd, durum.gd, akis.gd, dunya.gd ve oyun/testler/birim.gd. İlk çalışan sürüm 6 dakikada diskte olsun, arayüz ajanları bekliyor. Neden-sonuç hafızası (uygula → iz kaydı, nedenler) bu oyunun kalbidir: kusursuz olsun. Oyun hiçbir durumda takılmasın: açık seçenek kalmazsa ilk koşulsuz seçenek borca yazılarak açılır. Koşul değerlendirmesi hızlı olsun (tam oyun < 0,3 sn).`],
  ['harp', `oyun/cekirdek/harp.gd, Lore/Oyun/Harpler.json, Lore/Oyun/Ordular.json ve oyun/testler/harp_deneme.gd. Sistem tasarlanmış ve tarihe göre ayarlanmış durumda: plan/harp/motor.py (formüller) ve plan/harp/harp.py (harpler, cepheler, duraklar, düşman takvimi, ordular, hazırlık etkileri, botlar); o3.txt örnek çıktı. Onu GDScript'e ve JSON'a birebir taşı (JSON'u harp.py'yi içe aktaran küçük bir betikle üret). Arayüz: 02 madde 6 ve 8. Durum'a yaz: ordular, hat.<cephe>, skor.<harp>, harp.<harp> = yok|suruyor|bitti; hat değişince durağın illeri düşman/OS eline geçer (işgal). Önceki kararlar güce girer: ordu_reformu, silah, dogu_ikmal/guney_ikmal/rumeli_ikmal, demiryolu, rumeli_ordusu, balkan_sonuc (kazanılan Balkan harbi 1914'te sağlam kolordular demektir), donanma. Harbin adım süresi 'ay' (kesirli olabilir); bitince Barislar tablosundaki masayı açtırır (oyun.masa_ac). Harp ittifaka göre başlar: buyuk | itilaf | tarafsiz.`],
  ['sonlar-bot', `oyun/cekirdek/sonlar.gd, oto.gd, oyun/testler/sim.gd. Sonlar Sonlar.json'dan (02 madde 8) beş eksenle hesaplanır ve neden zincirini üretir (en etkili 8–12 karar: koşulların okuduğu olguların izleri). sim.gd: --tohum a..b --bot ad ile N oyun oynar, JSON yazar (son dağılımı, takılma, hiç gelmeyen olaylar, çıpa sürümü dağılımı, harp sonuçları, kaynak eğrileri). oyun/testler/kosu.sh üç süreçle 600 oyunu 90 saniyenin altında bitirip özetler. Harp ve barış kararlarını da bot verir.`],
  ['tema-harita', `oyun/arayuz/tema.gd ve harita.gd, oyun/gorsel altındaki dokular (Python/numpy ile üretilir: kâğıt, meşin, mühür, gölge), yazı tipleri (yalnız sistemde bulunan ya da paket deposundan inen, lisansı serbest olanlar; Türkçe harfleri tam). game/scripts/ui/map_view.gd'yi taşı ve güçlendir: kabartma hissi veren iç gölge, deniz dokusu, asayiş dokusu, demiryolu çizgileri, cephe hattı ve ordu taşları, il el değiştirince akan renk, yumuşak kamera (odaklan(yer), sarsinti()). tema.gd'nin API'sini ilk 3 dakikada diske yaz; öteki arayüz ajanları ona bağlanıyor.`],
  ['ana-masa-evrak', `oyun/sahneler/ana.tscn, oyun/arayuz/ana.gd, masa.gd, evrak.gd, menu.gd ve oyun/testler/ekran.gd (her ekranı açıp PNG yazar). Evrak ekranı oyunun yüzüdür: belge sağdan süzülür, tür başına ayrı kâğıt (telgraf, irade, nota, mektup), danışman portreleri, "◂ Çünkü…" satırları, seçeneğin üstüne gelince kaba yön ipucu (kesin sayı değil), seçince mühür, ardından değişen kaynak/il/kişi canlanır, "Tarihte ne oldu?" açılır. Zaman kendiliğinden akar; harita kararın yerine döner. Klavye: 1–4 seçenek, boşluk devam, Esc menü.`],
  ['harp-baris-ekrani', `oyun/arayuz/harp_ekrani.gd ve baris_masasi.gd. Harp: cephe durakları bir hat üzerinde, ordu kartları (güç, moral, ikmal, kumandan portresi), sürükleyerek ya da tıklayarak ihtiyat kaydırma, duruş düğmeleri, tahmin ("üç ayda Erzurum düşer"), harekât kartı, tur raporu animasyonu. Barış: karşı murahhas, maddeler, harcanan koz, haritada madde önizlemesi, imza. İkisi de 30 saniyede öğrenilsin; ilk açılışta üç adımlık ipucu.`],
  ['defter-gazete-son', `oyun/arayuz/defter.gd, payitaht.gd, gazete.gd, son.gd. Defter: hikâye iplikleri ve tıklanabilir neden-sonuç zinciri (bu karar neyi doğurdu / bunu ne doğurdu). Payitaht: kişiler, tutum, görev, savundukları. Gazete: yıl sonu, dönem gazetesi görünümü, 6–10 saniyelik okuma, geçilebilir. Son: beş eksen, haritanın 1873 ile karşılaştırması, zincir, kartlar, kayıplar.`],
]
phase('Modüller')
const mod = await parallel(M.map(([ad, is]) => () => agent(`${ORTAK}\nGÖREV (${ad}): ${is}`, { label: ad, phase: 'Modüller', effort: 'medium' })))
phase('Birleştirme')
const bir = await agent(`${ORTAK.replace('YALNIZ sana verilen dosyaları yaz; başkasının dosyasında hata görürsen raporunda söyle.', 'oyun/ altındaki her dosyayı düzeltebilirsin (şu an tek sahibi sensin); Lore/Oyun/ yazarlarındır.')}
GÖREV: modülleri uçtan uca çalışır hale getir. Raporlar:\n${mod.map((r, i) => `--- ${M[i][0]}: ${r || '(dönmedi: bu modülü sen tamamla)'}`).join('\n')}
1. derle.py --yaz --eksik-tamam ile o an var olan paketlerden oyun.json üret. 2. birim.gd, harp_deneme.gd yeşil. 3. sim.gd ile 150 oyun: takılma 0, betik hatası 0. 4. ekran.gd ile her ekranın görüntüsünü al (scratchpad'e), Read ile BAK ve bozuk olanı düzelt. 5. ana.tscn menüden sona kadar oynanıyor.
İşin UTC 02:27'de bitmiş olsun. Son mesajın: çalışan/çalışmayan listesi.`, { label: 'birleştirme', phase: 'Birleştirme', effort: 'medium' })
phase('Cila')
const CILA = [
  ['evrak', 'ana.gd, masa.gd, evrak.gd, menu.gd', 'okunurluk, hiyerarşi, belge hissi, taşma, uzun metin, geçiş animasyonları'],
  ['harita-harp', 'harita.gd, tema.gd, harp_ekrani.gd, baris_masasi.gd', 'harita güzelliği, etiket çakışması, harp ekranının ilk bakışta anlaşılması'],
  ['defter-son', 'defter.gd, payitaht.gd, gazete.gd, son.gd', 'neden-sonuç zincirinin çarpıcılığı, son ekranı; ayrıca oyun/ses: numpy ile üretilen kâğıt, mühür, telgraf, top sesi ve bunları çalan ses.gd'],
]
const cila = await parallel(CILA.map(([ad, dosya, ne]) => () => agent(`${ORTAK}
GÖREV (cila: ${ad}). Dosyaların: oyun/arayuz/ altında ${dosya}. Birleştirme raporu: ${bir}
İşin UTC 02:41'de bitmiş olsun. En az üç tur: ekran görüntüsü al (EKRAN=1), Read ile gerçekten bak, bir sanat yönetmeni gibi en zayıf üç şeyi yaz, düzelt, yeniden bak. Odak: ${ne}. 1600×900 ve 1280×720'de bak. Kural/çekirdek koduna dokunma.`, { label: `cila:${ad}`, phase: 'Cila', effort: 'medium' })))
return { mod, bir, cila }
