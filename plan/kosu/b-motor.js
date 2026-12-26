export const meta = {
  name: 'b-motor',
  description: 'Derleyici, çekirdek, harp, barış ve bütün arayüz: 8 paralel modül, birleştirme, görsel cila',
  phases: [
    { title: 'Modüller', detail: '8 ajan, dosya sahipliği ayrık' },
    { title: 'Birleştirme', detail: 'tek ajan, uçtan uca oynanır hale getirir' },
    { title: 'Cila', detail: 'ekran görüntüsüne bakarak' },
  ],
}
const ORTAK = `Proje kökü: /home/user/ayastefanos. Oyun (Godot 4.7, GDScript, GL Compatibility) bir saatte baştan kuruluyor; on altı ajan aynı anda çalışıyor.
Donmuş sözleşme: plan/01-OMURGA.md, plan/02-SOZLESME.md (arayüz imzaları madde 6'da; aynen uy), plan/04-HARP.md.
Örnek veri: oyun/veri/ornek.json (02 madde 4 biçiminde, her şeyden bir örnek). Gerçek oyun/veri/oyun.json gelene kadar bununla çalış; yükleyici oyun.json yoksa ornek.json'u açar.
Kurallar: YALNIZ sana verilen dosyaları yaz; başkasının dosyasında hata görürsen raporunda söyle. git komutu çalıştırma. Eski game/ klasörünü değiştirme, ama işe yarar kodunu oradan taşı.
Godot'yu yalnız plan/kosu/godot.sh ile çağır. Yeni class_name kullanma, preload ile bağla (paralel yazımda sınıf önbelleği bozulmasın). Türkçe kimlik adları ASCII olsun. Tipli GDScript yaz.
Bağımlı olduğun modül henüz yoksa bekleme: sözleşmedeki imzaya göre kodunu bitir, sonra dene. En geç 12 dakikada çalışan bir sürüm bırak, sonra iyileştir.
Son mesajın en fazla 10 satır: ne çalışıyor, ne eksik, sözleşmeden sapma.`
const M = [
  ['derleyici', `oyun/araclar/derle.py. ÖNCELİK SENDE: on dört yazar seni bekliyor; ilk çalışan sürüm (ayrıştırma + --dosya denetimi) 6 dakikada diskte olsun. game/tools/build_events.py'nin koşul ayrıştırıcısını, bağlantı/alıntı denetimini ve görsel kopyalamasını taşı. 02 madde 2–5'in tamamı; Lore/Oyun/*.md dosyalarını tarar; --dosya, --yaz, --rapor (KPI'lar), --rapor --json. Hata iletileri dosya:satır ve düzeltme önerisi versin. Bir dosyadaki hata ötekilerin derlenmesini durdurmasın (--yaz --eksik-tamam hatalı olayı atlar). Dosya adı desenleri: P*.md, Harekat.md, Haberler.md olay dosyasıdır; Kisiler*.md, Ordular*.md gibi son ekli tablolar birleştirilir.`],
  ['cekirdek', `oyun/cekirdek/oyun.gd, durum.gd, akis.gd, dunya.gd ve oyun/testler/birim.gd. İlk çalışan sürüm 6 dakikada diskte olsun, arayüz ajanları bekliyor. Neden-sonuç hafızası (uygula → iz kaydı, nedenler) bu oyunun kalbidir: kusursuz olsun. Oyun hiçbir durumda takılmasın: açık seçenek kalmazsa ilk koşulsuz seçenek borca yazılarak açılır. Koşul değerlendirmesi hızlı olsun (tam oyun < 0,3 sn).`],
  ['harp', `oyun/cekirdek/harp.gd, baris.gd ve oyun/testler/harp_deneme.gd. plan/04-HARP.md'nin tamamı. 04'teki iki örnek tur testte aynı sonucu versin; tarihî hazırlıkla yaklaşık tarihî sonuç, iyi hazırlıkla farklı sonuç çıktığını 200'er tohumla göster.`],
  ['sonlar-bot', `oyun/cekirdek/sonlar.gd, oto.gd, oyun/testler/sim.gd. Sonlar beş eksenden hesaplanır (01 madde 7) ve neden zincirini üretir. sim.gd: --tohum a..b --bot ad ile N oyun oynar, JSON yazar (son dağılımı, takılma, hiç gelmeyen olaylar, çıpa sürümü dağılımı, harp sonuçları, kaynak eğrileri). oyun/testler/kosu.sh üç süreçle 600 oyunu 90 saniyenin altında bitirip özetler. Harp ve barış kararlarını da bot verir.`],
  ['tema-harita', `oyun/arayuz/tema.gd ve harita.gd, oyun/gorsel altındaki dokular (Python/numpy ile üretilir: kâğıt, meşin, mühür, gölge), yazı tipleri (yalnız sistemde bulunan ya da paket deposundan inen, lisansı serbest olanlar; Türkçe harfleri tam). game/scripts/ui/map_view.gd'yi taşı ve güçlendir: kabartma hissi veren iç gölge, deniz dokusu, asayiş dokusu, demiryolu çizgileri, cephe hattı ve ordu taşları, il el değiştirince akan renk, yumuşak kamera (odaklan(yer), sarsinti()). tema.gd'nin API'sini ilk 3 dakikada diske yaz; öteki arayüz ajanları ona bağlanıyor.`],
  ['ana-masa-evrak', `oyun/sahneler/ana.tscn, oyun/arayuz/ana.gd, masa.gd, evrak.gd, menu.gd ve oyun/testler/ekran.gd (her ekranı açıp PNG yazar). Evrak ekranı oyunun yüzüdür: belge sağdan süzülür, tür başına ayrı kâğıt (telgraf, irade, nota, mektup), danışman portreleri, "◂ Çünkü…" satırları, seçeneğin üstüne gelince kaba yön ipucu (kesin sayı değil), seçince mühür, ardından değişen kaynak/il/kişi canlanır, "Tarihte ne oldu?" açılır. Zaman kendiliğinden akar; harita kararın yerine döner. Klavye: 1–4 seçenek, boşluk devam, Esc menü.`],
  ['harp-baris-ekrani', `oyun/arayuz/harp_ekrani.gd ve baris_masasi.gd. Harp: cephe durakları bir hat üzerinde, ordu kartları (güç, moral, ikmal, kumandan portresi), sürükleyerek ya da tıklayarak ihtiyat kaydırma, duruş düğmeleri, tahmin ("üç ayda Erzurum düşer"), harekât kartı, tur raporu animasyonu. Barış: karşı murahhas, maddeler, harcanan koz, haritada madde önizlemesi, imza. İkisi de 30 saniyede öğrenilsin; ilk açılışta üç adımlık ipucu.`],
  ['defter-gazete-son', `oyun/arayuz/defter.gd, payitaht.gd, gazete.gd, son.gd. Defter: hikâye iplikleri ve tıklanabilir neden-sonuç zinciri (bu karar neyi doğurdu / bunu ne doğurdu). Payitaht: kişiler, tutum, görev, savundukları. Gazete: yıl sonu, dönem gazetesi görünümü, 6–10 saniyelik okuma, geçilebilir. Son: beş eksen, haritanın 1873 ile karşılaştırması, zincir, kartlar, kayıplar.`],
]
phase('Modüller')
const mod = await parallel(M.map(([ad, is]) => () => agent(`${ORTAK}\nGÖREV (${ad}): ${is}`, { label: ad, phase: 'Modüller' })))
phase('Birleştirme')
const bir = await agent(`${ORTAK.replace('YALNIZ sana verilen dosyaları yaz; başkasının dosyasında hata görürsen raporunda söyle.', 'oyun/ altındaki her dosyayı düzeltebilirsin (şu an tek sahibi sensin); Lore/Oyun/ yazarlarındır.')}
GÖREV: modülleri uçtan uca çalışır hale getir. Raporlar:\n${mod.map((r, i) => `--- ${M[i][0]}: ${r || '(dönmedi: bu modülü sen tamamla)'}`).join('\n')}
1. derle.py --yaz --eksik-tamam ile o an var olan paketlerden oyun.json üret. 2. birim.gd, harp_deneme.gd yeşil. 3. sim.gd ile 60 oyun: takılma 0, betik hatası 0. 4. ekran.gd ile her ekranın görüntüsünü al (scratchpad'e), Read ile BAK ve bozuk olanı düzelt. 5. ana.tscn menüden sona kadar oynanıyor.
En fazla 8 dakika. Son mesajın: çalışan/çalışmayan listesi.`, { label: 'birleştirme', phase: 'Birleştirme' })
phase('Cila')
const CILA = [
  ['evrak', 'ana.gd, masa.gd, evrak.gd, menu.gd', 'okunurluk, hiyerarşi, belge hissi, taşma, uzun metin, geçiş animasyonları'],
  ['harita-harp', 'harita.gd, tema.gd, harp_ekrani.gd, baris_masasi.gd', 'harita güzelliği, etiket çakışması, harp ekranının ilk bakışta anlaşılması'],
  ['defter-son', 'defter.gd, payitaht.gd, gazete.gd, son.gd', 'neden-sonuç zincirinin çarpıcılığı, son ekranı; ayrıca oyun/ses: numpy ile üretilen kâğıt, mühür, telgraf, top sesi ve bunları çalan ses.gd'],
]
const cila = await parallel(CILA.map(([ad, dosya, ne]) => () => agent(`${ORTAK}
GÖREV (cila: ${ad}). Dosyaların: oyun/arayuz/ altında ${dosya}. Birleştirme raporu: ${bir}
En az üç tur: ekran görüntüsü al (EKRAN=1), Read ile gerçekten bak, bir sanat yönetmeni gibi en zayıf üç şeyi yaz, düzelt, yeniden bak. Odak: ${ne}. 1600×900 ve 1280×720'de bak. Kural/çekirdek koduna dokunma.`, { label: `cila:${ad}`, phase: 'Cila' })))
return { mod, bir, cila }
