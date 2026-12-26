#!/usr/bin/env python3
"""Arayüz dokularını üretir: python3 oyun/gorsel/doku_uret.py  →  oyun/gorsel/doku/*.png"""
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "doku")
os.makedirs(D, exist_ok=True)
R = np.random.default_rng(1878)

def gurultu(n, us, alt=0.0, yon=(1.0, 1.0)):
    """Kenarları birleşen gürültü: 1/f^us tayfı, 0 ortalama, 1 sapma."""
    fx = np.fft.fftfreq(n) * n * yon[0]; fy = np.fft.fftfreq(n) * n * yon[1]
    r = np.hypot(*np.meshgrid(fx, fy)); r[0, 0] = 1
    g = 1 / r ** us; g[r < alt] = 0; g[0, 0] = 0
    z = np.fft.ifft2(np.fft.fft2(R.standard_normal((n, n))) * g).real
    return (z - z.mean()) / z.std()

def kaydet(ad, rgb, a=None):
    im = np.clip(rgb, 0, 255).astype(np.uint8)
    if a is not None:
        im = np.dstack([im, np.clip(a * 255, 0, 255).astype(np.uint8)])
    Image.fromarray(im).save(os.path.join(D, ad + ".png"))

def renk(h): return np.array([int(h[i:i + 2], 16) for i in (0, 2, 4)], float)
def boya(h, z): return renk(h)[None, None, :] * (1 + z[..., None])

# --- kâğıt karosu ve belgeler (736 = 48 gölge + 640 kâğıt + 48; orta 512 karolanır, kenar payı 112)
N, K = 736, 48
lif = gurultu(512, 0.55, 40); leke = gurultu(512, 1.7); ince = gurultu(512, 0.2, 90)
zk = lif * .016 + leke * .022 + ince * .009
kaydet("kagit", boya("ecdfc2", zk))
ix = (np.arange(N) - 112) % 512
Z = zk[np.ix_(ix, ix)]
yy, xx = np.mgrid[0:N, 0:N].astype(float)
dal = gurultu(N, 1.2, 3) * 1.3
ic = np.minimum.reduce([xx - K, yy - K, N - 1 - K - xx, N - 1 - K - yy]) + dal
maske = np.clip(ic + .5, 0, 1)
g = Image.fromarray((np.pad(np.ones((640, 640)), K) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(15))
g = np.roll(np.asarray(g, float) / 255, 9, 0)
g[:4] = 0; g[-3:] *= .4

def belge(ad, zemin, yanik=.20, cizim=None, kenar="5b3d1c"):
    rgb = boya(zemin, Z)
    y = np.clip(1 - ic / 46, 0, 1) ** 2.2 * yanik * (1 + .25 * gurultu(N, 1.4, 2))
    y = np.clip(y, 0, .8)[..., None]
    rgb = rgb * (1 - y) + renk(kenar) * y
    if cizim:
        im = Image.new("RGBA", (N, N)); cizim(ImageDraw.Draw(im)); c = np.asarray(im, float)
        ca = c[..., 3:] / 255 * np.clip(.82 + .25 * lif[np.ix_(ix, ix)], .3, 1)[..., None]
        rgb = rgb * (1 - ca) + c[..., :3] * ca
    a = maske + (1 - maske) * g * .5
    rgb = rgb * maske[..., None] + renk("120b06") * (1 - maske[..., None])
    kaydet("belge_" + ad, rgb, a)

def cer(d, i, r, w=1): d.rectangle([K + i, K + i, N - 1 - K - i, N - 1 - K - i], outline=r, width=w)
def irade(d):
    cer(d, 11, (150, 106, 38, 235), 3); cer(d, 17, (150, 106, 38, 190), 1)
    for x in (K + 14, N - K - 15):
        for y in (K + 14, N - K - 15):
            d.ellipse([x - 9, y - 9, x + 9, y + 9], fill=(150, 47, 39, 255), outline=(150, 106, 38, 255), width=2)
def telgraf(d):
    d.rectangle([K, K + 10, N - K, K + 15], fill=(150, 47, 39, 210)); d.rectangle([K, K + 18, N - K, K + 19], fill=(150, 47, 39, 190))
    d.rectangle([K, N - K - 14, N - K, N - K - 12], fill=(150, 47, 39, 170))
def nota(d): cer(d, 14, (47, 66, 92, 190), 1); cer(d, 18, (47, 66, 92, 90), 1)
def gazete(d):
    d.rectangle([K + 16, K + 12, N - K - 16, K + 15], fill=(30, 26, 22, 220)); d.rectangle([K + 16, K + 18, N - K - 16, K + 18], fill=(30, 26, 22, 200))
    d.rectangle([K + 16, N - K - 14, N - K - 16, N - K - 14], fill=(30, 26, 22, 160))
def rapor(d): d.line([K + 14, K, K + 14, N - K], fill=(150, 47, 39, 90), width=1)
def defter(d):
    d.rectangle([K, K, K + 9, N - K], fill=(94, 34, 27, 235)); d.line([K + 11, K, K + 11, N - K], fill=(40, 20, 10, 150), width=2)
belge("irade", "f1e5c6", .20, irade); belge("telgraf", "e9d49c", .24, telgraf); belge("nota", "ebe7da", .13, nota, "5a5546")
belge("gazete", "dfd8c6", .16, gazete, "5a5040"); belge("mektup", "efe2c5", .24); belge("rapor", "e5d6b2", .22, rapor); belge("defter", "e8dab8", .24, defter)

# --- meşin panel: aynı 9 parça ölçüsü, pirinç çerçeve ve dikiş
h = gurultu(512, .9, 14); h = -np.abs(h) + .25 * gurultu(512, .2, 60)
isik = (np.roll(h, 1, 0) - np.roll(h, -1, 0)) * .7 + (np.roll(h, 1, 1) - np.roll(h, -1, 1)) * .5
zm = -isik * .10 + gurultu(512, 1.8) * .05
rgb = boya("3a231a", zm[np.ix_(ix, ix)])
duz = np.minimum.reduce([xx - K, yy - K, N - 1 - K - xx, N - 1 - K - yy])
v = np.clip(1 - duz / 60, 0, 1)[..., None] ** 2 * .45; rgb = rgb * (1 - v)
for a, b, c in ((0, 4, "9a7638"), (1, 2, "e0bf78"), (11, 12, "20120c")):
    m = ((duz >= a) & (duz < b))[..., None]; rgb = np.where(m, renk(c), rgb)
koy = np.where(np.minimum(xx - K, N - 1 - K - xx) < np.minimum(yy - K, N - 1 - K - yy), yy, xx)
m = ((duz >= 11) & (duz < 13) & ((koy - 112) % 16 < 10))[..., None]; rgb = np.where(m, renk("a5834a"), rgb)
mm = (duz >= 0).astype(float); kaydet("mesin", rgb * mm[..., None], mm + (1 - mm) * g * .6)

# --- masa: ceviz damarı
d = gurultu(1024, 1.35, 0, (.10, 1.0))
damar = np.sin(d * 5.5) * .10 + gurultu(1024, .5, 30, (.06, 1.0)) * .07 + gurultu(1024, 1.8) * .06
kaydet("masa", boya("2f1e14", damar))

# --- deniz: bakır baskı dalga çizgisi + kâğıt lekesi (gri çarpan, 0.5 = etkisiz değil; doğrudan renk)
n = 512; q = gurultu(n, 2.0, 2); y = np.arange(n)[:, None]
cizgi = np.clip(np.cos(2 * np.pi * (y / 8) + q * 1.6) * 3 - 2.05, 0, 1) * (.55 + .45 * np.clip(gurultu(n, 1.6), -1, 1))
kaydet("deniz", boya("a5bbb4", gurultu(n, 1.7) * .028 + lif * .012 - cizgi * .085))

# --- arazi: kabartma ışığı (kara üstüne çarpılır; beyaz alfa / siyah alfa)
h = gurultu(n, 1.9, 3) + .5 * gurultu(n, 1.4, 12); e = (np.roll(h, 2, 0) - np.roll(h, -2, 0)) + (np.roll(h, 2, 1) - np.roll(h, -2, 1))
e = e / e.std()
kaydet("kabartma", np.where(e[..., None] > 0, renk("fff6de"), renk("35241a")), np.clip(np.abs(e) * .055 + np.abs(ince) * .012, 0, .22))

# --- taramalar (karolanır)
s = np.arange(16); a = ((s[:, None] + s[None, :]) % 16 < 5).astype(float)
kaydet("tarama", np.full((16, 16, 3), 255.), a)
S = 64; im = Image.new("L", (S * 4, S * 4)); dr = ImageDraw.Draw(im)
for i in range(4):
    for j in range(4):
        x = i * 64 + 32 + (j % 2) * 0 + int(R.integers(-9, 10)); y0 = j * 64 + 32 + int(R.integers(-9, 10)); w = int(R.integers(9, 17))
        dr.line([x - w, y0 - w, x + w, y0 + w], fill=255, width=7); dr.line([x - w, y0 + w, x + w, y0 - w], fill=255, width=6)
a = np.asarray(im.resize((S, S), Image.LANCZOS), float) / 255
kaydet("asayis", np.full((S, S, 3), 255.), a)

# --- yumuşak daire gölge, ekran kararması
q = np.hypot(*(np.mgrid[0:128, 0:128] - 63.5)) / 64
kaydet("golge", np.zeros((128, 128, 3)), np.clip(1 - q, 0, 1) ** 1.6 * .75)
u, w = np.mgrid[0:256, 0:256] / 127.5 - 1
kaydet("kararma", np.full((256, 256, 3), 1.) * renk("1c100a"), np.clip((np.abs(u) ** 6 + np.abs(w) ** 6) * .42 + (u * u + w * w) * .05, 0, .6))

# --- mühür: balmumu
n = 512; yy, xx = np.mgrid[0:n, 0:n] - 255.5; r = np.hypot(xx, yy); t = np.arctan2(yy, xx)
dis = 222 + 9 * np.sin(3 * t + .6) + 7 * np.sin(5 * t + 2) + 4 * np.sin(9 * t) + 3 * np.sin(14 * t + 1)
def yum(x, m, g): return 1 / (1 + np.exp(-(x - m) / g))
h = 34 * yum(dis - r, 12, 6) - 20 * yum(166 - r, 0, 3.2) + 7 * np.exp(-((r - 150) / 3.5) ** 2)
h += 6 * np.exp(-((r - 132) / 4) ** 2) * (np.cos(t * 36) > -.2)
h += gurultu(n, 1.7, 3) * 1.6
for _ in range(3):
    h = (h + sum(np.roll(h, i, e) for i in (-1, 1) for e in (0, 1))) / 5
gy, gx = np.gradient(h); nrm = np.sqrt(gx ** 2 + gy ** 2 + 1)
lam = (gx * .5 + gy * .62 + .62) / nrm
par = np.clip(lam, 0, 1) ** 14
rgb = renk("9c2a22")[None, None] * (.42 + .92 * np.clip(lam, 0, 1))[..., None] + 120 * par[..., None] * np.array([1, .8, .7])
a = np.clip(dis - r, 0, 1); gg = np.clip(1 - (np.hypot(xx, yy - 8) - 205) / 46, 0, 1) ** 1.5 * .5
kaydet("muhur", rgb * a[..., None], a + (1 - a) * gg)
print(sorted(os.listdir(D)))
