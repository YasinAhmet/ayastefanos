export const meta = {
  name: 'w-oynat',
  description: 'Birleşmiş oyunu oynat, kır, düzelt: alan sahipliği ayrık',
  phases: [{ title: 'Oyna ve düzelt' }],
}
const ORTAK = `Proje kökü: /home/user/ayastefanos. Yeni oyun oyun/ ve Lore/Oyun/ altında; sözleşme plan/01-OMURGA.md, plan/02-SOZLESME.md (madde 8 öncelikli). İçerik, motor, arayüz birleşti; şimdi oynayıp kırıyoruz. \`date\` ile bak; işin UTC ${args.son}'de bitmiş olmalı.
Kurallar: git yok, web yok. Godot yalnız plan/kosu/godot.sh ile (en çok 3 süreç, sıra olabilir). Yalnız kendi alanındaki dosyaları düzelt, başkasınınkini raporla. İçerik değiştirince derle.py --dosya ile 0 hata. oyun/veri/oyun.json'u YAZMA; kendi denemen için derle.py --yaz --cikti <scratchpad>/x.json ve betiklerde --veri kullan.
İddianı oynayarak kanıtla (tohum + olay id). Son mesajın en fazla 8 satır: bulunan, düzeltilen, kalan.`
const G = {
  iz: ['Lore/Oyun/P*.md', 'Kullanıcının örneğini başsız bir betikle oyna: 93’te Ruslar tutuldu, Balkan Harbi kazanıldı → 1914 yine geliyor mu; ordulara, Berlin/Londra’nın teklifine, cephelere, sona yansıyor mu? Sonra tersini: her şey kaybedilmiş. İki oyunun 1885, 1908, 1914, 1918 metinlerini yan yana dök ve oku; farkı görünmeyen yerleri [eğer: …] paragrafı ve seçenek koşullarıyla güçlendir, saçmalayan geçişleri düzelt.'],
  koltuk: ['Lore/Oyun/Harekat.md, Haberler.md, Dunya.json, Gazete.json; P4–P6’da yalnız koşul satırları', '3 koltuk × 3 saf birleşimini botlarla oyna; 1908–1919 arasında boş kalan ayları, yanlış koltuğa/safa seslenen metni, eksik cepheyi, hiç gelmeyen olayları (sim çıktısı) bul ve düzelt.'],
  denge: ['oyun/cekirdek/*.gd, Lore/Oyun/Harpler.json, Ordular.json, Barislar.json, Sonlar.json', 'Bütün botlarla en az 300 oyun: takılma 0, betik hatası 0; kaynaklar tavanda/tabanda ölmesin (oyunların çoğunda 10–90 arasında gezsin); tarihî bot tarihî sona varsın; rastgele oyunlarda en az 8 farklı adlı son; hiçbir son > %45; her çıpanın ≥ 3 sürümü görülsün; harpler 5–12 tur.'],
  arayuz: ['oyun/arayuz/*.gd, oyun/sahneler/*', 'Gerçek içerikle ekran ekran oyna (ekran.gd): en uzun metin, 4 seçenek, kalabalık harp, boş defter, kayıt/yükleme, 1280×720. Görüntülere Read ile bak; taşan, çakışan, okunmayan her şeyi düzelt. Oyuncu ilk 60 saniyede ne yapacağını anlıyor mu?'],
  tarih: ['Lore/Oyun/Kisiler.json; P*.md’de yalnız "> Kaynak" ve "? Tarihte" satırları ile yanlış ad/tarih/unvanlar', 'Rastgele 50 kaynak bağlantısını aç (awk ile sayfa), olgu o sayfada mı? Anakronizm, yanlış unvan, yanlış tarih avı. 1894–96, 1909, 1915 olayları 01 madde 8’e uyuyor mu: ölüm ödüllendirilmiyor mu, önleyen yol var mı, iki tarafın iddiası adıyla mı?'],
}
phase('Oyna ve düzelt')
return await parallel(args.kim.map(k => () => agent(`${ORTAK}\nALANIN: ${G[k][0]}\nGÖREV (${k}): ${G[k][1]}${args.not ? `\nDurum notu: ${args.not}` : ''}`, { label: k, phase: 'Oyna ve düzelt', effort: 'medium' })))
