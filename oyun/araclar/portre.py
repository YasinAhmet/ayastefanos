#!/usr/bin/env python3
"""Tarihî kişi portrelerini tek bir gravür üslubunda üretir.

Kaynak: Lore/Attachments/Images (yoksa game/assets/images). Yüz hatları değiştirilmez;
yalnız ton -> çizgi taraması dönüşümü yapılır.

  python3 oyun/araclar/portre.py                # hepsi + siluetler + KUNYE.md
  python3 oyun/araclar/portre.py enver talat    # yalnız bu kişiler
  python3 oyun/araclar/portre.py --kontakt /tmp/k.jpg
  python3 oyun/araclar/portre.py --kucuk        # elle konan <id>.png'lerin <id>_k.png boyu

Elle konan (512x640 olmayan) <id>.png dosyalarının üzerine yazılmaz.

Gerekenler: pillow, numpy, "opencv-python-headless<5" (5.x'te haar cascade yok)
"""
import json, os, re, sys, unicodedata
from concurrent.futures import ProcessPoolExecutor
import numpy as np
import cv2
from PIL import Image, ImageDraw

KOK = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
KASA = os.path.join(KOK, "Lore/Attachments/Images")
ESKI = os.path.join(KOK, "game/assets/images")
CIKTI = os.path.join(KOK, "oyun/gorsel/portre")
W, H = 512, 640            # büyük boy
KW, KH = 160, 200          # küçük boy
S = 2                      # üst örnekleme
ORAN, YCY = .335, .45      # yüz genişliğinin kadraja oranı, yüz ortasının yüksekliği
KAGIT = np.array([240, 229, 204], np.float32)
MUREKKEP = np.array([40, 26, 16], np.float32)

# id: (dosya, yüz kutusu, ad, ayarlar)
# yüz kutusu: (cx, cy, genişlik) görüntü oranı; None = haar ile bul.
# ayarlar: sapka=(üst, yarı en, kayma) serpuşun kesin kişi alanı (yüz genişliği biriminde),
#          yan = baş hizasında arka planın başladığı yer, omuz = omuz çizgisinin aşağı kayması, tavan = üstü kesin arka plan,
#          oran = yüzün kadrajdaki payı, eri = alttan kâğıda erime aralığı, yum = ek yumuşatma.
KISILER = {
    # sultanlar ve hanedan
    "abdulaziz": ("Abdulaziz (Sultan of the Ottoman Empire).jpg", (0.485, 0.205, 0.205), "Sultan Abdülaziz", dict(sapka=(1.06, .52, -.14), yan=.66)),
    "abdulhamid": ("Abdülhamid II of Turkey.jpg", (.380, .213, .150), "Sultan II. Abdülhamid", dict(sapka=(1.0, .44, .02), oran=.31, yan=.60)),
    "vahdettin": ("1909 10 Resimli Kitab Vahdettin.jpg", (.515, .342, .320), "Sultan VI. Mehmed Vahdettin", dict(sapka=(.93, .42, -.13), yan=.80)),
    "murad_v": ("1840 1904 5murat.jpg", (.505, .317, .300), "Sultan V. Murad", dict(sapka=(.98, .44, -.05))),
    "yusuf_izzeddin": ("1908 10 01 Resimli Kitab Yusuf Izzeddin Efendi.jpg", (.530, .352, .340), "Yusuf İzzeddin Efendi", dict(sapka=(1.0, .42, -.05))),
    # Tanzimat sonu ve '93 Harbi
    "midhat": ("Nadar - Portrait of Midhat Pasha.jpg", (0.585, 0.338, 0.365), "Midhat Paşa", dict(sapka=(.80, .46, .06), yan=.72)),
    "huseyin_avni": ("Huseyin avni pasha.jpg", None, "Hüseyin Avni Paşa", {}),
    "hobart": ("Augustus Charles Hobart-Hampden - Project Gutenberg eText 16296.jpg", None, "Hobart Paşa", dict(sapka=(.80, .40, 0))),
    "osman_pasa": ("GhaziOsmanPasha.jpg", None, "Gazi Osman Paşa", {}),
    "ahmed_muhtar": ("Ahmet muhtar.jpg", (.510, .205, .215), "Gazi Ahmed Muhtar Paşa", dict(sapka=(1.08, .50, 0))),
    "ahmed_vefik": ("Ahmed Vefik Paşa.jpg", (.455, .300, .300), "Ahmed Vefik Paşa", dict(sapka=(.66, .42, 0))),
    "ali_suavi": ("Ali Suavi-2.jpg", (.455, .315, .440), "Ali Suavi", dict(yum=2.6, yan=.75)),
    "hayreddin": ("Hayreddin pasa.jpg", (.514, .245, .300), "Tunuslu Hayreddin Paşa", dict(sapka=(.84, .38, 0))),
    "ignatiyev": ("General Nikolay Ignatev.jpg", None, "General İgnatiyev", {}),
    "disraeli": ("Benjamin Disraeli by Cornelius Jabez Hughes, 1878.jpg", None, "Benjamin Disraeli", dict(yan=1.15)),
    "bismarck": ("Bundesarchiv Bild 146-2005-0057, Otto von Bismarck.jpg", (.450, .360, .480), "Otto von Bismarck", dict(sapka=(.62, .46, .12))),
    # Hamidiye
    "kamil": ("Mehmed Kamil Pasha.jpg", None, "Kıbrıslı Kâmil Paşa", dict(yan=.72)),
    "goltz": ("Goltz-portrait.jpg", (0.5, 0.297, 0.41), "Colmar von der Goltz", dict(sapka=(.77, .40, -.03), yan=.58, omuz=.12)),
    "edhem_pasa": ("Edhem Pasha with aides-de-camp, 1897.jpg", (0.54, 0.31, 0.12), "Edhem Paşa", dict(sapka=(.74, .36, 0), oran=.31, yan=.58, omuz=.22)),
    "tevfik_pasa": ("Ahmed Tevfik Pasha.jpg", (.571, .200, .122), "Ahmed Tevfik Paşa", dict(sapka=(.90, .38, 0), oran=.38, eri=(.64, .83))),
    "ahmed_riza": ("Ahmed Riza Bey.jpg", None, "Ahmed Rıza Bey", {}),
    "sabahaddin": ("1946 Prince Sabahaddin.jpg", (0.605, 0.405, 0.36), "Prens Sabahaddin", dict(yan=.62, omuz=.10)),
    # Meşrutiyet
    "niyazi": ("Ahmed Niyazi Bey.jpg", None, "Resneli Niyazi", dict(yan=1.25)),
    "enver": ("ENPER PASHA WARMINISTER.jpg", (0.48, 0.249, 0.209), "Enver Paşa", dict(sapka=(1.12, .46, -.12), yan=.62, omuz=.12, tavan=1.24)),
    "bahaeddin_sakir": ("Bahaeddinsakir.jpg", (.460, .232, .290), "Doktor Bahaeddin Şakir", dict(yan=.70)),
    "talat": ("Idman19140528TalatBey.jpg", (0.53, 0.335, 0.28), "Talat Paşa", dict(sapka=(.74, .42, .04), yan=.60, omuz=.24)),
    "cemal": ("Djemal Pasha2.png", (.540, .350, .330), "Cemal Paşa", dict(sapka=(1.2, .58, -.17))),
    "cavid": ("Djavid Bey.png", None, "Cavid Bey", {}),
    "mustafa_kemal": ("Mustafa Kemal, 1916.png", (0.55, 0.278, 0.318), "Mustafa Kemal", dict(sapka=(1.20, .68, -.12), yan=1.0)),
    "huseyin_cahid": ("Huseyin cahid.jpg", (.484, .190, .275), "Hüseyin Cahid Bey", {}),
    "mahmud_sevket": ("Mahmud Shevket Pasha.png", None, "Mahmud Şevket Paşa", {}),
    "ahmed_izzet": ("Ahmet İzzet Paşa.jpg", None, "Ahmed İzzet Paşa", {}),
    "fethi": ("Ali Fethy Bey.jpg", (.478, .312, .205), "Fethi Bey", {}),
    "said_halim": ("Großwezir Prinz Said Halim Pascha 1915 C. Pietzner.png", (.505, .330, .290), "Said Halim Paşa", dict(sapka=(1.10, .48, .04), tavan=1.19, yan=.70)),
    "halil_mentese": ("Halil Mentese.jpg", (.480, .245, .350), "Halil Bey (Menteşe)", {}),
    # Cihan Harbi
    "liman": ("Bundesarchiv Bild 183-R02991, Otto Liman von Sanders.jpg", (.600, .268, .280), "Liman von Sanders", dict(sapka=(1.2, .50, -.03))),
    "falkenhayn": ("Erich von Falkenhayn-retouched.jpg", (.555, .278, .360), "Falkenhayn", {}),
    "hafiz_hakki": ("Hafiz Hakki Pasha.jpg", (.500, .228, .310), "Hafız Hakkı Paşa", dict(sapka=(.95, .48, 0), yan=.60, omuz=.26)),
    "halil_kut": ("Halil Pasha.jpg", (.604, .198, .295), "Halil Paşa (Kut)", dict(sapka=(1.0, .46, 0))),
    "fahreddin": ("Ömer Fahreddin Paşa.jpg", None, "Fahreddin Paşa", {}),
    "yakup_cemil": ("1934 11 01 Halkin Sesi Yakub Cemil.jpg", (.445, .495, .690), "Yakup Cemil", dict(sapka=(1.0, .52, .05))),
    "kitchener": ("Horatio Herbert Kitchener, 1st Earl Kitchener of Khartoum, 1901.jpg", None, "Lord Kitchener", dict(sapka=(.96, .58, 0), yan=1.0)),
    "serif_huseyin": ("Hussein bin Ali, Sharif of Mecca.jpg", (.545, .240, .160), "Şerif Hüseyin", dict(oran=.25, yan=.9)),
    "faysal": ("1307109799 king-faisal-i-of-iraq-kopiya.jpg", None, "Emir Faysal", {}),
    # Mütareke
    "damat_ferid": ("Damad Ferid Pasha 1919.jpg", None, "Damat Ferid Paşa", dict(yan=.60)),
    "damat_ferit": ("Damad Ferid Pasha 1919.jpg", None, "Damat Ferid Paşa", dict(yan=.60)),
    "rauf": ("Hüseyin Rauf Orbay.jpg", None, "Rauf Bey", {}),
    "ismet": ("Binbashi Ismet Bey.jpg", (.410, .205, .270), "İsmet Bey", dict(sapka=(1.05, .54, -.08), yan=.62, omuz=.12)),
    "karabekir": ("Kiazim Karabekir Pasha with Djemaliye.jpg", None, "Kâzım Karabekir", dict(yan=.85)),
    "halide_edib": ("Edib Halide.jpg", (.505, .345, .330), "Halide Edib", dict(sapka=(1.12, .54, .03))),
    "salih_pasa": ("Hulusi bey.jpg", (0.5, 0.255, 0.36), "Salih Hulusi Paşa", dict(sapka=(.82, .44, -.20), yan=.58, omuz=.12, tavan=.96)),
    "ali_riza_pasa": ("Ali riza pasa.jpg", (.507, .230, .215), "Ali Rıza Paşa", dict(sapka=(.98, .42, 0))),
}


def yol(ad):
    for k in (KASA, ESKI):
        for bicim in ("NFC", "NFD"):
            p = os.path.join(k, unicodedata.normalize(bicim, ad))
            if os.path.exists(p):
                return p
    return None


def oku(p):
    im = Image.open(p)
    if im.mode in ("RGBA", "LA", "P"):
        im = im.convert("RGBA")
        z = Image.new("RGBA", im.size, (255, 255, 255, 255))
        im = Image.alpha_composite(z, im)
    return np.asarray(im.convert("RGB"))


def yuz_bul(g):
    """Haar ile en güvenilir yüzü bulur; (cx, cy, w) piksel."""
    en = None
    b = 900.0 / max(g.shape)
    gg = cv2.resize(g, None, fx=b, fy=b, interpolation=cv2.INTER_CUBIC)
    gg = cv2.equalizeHist(gg)
    for dosya in ("haarcascade_frontalface_default.xml", "haarcascade_frontalface_alt2.xml", "haarcascade_profileface.xml"):
        c = cv2.CascadeClassifier(cv2.data.haarcascades + dosya)
        r, _, agir = c.detectMultiScale3(gg, 1.05, 4, minSize=(45, 45), outputRejectLevels=True)
        for (x, y, w, h), a in zip(r, np.ravel(agir)):
            puan = float(a) + w / 200.0 - (y / gg.shape[0]) * 3
            if en is None or puan > en[0]:
                en = (puan, (x + w / 2) / b, (y + h * 0.5) / b, w * 0.78 / b)
        if en:
            break
    return en[1:] if en else None


def yumusat(x, s):
    return cv2.GaussianBlur(x, (0, 0), s)


def basamak(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def cizgi(faz, kalin, periyot):
    """faz: çevrim cinsinden alan; kalin: 0..1 mürekkep payı. Kenarı yumuşatılmış çizgi."""
    t = np.abs((faz % 1.0) - 0.5) * 2          # 0 = çizgi ortası
    aa = 1.3 / periyot
    m = 1 - basamak(kalin - aa, kalin + aa, t)
    return m * np.clip(kalin * periyot / 1.0, 0, 1)


def ozne_maskesi(rgb, cx, cy, yw, sapka=None, yan=.92, omuz=0, tavan=None):
    """GrabCut ile kişi/arka plan ayrımı (yumuşak kenar)."""
    h, w = rgb.shape[:2]
    k = 0.25
    kc = cv2.resize(rgb, None, fx=k, fy=k, interpolation=cv2.INTER_AREA)
    hh, ww = kc.shape[:2]
    x, y, f = cx * k, cy * k, yw * k
    m = np.full((hh, ww), cv2.GC_PR_BGD, np.uint8)
    # olası kişi: baş + serpuş + gövde
    cv2.ellipse(m, (int(x), int(y - f * .25)), (int(f * .8), int(f * 1.35)), 0, 0, 360, cv2.GC_PR_FGD, -1)
    g = np.array([[x - f * .55, y + f * .7], [x + f * .55, y + f * .7], [x + f * 1.7, y + f * 1.55],
                  [x + f * 1.9, hh], [x - f * 1.9, hh], [x - f * 1.7, y + f * 1.55]], np.int32)
    cv2.fillPoly(m, [g], cv2.GC_PR_FGD)
    # kesin kişi
    cv2.ellipse(m, (int(x), int(y)), (int(f * .42), int(f * .62)), 0, 0, 360, cv2.GC_FGD, -1)
    cv2.fillPoly(m, [np.array([[x - f * .3, y + f * .8], [x + f * .3, y + f * .8], [x + f * 1.1, hh], [x - f * 1.1, hh]], np.int32)], cv2.GC_FGD)
    # kesin arka plan: başın iki yanı ve omuz çizgisinin üstü
    for yon, ucu in ((-1, 0), (1, ww)):
        xa = x + yon * f * yan
        cv2.fillPoly(m, [np.array([[ucu, 0], [xa, 0], [xa, y + f * (.30 + omuz)], [x + yon * f * (yan + .25), y + f * (.72 + omuz)],
                                   [x + yon * f * 2.1, y + f * (1.12 + omuz)], [ucu, y + f * (1.12 + omuz)]], np.int32)], cv2.GC_BGD)
    if tavan:
        m[:int(max(y - f * tavan, 0))] = cv2.GC_BGD
    if sapka:                          # serpuş: kesin kişi
        ust, en, kay = sapka
        sx = x + kay * f
        cv2.fillPoly(m, [np.array([[sx - f * en, y - f * .30], [sx - f * en * .85, y - f * ust], [sx + f * en * .85, y - f * ust],
                                   [sx + f * en, y - f * .30]], np.int32)], cv2.GC_FGD)
    try:
        cv2.grabCut(kc, m, None, np.zeros((1, 65)), np.zeros((1, 65)), 5, cv2.GC_INIT_WITH_MASK)
    except cv2.error:
        pass
    a = np.isin(m, (cv2.GC_FGD, cv2.GC_PR_FGD)).astype(np.uint8)
    # yüze bağlı tek parça, delikler dolu
    n, et = cv2.connectedComponents(a)
    a = (et == et[int(np.clip(y, 0, hh - 1)), int(np.clip(x, 0, ww - 1))]).astype(np.uint8)
    cek = np.ones((5, 5), np.uint8)
    a = cv2.morphologyEx(cv2.morphologyEx(a, cv2.MORPH_CLOSE, cek, iterations=3), cv2.MORPH_OPEN, cek, iterations=2)
    kont, _ = cv2.findContours(a, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
    a[:] = 0
    cv2.drawContours(a, kont, -1, 1, -1)
    a = cv2.resize(a.astype(np.float32), (w, h), interpolation=cv2.INTER_CUBIC)
    return basamak(.25, .75, yumusat(a, 5))


def kadraj(rgb, kutu, oran=ORAN, ycy=YCY):
    """Yüz genişliği kadrajın `oran`ı olacak biçimde W*S x H*S keser; taşan yer kenar rengiyle dolar."""
    cx, cy, yw = kutu
    ol = W * S * oran / yw
    M = np.array([[ol, 0, W * S * .5 - cx * ol], [0, ol, H * S * ycy - cy * ol]], np.float32)
    kucult = ol < 1
    out = cv2.warpAffine(rgb, M, (W * S, H * S), flags=cv2.INTER_AREA if kucult else cv2.INTER_LANCZOS4,
                         borderMode=cv2.BORDER_REPLICATE)
    var = cv2.warpAffine(np.ones(rgb.shape[:2], np.float32), M, (W * S, H * S), flags=cv2.INTER_LINEAR)
    return out, var, ol


def tonla(rgb, ol, maske, yum=0):
    """Gri ton + yerel kontrast + gürültü giderme. 0..1 (1 = kâğıt)."""
    g = cv2.cvtColor(rgb, cv2.COLOR_RGB2GRAY)
    if ol > 1.6:                      # büyütülmüş taranmış baskı: tram/gren sil
        g = yumusat(g, max(min(ol * .55, 4), yum))
    g = cv2.bilateralFilter(g, 9, 26, 7)
    ic = g[(maske > .5)]
    ic = ic if ic.size > 500 else g
    a, b = np.percentile(ic, (1.5, 98.5))
    f = np.clip((g.astype(np.float32) - a) / max(b - a, 1), 0, 1)
    c = cv2.createCLAHE(2.2, (5, 6)).apply((f * 255).astype(np.uint8)).astype(np.float32) / 255
    f = .45 * f + .55 * c
    f = np.clip(f + .9 * (f - yumusat(f, 5)) + .35 * (f - yumusat(f, 22)), 0, 1)
    return f


def gravur(ton, maske, kucuk=False):
    """ton (1=açık) -> mürekkep yoğunluğu 0..1."""
    h, w = ton.shape
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    d = 1 - ton
    P = 15.0 if kucuk else 9.6               # 2x çözünürlükte çizgi aralığı
    form = yumusat(ton, 26) * 3.2 + yumusat(ton, 9) * .7
    ox, oy = w * .5, h * 2.3                 # hafif kavisli ana tarama (başı saran yaylar)
    r = np.sqrt((xx - ox) ** 2 + (yy - oy) ** 2)
    c, s = np.cos(np.radians(38)), np.sin(np.radians(38))
    f1 = r / P + form
    f2 = (xx * c + yy * s) / (P * 1.04) + form * .8
    f3 = (-xx * s + yy * c) / (P * 1.08) - form * .5
    k1 = np.clip((d - .10) / .90, 0, 1) ** .95 * .74
    k2 = np.clip((d - .44) / .56, 0, 1) * .56
    k3 = np.clip((d - .70) / .30, 0, 1) * .50
    m = 1 - (1 - cizgi(f1, k1, P)) * (1 - cizgi(f2, k2, P) * .92) * (1 - cizgi(f3, k3, P) * .88)
    # kontur kalemi (göz, burun, bıyık, yaka)
    g1, g2 = yumusat(ton, 2.2), yumusat(ton, 6.5)
    kont = np.clip((g2 * .985 - g1 - .025) * 7.5, 0, 1) * (.25 + .75 * maske)
    return m, kont


def dokuma(h, w, tohum=7):
    r = np.random.default_rng(tohum)
    a = r.normal(0, 1, (h, w)).astype(np.float32)
    b = cv2.resize(r.normal(0, 1, (h // 24, w // 24)).astype(np.float32), (w, h), interpolation=cv2.INTER_CUBIC)
    return a * 1.6 + b * 1.7


def zemin_tonu(h, w):
    """Bütün portrelerde aynı, hafif vinyetli arka plan (0..1 koyuluk)."""
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    r = np.sqrt(((xx / w - .5) / .50) ** 2 + ((yy / h - .44) / .52) ** 2)
    return .36 * (1 - basamak(.35, 1.02, r)) + .06


def bas(ton, maske, erime=(.80, .985)):
    """Ton ve maskeden büyük ve küçük baskıyı üretir."""
    h, w = ton.shape
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    d = 1 - ton
    arka = zemin_tonu(h, w)
    # kişinin çevresinde ince ışık halesi: silueti arka plandan ayırır
    hale = np.clip(yumusat(maske, 16) - maske, 0, 1)
    arka = np.clip(arka - hale * .42, 0, 1)
    d = d * maske + arka * (1 - maske)
    # alta ve kenarlara doğru kâğıda eriyen büst
    eri = 1 - basamak(erime[0], erime[1], yy / h + .10 * (np.abs(xx / w - .5) * 2) ** 2)
    kenar = basamak(.030, .085, np.minimum(np.minimum(xx, w - xx) / w, np.minimum(yy, h - yy) / h * 1.2))
    d = d * eri * kenar
    sonuc = []
    for kucuk in (False, True):
        m, kont = gravur(1 - d, maske, kucuk)
        kont = kont * eri * kenar
        yikama = .52 if kucuk else .34          # çizgi altı lavi; küçük boyda okunurluk
        guc = .60 if kucuk else .93
        y = 1 - (1 - yikama * d ** 1.15) * (1 - guc * m) * (1 - .80 * kont)
        y = np.clip(y, 0, 1)[..., None]
        img = KAGIT * (1 - y) + MUREKKEP * y
        sonuc.append(img)
    b = cv2.resize(sonuc[0], (W, H), interpolation=cv2.INTER_AREA)
    k = cv2.resize(sonuc[1], (KW, KH), interpolation=cv2.INTER_AREA)
    k = np.clip(k + .45 * (k - yumusat(k, 1.0)), 0, 255)
    return cerceve(b, W, H), cerceve(k, KW, KH)


def cerceve(img, w, h):
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    v = np.sqrt((xx / w - .5) ** 2 + (yy / h - .5) ** 2)
    img = img * (1 - .10 * basamak(.42, .72, v))[..., None]
    img = img + dokuma(h, w)[..., None] * (1.0 if w > 300 else .6)
    im = Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))
    dr = ImageDraw.Draw(im)
    mk = tuple(int(v) for v in MUREKKEP)
    ara = tuple(int(v) for v in (KAGIT * .35 + MUREKKEP * .65))
    if w > 300:
        dr.rectangle((9, 9, w - 10, h - 10), outline=mk, width=3)
        dr.rectangle((16, 16, w - 17, h - 17), outline=ara, width=1)
    else:
        dr.rectangle((2, 2, w - 3, h - 3), outline=mk, width=1)
        dr.rectangle((5, 5, w - 6, h - 6), outline=ara, width=1)
    return im


def elle_mi(kid):
    """Kullanıcının koyduğu (betiğin ölçüsünde olmayan) resim mi?"""
    p = os.path.join(CIKTI, kid + ".png")
    if not os.path.exists(p):
        return False
    with Image.open(p) as im:
        return im.size != (W, H)


def kucuk_uret(kid):
    """Elle konmuş <id>.png'den 160x200 <id>_k.png üretir (4:5 ortadan kırpar)."""
    im = Image.open(os.path.join(CIKTI, kid + ".png")).convert("RGB")
    w, h = im.size
    nw, nh = min(w, int(h * .8)), min(h, int(w * 1.25))
    im = im.crop(((w - nw) // 2, (h - nh) // 2, (w + nw) // 2, (h + nh) // 2))
    k = np.asarray(im.resize((KW, KH), Image.LANCZOS)).astype(np.float32)
    k = np.clip(k + .4 * (k - yumusat(k, 1.0)), 0, 255).astype(np.uint8)
    Image.fromarray(k).save(os.path.join(CIKTI, kid + "_k.png"), optimize=True)


def yaz(im, ad):
    """Tek renk ailesi olduğundan 64 renkli paletli PNG yeter (dosya ~1/3)."""
    hedef = os.path.join(CIKTI, ad)
    im.quantize(64, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE).save(hedef + ".gecici", format="PNG", optimize=True)
    os.replace(hedef + ".gecici", hedef)


def portre(kid):
    dosya, kutu, ad, ayar = KISILER[kid]
    if elle_mi(kid):
        kucuk_uret(kid)
        return kid, "elle konmuş resim korundu"
    p = yol(dosya)
    if not p:
        return kid, "dosya yok: " + dosya
    rgb = oku(p)
    hh, ww = rgb.shape[:2]
    if kutu:
        kt = (kutu[0] * ww, kutu[1] * hh, kutu[2] * ww)
    else:
        kt = yuz_bul(cv2.cvtColor(rgb, cv2.COLOR_RGB2GRAY))
        if not kt:
            return kid, "yüz bulunamadı"
    oran = ayar.get("oran", ORAN)
    k, var, ol = kadraj(rgb, kt, oran)
    m = ozne_maskesi(k, W * S * .5, H * S * YCY, W * S * oran, ayar.get("sapka"),
                     ayar.get("yan", .92), ayar.get("omuz", 0), ayar.get("tavan"))
    yc = int(H * S * YCY)              # fotoğrafın yan/alt kenarı: keskin kesik yerine kâğıda erisin
    var[:yc] = var[yc]
    m = m * basamak(.5, .98, yumusat(var, 42))
    b, s = bas(tonla(k, ol, m, ayar.get("yum", 0)), m, ayar.get("eri", (.80, .985)))
    yaz(b, kid + ".png")
    yaz(s, kid + "_k.png")
    return kid, "tamam yüz=(%.3f, %.3f, %.3f) büyütme=%.1f" % (kt[0] / ww, kt[1] / hh, kt[2] / ww, ol)


def siluet(tur):
    """Yüzsüz arma: serpuş + omuz silueti. Gerçek bir kişiyi göstermez."""
    h, w = H * S, W * S
    kat = lambda: Image.new("L", (w, h), 0)
    dizi = lambda im, s: yumusat(np.asarray(im).astype(np.float32) / 255, s)
    im = kat()
    d = ImageDraw.Draw(im)
    cx, f, y0 = w / 2, w * .335, h * .45
    d.polygon([(cx - f * .27, y0 + f * .40), (cx + f * .27, y0 + f * .40), (cx + f * .33, y0 + f * .88),
               (cx + f * .80, y0 + f * 1.06), (cx + f * 1.18, y0 + f * 1.24), (cx + f * 1.36, y0 + f * 1.60), (cx + f * 1.46, h),
               (cx - f * 1.46, h), (cx - f * 1.36, y0 + f * 1.60), (cx - f * 1.18, y0 + f * 1.24), (cx - f * .80, y0 + f * 1.06), (cx - f * .33, y0 + f * .88)], fill=255)
    bs = kat()
    s = ImageDraw.Draw(bs)
    s.ellipse((cx - f * .40, y0 - f * .66, cx + f * .40, y0 + f * .44), fill=255)
    s.polygon([(cx - f * .39, y0), (cx + f * .39, y0), (cx + f * .35, y0 + f * .30), (cx + f * .19, y0 + f * .62), (cx - f * .19, y0 + f * .62), (cx - f * .35, y0 + f * .30)], fill=255)
    s.ellipse((cx - f * .22, y0 + f * .42, cx + f * .22, y0 + f * .68), fill=255)
    for yon in (-1, 1):
        s.ellipse((cx + yon * f * .41 - f * .05, y0 - f * .08, cx + yon * f * .41 + f * .05, y0 + f * .17), fill=255)
    sap = kat()
    s = ImageDraw.Draw(sap)
    if tur in ("pasa", "sivil"):                 # fes
        s.polygon([(cx - f * .50, y0 - f * .27), (cx - f * .385, y0 - f * 1.0), (cx + f * .385, y0 - f * 1.0), (cx + f * .50, y0 - f * .27)], fill=255)
        s.ellipse((cx - f * .385, y0 - f * 1.05, cx + f * .385, y0 - f * .95), fill=255)
        s.ellipse((cx - f * .50, y0 - f * .36, cx + f * .50, y0 - f * .18), fill=255)
    elif tur == "zabit":                          # kalpak
        s.rounded_rectangle((cx - f * .56, y0 - f * 1.02, cx + f * .56, y0 - f * .22), radius=int(f * .15), fill=255)
    else:                                         # ecnebi: silindir şapka
        s.polygon([(cx - f * .42, y0 - f * .30), (cx - f * .46, y0 - f * 1.12), (cx + f * .46, y0 - f * 1.12), (cx + f * .42, y0 - f * .30)], fill=255)
        s.ellipse((cx - f * .72, y0 - f * .42, cx + f * .72, y0 - f * .22), fill=255)
    gm, bm, sm = (basamak(.3, .7, dizi(i, q)) for i, q in ((im, 9), (bs, 8), (sap, 4)))
    ma = np.maximum(np.maximum(gm, bm), sm)
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    gol = np.clip(.5 + (xx - cx) / (f * 2.6) + (yy - y0) / (f * 9), 0, 1)     # ışık soldan
    ton = .34 - .20 * gol
    ton = ton * (1 - bm) + (.62 - .34 * gol) * bm                                # baş: açık, düz ton
    ton = ton - .22 * np.clip(yumusat(sm, 14) - sm, 0, 1) * bm                  # serpuş gölgesi
    ton = ton * (1 - sm) + (.30 - .22 * gol) * sm
    ay = kat()
    a = ImageDraw.Draw(ay)
    if tur in ("pasa", "zabit"):
        a.line([(cx - f * .33, y0 + f * .80), (cx - f * .02, y0 + f * .92), (cx + f * .33, y0 + f * .80)], fill=210, width=9)
        for yon in (-1, 1):                      # apolet
            a.line([(cx + yon * f * .50, y0 + f * 1.02), (cx + yon * f * 1.16, y0 + f * 1.27)], fill=255, width=26)
            if tur == "pasa":
                for i in range(12):
                    xa = cx + yon * f * (.92 + i * .036)
                    a.line([(xa, y0 + f * (1.18 + i * .012)), (xa + yon * f * .03, y0 + f * (1.42 + i * .012))], fill=255, width=6)
        for i in range(4):
            yb = y0 + f * (1.06 + i * .17)
            a.ellipse((cx - 10, yb - 10, cx + 10, yb + 10), fill=255)
        if tur == "pasa":                        # sekiz köşeli nişan
            for nx, ny, nr in ((cx + f * .48, y0 + f * 1.38, f * .15), (cx + f * .82, y0 + f * 1.52, f * .10)):
                a.polygon([(nx + (nr if i % 2 == 0 else nr * .5) * np.cos(np.pi * i / 8), ny + (nr if i % 2 == 0 else nr * .5) * np.sin(np.pi * i / 8)) for i in range(16)], fill=255)
    else:
        a.polygon([(cx - f * .27, y0 + f * .76), (cx + f * .27, y0 + f * .76), (cx, y0 + f * 1.62)], fill=255)
        a.polygon([(cx - f * .15, y0 + f * .86), (cx + f * .15, y0 + f * .86), (cx + f * .15, y0 + f * .98), (cx - f * .15, y0 + f * .98)], fill=0)
        for yon in (-1, 1):                      # klapa çizgisi
            a.line([(cx + yon * f * .33, y0 + f * .88), (cx + yon * f * .44, y0 + f * 1.10), (cx + yon * f * .06, y0 + f * 1.66)], fill=110, width=6)
    if tur in ("pasa", "sivil"):                 # püskül
        a.line([(cx, y0 - f * 1.01), (cx + f * .34, y0 - f * .97), (cx + f * .455, y0 - f * .52)], fill=150, width=8)
        a.line([(cx + f * .455, y0 - f * .54), (cx + f * .47, y0 - f * .26)], fill=150, width=22)
    if tur == "ecnebi":
        a.polygon([(cx - f * .425, y0 - f * .37), (cx - f * .43, y0 - f * .48), (cx + f * .43, y0 - f * .48), (cx + f * .425, y0 - f * .37)], fill=80)
    if tur == "zabit":                           # kalpak kıvırcığı
        r = np.random.default_rng(3)
        kiv = yumusat(r.normal(0, 1, (h, w)).astype(np.float32), 7)
        ton = ton + np.clip(kiv / kiv.std(), -1.5, 2) * .085 * sm
    ton = np.clip(ton + dizi(ay, 1.6) * .55 * ma, 0, 1)
    b, k = bas(ton, ma)
    yaz(b, f"_siluet_{tur}.png")
    yaz(k, f"_siluet_{tur}_k.png")


def kunye():
    """KUNYE.md: kaynak dosya + yazar + lisans (Image credits.md'den)."""
    satir = {}
    with open(os.path.join(KOK, "Lore/Attachments/Image credits.md"), encoding="utf-8") as f:
        for l in f:
            if l.startswith("| ") and "](" in l:
                p = [x.strip() for x in re.split(r"(?<!\\)\|", l.strip().strip("|"))]
                satir[unicodedata.normalize("NFC", p[0])] = p
    o = ["# Portre künyesi", "",
         "Portreler `oyun/araclar/portre.py` ile arşiv görüntülerinden üretilmiş gravür üslubunda uyarlamalardır; yüz hatları değiştirilmemiştir.",
         "Kaynaklar Wikimedia Commons'tandır ve ⚠ kasa kaynaklarından (kitaplardan) değildir. Ayrıntı: `Lore/Attachments/Image credits.md`.",
         "CC BY-SA lisanslı görüntülerin uyarlamaları da aynı lisansla paylaşılır.", "",
         "| Portre | Kişi | Kaynak dosya | Yazar | Lisans | Bağlantı |", "|---|---|---|---|---|---|"]
    for kid, v in KISILER.items():
        if not os.path.exists(os.path.join(CIKTI, kid + ".png")):
            continue
        p = satir.get(unicodedata.normalize("NFC", v[0]))
        yz, li, bg = (p[2] or "bilinmiyor", p[3], p[4]) if p and len(p) >= 5 else ("kayıt yok", "**doğrulanmalı**: Image credits.md'de satırı yok", "")
        o.append(f"| {kid}.png | {v[2]} | {v[0]} | {yz} | {li} | {bg} |")
        if p and len(p) >= 5 and "SA" in li:
            o[-1] = o[-1].replace(f"| {li} |", f"| {li} (uyarlama da aynı lisansla) |")
    o += ["", "`_siluet_*.png`: kaynak görüntü yoktur; betikte çizilmiş, yüzsüz genel armalardır.", "",
          "## Kasada adı geçip portre yapılmayan görüntüler", "",
          "| Dosya | Neden |", "|---|---|",
          "| Ahmet Resat.jpg | Yeni Osmanlılardan Reşad Bey'dir, Sultan V. Mehmed Reşad değil (eski oyun yanlış kullanıyordu). |",
          "| 1909 05 10 Sultan Resat Yevmi Culus.jpg | Cülus alayı; yüz seçilmez. |",
          "| 1909 05 10 Sait Pasa Ayastefanos Yat Kulubu Onunde.jpg | Bina önünde uzaktan çekim; yüz seçilmez. |",
          "| 1326 04 22 Serveti Funun Nazim Pasa Bagdat Valisi.jpg | Kalabalık topluluk; kişi ayırt edilmez. |",
          "| (Mehmet) Nâzım Bey.jpg | Altyazısı \"Millici Alay Kumandanı Nâzım Bey\" der; Doktor Nâzım değildir. |",
          "| HüseyinRaufOrbay IstanbulNavalMuseum.jpg | Büst; onun yerine fotoğraf kullanıldı. |"]
    with open(os.path.join(CIKTI, "KUNYE.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(o) + "\n")


def kontakt(hedef, adlar, kucuk=False):
    gw, gh = (KW, KH) if kucuk else (256, 320)
    s = 10 if kucuk else 8
    im = Image.new("RGB", (gw * s, (gh + 14) * ((len(adlar) + s - 1) // s)), "white")
    d = ImageDraw.Draw(im)
    for i, a in enumerate(adlar):
        p = os.path.join(CIKTI, a + ("_k" if kucuk else "") + ".png")
        if os.path.exists(p):
            im.paste(Image.open(p).convert("RGB").resize((gw, gh), Image.LANCZOS), ((i % s) * gw, (i // s) * (gh + 14)))
        d.text(((i % s) * gw + 4, (i // s) * (gh + 14) + gh + 1), a, fill="red")
    im.save(hedef, quality=90)


def main():
    arg = sys.argv[1:]
    hedef = None
    if "--kucuk" in arg:              # yalnız elle konan resimlerin küçük boyunu üret
        for d in sorted(os.listdir(CIKTI)):
            kid = d[:-4]
            if d.endswith(".png") and not kid.endswith("_k") and elle_mi(kid):
                kucuk_uret(kid)
                print(kid, "küçük boy üretildi")
        return
    if "--kontakt" in arg:
        i = arg.index("--kontakt")
        hedef = arg[i + 1]
        del arg[i:i + 2]
    os.makedirs(CIKTI, exist_ok=True)
    adlar = arg or list(KISILER)
    with ProcessPoolExecutor() as h:
        for kid, d in h.map(portre, adlar):
            print(kid, d)
        if not arg:
            list(h.map(siluet, ("pasa", "sivil", "ecnebi", "zabit")))
    kunye()
    if hedef:
        hep = list(adlar) + ([] if arg else ["_siluet_" + t for t in ("pasa", "sivil", "ecnebi", "zabit")])
        kontakt(hedef, hep)
        kontakt(hedef.rsplit(".", 1)[0] + "_k.jpg", hep, True)


if __name__ == "__main__":
    main()
