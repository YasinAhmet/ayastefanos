"""Oyunun bütün seslerini sentezler (dış kayıt yok, telif yok): python3 oyun/araclar/ses.py"""
import os, wave
import numpy as np
SR = 22050
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "ses")
rng = np.random.default_rng(1878)
def t(s): return np.arange(int(SR * s)) / SR
def noise(s): return rng.standard_normal(int(SR * s))
def band(x, lo, hi):
    f = np.fft.rfft(x); q = np.fft.rfftfreq(len(x), 1 / SR)
    w = 1 / (1 + (lo / np.maximum(q, 1)) ** 6) * 1 / (1 + (q / hi) ** 6)
    return np.fft.irfft(f * w, len(x))
def env(n, a, d): x = np.arange(n) / SR; return np.minimum(1, x / a) * np.exp(-np.maximum(0, x - a) / d)
def oda(x, s=0.5, g=0.25):
    h = noise(s) * np.exp(-t(s) / (s / 5)); h = band(h, 120, 4200); h /= np.sqrt((h ** 2).sum())
    n = len(x) + len(h); y = np.fft.irfft(np.fft.rfft(x, n) * np.fft.rfft(h, n), n); y[: len(x)] += x * (1 / g) * 0.25; return y
def yaz(ad, x, tepe=0.8):
    x = x / (np.abs(x).max() + 1e-9) * tepe; k = min(400, len(x) // 8); x[-k:] *= np.linspace(1, 0, k)
    with wave.open(os.path.join(OUT, ad + ".wav"), "wb") as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes((x * 32767).astype("<i2").tobytes())
def kagit(s=0.5):
    x = band(noise(s), 1400, 7000); g = np.interp(np.arange(len(x)), np.linspace(0, len(x), 26), rng.random(26) ** 2.2); return x * g * env(len(x), 0.05, s / 2.2)
def vurus(f, d, s): x = t(s); return np.sin(2 * np.pi * (f * x + f * 0.5 * 0.03 * (1 - np.exp(-x / 0.03)))) * np.exp(-x / d)
os.makedirs(OUT, exist_ok=True)
yaz("kagit", kagit(), 0.45); yaz("sayfa", np.concatenate([kagit(0.32), kagit(0.4) * 1.3]), 0.45)
m = vurus(88, 0.07, 0.5); m += vurus(210, 0.025, 0.5) * 0.5; m[: int(SR * 0.02)] += band(noise(0.02), 500, 5000) * 0.6; yaz("muhur", oda(m, 0.35, 0.3), 0.85)
x = np.zeros(int(SR * 1.1)); p = 0.0
for u in "..- -... .-":
    if u == " ": p += 0.09; continue
    for o in (0.0, 0.035 if u == "." else 0.1):
        i = int((p + o) * SR); k = vurus(1900, 0.006, 0.03) + 0.5 * vurus(3100, 0.004, 0.03); x[i:i + len(k)] += k
    p += 0.075 if u == "." else 0.15
yaz("telgraf", oda(x, 0.25, 0.3), 0.5)
s = 3.2; b = vurus(46, 0.5, s) + 0.7 * band(noise(s), 25, 260) * env(int(SR * s), 0.004, 0.55); b[: int(SR * 0.05)] += band(noise(0.05), 200, 3000) * 0.8; yaz("top", oda(b, 1.6, 0.4), 0.8)
s = 4.0; x = t(s); c = sum(a * np.sin(2 * np.pi * 220 * r * x) * np.exp(-x / d) for r, a, d in ((0.5, .5, 1.8), (1, 1, 1.4), (1.19, .6, 1.1), (1.5, .4, .9), (2, .5, .7), (2.74, .3, .4), (3.76, .15, .25))); yaz("can", oda(c, 1.2, 0.4), 0.5)
x = np.zeros(int(SR * 1.6))
for i, (z, g) in enumerate(((0, 1), (.42, .55), (.56, .55), (.84, 1), (1.26, .8))):
    k = (vurus(105, 0.09, 0.3) + 0.35 * band(noise(0.3), 300, 2500) * np.exp(-t(0.3) / 0.03)) * g; j = int(z * SR); x[j:j + len(k)] += k[: len(x) - j]
yaz("davul", oda(x, 0.6, 0.35), 0.6)
x = band(noise(0.55), 2200, 6500) * (0.4 + 0.6 * np.abs(np.sin(2 * np.pi * 7.5 * t(0.55)))) * env(int(SR * 0.55), 0.03, 0.4); yaz("kalem", x, 0.22)
yaz("tik", vurus(1200, 0.008, 0.06), 0.25)
s = 24.0; a = band(noise(s), 40, 420) * (0.6 + 0.4 * np.sin(2 * np.pi * t(s) / 12)); a /= np.abs(a).max(); a *= 0.5
for i in range(24):  # masadaki saat
    k = vurus(2600 if i % 2 else 2100, 0.006, 0.05) * 0.35; j = int(i * SR); a[j:j + len(k)] += k
k = SR // 2; a[:k] = a[:k] * np.linspace(0, 1, k) + a[-k:] * np.linspace(1, 0, k); a = a[:-k]
with wave.open(os.path.join(OUT, "oda.wav"), "wb") as w:
    w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes((a / np.abs(a).max() * 0.35 * 32767).astype("<i2").tobytes())
# Reddedilen madde: kâğıdın masaya itilişi ve kapanan dosya
x = kagit(0.4) * 0.5; k = vurus(130, 0.045, 0.3) + 0.3 * band(noise(0.3), 300, 1800) * np.exp(-t(0.3) / 0.02); j = int(0.13 * SR); x[j:j + len(k)] += k[: len(x) - j] * 0.9; yaz("ret", oda(x, 0.3, 0.3), 0.6)
print(sorted(os.listdir(OUT)))
