#!/usr/bin/env python3
"""Ayastefanos Utancı içerik derleyicisi: Lore/Oyun/{*.md,*.json} -> oyun/veri/oyun.json

    derle.py                      her şeyi denetle
    derle.py --dosya P2a.md       yalnız o dosyanın hatalarını göster (birden çok ad verilebilir)
    derle.py --yaz                oyun.json'u yaz, görselleri kopyala (hata varsa yazmaz)
    derle.py --yaz --eksik-tamam  hatalı etki/seçenek/olayı atlayıp yine de yaz
    derle.py --cikti <yol>        çıktıyı başka yere yaz (--yaz olmadan da; görsel kopyalamaz)
    derle.py --rapor [--json]     KPI raporu
    derle.py --uyari              uyarıların hepsini göster
Sözleşme: plan/02-SOZLESME.md madde 2-5 ve 8.
"""
import argparse
import difflib
import glob
import hashlib
import json
import os
import re
import signal
import sys
import unicodedata
from collections import Counter, defaultdict

sys.stdout.reconfigure(encoding="utf-8")
sys.dont_write_bytecode = True
if hasattr(signal, "SIGPIPE"):
    signal.signal(signal.SIGPIPE, signal.SIG_DFL)   # `| head` ile kırılmasın
KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LORE = os.path.join(KOK, "Lore")
KAYNAK = os.path.join(LORE, "Oyun")
IMG_SRC = os.path.join(LORE, "Attachments", "Images")
CREDITS_SRC = os.path.join(LORE, "Attachments", "Image credits.md")
OUT_IMG = os.path.join(KOK, "oyun", "gorsel", "olay")
KUNYE = os.path.join(KOK, "oyun", "gorsel", "KUNYE.md")
CIKTI = os.path.join(KOK, "oyun", "veri", "oyun.json")
ORNEK = os.path.join(KOK, "oyun", "veri", "ornek.json")
MAX_IMG = 900

LINK = re.compile(r"!?\[\[([^\]|#\\]*)(?:#([^\]|\\]*))?\\?(?:\|([^\]]*))?\]\]")
HEAD = re.compile(r"^#{1,6} (.+?)\s*$", re.M)

TURLER = {"zorunlu", "evrak", "tepki", "girisim", "harekat", "haber", "son_karti"}
DEVLET = set("RU IN FR AL AV IT YU BU SR RO AB RS".split())
GUVEN = set("ermeni arap kurt rum bulgar arnavut turk yahudi".split())
NUFUS = GUVEN | {"diger"}
KOLTUK = set("saray cemiyet ahrar mutareke".split())
DURUM = set("gorevde bosta surgun oldu".split())
HARPLER = set("rus93 yunan97 trablus balkan buyuk itilaf tarafsiz".split())
CEPHELER = set("tuna kafkas93 teselya trablus trakya makedonya arnavutluk kafkas canakkale irak filistin hicaz trakya15 selanik16".split())
BARISLAR = set("ayastefanos berlin yunan97 usi londra bukres hesap_maglup hesap_galip hesap_tarafsiz".split())
GOREV = set("sadrazam maliye harbiye bahriye hariciye dahiliye hukumdar".split())
KAYNAK_AD = {"mesruluk": "mesruiyet", "prestij": "itibar"}
OBEK = {"anadolu": ["Anadolu"], "dogu": ["Doğu"], "rumeli": ["Rumeli"], "arap": ["Arabistan", "Irak"],
        "irak": ["Irak"], "adalar": ["Adalar"], "afrika": ["Afrika"], "payitaht": ["Payitaht"],
        "hepsi": ["Anadolu", "Doğu", "Rumeli", "Arabistan", "Irak", "Adalar", "Afrika", "Payitaht"]}


def ascii_(s):
    s = s.replace("ı", "i").replace("İ", "I").replace("−", "-")
    return "".join(c for c in unicodedata.normalize("NFKD", s) if not unicodedata.combining(c))


def kimlik(s):
    return re.sub(r"[\s-]+", "_", ascii_(s.strip()).lower())


# ------------------------------------------------------------- iletiler

class Ileti:
    def __init__(self):
        self.hatalar, self.uyarilar = [], []

    def ekle(self, liste, yer, msg):
        if (yer, msg) not in liste:
            liste.append((yer, msg))

    def hata(self, yer, msg):
        self.ekle(self.hatalar, yer, msg)

    def uyari(self, yer, msg):
        self.ekle(self.uyarilar, yer, msg)


I = Ileti()


def oner(ad, adaylar, n=3):
    y = difflib.get_close_matches(ad, list(adaylar), n=n, cutoff=0.55)
    if y:
        return " Bunu mu demek istediniz: " + ", ".join(y) + "?"
    if 0 < len(adaylar) <= 14:
        return " Geçerli: " + ", ".join(sorted(adaylar)) + "."
    return ""


# ------------------------------------------------------------- kasa

def kasa():
    d = {}
    for kok, alt, ad in os.walk(LORE):
        alt[:] = [a for a in alt if a not in ("Raw", ".obsidian")]
        for n in ad:
            d.setdefault(unicodedata.normalize("NFC", n[:-3] if n.endswith(".md") else n), os.path.join(kok, n))
    return d


FILES = kasa()
_bas, _say = {}, {}


def norm(h):
    return re.sub(r"\s+", " ", h).strip().lower()


def basliklar(yol):
    if yol not in _bas:
        _bas[yol] = {norm(h) for h in HEAD.findall(open(yol, encoding="utf-8").read())}
    return _bas[yol]


def sayfalar(kitap):
    if kitap not in _say:
        d, yol = {}, FILES.get(kitap)
        if yol and yol.endswith(".md"):
            p = re.split(r"^#{2,3} ((?:p|loc)\. \d+)\s*$", open(yol, encoding="utf-8").read(), flags=re.M)
            for i in range(1, len(p), 2):
                d[norm(p[i])] = p[i + 1]
        _say[kitap] = d
    return _say[kitap]


def dosya_bul(hedef):
    h = unicodedata.normalize("NFC", hedef.strip())
    b = os.path.basename(h)
    return FILES.get(b) or FILES.get(os.path.splitext(b)[0] if b.endswith(".md") else b)


def bag_denetle(yer, hedef, bas, kaynak=True):
    yol = dosya_bul(hedef)
    if not yol:
        (I.hata if kaynak or bas else I.uyari)(yer, f"kırık bağlantı [[{hedef}]]." + oner(hedef.strip(), FILES))
        return None
    if bas and yol.endswith(".md") and norm(bas) not in basliklar(yol):
        m = re.match(r"(p|loc)\. (\d+)", norm(bas))
        ek = ""
        if m:
            say = [int(x.split()[1]) for x in sayfalar(os.path.basename(yol)[:-3]) if x.startswith(m[1] + ".")]
            if say:
                ek = " En yakın: " + ", ".join(f"{m[1]}. {x}" for x in sorted(say, key=lambda x: abs(x - int(m[2])))[:3])
            else:
                ek = " Bu kitap " + ("loc. N" if m[1] == "p" else "p. N") + " ile sayfalanıyor olabilir."
        I.hata(yer, f"sayfa/başlık yok: [[{hedef}#{bas}]].{ek}")
    return yol


# ------------------------------------------------------------- metin

SOZLUK_REF = set()


def bbcode(s, sozluk=True):
    def rep(m):
        hedef = m[1].strip()
        etiket = m[3] or hedef
        yol = dosya_bul(hedef) or ""
        if sozluk and yol.endswith(".md") and os.sep + "Converted" + os.sep not in yol and os.sep + "Game Design" + os.sep not in yol \
                and os.sep + "Oyun" + os.sep not in yol:
            ad = os.path.basename(yol)[:-3]
            SOZLUK_REF.add(ad)
            return f"[url=codex:{ad}]{etiket}[/url]"
        return etiket
    s = LINK.sub(rep, s)
    s = re.sub(r"\*\*(.+?)\*\*", r"[b]\1[/b]", s)
    return re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"[i]\1[/i]", s)


def duz(s):
    s = LINK.sub(lambda m: m[3] or (m[1] + (f", {m[2]}" if m[2] else "")), s)
    s = re.sub(r"\[/?(?:b|i|url[^\]]*)\]", "", s)
    return re.sub(r"\s+", " ", s.replace("*", "").replace("`", "")).strip()


def benzer(q, sayfa):
    qn, pn = (re.sub(r"[\s\-­]+", " ", x.replace("’", "'").replace("‘", "'").replace("“", '"').replace("”", '"')).strip().lower()
              for x in (q, sayfa))
    if not pn:
        return 0.0
    if qn in pn:
        return 100.0
    try:
        from rapidfuzz import fuzz
        return fuzz.partial_ratio(qn, pn)
    except ImportError:
        k = set(re.findall(r"\w{4,}", qn))
        return 100.0 * len(k & set(re.findall(r"\w{4,}", pn))) / max(1, len(k))


# ------------------------------------------------------------- kayıt (bilinen kimlikler)

class Kayit:
    def __init__(self):
        self.olgular, self.kaynaklar = {}, {}
        self.iller, self.bolge = set(), defaultdict(list)
        self.devletler, self.kisiler, self.ordular = set(DEVLET), set(), {f"o{i}" for i in range(1, 10)}
        self.harpler, self.cepheler, self.barislar = set(HARPLER), set(CEPHELER), set(BARISLAR)
        self.yerler, self.olaylar = set(), {}


K = Kayit()

# okuma/yazma kayıtları: (kim=dosya, olay)
OKU, KOY = defaultdict(set), defaultdict(set)     # (olgu, deger) -> {dosya}
OKU_OLGU = defaultdict(set)                       # olgu -> {(dosya, olay)}
SEC_REF, SIRA_REF, BARIS_REF = [], [], []         # (yer, dosya, id, n|etki)


# ------------------------------------------------------------- koşul

class Bozuk(Exception):
    pass


TOKEN = re.compile(r"\s*(\d{4}-\d{1,2}(?!\d)|-?\d+(?:\.\d+)?(?![\w.])|>=|<=|!=|==|=|>|<|&&|\|\||&|\||!|\(|\)|[^\W\d][\w.]*|\d\w*)", re.U)
ISLEC = ("=", "!=", ">=", "<=", ">", "<")


class Kosul:
    def __init__(self, metin, yer, dosya, olay):
        s = metin.replace("≥", ">=").replace("≤", "<=").replace("≠", "!=").replace("−", "-").replace("\\|", "|").replace("`", "")
        s = re.sub(r"\s+(?:ya da|veya)\s+", " | ", s)
        s = re.sub(r"\s+ve\s+", " & ", s)
        s = re.sub(r"\bde[ğg]il\s+", "!", s)
        self.t, p = [], 0
        s = s.strip()
        while p < len(s):
            m = TOKEN.match(s, p)
            if not m:
                if not s[p:].strip():
                    break
                raise Bozuk(f"'{s[p:p + 20]}' okunamadı")
            self.t.append({"==": "=", "&&": "&", "||": "|"}.get(m[1], m[1]))
            p = m.end()
        self.i, self.yer, self.dosya, self.olay = 0, yer, dosya, olay

    def bak(self, n=0):
        return self.t[self.i + n] if self.i + n < len(self.t) else None

    def al(self, ne=None):
        x = self.bak()
        if x is None or (ne and x != ne):
            raise Bozuk(f"{ne or 'devamı'} bekleniyordu, '{x or 'satır sonu'}' geldi")
        self.i += 1
        return x

    def coz(self):
        d = self.veya()
        if self.bak() is not None:
            raise Bozuk(f"beklenmeyen '{self.bak()}'")
        return d

    def veya(self):
        a = [self.ve()]
        while self.bak() == "|":
            self.al()
            a.append(self.ve())
        return a[0] if len(a) == 1 else {"op": "or", "a": a}

    def ve(self):
        a = [self.tek()]
        while self.bak() == "&":
            self.al()
            a.append(self.tek())
        return a[0] if len(a) == 1 else {"op": "and", "a": a}

    def tek(self):
        x = self.bak()
        if x == "!":
            self.al()
            return {"op": "not", "a": self.tek()}
        if x == "(":
            self.al()
            d = self.veya()
            self.al(")")
            return d
        if x is None:
            raise Bozuk("koşul yarım kalmış")
        yol = self.al()
        if self.bak() not in ISLEC:
            raise Bozuk(f"'{yol}' sonrasında karşılaştırma yok (ör. {yol} = deger)")
        c = self.al()
        v = self.al()
        if v in ISLEC or v in "()&|!":
            raise Bozuk(f"'{yol} {c}' sonrasında değer yok")
        d = [self.cmp(yol, c, v)]
        while c == "=" and self.bak() == "|" and re.fullmatch(r"\w+", self.bak(1) or "") and self.bak(2) not in ISLEC:
            self.al()   # misir = ingiliz | ortak
            d.append(self.cmp(yol, c, self.al()))
        return d[0] if len(d) == 1 else {"op": "or", "a": d}

    def cmp(self, yol, c, v):
        if yol.lower() == "tarih":
            m = re.match(r"(\d{4})(?:-(\d+))?$", v)
            if not m:
                raise Bozuk("tarih YYYY-AA biçiminde olmalı")
            y, a = int(m[1]), int(m[2] or 1)
            s = lambda o, p, q: {"op": "cmp", "c": o, "sol": p, "sag": q}
            if c in ("=", "!="):
                d = {"op": "and", "a": [s("=", "yil", y), s("=", "ay", a)]}
                return d if c == "=" else {"op": "not", "a": d}
            return {"op": "or", "a": [s(c[0], "yil", y), {"op": "and", "a": [s("=", "yil", y), s(c, "ay", a)]}]}
        yol = yol_duzelt(yol)
        sayi = re.fullmatch(r"-?\d+(\.\d+)?", v)
        deger = (float(v) if "." in v else int(v)) if sayi else ascii_(v)
        deger = yol_denetle(yol, c, deger, self)
        return {"op": "cmp", "c": c, "sol": yol, "sag": deger}


def yol_duzelt(yol):
    p = [ascii_(x) for x in yol.split(".")]
    p[0] = p[0].lower()
    if p[0] in ("olgu", "kaynak") and len(p) == 2:
        p = p[1:]
    if p[0] == "ilişki":
        p[0] = "iliski"
    if p[0] == "kisi" and len(p) == 3 and p[2] == "durum":
        p = p[:2]
    if p[0] == "cephe" and len(p) == 2:
        p[0] = "hat"
    if len(p) == 1 and p[0] in KAYNAK_AD:
        p[0] = KAYNAK_AD[p[0]]
    if p[0] == "olum":
        p[0] = "olu"
    p[1:] = [x.upper() if p[0] in ("iliski", "toprak", "il_sayisi") else x.lower() for x in p[1:]]
    return ".".join(p)


def iste(ad, kume, tur):
    if ad not in kume:
        raise Bozuk(f"kayıtsız {tur} '{ad}'." + oner(ad, kume))


def sayi_iste(yol, v):
    if isinstance(v, str):
        raise Bozuk(f"{yol} sayıyla karşılaştırılır, '{v}' değil")


def yol_denetle(yol, c, v, k):
    p = yol.split(".")
    b = p[0]
    if len(p) == 1:
        if b in K.kaynaklar or b in ("yil", "ay"):
            sayi_iste(yol, v)
        elif b == "koltuk":
            v = str(v).lower()
            iste(v, KOLTUK, "koltuk")
        elif b in K.olgular:
            v = str(v).lower()
            if c not in ("=", "!="):
                raise Bozuk(f"{b} bir olgudur; yalnız = ve != ile okunur")
            if v not in K.olgular[b]["degerler"]:
                raise Bozuk(f"'{v}' {b} olgusunun değeri değil. Geçerli: {', '.join(K.olgular[b]['degerler'])}"
                            " (yeni değer için Kayit.<paket>.json)")
            OKU[(b, v)].add(k.dosya)
            OKU_OLGU[b].add((k.dosya, k.olay))
        else:
            raise Bozuk(f"kayıtsız olgu '{b}'." + oner(b, set(K.olgular) | set(K.kaynaklar) | {"koltuk", "yil", "ay"}))
        return v
    x = p[1]
    if b == "iliski":
        iste(x, K.devletler, "devlet")
        sayi_iste(yol, v)
    elif b == "guven":
        iste(x, GUVEN, "topluluk")
        sayi_iste(yol, v)
    elif b in ("tutan", "sahip"):
        iste(x, K.iller, "il")
        v = str(v).upper()
        iste(v, K.devletler, "devlet")
    elif b == "asayis":
        iste(x, K.iller, "il")
        sayi_iste(yol, v)
    elif b == "ordu":
        iste(x, K.ordular, "ordu")
        if len(p) != 3 or p[2] not in ("guc", "moral", "ikmal", "kumandan", "yer", "ust"):
            raise Bozuk(f"{yol}: ordu.{x}.guc | .moral | .ikmal | .kumandan | .yer")
        if p[2] in ("guc", "moral", "ikmal", "ust"):
            sayi_iste(yol, v)
        elif p[2] == "kumandan":
            iste(v, K.kisiler, "kişi")
    elif b == "kisi":
        iste(x, K.kisiler, "kişi")
        if len(p) == 3 and p[2] == "tutum":
            sayi_iste(yol, v)
        elif len(p) == 2:
            iste(v, DURUM, "kişi durumu")
        else:
            raise Bozuk(f"{yol}: kisi.{x}.tutum ya da kisi.{x} = {'|'.join(sorted(DURUM))}")
    elif b == "harp":
        iste(x, K.harpler, "harp")
        iste(v, {"yok", "suruyor", "bitti"}, "harp durumu")
    elif b == "hat":
        iste(x, K.cepheler, "cephe")
        sayi_iste(yol, v)
    elif b == "skor":
        iste(x, K.harpler, "harp")
        sayi_iste(yol, v)
    elif b == "sec":
        sayi_iste(yol, v)
        SEC_REF.append((k.yer, k.dosya, x, v))
    elif b in ("nufus", "olu", "goc"):        # çekirdek (durum.gd) bunları da okur
        iste(x, NUFUS | {"toplam"}, "nüfus grubu")
        sayi_iste(yol, v)
    elif b in ("toprak", "il_sayisi"):
        x = x.upper()
        iste(x, K.devletler, "devlet")
        sayi_iste(yol, v)
    elif b == "baski":
        iste(x, K.cepheler, "cephe")
        sayi_iste(yol, v)
    else:
        raise Bozuk(f"bilinmeyen yol '{yol}'." + oner(b, {"iliski", "guven", "tutan", "sahip", "asayis", "ordu", "kisi", "harp", "hat", "skor", "sec"}))
    return v


BOZUK_K = {"op": "bozuk"}


def kosul(metin, yer, dosya, olay=""):
    if metin is None or isinstance(metin, (dict, list)):
        return metin or None
    s = str(metin).strip().strip("`").strip()
    if s in ("", "-", "—", "true", "True") or kimlik(s) in ("yok", "kosulsuz", "her_zaman"):
        return None
    try:
        return Kosul(s, yer, dosya, olay).coz()
    except Bozuk as e:
        I.hata(yer, f"koşul `{s}`: {e}")
        return BOZUK_K


# ------------------------------------------------------------- etki

def bol(s):
    """';' ile böl, parantez/süslü içini koru."""
    d, cur, out = 0, "", []
    for ch in s:
        if ch in "({":
            d += 1
        elif ch in ")}":
            d -= 1
        if ch == ";" and d <= 0:
            out.append(cur)
            cur = ""
        else:
            cur += ch
    return [x.strip() for x in out + [cur] if x.strip()]


EGER = re.compile(r"^e[ğg]er\s*:?\s*(.+)$", re.I | re.S)


def eger_ayir(s):
    """'(kosul): gövde' ya da 'kosul: gövde' -> (kosul, gövde)"""
    s = s.strip()
    if s.startswith("("):
        d = 0
        for i, ch in enumerate(s):
            d += (ch == "(") - (ch == ")")
            if d == 0:
                kalan = s[i + 1:].lstrip()
                if kalan.startswith(":"):
                    return s[1:i], kalan[1:]
                break
    k, sep, g = s.partition(":")
    if not sep:
        raise Bozuk("eger (koşul): etki biçiminde ':' yok")
    return k, g


def etkiler(metin, yer, dosya, olay=""):
    """Etki metni -> liste. eger kendi satırının/parçasının kalanını kapsar."""
    if metin is None:
        return []
    if isinstance(metin, list):
        out = []
        for x in metin:
            out += [x] if isinstance(x, dict) else etkiler(x, yer, dosya, olay)
        return out
    out = []
    for satir in str(metin).split("\n"):
        out += etki_satir(satir.strip().strip("`"), yer, dosya, olay)
    return out


def etki_satir(s, yer, dosya, olay):
    out, hedef = [], None
    hedef = out
    for p in bol(s):
        m = EGER.match(p)
        a = re.match(r"^(?:aksi(?: halde)?|de[ğg]ilse|yoksa)\s*:\s*(.*)$", p, re.I | re.S)
        try:
            if m:
                k, g = eger_ayir(m[1])
                kt = kosul(k, yer, dosya, olay)
                dug = {"t": "eger", "k": kt, "etki": []}
                g = g.strip()
                if kt is not BOZUK_K:
                    out.append(dug)
                if g.startswith("{"):
                    dug["etki"] = etki_satir(g.strip("{} "), yer, dosya, olay)
                    hedef = out
                else:
                    hedef = dug["etki"]
                    hedef += etki_tek(g, yer, dosya, olay) if g else []
                continue
            if a:
                son = next((x for x in reversed(out) if x["t"] == "eger"), None)
                if not son:
                    raise Bozuk("aksi'den önce eger yok")
                g = a[1].strip()
                if g.startswith("{"):
                    son["degilse"] = etki_satir(g.strip("{} "), yer, dosya, olay)
                    hedef = out
                else:
                    hedef = son["degilse"] = []
                    hedef += etki_tek(g, yer, dosya, olay)
                continue
            hedef += etki_tek(p, yer, dosya, olay)
        except Bozuk as e:
            I.hata(yer, f"etki `{p}`: {e}")
    return out


SAYI = r"([+-]?\s*\d+)"


def tam(s):
    return int(re.sub(r"\s+", "", s))


def il_listesi(s):
    out = []
    for x in re.split(r"[,\s]+", s.strip()):
        if not x:
            continue
        x = ascii_(x).lower()
        if x.lstrip("@") in OBEK and (x.startswith("@") or x not in K.iller):
            for b in OBEK[x.lstrip("@")]:
                out += K.bolge[b]
        else:
            iste(x.lstrip("@"), K.iller, "il")
            out.append(x.lstrip("@"))
    if not out:
        raise Bozuk("il yok (il id'si ya da @anadolu @dogu @rumeli @arap @irak @adalar @afrika @hepsi)")
    return out


ALT = r"[@\w, ]+?"


def etki_tek(p, yer, dosya, olay):
    p = p.strip().rstrip(".").strip()
    if not p or p in ("-", "—") or kimlik(p) in ("yok", "etki_yok"):
        return []
    p = p.replace("−", "-").replace("–", "-").replace("→", " ").strip()
    p = re.sub(r"\s+", " ", ascii_(p))
    kel = re.match(r"\w+", p)
    if not kel:
        raise Bozuk("okunamadı")
    b = kel[0].lower()
    if p[kel.end():kel.end() + 1] == "." and b in ("iliski", "guven", "asayis", "ordu", "kisi", "il", "harp", "cephe", "olgu", "kaynak", "hat"):
        bas, _, son = p.partition(" ")
        p = bas.replace(".", " ") + " " + son
    kal = p[kel.end():].strip().lstrip(":").strip()
    b = KAYNAK_AD.get(b, b)

    if b == "kaynak":
        return etki_tek(kal, yer, dosya, olay)
    if b in K.kaynaklar and (m := re.fullmatch(r"(=)?\s*" + SAYI, kal)):
        return [{"t": "kaynak", "id": b, ("v" if m[1] else "d"): tam(m[2])}]
    if b in ("iliski", "guven") or kel[0] in DEVLET:
        if kel[0] in DEVLET:
            kal, b = p, "iliski"
        c = re.findall(r"([A-Za-z]\w*)\s*" + SAYI + r"[\s,]*", kal)
        if not c or re.sub(r"([A-Za-z]\w*)\s*" + SAYI + r"[\s,]*", "", kal).strip():
            raise Bozuk(f"biçim: {b} {'IN' if b == 'iliski' else 'arap'} +10")
        out = []
        for x, n in c:
            x = x.upper() if b == "iliski" else x.lower()
            iste(x, K.devletler if b == "iliski" else GUVEN, "devlet" if b == "iliski" else "topluluk")
            out.append({"t": b, "id": x, "d": tam(n)})
        return out
    if b == "asayis":
        m = re.fullmatch(rf"({ALT})\s*{SAYI}", kal)
        if not m:
            raise Bozuk("biçim: asayis selanik -10")
        return [{"t": "asayis", "id": x, "d": tam(m[2])} for x in il_listesi(m[1])]
    if b == "olgu" or (b in K.olgular and re.match(r"=", kal)):
        m = re.fullmatch(r"(\w+)\s*(?:=|\s)\s*(\w+)", kal if b == "olgu" else p)
        if not m:
            raise Bozuk("biçim: olgu misir = ingiliz")
        o, v = m[1].lower(), m[2].lower()
        if o not in K.olgular:
            raise Bozuk(f"kayıtsız olgu '{o}'." + oner(o, K.olgular) + " Yeni olgu için Kayit.<paket>.json yazın.")
        if v not in K.olgular[o]["degerler"]:
            raise Bozuk(f"'{v}' {o} olgusunun değeri değil. Geçerli: {', '.join(K.olgular[o]['degerler'])}")
        KOY[(o, v)].add(dosya)
        return [{"t": "olgu", "id": o, "v": v}]
    if b == "il":
        m = re.fullmatch(rf"({ALT})\s*=?\s*(~?)\s*([A-Z]{{2}})", kal)
        if not m:
            raise Bozuk("biçim: il kars RU (devir) ya da il misir ~IN (işgal)")
        iste(m[3], K.devletler, "devlet")
        return [{"t": "il", "id": x, "v": m[3], "isgal": bool(m[2])} for x in il_listesi(m[1])]
    if b == "ordu":
        m = re.match(r"(\w+)\s+(.+)$", kal)
        if not m:
            raise Bozuk("biçim: ordu o3 guc -12")
        o, g = m[1].lower(), m[2]
        if o in ("guc", "moral", "ikmal", "hepsi", "tum"):   # `ordu moral -5`: bütün ordular
            g = g if o in ("hepsi", "tum") else kal
            return [x for q in sorted(K.ordular) for x in etki_tek(f"ordu {q} {g}", yer, dosya, olay)]
        iste(o, K.ordular, "ordu")
        out = []
        bi = re.compile(r"(guc|moral|ikmal|ust)\s*(=)?\s*" + SAYI + r"[\s,]*|(kumandan|yer)\s*=?\s*(\w+)[\s,]*", re.I)
        while g:
            x = bi.match(g)
            if not x:
                raise Bozuk("biçim: ordu o3 guc|moral|ikmal -12 · kumandan = enver · yer = erzurum")
            if x[1]:
                out.append({"t": "ordu", "id": o, "alan": x[1].lower(), ("v" if x[2] else "d"): tam(x[3])})
            else:
                al, v = x[4].lower(), x[5].lower()
                if al == "kumandan":
                    iste(v, K.kisiler, "kişi")
                elif v not in K.iller and v not in K.cepheler and v not in K.yerler:
                    raise Bozuk(f"kayıtsız yer '{v}'." + oner(v, K.iller | K.cepheler | K.yerler))
                out.append({"t": "ordu", "id": o, "alan": al, "v": v})
            g = g[x.end():]
        return out
    if b == "kisi":
        m = re.fullmatch(r"(\w+)\s+tutum\s*(=)?\s*" + SAYI, kal)
        if m:
            iste(m[1].lower(), K.kisiler, "kişi")
            return [{"t": "kisi", "id": m[1].lower(), "alan": "tutum", ("v" if m[2] else "d"): tam(m[3])}]
        m = re.fullmatch(r"(\w+)\s*(?:durum\s*)?=?\s*(\w+)", kal)
        if not m or m[2].isdigit():
            raise Bozuk("biçim: kisi enver tutum +10 ya da kisi midhat = surgun")
        iste(m[1].lower(), K.kisiler, "kişi")
        iste(m[2].lower(), DURUM, "kişi durumu")
        return [{"t": "kisi", "id": m[1].lower(), "alan": "durum", "v": m[2].lower()}]
    if b == "koltuk":
        v = kal.lstrip("= ").lower()
        iste(v, KOLTUK, "koltuk")
        return [{"t": "koltuk", "id": "koltuk", "v": v}]
    if b == "harp":
        m = re.fullmatch(r"(\w+)\s*=?\s*(basla|dur|bitir|bitti|suruyor)", kal)
        if not m:
            raise Bozuk("biçim: harp balkan basla | dur")
        iste(m[1].lower(), K.harpler, "harp")
        return [{"t": "harp", "id": m[1].lower(), "v": "basla" if m[2] in ("basla", "suruyor") else "dur"}]
    if b in ("cephe", "hat"):
        m = re.fullmatch(r"(\w+)\s*(?:baski|hat)?\s*" + SAYI, kal)
        if not m:
            raise Bozuk("biçim: cephe trakya +10")
        iste(m[1].lower(), K.cepheler, "cephe")
        return [{"t": "cephe", "id": m[1].lower(), "d": tam(m[2])}]
    if b == "baris":
        v = kal.lstrip("= ").lower()
        iste(v, K.barislar, "barış masası")
        return [{"t": "baris", "id": v, "v": v}]
    if b == "nufus":
        m = re.fullmatch(r"(\w+)\s*" + SAYI + r"\s*(%?)\s*(bin)?\s*(.*)", kal) or \
            re.fullmatch(r"(\w+)\s*([+-])?\s*%\s*(\d+)()\s*(.*)", kal)
        if not m:
            raise Bozuk("biçim: nufus ermeni -20% @dogu olum")
        if m.re.pattern.count("%?"):
            d, yz = tam(m[2]), bool(m[3])
        else:
            d, yz = int((m[2] or "") + m[3]), True
        iste(m[1].lower(), NUFUS, "nüfus grubu")
        r = m[5].split()
        tur = next((x.lower() for x in r if x.lower() in ("olum", "goc")), None)
        if tur is None:
            if d < 0:
                raise Bozuk("azalan nüfusta 'olum' ya da 'goc' yazılmalı")
            tur = "goc"
        return [{"t": "nufus", "g": m[1].lower(), "d": d, "yuzde": yz, "tur": tur,
                 "hedef": il_listesi(" ".join(x for x in r if x.lower() not in ("olum", "goc")))}]
    if b == "sira":
        m = re.fullmatch(r"(\w+)\s*(?:\+?\s*(\d+)\s*(ay|yil))?", kal)
        if not m:
            raise Bozuk("biçim: sira olay_id +4ay")
        e = {"t": "sira", "id": m[1].lower(), "ay": int(m[2] or 0) * (12 if m[3] == "yil" else 1)}
        SIRA_REF.append((yer, dosya, e["id"], e))
        return [e]
    if b == "son":
        return [{"t": "son", "id": kal.lower(), "v": kal.lower()}]
    if b in K.kaynaklar:
        raise Bozuk(f"biçim: {b} -8")
    raise Bozuk(f"bilinmeyen etki '{b}'." + oner(b, set(K.kaynaklar) | {
        "olgu", "iliski", "guven", "il", "asayis", "ordu", "kisi", "koltuk", "harp", "cephe", "baris", "nufus", "sira", "son", "eger"}))


# ------------------------------------------------------------- olay dosyası

ALAN = re.compile(r"`([^`]+)`")
ALAN_AD = {"tip": "tur", "sure": "bitis", "resim": "gorsel", "sart": "kosul", "mekan": "yer", "il": "yer", "hat": "iplik"}
SEC_BAS = re.compile(r"^\s{0,3}(\d+)[.)]\s+(.+)$")
EGER_ON = re.compile(r"^\[\s*(?:e[ğg]er|ko[şs]ul)\s*:?\s*([^\]]+)\]\s*", re.I)
GORUS = re.compile(r"^(?:[-*]\s*)?💬\s*(.*)$")
IZ = re.compile(r"^[◦•○\-*\s]*\**\s*[iİıI]z\s*\**\s*:\s*\**\s*(.+)$")
SONUC = re.compile(r"^(?:→|->|⇒)\s*(.*)$")
TARIH = re.compile(r"^(\d{4})(?:-(\d{1,2}))?(?:-\d{1,2})?(?:\s*(?:–|—|…|\.\.\.?|-|/)\s*(\d{4})(?:-(\d{1,2}))?)?\s*(?:·|—|–|:|-|\|)\s*(.+)$")
BILINEN = {"id", "tur", "yer", "iplik", "gorsel", "yuva", "kosul", "bitis", "ihmal", "cipa", "cephe", "alternatif", "harp", "agirlik",
           "ses", "belge", "etki"}


def tarih_coz(s, yer):
    s = ascii_(s).strip()
    m = re.fullmatch(r"(\d{4})(?:-(\d{1,2}))?", s)
    if m:
        return [int(m[1]), int(m[2] or 12)]
    m = re.fullmatch(r"\+?\s*(\d+)\s*(ay|yil)", s)
    if m:
        return int(m[1]) * (12 if m[2] == "yil" else 1)
    I.hata(yer, f"bitis '{s}' okunamadı; '1882-09' ya da '+3ay' yazın")
    return None


def md_bloklar(yol):
    satirlar = open(yol, encoding="utf-8").read().replace("\r", "").split("\n")
    kod, bas, buf, no = False, None, [], 0
    for n, s in enumerate(satirlar, 1):
        if s.strip().startswith("```"):
            kod = not kod
            continue
        if kod:
            continue
        m = re.match(r"^(#{1,6})\s+(.+?)\s*$", s)
        if m and len(m[1]) <= 3 or re.match(r"^\s*(---+|\*\*\*+)\s*$", s):
            if bas is not None:
                yield bas, buf, no
            bas, buf, no = (m[2] if m and len(m[1]) == 3 else None), [], n
            continue
        if bas is not None:
            buf.append((n, s))
    if bas is not None:
        yield bas, buf, no


def olay_coz(ad, bas, satirlar, no):
    def Y(n=no):
        return f"{ad}:{n}"
    # kapanmamış ters tırnağı sonraki satırla birleştir
    birl = []
    for n, s in satirlar:
        if birl and birl[-1][1].count("`") % 2 and s.strip() and not SONUC.match(s.strip()):
            birl[-1] = (birl[-1][0], birl[-1][1] + " " + s.strip())
        else:
            birl.append((n, s))
    alan, alan_no, metin_s, i = {}, {}, [], 0

    def alan_ekle(k, v, n):
        k = kimlik(k)
        k = ALAN_AD.get(k, k)
        alan[k], alan_no[k] = v.strip(), n
        if k not in BILINEN:
            I.uyari(Y(n), f"bilinmeyen alan '{k}'." + oner(k, BILINEN))

    while i < len(birl):
        n, s = birl[i]
        t = s.strip()
        if t.startswith("`") and not re.sub(r"`[^`]+`|[·,|\s]", "", t):
            for seg in ALAN.findall(t):
                for alt in re.split(r"\s+·\s+(?=\w+\s*:|alternatif)", seg):
                    k, sep, v = alt.partition(":")
                    if not sep and kimlik(alt) in TURLER:
                        alan_ekle("tur", alt, n)
                    elif not sep and re.match(r"kosul|koşul", alt):
                        alan_ekle("kosul", alt[5:], n)
                    else:
                        alan_ekle(k, v if sep else "evet", n)
        elif t:
            break
        i += 1
    m = TARIH.match(bas)
    y = ay = bitis = None
    baslik = bas
    if m:
        y, ay, baslik = int(m[1]), int(m[2] or 1), m[5]
        if m[3]:
            bitis = [int(m[3]), int(m[4] or 12)]
        if not 1 <= ay <= 12:
            I.hata(Y(), f"ay {ay} geçersiz")
    if "id" not in alan:
        I.hata(Y(), f"'{bas}' olayında `id:` yok; başlığın altına `id: {kimlik(baslik)[:30]}` · `tur: evrak` yazın")
        return None
    oid = kimlik(alan["id"])
    if oid != alan["id"]:
        I.uyari(Y(alan_no["id"]), f"id '{alan['id']}' '{oid}' yapıldı (ASCII, küçük harf)")
    tur = kimlik(alan.get("tur", ""))
    tur = {"istege_bagli": "evrak", "girisim_karti": "girisim", "harekat_karti": "harekat", "son_kart": "son_karti"}.get(tur, tur)
    if tur not in TURLER:
        I.hata(Y(alan_no.get("tur", no)), f"{oid}: tur '{alan.get('tur', '')}' geçersiz." + oner(tur, TURLER))
        tur = "evrak"
    if "bitis" in alan:
        bitis = tarih_coz(alan["bitis"], Y(alan_no["bitis"]))
    sure = None
    if isinstance(bitis, int):   # +3ay: tarihliyse [y, m]'ye çevrilir; tarihsiz (tepki) için `sure` ay olarak kalır
        sure, bitis = bitis, None
        if y is not None:
            t = y * 12 + ay - 1 + sure
            bitis = [t // 12, t % 12 + 1]
    if bitis and y is not None and bitis < [y, ay]:
        I.hata(Y(alan_no.get("bitis", no)), f"{oid}: bitis {bitis[0]}-{bitis[1]:02d} olayın tarihinden önce")
    e = {"id": oid, "y": y, "m": ay, "bitis": bitis, "tur": tur, "baslik": duz(baslik), "metin": [], "gorus": [], "secenek": [],
         "kosul": kosul(alan.get("kosul"), Y(alan_no.get("kosul", no)), ad, oid), "yuva": kimlik(alan["yuva"]) if alan.get("yuva") else None,
         "cipa": alan.get("cipa"), "yer": kimlik(alan["yer"]) if alan.get("yer") else None, "iplik": alan.get("iplik"),
         "gorsel": alan.get("gorsel"), "alternatif": alan.get("alternatif", "") not in ("", "hayir", "hayır"),
         "kaynak": [], "tarihte": "", "ihmal": None, "cephe": kimlik(alan["cephe"]) if alan.get("cephe") else None,
         "sure": sure, "_yer": Y(), "_no": alan_no, "_dosya": ad, "_alinti": [], "_sayfa": []}
    for k in ("harp", "belge", "ses", "agirlik"):
        if alan.get(k):
            e[k] = alan[k]
    if alan.get("ihmal"):
        d = re.search(r"\d+", alan["ihmal"])
        if d:
            e["ihmal"] = int(d[0])
        else:
            I.hata(Y(alan_no["ihmal"]), f"{oid}: ihmal bir seçenek numarası olmalı")
    if alan.get("etki"):
        e["etki"] = etkiler(alan["etki"], Y(alan_no["etki"]), ad, oid)

    par, par_no, sec, son, mod = [], 0, None, None, "metin"

    def par_kapat():
        nonlocal par
        if par:
            ekle_par(" ".join(par), par_no)
        par = []

    def ekle_par(t, n):
        k = None
        m = EGER_ON.match(t)
        if m:
            k = kosul(m[1], Y(n), ad, oid)
            t = t[m.end():]
        else:
            m = re.search(r"\[\s*(?:e[ğg]er)\s*:?[^\]]+\]", t)
            if m:  # paragraf ortasında koşul: oradan sonrası ayrı parça
                ekle_par(t[:m.start()].strip(), n)
                ekle_par(t[m.start():].strip(), n)
                return
        if t and k is not BOZUK_K:
            e["metin"].append({"k": k, "t": bbcode(t)})

    for n, ham in birl[i:]:
        t = ham.strip()
        if not t:
            par_kapat()
            if mod == "gorus":
                mod = "metin"
            continue
        for m in LINK.finditer(t):
            bag_denetle(Y(n), m[1], m[2], t.startswith(">"))
        t = re.sub(r"^#{4,6}\s*", "", t)
        if t.startswith(">"):
            par_kapat()
            g = t.lstrip("> ").strip()
            if not g:
                continue
            bags = list(LINK.finditer(g))
            for m in bags:
                yol = dosya_bul(m[1])
                if yol and os.sep + "Converted" + os.sep in yol:
                    if m[2]:
                        e["_sayfa"].append((os.path.basename(yol)[:-3], norm(m[2])))
                    else:
                        I.uyari(Y(n), f"kaynak sayfasız: [[{m[1]}]]; [[{m[1]}#p. N|…]] yazın")
            for q in re.findall(r"“([^”]{25,})”", g) + ([g.strip('"')] if g.startswith('"') and g.endswith('"') else []):
                e["_alinti"].append((n, q))
            if re.match(r"^\**Kaynak", g) or bags:
                g2 = re.sub(r"^\**Kaynak(?:lar)?\**\s*:\s*\**\s*", "", g)
                for parca in re.split(r"\s+·\s+(?=!?\[\[)|;\s+(?=!?\[\[)", g2):
                    d = duz(re.sub(r"“[^”]{25,}”", "", parca)).strip(" ·;,")
                    if d:
                        e["kaynak"].append(d)
            elif not g.startswith(("“", '"')):
                e["kaynak"].append(duz(g))
            continue
        m = re.match(r"^(?:❓|\?)\s*\**\s*(?:Tarihte)?\s*\**\s*:?\s*\**\s*(.+)$", t) if t[0] in "?❓" else \
            re.match(r"^\**Tarihte(?: ne oldu\??)?\**\s*:\s*\**\s*(.+)$", t)
        if m:
            par_kapat()
            for b in LINK.finditer(t):
                yol = dosya_bul(b[1])
                if yol and b[2] and os.sep + "Converted" + os.sep in yol:
                    e["_sayfa"].append((os.path.basename(yol)[:-3], norm(b[2])))
            e["tarihte"], mod = bbcode(m[1]), "tarihte"
            continue
        m = GORUS.match(t)
        if m and (sec is None or mod != "sec" or True):
            par_kapat()
            g, k = m[1], None
            x = EGER_ON.match(g)
            if x:
                k = kosul(x[1], Y(n), ad, oid)
                g = g[x.end():]
            kisi, sep, soz = g.partition(":")
            kisi = kimlik(re.sub(r"\(.*?\)|[*`]", "", kisi))
            soz = soz.strip()
            x = EGER_ON.match(soz)
            if x and k is None:
                k = kosul(x[1], Y(n), ad, oid)
                soz = soz[x.end():]
            soz = soz.strip()
            if len(soz) > 1 and soz[0] in "\"“" and soz[-1] in "\"”":
                soz = soz[1:-1]
            if not sep:
                I.hata(Y(n), f"{oid}: danışman satırı `💬 kisi_id: \"söz\"` biçiminde olmalı")
            else:
                if kisi not in K.kisiler and kisi not in GOREV:
                    I.hata(Y(n), f"{oid}: danışman '{kisi}' kayıtsız." + oner(kisi, K.kisiler) + " (Kisiler.<paket>.json'a eklenebilir)")
                if k is not BOZUK_K:
                    e["gorus"].append({"k": k, "kisi": kisi, "t": bbcode(soz)})
            mod = "gorus"
            continue
        m = SEC_BAS.match(ham)
        if m and (m[2].lstrip().startswith("**") or "(tarih" in m[2] or sec is not None or tur in ("zorunlu", "evrak")) \
                and int(m[1]) == len(e["secenek"]) + 1:
            par_kapat()
            g = m[2]
            sec = {"ad": "", "k": None, "etki": [], "sonuc": "", "iz": "", "tarihi": False, "_no": n, "_say": 0}
            x = re.search(r"\(\s*(?:✓\s*)?tarih[iîı]\s*\)|✓", g, re.I)
            if x:
                sec["tarihi"] = True
                g = g.replace(x[0], " ")
            g = sec_kosul(g, sec, Y(n), ad, oid)
            on, ok, sn = re.split(r"(→|->)", g, maxsplit=1) if re.search(r"→|->", g) else (g, "", "")
            for seg in ALAN.findall(on):
                sec_etki(seg, sec, Y(n), ad, oid)
            on = ALAN.sub("", on)
            x = re.match(r"^\s*\*\*(.+?)\*\*\s*(.*)$", on)
            sec["ad"] = duz((x[1] + " " + x[2]) if x else on).strip(" ·")
            sec["sonuc"] = bbcode(sn.strip())
            e["secenek"].append(sec)
            mod = "sec"
            continue
        if sec is not None:
            if mod == "tarihte":
                e["tarihte"] += " " + bbcode(t)
                continue
            m = IZ.match(t)
            if m:
                sec["iz"], mod = duz(m[1]), "iz"
                continue
            x = re.match(r"^\[\s*ko[şs]ul\s*:?[^\]]*\]$", t, re.I)
            if x:
                sec_kosul(t, sec, Y(n), ad, oid)
                continue
            if t.startswith("`") or re.match(r"^\**etki(?:ler)?\**\s*:", t, re.I):
                g = re.sub(r"^\**etki(?:ler)?\**\s*:\s*", "", t, flags=re.I)
                on, _, sn = g.partition("→")
                segs = ALAN.findall(on)
                if not segs and on.strip():
                    segs = [on]
                for seg in segs:
                    sec_etki(seg, sec, Y(n), ad, oid)
                if sn.strip():
                    sec["sonuc"] = bbcode(sn.strip())
                    mod = "sonuc"
                continue
            m = SONUC.match(t)
            if m:
                g = m[1]
                x = re.search(r"\s◦\s*iz\s*:\s*(.+)$", g)
                if x:
                    sec["iz"] = duz(x[1])
                    g = g[:x.start()]
                sec["sonuc"] = (sec["sonuc"] + "\n" if sec["sonuc"] else "") + bbcode(g)
                mod = "sonuc"
                continue
            if mod == "iz":
                sec["iz"] += " " + duz(t)
            elif mod == "sonuc":
                sec["sonuc"] += " " + bbcode(t)
            else:
                I.uyari(Y(n), f"{oid}: seçenek içinde tanınmayan satır '{t[:50]}' (sonuç satırı '→' ile başlar)")
            continue
        if mod == "tarihte":
            e["tarihte"] += " " + bbcode(t)
            continue
        if mod == "gorus" and e["gorus"] and ham[:1] == " ":
            e["gorus"][-1]["t"] += " " + bbcode(t)
            continue
        m = re.match(r"^\**etki\**\s*:\s*(.+)$", t, re.I)
        if m or (t.startswith("`") and t.endswith("`") and tur in ("haber", "tepki", "son_karti") and t.count("`") == 2):
            e.setdefault("etki", [])
            e["etki"] += etkiler((m[1] if m else t).strip("`"), Y(n), ad, oid)
            continue
        par_kapat()   # yazarlar satır kırmıyor: her satır kendi paragrafıdır, [eğer] yalnız kendi satırını bağlar
        par_no = n
        par.append(t)
    par_kapat()
    return e


def sec_kosul(g, sec, yer, ad, oid):
    for m in list(re.finditer(r"`?\[\s*(?:ko[şs]ul|e[ğg]er|[şs]art)\s*:?\s*([^\]]+)\]`?", g, re.I)):
        k = kosul(m[1], yer, ad, oid)
        sec["k"] = k if sec["k"] is None else {"op": "and", "a": [sec["k"], k]} if k is not BOZUK_K else k
        g = g.replace(m[0], " ")
    return g


def sec_etki(seg, sec, yer, ad, oid):
    m = re.match(r"^\s*ko[şs]ul\s*:\s*(.+)$", seg, re.I)
    if m:
        sec["k"] = kosul(m[1], yer, ad, oid)
        return
    seg = re.sub(r"^\s*etki(?:ler)?\s*:\s*", "", seg, flags=re.I)
    sec["etki"] += etkiler(seg, yer, ad, oid)


def koltuk_mu(k):
    return False


def olay_denetle(e, tam_denetim=True):
    y, oid = e["_yer"], e["id"]
    if not tam_denetim:
        return
    yb = f"{oid}: "
    N = lambda a: f"{e['_dosya']}:{e['_no'].get(a, y.split(':')[1])}"
    if e["tur"] in ("zorunlu", "evrak", "haber") and e["y"] is None:
        I.hata(y, yb + "başlıkta tarih yok: `### 1882-07 · Başlık`")
    if e["y"] is not None and not 1872 <= e["y"] <= 1923:
        I.hata(y, yb + f"yıl {e['y']} oyunun dışında")
    if e["yer"] and e["yer"] not in K.iller and e["yer"] not in K.yerler:
        I.uyari(N("yer"), yb + f"yer '{e['yer']}' haritada yok." + oner(e["yer"], K.iller | K.yerler))
    if e["cephe"] and e["cephe"].split("@")[0] not in K.cepheler:
        I.hata(N("cephe"), yb + f"kayıtsız cephe '{e['cephe']}'." + oner(e["cephe"], K.cepheler))
    if e["tur"] == "harekat" and not e["cephe"]:
        I.hata(y, yb + "harekât kartı `cephe:` ister")
    if e["gorsel"] and not gorsel_kaynak(e["gorsel"]):
        I.uyari(N("gorsel"), yb + f"görsel yok: '{e['gorsel']}'." + oner(e["gorsel"], os.listdir(IMG_SRC) if os.path.isdir(IMG_SRC) else []))
    if not e["metin"]:
        I.hata(y, yb + "metin yok")
    S = e["secenek"]
    if e["tur"] not in ("haber", "son_karti"):
        if not S:
            I.hata(y, yb + f"{e['tur']} olayında seçenek yok (`1. **Ad.**`)")
        elif len(S) > 4 or len(S) < 2:
            I.uyari(y, yb + f"{len(S)} seçenek (2-4 beklenir)")
        if S and e["tur"] == "zorunlu" and all(s["k"] for s in S):
            I.hata(y, yb + "koşulsuz seçenek yok; en az birinden [koşul: …] kaldırılmalı")
        elif S and e["tur"] == "evrak" and all(s["k"] for s in S):
            I.uyari(y, yb + "koşulsuz seçenek yok")
        th = sum(s["tarihi"] for s in S)
        if S and not e["alternatif"] and th != 1:
            f = I.uyari if e["tur"] == "girisim" else I.hata
            f(y, yb + f"{th} (tarihî) seçenek var, tam bir olmalı; olay tarihte yoksa `alternatif` ekleyin")
        if S and e["ihmal"] is not None and not 1 <= e["ihmal"] <= len(S):
            I.hata(N("ihmal"), yb + f"ihmal: {e['ihmal']} diye seçenek yok (1-{len(S)})")
        if e["tur"] == "evrak" and e["ihmal"] is None:
            I.uyari(y, yb + "evrakta `ihmal: n` yok; süresi dolunca (tarihî) ya da ilk koşulsuz seçenek uygulanır")
    for i, s in enumerate(S, 1):
        yy = f"{e['_dosya']}:{s['_no']}"
        if not s["iz"]:
            I.hata(yy, yb + f"{i}. seçenekte iz yok; sonuna `◦ iz: …niz.` satırı ekleyin")
        if not s["sonuc"]:
            I.uyari(yy, yb + f"{i}. seçenekte sonuç (→) yok")
        if not s["etki"]:
            I.uyari(yy, yb + f"{i}. seçeneğin etkisi yok")
    if not e["kaynak"] and e["tur"] not in ("haber", "girisim"):
        I.uyari(y, yb + "kaynak satırı yok (`> Kaynak: [[Kitap#p. 12|…]]`)")
    if not e["tarihte"] and not e["alternatif"] and S and e["tur"] in ("zorunlu", "evrak", "harekat"):
        I.uyari(y, yb + "'? Tarihte:' satırı yok")
    sayf = list(dict.fromkeys(e["_sayfa"]))
    for n, q in e["_alinti"]:
        yy = f"{e['_dosya']}:{n}"
        if not sayf:
            I.uyari(yy, yb + f"alıntının sayfa bağlantısı yok: “{q[:40]}…”")
            continue
        en = 0.0
        for kt, lb in sayf:
            d = sayfalar(kt)
            kl = list(d)
            if lb in d:
                j = kl.index(lb)
                en = max(en, benzer(q, d[lb]), benzer(q, d[lb] + " " + (d[kl[j + 1]] if j + 1 < len(kl) else "")))
        if en < 78:
            I.hata(yy, yb + f"alıntı gösterilen sayfada yok (benzerlik {en:.0f}): “{q[:50]}…”; harfiyen kopyalayın ya da tırnağı kaldırın")


# ------------------------------------------------------------- görsel

IMG_DUZ = {}


def gorsel_kaynak(ad):
    if not ad:
        return None
    ad = ad.strip().strip("[]!")
    if ad.startswith("res://"):
        p = os.path.join(KOK, ad[6:])
        return p if os.path.exists(p) else None
    p = os.path.join(IMG_SRC, os.path.basename(ad))
    if os.path.exists(p):
        return p
    y = FILES.get(unicodedata.normalize("NFC", os.path.basename(ad)))
    if y and not y.endswith(".md"):
        return y
    if not IMG_DUZ:   # noktalama farkına hoşgörü
        for f in os.listdir(IMG_SRC):
            IMG_DUZ[re.sub(r"\W|_", "", ascii_(os.path.splitext(f)[0])).lower()] = f
    f = IMG_DUZ.get(re.sub(r"\W|_", "", ascii_(os.path.splitext(os.path.basename(ad))[0])).lower())
    if f:
        return os.path.join(IMG_SRC, f)
    p = os.path.join(KOK, "game", "assets", "images", os.path.basename(ad))
    return p if os.path.exists(p) else None


GORSEL = {}
ESLESME = {}   # Gorseller.json: görseli yazılmamış olaylara arşiv eşleştirmesi
if os.path.exists(os.path.join(KAYNAK, "Gorseller.json")):
    try:
        ESLESME = json.load(open(os.path.join(KAYNAK, "Gorseller.json"), encoding="utf-8"))
    except ValueError:
        pass


PORTRE = os.path.join(KOK, "oyun", "gorsel", "portre")
ECNEBI = re.compile(r"sefiri|Lord|Sir |Baron|General|Amiral|Kress|Hochw|Alman|İngiliz|Fransız|Rus |Bankas|Kont|Binbaşı von|Ermeni Cumhuriyeti|Avusturya|Franchet|Liman", re.I)
HARFLE = re.compile(r"Patrik|Ormanyan|piskopos|Sultan(?!ı)|Hanım|Rahibe|Şeyh|İmam|Şerif|ağası|eşraf|reisi, Çerkes|Emir |Edib|Urabi", re.I)
ZABIT = re.compile(r"kumandan|Miralay|Kaymakam|Binbaşı|Kolağası|Yüzbaşı|zabit|Ferik|Müşir|Serasker|müdafii|Bahriye|Harbiye", re.I)


def tr_kucuk(w):
    return w.replace("I", "ı").replace("İ", "i").lower()


def agirlik_yaz(cikan):
    """Özlü tempoda masaya gelecek olaylar (`agir`): çıpalar, harp/barış/il/koltuk değiştirenler ve izi çok yerde okunan kararlar."""
    from collections import defaultdict
    okur, gonder = defaultdict(set), defaultdict(set)

    def kos(n, oid):
        if isinstance(n, dict):
            if n.get("op") == "cmp":
                y = str(n["sol"])
                okur[y if y.startswith("sec.") else (y, str(n["sag"]))].add(oid)
                okur[y].add(oid)
            a = n.get("a", [])
            for x in a if isinstance(a, list) else [a]:
                kos(x, oid)

    for o in cikan:
        kos(o.get("kosul"), o["id"])
        for p in o["metin"] + o["gorus"] + o["secenek"]:
            kos(p.get("k"), o["id"])

    def yuru(L):
        for e in L or []:
            yield e
            yield from yuru(e.get("etki"))
            yield from yuru(e.get("degilse"))

    puan, yuva = {}, defaultdict(int)
    for o in cikan:
        say, izler = 0, set(okur.get("sec." + o["id"], ()))
        for s in o["secenek"]:
            for e in yuru(s["etki"]):
                t = e.get("t")
                if t == "olgu":
                    izler |= okur.get(e["id"], set())
                elif t in ("harp", "baris", "koltuk", "son"):
                    say += 40
                elif t == "il":
                    say += 6
                elif t == "sira":
                    say += 2
                elif t == "nufus":
                    say += 40 if e.get("tur") == "olum" else 1   # insanların öldüğü karar kâtibe bırakılmaz
        puan[o["id"]] = say + len(izler - {o["id"]}) + (100 if o.get("cipa") else 0)
        if o.get("yuva"):
            yuva[o["yuva"]] = max(yuva[o["yuva"]], puan[o["id"]])
    agr = {o["id"]: max(puan[o["id"]], yuva.get(o.get("yuva"), 0)) for o in cikan}
    esik = {t: sorted((agr[o["id"]] for o in cikan if o["tur"] == t), reverse=True) or [0] for t in ("zorunlu", "tepki")}
    esik = {t: L[min(len(L) - 1, int(len(L) * AGIR_PAY))] for t, L in esik.items()}
    for o in cikan:
        o["agir"] = o["tur"] not in esik or agr[o["id"]] > esik[o["tur"]] or o["id"] in AGIR_EK


AGIR_PAY = 0.45   # özlü tempoda masaya gelen zorunlu/tepki payı
AGIR_EK = {"onsoz", "butce_1873", "vatan_piyesi"}   # puanı düşük olsa da oyuncuya bırakılanlar: ilk yılın kararları


def portre_sec(kid, x):
    """Kişinin portresi: gravür varsa o; yoksa unvanına göre siluet; din adamı, kadın ve aşiret reisi için baş harf (null)."""
    if os.path.exists(os.path.join(PORTRE, kid + ".png")):
        return f"res://oyun/gorsel/portre/{kid}.png"
    ad = f"{x.get('unvan') or ''} {x.get('ad') or ''} "
    if kid in ("valide_sultan", "seniha_sultan", "halide_edib") or HARFLE.search(ad):
        return None
    tip = "ecnebi" if ECNEBI.search(ad) else "zabit" if ZABIT.search(ad) and "Paşa" not in ad else "pasa" if "Paşa" in ad else "sivil"
    return f"res://oyun/gorsel/portre/_siluet_{tip}.png"


def gorsel_yolu(ad):
    if ad and ad.startswith("res://oyun/"):
        return ad
    p = gorsel_kaynak(ad)
    if not p:
        return None
    n, ext = os.path.splitext(os.path.basename(p))
    if os.sep + "game" + os.sep in p:
        g = os.path.basename(p)
    else:
        g = re.sub(r"[^A-Za-z0-9]+", "_", ascii_(n)).strip("_")[:60] or "img"
        g += "_" + hashlib.md5(os.path.basename(p).encode()).hexdigest()[:6] + ".jpg"
    GORSEL[g] = p
    return "res://oyun/gorsel/olay/" + g


def gorsel_kopyala():
    from PIL import Image
    os.makedirs(OUT_IMG, exist_ok=True)
    kr, eski = {}, {}
    for yol, h, key in ((CREDITS_SRC, kr, 0), (os.path.join(KOK, "game", "assets", "images", "CREDITS.md"), eski, 0)):
        if os.path.exists(yol):
            for l in open(yol, encoding="utf-8"):
                c = [x.strip() for x in l.strip().strip("|").split("|")]
                if l.startswith("| ") and len(c) >= 5:
                    h[c[key]] = c
    sat = ["# Görsel künyesi", "", "Bu görseller Wikimedia Commons / Wikipedia'dandır; kasa kaynağı değildir (⚠ Not from vault sources).", "",
           "| Dosya | Özgün ad | Yazar | Lisans | Kaynak |", "|---|---|---|---|---|"]
    for g, p in sorted(GORSEL.items()):
        hedef = os.path.join(OUT_IMG, g)
        if not os.path.exists(hedef):
            try:
                im = Image.open(p)
                im.thumbnail((MAX_IMG, MAX_IMG))
                if g.endswith(".jpg"):
                    im.convert("RGB").save(hedef, quality=84)
                else:
                    im.save(hedef)
            except Exception as x:
                I.uyari("görsel", f"{os.path.basename(p)} dönüştürülemedi: {x}")
                continue
        c, ec = kr.get(os.path.basename(p)), eski.get(g)
        if c:
            sat.append(f"| {g} | {os.path.basename(p)} | {c[2]} | {c[3]} | {c[4]} |")
        elif ec:
            sat.append("| " + " | ".join(ec[:5]) + " |")
        else:
            sat.append(f"| {g} | {os.path.basename(p)} | ? | ? | ? |")
    open(KUNYE, "w", encoding="utf-8").write("\n".join(sat) + "\n")


# ------------------------------------------------------------- JSON tabloları

HAM = {}


def birlestir(a, b, yer, yol=""):
    for k, v in b.items():
        if k in a and isinstance(a[k], dict) and isinstance(v, dict):
            birlestir(a[k], v, yer, yol + "." + k)
        elif k in a and isinstance(a[k], list) and isinstance(v, list):
            a[k] = a[k] + v
        else:
            if k in a and a[k] != v and k == "baslangic":
                I.uyari(yer, f"{yol.strip('.')}: başlangıç '{a[k]}' iken '{v}' yazılmış; ilki kaldı")
                continue
            a.setdefault(k, v) if yol.count(".") >= 1 else a.__setitem__(k, v)
    return a


def tablo(ad):
    """Ad.json + Ad.*.json birleşik. Her parça önce kendi dosya adıyla çevrilir (satır numarası için)."""
    d = {}
    yollar = [os.path.join(KAYNAK, ad + ".json")] + sorted(glob.glob(os.path.join(KAYNAK, ad + ".*.json")))
    for yol in yollar:
        if not os.path.exists(yol):
            continue
        n = os.path.basename(yol)
        ham = open(yol, encoding="utf-8").read()
        HAM[n] = ham
        try:
            x = json.loads(ham)
        except json.JSONDecodeError as e:
            I.hata(f"{n}:{e.lineno}", f"JSON bozuk: {e.msg} (sütun {e.colno})")
            continue
        if isinstance(x, list):
            x = {"olaylar": x} if ad == "Dunya" else {str(o.get("id", i)): o for i, o in enumerate(x) if isinstance(o, dict)}
        d[n] = x
    return d


def json_yer(n, s):
    kac = json.dumps(s, ensure_ascii=False)
    p = HAM[n].find(kac)
    return f"{n}:{HAM[n].count(chr(10), 0, p) + 1 if p >= 0 else 1}"


def cevir(x, n, iz=""):
    """kosul → ağaç, etki → liste, metin → BBCode; her yerde."""
    if isinstance(x, list):
        out = []
        for i, a in enumerate(x):
            b = cevir(a, n, iz)
            if not (isinstance(b, dict) and b.get("kosul") is BOZUK_K):
                out.append(b)
        return out
    if not isinstance(x, dict):
        return x
    out = {}
    ben = x.get("id") or iz
    for k, v in x.items():
        if k == "kosul" and not isinstance(v, dict):
            out[k] = kosul(v, json_yer(n, v) if isinstance(v, str) else n, n, "")
        elif k == "etki" or k.endswith("_etki"):
            out[k] = etkiler(v, json_yer(n, v if isinstance(v, str) else (v[0] if v else "")), n, "")
        elif k in ("metin", "giris", "t") and isinstance(v, str) and "[[" in v:
            for m in LINK.finditer(v):
                bag_denetle(json_yer(n, v), m[1], m[2], False)
            out[k] = bbcode(v)
        elif k == "gorsel" and isinstance(v, str) and v:
            y = gorsel_yolu(v)
            if not y:
                I.uyari(json_yer(n, v), f"görsel yok: '{v}'")
            out[k] = y
        elif k == "iller" and isinstance(v, list):
            for q in v:
                if isinstance(q, str) and q not in K.iller:
                    I.hata(json_yer(n, q), f"{ben}: kayıtsız il '{q}'." + oner(q, K.iller))
            out[k] = v
        else:
            out[k] = cevir(v, n, k if isinstance(v, dict) else ben)
    if out.get("kosul") is BOZUK_K:
        out["_bozuk"] = True
    return out


def bozuk_at(x):
    if isinstance(x, dict):
        return {k: bozuk_at(v) for k, v in x.items() if not (isinstance(v, dict) and v.get("_bozuk"))}
    if isinstance(x, list):
        return [bozuk_at(v) for v in x if not (isinstance(v, dict) and v.get("_bozuk"))]
    return x


def temizle(d):
    return {k: v for k, v in d.items() if not k.startswith("_")}


# ------------------------------------------------------------- sözlük

def sozluk_madde(ad):
    metin = open(FILES[ad], encoding="utf-8").read()
    e = {"title": ad, "quotes": []}
    m = re.search(r"^## Interesting details\s*$(.*?)(?=^## |\Z)", metin, flags=re.S | re.M)
    if m:
        s = m[1].split("\n")
        for i, l in enumerate(s):
            l = l.strip()
            if l.startswith(("> “", '> "')) and l.count("•") <= 3:
                at = s[i + 1].strip().lstrip("> —").strip() if i + 1 < len(s) and s[i + 1].strip().startswith("> —") else ""
                for a, b in (("Turkish source", "Türk kaynağı"), ("Russian source", "Rus kaynağı"), ("German source", "Alman kaynağı"),
                             ("British source", "İngiliz kaynağı"), ("French source", "Fransız kaynağı"), ("American source", "Amerikan kaynağı")):
                    at = at.replace(a, b)
                e["quotes"].append({"text": duz(l[1:]), "source": duz(at)})
            if len(e["quotes"]) >= 3:
                break
    return e


# ------------------------------------------------------------- rapor

def yurut(etki):
    for x in etki:
        yield x
        if x["t"] == "eger":
            yield from yurut(x["etki"] + x.get("degilse", []))


def uc(k, koltuk, y, m):
    """Koltuk/tarih dışında bilinmeyen = None olan üç değerli hesap."""
    if k is None:
        return True
    if k["op"] in ("and", "or"):
        v = [uc(a, koltuk, y, m) for a in k["a"]]
        if k["op"] == "and":
            return False if False in v else None if None in v else True
        return True if True in v else None if None in v else False
    if k["op"] == "not":
        v = uc(k["a"], koltuk, y, m)
        return None if v is None else not v
    if k["op"] != "cmp":
        return None
    sol = {"koltuk": koltuk, "yil": y, "ay": m}.get(k["sol"])
    if sol is None:
        return None
    a, b = sol, k["sag"]
    return {"=": a == b, "!=": a != b}.get(k["c"]) if k["c"] in ("=", "!=") else \
        {">=": a >= b, "<=": a <= b, ">": a > b, "<": a < b}[k["c"]]


def perde(dosya):
    m = re.match(r"P(\d)", dosya)
    return int(m[1]) if m else None


def rapor(olaylar):
    r = {"olay": len(olaylar), "tur": dict(Counter(e["tur"] for e in olaylar)),
         "dosya": dict(Counter(e["_dosya"] for e in olaylar)), "secenek": sum(len(e["secenek"]) for e in olaylar),
         "alternatif": sum(e["alternatif"] for e in olaylar), "iplik": dict(Counter(e["iplik"] or "-" for e in olaylar)),
         "hata": len(I.hatalar), "uyari": len(I.uyarilar)}
    r["konup_okunmayan"] = sorted(f"{o} = {v} ({', '.join(sorted(KOY[(o, v)]))})" for o, v in KOY if (o, v) not in OKU)
    r["okunup_konmayan"] = sorted(f"{o} = {v} ({', '.join(sorted(OKU[(o, v)]))})" for o, v in OKU
                                  if (o, v) not in KOY and K.olgular[o].get("baslangic") != v)
    r["hic_konmayan_olgu"] = sorted(o for o in K.olgular if not any(a == o for a, _ in KOY))
    secilen = {x[2] for x in SEC_REF}
    say, pk = Counter(), Counter()
    for e in olaylar:
        for s in e["secenek"]:
            pk[e["_dosya"]] += 1
            if e["id"] not in secilen and all(x["t"] in ("kaynak", "iliski", "guven", "asayis", "eger") for x in yurut(s["etki"])):
                say[e["_dosya"]] += 1
    r["yalniz_sayi_orani"] = {d: round(say[d] / pk[d], 2) for d in pk}
    r["yalniz_sayi_toplam"] = round(sum(say.values()) / max(1, sum(pk.values())), 3)
    koyan = defaultdict(set)
    for (o, _), ds in KOY.items():
        koyan[o] |= {perde(d) for d in ds if perde(d)}
    ara = Counter()
    for o, kim in OKU_OLGU.items():
        for d, ol in kim:
            p = perde(d)
            if p and any(q < p for q in koyan[o]):
                ara[f"P{min(koyan[o])}->P{p}"] += 1
    r["perdeler_arasi_okuma"] = dict(sorted(ara.items()))
    r["perdeler_arasi_okuma_toplam"] = sum(ara.values())
    r["bosluk"] = {}
    for kl in ("saray", "cemiyet", "ahrar"):
        ts = sorted({e["y"] * 12 + e["m"] - 1 for e in olaylar if e["y"] and e["tur"] in ("zorunlu", "evrak")
                     and uc(e["kosul"], kl, e["y"], e["m"]) is not False})
        ts = [1908 * 12 + 6] + [t for t in ts if 1908 * 12 + 6 <= t <= 1918 * 12 + 9] + [1918 * 12 + 9]
        ad = lambda t: f"{t // 12}-{t % 12 + 1:02d}"
        r["bosluk"][kl] = [f"{ad(a)}…{ad(b)} ({b - a} ay)" for a, b in zip(ts, ts[1:]) if b - a >= 4]
    return r


def rapor_yaz(r):
    print(f"\n== KPI ==\nolay {r['olay']} · seçenek {r['secenek']} · alternatif {r['alternatif']} · {r['tur']}")
    print("dosya:", r["dosya"])
    print("iplik:", r["iplik"])
    print(f"yalnız sayı değiştiren seçenek: %{r['yalniz_sayi_toplam'] * 100:.0f} (sınır %15) {r['yalniz_sayi_orani']}")
    print(f"perdeler arası okuma: {r['perdeler_arasi_okuma_toplam']} {r['perdeler_arasi_okuma']}")
    for a, b in (("konup_okunmayan", "konup okunmayan değer"), ("okunup_konmayan", "okunup konmayan değer"), ("hic_konmayan_olgu", "hiç konmayan olgu")):
        print(f"{b} ({len(r[a])}): " + "; ".join(r[a]))
    for k, v in r["bosluk"].items():
        print(f"1908 sonrası boş aralık [{k}]: " + (", ".join(v) or "yok"))


# ------------------------------------------------------------- ana

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--dosya", nargs="+")
    ap.add_argument("--yaz", action="store_true")
    ap.add_argument("--eksik-tamam", action="store_true")
    ap.add_argument("--cikti")
    ap.add_argument("--rapor", action="store_true")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--uyari", action="store_true")
    a = ap.parse_args()

    temel = {}
    for y in (ORNEK, os.path.join(KOK, "plan", "kosu", "ornek.json")):
        if os.path.exists(y):
            temel = json.load(open(y, encoding="utf-8"))
            break
    K.kaynaklar = {k["id"]: k for k in temel.get("kaynaklar", [])}
    for il in temel.get("iller", []):
        K.iller.add(il["id"])
        K.bolge[il["bolge"]].append(il["id"])
    K.devletler |= set(temel.get("devletler", {}))
    K.yerler |= set(temel.get("yerler", {}))

    parca = {ad: tablo(ad) for ad in ("Kayit", "Kisiler", "Ordular", "Harpler", "Barislar", "Dunya", "Gazete", "Sonlar")}

    def ham_birles(ad):
        d = {}
        for n, x in parca[ad].items():
            birlestir(d, json.loads(json.dumps(x)), n)
        return d
    K.olgular = temizle(ham_birles("Kayit"))
    for o, x in list(K.olgular.items()):
        if not isinstance(x, dict) or not isinstance(x.get("degerler"), dict):
            I.hata("Kayit.json:1", f"{o}: `degerler` sözlüğü yok")
            K.olgular.pop(o)
            continue
        x.setdefault("ad", o)
        x.setdefault("aciklama", "")
        x.setdefault("baslangic", next(iter(x["degerler"])))
        if x["baslangic"] not in x["degerler"]:
            I.hata("Kayit.json:1", f"{o}: başlangıç '{x['baslangic']}' değerler arasında yok")
    ok = temizle(ham_birles("Kisiler"))
    K.kisiler = set(ok) | set(temel.get("kisiler", {}))
    K.ordular |= set(temizle(ham_birles("Ordular")))
    hp = ham_birles("Harpler")
    K.harpler |= set(hp.get("harpler", {}))
    K.cepheler |= {k.split("@")[0] for k in hp.get("cepheler", {})} | set(hp.get("cepheler", {}))
    K.barislar |= set(temizle(ham_birles("Barislar")))

    # olaylar: önce çöz, sonra çapraz denetim
    hedefler = None
    if a.dosya:
        hedefler = {os.path.basename(x) if x.endswith((".md", ".json")) else os.path.basename(x) + ".md" for x in a.dosya}
        for h in hedefler:
            if not os.path.exists(os.path.join(KAYNAK, h)):
                sys.exit(f"{h} yok: {KAYNAK} altındakiler: " + ", ".join(sorted(os.listdir(KAYNAK))))
    olaylar = []
    for yol in sorted(glob.glob(os.path.join(KAYNAK, "*.md"))):
        n = os.path.basename(yol)
        if not (re.match(r"P\d", n) or n.startswith(("Harekat", "Haberler")) or (hedefler and n in hedefler)):
            continue
        for bas, satir, no in md_bloklar(yol):
            if not any("`" in s and re.search(r"`\s*(id|tur|tür)\s*:", s) for _, s in satir) and not TARIH.match(bas):
                continue
            try:
                e = olay_coz(n, bas, satir, no)
            except Exception as x:  # tek olay öbürlerini durdurmasın
                I.hata(f"{n}:{no}", f"'{bas}' çözülemedi: {type(x).__name__}: {x}")
                continue
            if e is None:
                continue
            if e["id"] in K.olaylar:
                I.hata(e["_yer"], f"id '{e['id']}' iki kez var (öbürü {K.olaylar[e['id']]['_yer']})")
                continue
            K.olaylar[e["id"]] = e
            olaylar.append(e)
            olay_denetle(e, hedefler is None or n in hedefler)

    # tablolar
    T = {}
    for ad, ps in parca.items():
        if ad == "Kayit":
            continue
        d = {}
        for n, x in ps.items():
            try:
                birlestir(d, cevir(x, n), n)
            except Exception as h:
                I.hata(f"{n}:1", f"tablo çevrilemedi: {type(h).__name__}: {h}")
        T[ad] = d
    tablo_denetle(T, parca)

    # çapraz
    eksik = I.uyari if hedefler else I.hata
    kopuk = []
    for yer, dosya, oid, e in SIRA_REF:
        if oid not in K.olaylar:
            eksik(yer, f"sira hedefi '{oid}' yok" + (" (başka paket henüz yazılmamış olabilir)." if hedefler else ".") + oner(oid, K.olaylar))
            kopuk.append(id(e))
    hedeflenen = {x[2] for x in SIRA_REF}
    for yer, dosya, oid, v in SEC_REF:
        h = K.olaylar.get(oid)
        if not h:
            eksik(yer, f"sec.{oid}: böyle bir olay yok" + (" (henüz)." if hedefler else ".") + oner(oid, K.olaylar))
        else:
            if isinstance(v, int) and v > len(h["secenek"]):
                I.hata(yer, f"sec.{oid} = {v}: olayın {len(h['secenek'])} seçeneği var")
            if perde(dosya) and perde(h["_dosya"]) and perde(dosya) != perde(h["_dosya"]):
                I.uyari(yer, f"sec.{oid} başka perdeden okunuyor; olgu kullanın")
    for e in olaylar:
        if e["tur"] == "tepki" and e["id"] not in hedeflenen:
            I.uyari(e["_yer"], f"{e['id']}: tepki olayını hiçbir `sira` çağırmıyor")
    yuvalar = defaultdict(list)
    for e in olaylar:
        if e["yuva"]:
            yuvalar[e["yuva"]].append(e)
    for y, es in yuvalar.items():
        if es[-1]["kosul"] is not None and not (len({e["_dosya"] for e in es}) > 1 and any(e["kosul"] is None for e in es)):
            (I.hata if any(e["tur"] == "zorunlu" for e in es) else I.uyari)(
                es[-1]["_yer"], f"yuva '{y}': son sürüm '{es[-1]['id']}' koşullu; en sona koşulsuz bir sürüm koyun")
        for e in es[:-1]:
            if e["kosul"] is None:
                I.uyari(e["_yer"], f"yuva '{y}': '{e['id']}' koşulsuz ama sonuncu değil; arkasındakiler hiç gelmez")

    R = rapor(olaylar)
    H, U = I.hatalar, I.uyarilar
    if hedefler:
        s = lambda l: [x for x in l if x[0].rsplit(":", 1)[0] in hedefler]
        H, U = s(H), s(U)
    if a.rapor and a.json:
        R.update(hatalar=[f"{y}: {m}" for y, m in H], uyarilar=[f"{y}: {m}" for y, m in U])
        print(json.dumps(R, ensure_ascii=False, indent=1))
    else:
        sira = lambda l: sorted(l, key=lambda x: (x[0].rsplit(":", 1)[0], int(x[0].rsplit(":", 1)[-1]) if x[0].rsplit(":", 1)[-1].isdigit() else 0))
        for y, m in sira(H):
            print(f"HATA  {y}: {m}")
        g = U if a.uyari or hedefler else U[:25]
        for y, m in sira(g):
            print(f"uyarı {y}: {m}")
        if len(g) < len(U):
            print(f"… {len(U) - len(g)} uyarı daha (--uyari)")
        kac = len([e for e in olaylar if not hedefler or e["_dosya"] in hedefler])
        print(f"{'TEMİZ' if not H else 'HATALI'}: {kac} olay, {len(H)} hata, {len(U)} uyarı")
        if a.rapor:
            rapor_yaz(R)

    if a.yaz or a.cikti:
        if I.hatalar and not a.eksik_tamam:
            print("yazılmadı: hatalar var (--eksik-tamam hatalı parçaları atlar)", file=sys.stderr)
            return 1
        yaz(a.cikti or CIKTI, temel, T, olaylar, set(kopuk))
        if a.yaz:
            gorsel_kopyala()
            print(f"görsel: {len(GORSEL)}", file=sys.stderr)
    return 1 if H and not a.eksik_tamam else 0


def tablo_denetle(T, parca):
    ilk = lambda ad: next(iter(parca[ad]), ad + ".json") + ":1"
    for k, h in T["Harpler"].get("harpler", {}).items():
        for c in h.get("cepheler", []):
            if c not in T["Harpler"].get("cepheler", {}) and f"{c}@{k}" not in T["Harpler"].get("cepheler", {}):
                I.hata(ilk("Harpler"), f"harp {k}: cephe '{c}' tanımsız." + oner(c, T["Harpler"].get("cepheler", {})))
        if h.get("baris") and h["baris"] not in K.barislar:
            I.hata(ilk("Harpler"), f"harp {k}: barış '{h['baris']}' tanımsız")
    if T["Barislar"]:
        for b in BARISLAR - set(T["Barislar"]):
            I.uyari(ilk("Barislar"), f"barış masası '{b}' tabloda yok")
    S = T["Sonlar"]
    for ad, l in list(S.get("eksenler", {}).items()) + [("sonlar", S.get("sonlar", []))]:
        if isinstance(l, list) and l and l[-1].get("kosul"):
            I.hata(ilk("Sonlar"), f"{ad}: son satır koşulsuz olmalı")
    for kb in T["Kisiler"].get("_kabine", []):
        if kb.get("kisi") not in K.kisiler:
            I.hata(ilk("Kisiler"), f"_kabine: kayıtsız kişi '{kb.get('kisi')}'." + oner(str(kb.get("kisi")), K.kisiler))
        if kb.get("gorev") not in GOREV:
            I.hata(ilk("Kisiler"), f"_kabine: görev '{kb.get('gorev')}'." + oner(str(kb.get("gorev")), GOREV))


def yaz(yol, temel, T, olaylar, kopuk):
    def suz(etki):
        out = []
        for x in etki:
            if id(x) in kopuk:
                continue
            if x["t"] == "eger":
                x = dict(x, etki=suz(x["etki"]))
                if "degilse" in x:
                    x["degilse"] = suz(x["degilse"])
            out.append(x)
        return out
    cikan = []
    atlanan = []
    for e in olaylar:
        S = [s for s in e["secenek"] if s["k"] is not BOZUK_K and "bozuk" not in json.dumps(s["k"])]
        if e["kosul"] is BOZUK_K or not e["metin"] or (e["tur"] not in ("haber", "son_karti") and not S) or \
                (e["y"] is None and e["tur"] in ("zorunlu", "evrak", "haber")):
            atlanan.append(e["id"])
            continue
        if len(S) != len(e["secenek"]):   # numaralar kaymasın: bozuk koşullu seçenek hep kilitli kalır
            S = [s if s in S else dict(s, k={"op": "cmp", "c": "<", "sol": "yil", "sag": 0}) for s in e["secenek"]]
        if S and e["tur"] == "zorunlu" and all(s["k"] for s in S):
            S[-1] = dict(S[-1], k=None)
        x = temizle(e)
        x["secenek"] = [dict(temizle(s), etki=suz(s["etki"]), iz=s["iz"] or f"{e['baslik']}: {s['ad']}") for s in S]
        if "etki" in x:
            x["etki"] = suz(x["etki"])
        x["gorsel"] = gorsel_yolu(ESLESME[e["id"]] if e["id"] in ESLESME else e["gorsel"])
        ham_k = json.dumps([e.get("kosul"), [g["k"] for g in e["gorus"]]], ensure_ascii=False)
        for g in x["gorus"]:   # ölmüş ya da sürgündeki danışman konuşmaz (yazar kisi.X koşulunu kendisi okuyorsa karışma)
            if g["kisi"] in K.kisiler and f"kisi.{g['kisi']}" not in ham_k:
                sus = [{"op": "cmp", "c": "!=", "sol": f"kisi.{g['kisi']}", "sag": d, "sessiz": True} for d in ("oldu", "surgun")]
                g["k"] = {"op": "and", "a": ([g["k"]] if g["k"] else []) + sus}
        cikan.append(x)
    v = {"surum": 3, "kaynaklar": temel.get("kaynaklar", []), "olgular": K.olgular}
    for k in ("devletler", "iller", "yerler", "nufus"):
        v[k] = temel.get(k, {})
    # yazılmamış kişiler örnekten gelir ki danışman satırları boş kalmasın
    kisiler = {k: dict(x) for k, x in temel.get("kisiler", {}).items()}
    for x in kisiler.values():
        if x.get("gorsel"):
            x["gorsel"] = gorsel_yolu(x["gorsel"])
    for k, x in temizle(T["Kisiler"]).items():
        kisiler[k] = {**kisiler.get(k, {}), **{a: b for a, b in x.items() if b is not None}}
    for e in cikan:   # kayıtsız danışman ekranda ham id ile görünmesin
        for g in e["gorus"]:
            if g["kisi"] not in kisiler and g["kisi"] not in GOREV:
                kisiler[g["kisi"]] = {"ad": g["kisi"].replace("_", " ").title(), "unvan": "", "gorsel": None, "tutum": 50,
                                      "durum": "gorevde", "savunur": "", "metin": "", "donem": [1873, 1919], "taslak": True}
    for k, x in kisiler.items():
        x["gorsel"] = portre_sec(k, x)
    v["kisiler"], v["kabine"] = kisiler, T["Kisiler"].get("_kabine", [])
    v["ordular"] = temizle(T["Ordular"]) or temel.get("ordular", {})
    v["harpler"] = T["Harpler"].get("harpler") or temel.get("harpler", {})
    v["cepheler"] = T["Harpler"].get("cepheler") or temel.get("cepheler", {})
    v["barislar"] = temizle(T["Barislar"]) or temel.get("barislar", {})
    v["dunya"] = temizle(T["Dunya"]) or {"olaylar": [], "yillik": []}
    v["olaylar"] = cikan
    v["sonlar"] = temizle(T["Sonlar"]) or temel.get("sonlar", {})
    agirlik_yaz(cikan)
    # cümle ortasında da büyük yazılacak ilk kelimeler ("Çünkü 1877'de Plevne'yi…"): metinlerde hiç küçük geçmeyenler
    govde = " ".join(m["t"] for e in cikan for m in e["metin"] + e["gorus"]) + " " + " ".join(s["sonuc"] for e in cikan for s in e["secenek"])
    kucukler = set(re.findall(r"(?<![\w’'])[a-zçğıöşüâîû]+", govde))
    ilk = {re.match(r"[\"“'‘]*([\w-]+)", s["iz"])[1] for e in cikan for s in e["secenek"] if s.get("iz") and re.match(r"[\"“'‘]*([\w-]+)", s["iz"])}
    ad_kaynak = [x.get("ad", "") for h in (kisiler, v["devletler"], v["yerler"]) for x in h.values() if isinstance(x, dict)] + \
        [x.get("name", "") for h in (v["devletler"], v["yerler"]) for x in h.values() if isinstance(x, dict)] + [x.get("ad", "") for x in v["iller"]] + list(SOZLUK_REF)
    adlar = {w for t in ad_kaynak for w in re.findall(r"[A-ZÇĞİÖŞÜÂÎÛ][\w-]{2,}", t or "")} - {"Paşa", "Bey", "Sultan", "Harbiye", "Ordu", "Nazırı"}
    onek = {w[:4] for w in kucukler if len(w) >= 4}
    ozel_mi = lambda w: w in adlar or (len(w) > 4 and any(w.startswith(a) and len(w) - len(a) <= 4 for a in adlar if len(a) > 3)) or w[0].isdigit()
    v["ozel"] = sorted(w for w in ilk if ozel_mi(w) or (tr_kucuk(w) not in kucukler and tr_kucuk(w)[:4] not in onek))
    v["gazete"] = temizle(T["Gazete"]) or {"adlar": [], "mansetler": []}
    v = bozuk_at(v)
    v["sozluk"] = dict(temel.get("sozluk", {}))
    for ad in sorted(SOZLUK_REF):
        if ad not in v["sozluk"]:
            v["sozluk"][ad] = sozluk_madde(ad)
    os.makedirs(os.path.dirname(os.path.abspath(yol)), exist_ok=True)
    gec = yol + ".gecici"
    with open(gec, "w", encoding="utf-8") as f:
        json.dump(v, f, ensure_ascii=False, separators=(",", ":"))
    os.replace(gec, yol)
    print(f"yazıldı: {yol} · {len(cikan)} olay, {os.path.getsize(yol) // 1024} KB" +
          (f" · atlanan: {', '.join(atlanan)}" if atlanan else ""), file=sys.stderr)


if __name__ == "__main__":
    sys.exit(main())
