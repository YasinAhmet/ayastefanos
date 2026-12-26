export const meta = {
  name: 'c-oynat',
  description: 'Birleşmiş oyunu oynat, kır, düzelt: iki tur, her turda dosya sahipliği ayrık',
  phases: [{ title: 'Oyna ve düzelt' }, { title: 'İkinci tur' }],
}
const ORTAK = `Proje kökü: /home/user/ayastefanos. Yeni oyun oyun/ ve Lore/Oyun/ altında; sözleşme plan/01…04, KPI'lar plan/00-PLAN.md. İçerik, motor ve arayüz birleşti; şimdi oynayıp kırıyoruz.
Kurallar: git yok. Godot yalnız plan/kosu/godot.sh ile. Yalnız kendi alanındaki dosyaları düzelt, başkasınınkini raporla. İçerik değiştirince derle.py --dosya ile 0 hata; oyun.json'u kendi kopyana yaz: derle.py --yaz --cikti <scratchpad>/oyun.json (sim ve ekran testleri --veri ile onu okur).
Bir iddiayı oynayarak kanıtla: tohum + adım yaz. Süren 8 dakika. Son mesajın en fazla 10 satır: bulunan, düzeltilen, kalan.`
const G = [
  ['iz-1', 'Lore/Oyun/P1*.md, P2*.md, P3*.md', '1873–1908 kararlarını iki zıt oyunla oyna (her ayrımda ters seçim). İki dünya 1908’e gelince gözle görülür derecede farklı mı? Farkı görünmeyen kararları güçlendir.'],
  ['iz-2', 'Lore/Oyun/P4*.md, P5*.md, P6*.md', 'Kullanıcının örneğini oyna: 93’te Ruslar tutuldu, Balkan Harbi kazanıldı → 1914 yine geliyor mu, orduya, Berlin/Londra’nın teklifine, cephelere, sona yansıyor mu? Tersini de oyna: her şey kaybedilmiş. İkisi de akla yatkın bir çıkışa varsın.'],
  ['koltuk-saf', 'Lore/Oyun/Harekat.md, Haberler.md, Dunya.md, Gazete.md (P dosyalarındaki bulguları sahibine raporla)', '3 koltuk × 3 saf = 9 birleşimi botlarla oyna; boş kalan ayları, yanlış koltuğa seslenen metni, eksik cepheyi bul.'],
  ['denge-harp', 'oyun/cekirdek/*.gd, Lore/Oyun/Harpler.md, Ordular.md, Barislar.md', 'kosu.sh ile bütün botlar × 100 oyun: takılma 0; kaynaklar ne tavanda ne tabanda ölsün; tarihî bot tarihî sona yakın; baskın strateji yok; harpler 5–12 tur; her adlı son ulaşılabilir (ulaşılmayanın koşulunu düzelt).'],
  ['tarih', 'Lore/Oyun/Kisiler.md, Sonlar.md; kaynak satırları (yalnız "> Kaynak" ve "? Tarihte" satırları, bütün P dosyalarında)', 'Rastgele 60 kaynak bağlantısını aç, olgu o sayfada mı? Anakronizm, yanlış unvan, yanlış tarih avı. 1915 ve benzeri olaylar 01 madde 8’e uyuyor mu?'],
  ['arayuz', 'oyun/arayuz/*.gd', 'Gerçek içerikle oyna; en uzun metin, en çok seçenek, en kalabalık harp, boş defter, kayıt/yükleme, 1280×720. Görüntülere bak, düzelt.'],
]
const tur = (n, once) => parallel(G.map(([ad, dosya, is]) => () => agent(`${ORTAK}\nALANIN: ${dosya}\nGÖREV (${ad}): ${is}${once ? `\nBirinci turun raporları (sana düşenleri düzelt, düzeltilmişleri doğrula):\n${once}` : ''}`, { label: `${ad}·${n}`, phase: n === 1 ? 'Oyna ve düzelt' : 'İkinci tur' })))
phase('Oyna ve düzelt')
const bir = await tur(1, '')
const rapor = bir.map((r, i) => `--- ${G[i][0]}: ${r || '(dönmedi)'}`).join('\n')
if (args && args.tekTur) return { bir }
phase('İkinci tur')
return { bir, iki: await tur(2, rapor) }
