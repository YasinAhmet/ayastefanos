---
tags: [game-design]
---
# Oyun içeriği rehberi

> [!warning] Bu klasör oyun tasarımıdır, lore değildir
> `Oyun/` klasöründeki dosyalar *Ayastefanos Utancı* oyununun içeriğidir. Olguların zemini kasanın kitaplarıdır ve sayfa bağlantısıyla gösterilir ([[Rules]] ve [[Handbook]] geçerlidir). Seçenekler, sayılar ve `alternatif` işaretli olaylar tasarımdır; buradaki hiçbir şey lore notlarına kanıt olarak taşınmaz.

## Dosyalar

| Dosya | Ne |
|---|---|
| `P0_Onsoz.md` | Oyunun ilk evrakı: masayı ve oyunu tanıtır |
| `P1a.md` … `P6b.md` | Olaylar, perde ve dönem sırasıyla |
| `P7a_Girisim.md`, `P7b_Girisim.md` | Oyuncunun haritadan kendi başlattığı girişimler ve tepkileri |
| `Harekat.md` | Harp sırasında açılan harekât kartları |
| `Haberler.md` | Seçimsiz köşe haberleri |
| `Kayit*.json` | Olgu kaydı: dünyanın hatırladığı her şey ve alabileceği değerler |
| `Kisiler*.json`, `Ordular.json`, `Harpler.json`, `Barislar.json` | Kişiler ve kabineler, ordular, harpler ve cepheler, barış masaları |
| `Dunya.json`, `Gazete.json`, `Sonlar.json` | Dünya takvimi ve yıllık kurallar, yıl sonu manşetleri, sonlar |
| `Gorseller.json` | Görseli olmayan olaylara arşiv resmi eşleştirmesi (`null` = görsel gösterme) |
| `Iz haritasi.md` | **Üretilir:** hangi karar neyi kuruyor, kim okuyor, sonda neye dokunuyor |

## Oyunun iskeleti

- **Çıpalar** her oyunda gelir: 1875 iflası, 1876 taht krizi, 93 Harbi, Ayastefanos ve Berlin, Makedonya düğümü, 1908 dalgası, Trablus, Balkan fırtınası, Büyük Harp, harbin kapıya gelişi, Rusya'nın çözülmesi, hesap. Oyuncu çıpanın gelmesini değiştiremez; hangi sürümünün, nasıl bir memlekete geleceğini belirler.
- **Olgular** (`misir = ingiliz`) perdeler arasında taşınan hafızadır. Bir olay bir olguyu okuduğunda oyun, onu kuran kararı "◂ Çünkü …" satırıyla kendiliğinden gösterir.
- **Koltuk** (`saray`, `cemiyet`, `ahrar`, `mutareke`) masada kimin oturduğudur.

## Bir olay nasıl yazılır

```markdown
### 1882-07 · İskenderiye'nin topları
`id: misir_bombardiman` · `tur: zorunlu` · `yer: misir` · `iplik: misir` · `yuva: misir_1882`
`kosul: misir = hidiv`
Olay metni. [[Mısır]] gibi bağlantılar oyundaki sözlüğü açar.
[eğer: iliski.IN < 0] Yalnız koşul tutarsa görünen paragraf.
💬 said_pasa: "Danışmanın sözü."
> Kaynak: [[Kitap (Yazar)#p. 12|Yazar, *Kitap*, p. 12]] · *Türk kaynağı*
1. **İskenderiye'ye asker gönderin.** (tarihî) [koşul: hazine >= 15]
   `hazine -10; iliski IN -15; olgu misir = osmanli; sira misir_nota +4ay`
   → Kararın ardından ne olduğu.
   ◦ iz: Mısır'a asker gönderdiniz.
? Tarihte: gerçekte ne olduğu.
```

- **tur:** `zorunlu` · `evrak` (`bitis:` ve `ihmal:` ile süreli) · `tepki` (yalnız `sira` ile gelir) · `girisim` (haritadan başlatılır) · `harekat` · `haber`.
- **yuva:** aynı anın sürümleri; koşulu tutan ilki gelir, sonuncusu koşulsuzdur.
- **Koşullar:** `hazine >= 20`, `misir = ingiliz`, `iliski.IN < 0`, `guven.arap >= 40`, `tutan.kars = RU`, `sahip.misir = OS`, `asayis.selanik < 40`, `ordu.o3.guc >= 50`, `kisi.enver.tutum >= 60`, `kisi.midhat = surgun`, `koltuk = saray`, `hat.trakya >= 3`, `skor.balkan >= 20`, `yil >= 1900`; `&`, `|`, `!`, parantez.
- **Etkiler** (`;` ile ayrılır): `hazine -8` · `olgu misir = ingiliz` · `iliski IN +10` · `guven arap -8` · `il kars RU` (devir) · `il misir ~IN` (işgal) · `asayis selanik -10` · `ordu o3 guc -12` · `ordu o3 kumandan = enver` · `kisi enver tutum +10` · `kisi midhat = surgun` · `koltuk cemiyet` · `harp balkan basla` · `cephe trakya +10` · `baris londra` · `nufus ermeni -20% @dogu olum` · `sira olay_id +4ay` · `eger (koşul): etki; etki` · `son`.

## Dikkat edilecekler

- Her satır kendi paragrafıdır; `[eğer: …]` yalnız kendi satırını bağlar.
- `eger (koşul): a; b; c` satırın kalanını da koşula alır. Yalnız ilk etki koşulluysa süslü parantez yaz: `eger (koşul): {a}; b; c`.
- Ordular: `o1` Hassa, `o2` Trakya/Tuna, `o3` Doğu (Erzurum), `o4` Suriye, `o5` Rumeli (Selanik), `o6` Irak, `o7` Arnavutluk kaleleri/Garp, `o8` Hicaz, `o9` Trablus.
- Ölmüş ya da sürgündeki danışman kendiliğinden susar. Sürgünden konuşsun istiyorsan satırına `[eğer: kisi.midhat = surgun]` yaz.
- **Tempo:** "Özlü" tempoda yalnız ağır kararlar masaya gelir; ağırlığı derleyici hesaplar (çıpa, harp, barış, koltuk, insanların öldüğü kararlar ve izi çok yerde okunanlar). Ötekilerde kâtip tarihî seçeneği uygular ve köşede haber verir.
- Kitlesel ölüm ödüllendirilmez; önleyen yol her zaman oynanabilir olmalıdır.

## Değiştirmek istersen

Olayı Obsidian'da düzenle, sonra proje kökünde:

```bash
python3 oyun/araclar/derle.py --dosya P2a.md
```

Hata yoksa oyunun verisini yeniden üret:

```bash
python3 oyun/araclar/derle.py --yaz --rapor
```
