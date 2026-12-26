"""Karar → sonuç haritası: her olgunun hangi olayda kurulduğunu ve nerelerde okunduğunu derlenmiş veriden çıkarır.
    python3 oyun/araclar/iz_haritasi.py [oyun.json]   →  Lore/Oyun/Iz haritasi.md"""
import collections, json, os, sys
KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
V = json.load(open(sys.argv[1] if len(sys.argv) > 1 else os.path.join(KOK, "oyun", "veri", "oyun.json"), encoding="utf-8"))
kuran, okuyan = collections.defaultdict(list), collections.defaultdict(dict)


def kosul(n, f):
    if isinstance(n, dict):
        if n.get("op") == "cmp":
            f(str(n["sol"]), str(n["sag"]))
        a = n.get("a", [])
        for x in a if isinstance(a, list) else [a]:
            kosul(x, f)


def etki(L, f):
    for e in L or []:
        if e.get("t") == "olgu":
            f(e["id"], str(e["v"]))
        for k in ("etki", "degilse"):
            etki(e.get(k), f)


for o in V["olaylar"]:
    ad = f"{o['baslik']} ({o['y']})" if o.get("y") else o["baslik"]
    for s in o["secenek"]:
        etki(s["etki"], lambda i, v: kuran[i].append((o.get("y") or 0, v, ad, s["ad"], s.get("tarihi"))))
    say = lambda i, v: okuyan[i].setdefault(ad, o.get("y") or 0) if i in V["olgular"] else None
    kosul(o.get("kosul"), say)
    for p in o["metin"] + o["gorus"] + o["secenek"]:
        kosul(p.get("k"), say)
    for s in o["secenek"]:
        for e in s["etki"]:
            kosul(e.get("k"), say)
son = collections.defaultdict(set)
S = V.get("sonlar", {})
for g in (S.get("sonlar", []), S.get("kartlar", []), *S.get("eksenler", {}).values()):
    for x in g:
        kosul(x.get("k") or x.get("kosul"), lambda i, v: son[i].add(x.get("ad") or x.get("baslik")))
D = V["olgular"]
sira = sorted((i for i in D if kuran[i]), key=lambda i: (min(x[0] or 9999 for x in kuran[i]), -len(okuyan[i])))
L = ["---", "tags: [game-design]", "---", "# İz haritası", "",
     "Bu dosya üretilir (`python3 oyun/araclar/iz_haritasi.py`); elle düzenlenmez. Her satır dünyanın hatırladığı bir şeydir: kim kurar, nerelerde okunur, sonda neye dokunur.", "",
     f"{len(V['olaylar'])} olay · {sum(len(o['secenek']) for o in V['olaylar'])} seçenek · {len(sira)} olgu", ""]
for i in sira:
    L += [f"## {D[i]['ad']} · `{i}`", ""]
    grup = collections.OrderedDict()
    for y, v, ad, s, t in sorted(kuran[i]):
        grup.setdefault(v, []).append(f"{ad}: *{s.rstrip('.')}*" + (" (tarihî)" if t else ""))
    for v, L2 in grup.items():
        tek = list(dict.fromkeys(L2))
        L.append(f"- **{D[i]['degerler'].get(v, v)}** ← " + " · ".join(tek[:4]) + (f" · … (+{len(tek) - 4})" if len(tek) > 4 else ""))
    ok = sorted(okuyan[i].items(), key=lambda x: x[1])
    L.append(f"- Okuyan {len(ok)} olay: " + (" → ".join(a for a, _ in ok[:14]) + (" → …" if len(ok) > 14 else "") if ok else "yok"))
    if son[i]:
        L.append("- Sonda: " + ", ".join(sorted(x for x in son[i] if x)[:10]))
    L.append("")
open(os.path.join(KOK, "Lore", "Oyun", "Iz haritasi.md"), "w", encoding="utf-8").write("\n".join(L))
print(len(sira), "olgu; ortanca okuma", sorted(len(okuyan[i]) for i in sira)[len(sira) // 2], "; tek okunan", sum(len(okuyan[i]) + len(son[i]) <= 1 for i in sira))
