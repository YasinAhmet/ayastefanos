export const meta = {
  name: 'a-icerik',
  description: 'Oyunun bütün içeriğini briflerden yaz: 3 tablo + 14 paket, sonra perde perde düzelt',
  phases: [
    { title: 'Tablolar', detail: 'kişiler, ordular, harpler, barışlar, dünya, gazete' },
    { title: 'Paketler', detail: '14 olay paketi' },
    { title: 'Perde kurgusu', detail: 'her perde bitince editör' },
  ],
}
const ORTAK = `Proje kökü: /home/user/ayastefanos. Oyun bir saatte baştan kuruluyor; on altı ajan aynı anda çalışıyor.
Donmuş sözleşme: plan/01-OMURGA.md, plan/02-SOZLESME.md. Olgu kaydı: Lore/Oyun/Kayit.json (yalnız buradaki id/değerler). Uyman gereken içerik dili 02 madde 3 ve 5'te.
Kurallar: YALNIZ sana verilen dosyaları yaz. git komutu çalıştırma. Godot'yu çağırma. oyun/veri/oyun.json'u yazma (derle.py'yi yalnız --dosya ile kullan).
derle.py başka bir ajan tarafından ilk ~8 dakikada yazılıyor: yoksa bekleme, önce metni bitir, sonra denetle; hatasız olana kadar düzelt.
Oyun metni Türkçe: somut, kısa, dönemin sesi; klişe ve boş süs yok. Aynı cümle kalıbını tekrarlama. Web kullanma; kaynak yalnız kasadan (Rules: romanlar kanıt değildir).`
const TABLO = [
  { id: 'kisi-ordu', p: `Lore/Oyun/Kisiler.md ve Lore/Oyun/Ordular.md. Kişiler: "Lore/Game Design/GD 02 Sistemler.md" (Kişi başlıkları, Kabineler) ile "GD 05 Harita ve Harpler.md" (Kişiler haritada) hammaddedir; briflerde (plan/perdeler) danışman ya da aktör olarak geçen herkes id'siyle bulunsun: id, ad, unvan, görsel (Lore/Attachments/Images'ta gerçekten var olan dosya), koltuk/dönem, başlangıç tutumu, neyi savunduğu, kabine takvimi. Ordular: plan/04-HARP.md madde 3. ÖNCE id'leri yazıp dosyayı kaydet (ilk 3 dakika), ayrıntıyı sonra doldur; ötekiler id'leri buradan okuyacak.` },
  { id: 'harp-baris', p: `Lore/Oyun/Harpler.md, Lore/Oyun/Barislar.md ve Lore/Oyun/Harekat.md (tur: harekat olaylarının tam metni). Kaynak: plan/04-HARP.md, olduğu gibi tablolaştır; harekât kartlarını 02 madde 3 biçiminde tam yaz.` },
  { id: 'dunya-gazete', p: `Lore/Oyun/Dunya.md (oyuncudan bağımsız dünya takvimi: 1873–1919, en az 60 satır; yıllık kurallar: gelir, borç faizi, bakım, asayiş; 01 madde 2'deki kayma sınırları) ve Lore/Oyun/Gazete.md (yıl sonu gazetesi: koltuğa ve olgulara göre en az 120 koşullu manşet; Lore/1873-1919/Concepts/Ottoman press.md) ve tur: haber olan en az 60 kısa köşe haberi (Lore/Oyun/Haberler.md). Lore/Timeline.md ve eski GD manşetleri hammaddedir. Manşetler oyuncunun kurduğu olguları okusun.` },
]
const PERDE = [['P1', ['P1a', 'P1b']], ['P5', ['P5a', 'P5b', 'P5c']], ['P4', ['P4a', 'P4b', 'P4c']], ['P6', ['P6a', 'P6b']], ['P2', ['P2a', 'P2b']], ['P3', ['P3a', 'P3b']]]
const YAZ = (p, k) => `${ORTAK}
GÖREV: ${k} paketinin bütün olaylarını tam metin yaz → Lore/Oyun/${k}.md. Brifin: plan/perdeler/${p}.md (önce "Perdenin sorusu", "Girdi/çıktı", çıpa sürümleri ve ${k} listesi). İz haritası: plan/05-IZ-HARITASI.md.
Brifteki her olay yazılacak; çıpaların bütün sürümleri dahil. Olay başına 60–130 kelime metin, 1–3 danışman sözü (Kisiler.md id'leri; danışman bilgi verir ama çıkarını savunur), 2–4 seçenek, her seçenekte sonuç ve iz.
${k === 'P6b' ? 'Ayrıca Lore/Oyun/Sonlar.md: beş eksen, en az 12 adlı son, en az 50 koşullu son kartı.' : ''}
Asıl ölçüt oyuncunun "bunu ben yaptım" demesi: metinler geçmiş olguları [eğer: …] paragraflarıyla açıkça okusun (olayların en az yarısında en az bir geçmiş kararı okuyan paragraf, danışman sözü ya da seçenek koşulu), etkiler harita, ordu, kişi, ilişki ve olgu değiştirsin, önemli kararlar sira ile tepki doğursun.
Kaynak sayfalarını briften al; metne yeni bir tarihî iddia eklersen sayfasını açıp doğrula.
Bitince: python3 oyun/araclar/derle.py --dosya ${k}.md → 0 hata. Son mesajın en fazla 8 satır: olay ve seçenek sayısı, sayı-dışı oranı, açık kalanlar.`
phase('Tablolar')
const tablolar = parallel(TABLO.map(x => () => agent(`${ORTAK}\nGÖREV: ${x.p}\nSon mesajın en fazla 6 satır.`, { label: x.id, phase: 'Tablolar' })))
// Perdeler arasında bariyer yok: her perdenin paketleri bitince kendi editörü başlar.
const perdeler = parallel(PERDE.map(([p, ks]) => async () => {
  const yazilan = await parallel(ks.map(k => () => agent(YAZ(p, k), { label: k, phase: 'Paketler' })))
  const eksik = ks.filter((_, i) => !yazilan[i])
  for (const k of eksik) await agent(YAZ(p, k), { label: `${k} (yeniden)`, phase: 'Paketler' })
  return agent(`${ORTAK}
GÖREV: ${p} perdesinin editörüsün: Lore/Oyun/${ks.join('.md, ')}.md. Yazar özetleri: ${yazilan.map(y => y || '(yok)').join(' | ')}
Oyuncu gibi oku ve düzelt (dosyaları doğrudan düzenle):
1. İz: brifte ve plan/05-IZ-HARITASI.md'de söz verilen her okuma/kurma gerçekten yazılmış mı? Öteki perdelerin olgularını okuyan en az 10 yer var mı?
2. Seçim: "doğru cevabı" belli ya da ikisi aynı kapıya çıkan seçenekleri yeniden kur. Yalnız sayı değiştiren seçenek oranı ≤ %15.
3. Çelişki: kaybedilmiş ilden, ölmüş kişiden, var olmayan ordudan, başka koltuktan söz eden metni koşula bağla.
4. Geçiş: çıpa sürümleri uç durumlarda da (hazine 0, ordu 0, bütün cepheler kazanılmış, Balkan bizde) akla yatkın mı?
5. Üslup: tekrarlanan kalıpları kır, zayıf olayları güçlendir.
6. python3 oyun/araclar/derle.py --dosya … her dosyada 0 hata.
Son mesajın en fazla 8 satır.`, { label: `editör:${p}`, phase: 'Perde kurgusu' })
}))
return { tablolar: await tablolar, perdeler: await perdeler }
