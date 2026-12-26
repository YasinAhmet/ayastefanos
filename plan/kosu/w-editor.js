export const meta = {
  name: 'w-editor',
  description: 'Altı perde editörü: iz, seçim, çelişki, geçiş, üslup',
  phases: [{ title: 'Kurgu' }],
}
const P = { P1: ['P1a', 'P1b'], P2: ['P2a', 'P2b'], P3: ['P3a', 'P3b'], P4: ['P4a', 'P4b', 'P4c'], P5: ['P5a', 'P5b', 'P5c'], P6: ['P6a', 'P6b'] }
const SONRA = { P1: 'P2, P3, P5, P6', P2: 'P3, P4, P5', P3: 'P4, P5', P4: 'P5, P6', P5: 'P6', P6: 'Sonlar.json' }
phase('Kurgu')
return await parallel(args.perdeler.map(p => () => agent(`Proje kökü: /home/user/ayastefanos. "Ayastefanos Utancı" (Osmanlı 1873–1919, yarı doğrusal strateji/anlatı) bu saatte baştan kuruluyor. \`date\` ile bak; işin UTC ${args.son}'de bitmiş olmalı.
Sen ${p} perdesinin editörüsün. Yalnız şu dosyaları düzenle: ${P[p].map(k => `Lore/Oyun/${k}.md`).join(', ')} (gerekirse Lore/Oyun/Kayit.${P[p][0]}.json). git yok, web yok, Godot yok, oyun.json'u yazma.
Oku: plan/01-OMURGA.md, plan/02-SOZLESME.md madde 2, 3, 8; Lore/Oyun/Kayit.json; sonra perdenin dosyaları. \`python3 oyun/araclar/derle.py --rapor\` çıktısında perdeni ilgilendiren uyarılara bak (konup okunmayan / okunup konmayan olgu değerleri, sayı-dışı oranı, boş aylar).
Oyuncu gibi oku ve doğrudan düzelt:
1. İZ. Oyuncu geçmişte yaptığını görmeli. Perdende önceki perdelerin olgularını okuyan en az 12 yer olsun; perdenin koyduğu her olgu değerini ${SONRA[p]} içinde kimse okumuyorsa ya da perde içinde ikinci bir okuma yoksa uygun olaya [eğer: …] paragrafı, danışman sözü ya da seçenek koşulu ekle (yalnız kendi dosyalarına; başka perdede eksik gördüğünü raporla).
2. SEÇİM. "Doğru cevabı" belli olan, ya da iki yolu aynı kapıya çıkan seçenekleri yeniden kur. Bedelsiz seçenek kalmasın.
3. ÇELİŞKİ. Oyuncu kaybetmiş/kazanmış, başka koltukta, başka safta olabilir: kaybedilmiş ilden, ölmüş/sürgündeki kişiden, olmayan ordudan söz eden metni koşula bağla.
4. GEÇİŞ. Çıpa sürümleri uçlarda da akla yatkın mı: hazine 0; ordu 0; bütün harpler kazanılmış, Balkan bizde; saray hâlâ ayakta? Kullanıcının örneği: "Balkanlar'da savaşı kazandık ve Rusları tuttuk; bu Büyük Harp'i engellemez ama bize harpte daha fazla güç tanır."
5. ÜSLUP. Tekrarlanan cümle kalıplarını kır, soyut cümleyi somut ayrıntıyla değiştir, yazım hatalarını düzelt.
6. Sonunda derle.py --dosya her dosyada 0 hata.
Düzeltmeleri küçük bir python betiğiyle toplu yap; az araç çağrısı. Son mesajın en fazla 6 satır.`, { label: `editör:${p}`, phase: 'Kurgu', effort: 'medium' })))
