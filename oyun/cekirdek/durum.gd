extends RefCounted
## Bütün değişken durum ve neden-sonuç hafızası. Her şey tek sözlükte: d (store_var ile saklanır).
##
## d.kaynak{} d.olgu{} d.iliski{} d.guven{} d.sahip{} d.tutan{} d.asayis{}
## d.ordu{id:{guc,ust,moral,ikmal,yer,kumandan,…}} d.kisi{id:{tutum,durum}} d.koltuk d.t (ay sırası; 0 = 1873 Ocak)
## d.harp{id:"yok|suruyor|bitti"} d.hat{cephe:int} d.skor{harp:sayı} d.baski{cephe:sayı}
## d.nufus{il:{unsur:bin}} d.olu{unsur:bin} d.goc{unsur:bin} d.sec{olay:1 tabanlı seçenek}
## d.kayit[]: her kararın/olayın izi. d.iz{yol:[[kayit_no, eski, yeni]…]}: o yolu kimin değiştirdiği.
##
## Harp, barış ve öteki modüller değeri yaz(yol, v, neden) ile ya da uygula(etkiler, neden) ile değiştirir;
## böylece her değişikliğin izi kalır. Modüllerin özel verisi d.harp_ic ve d.baris_ic sözlüklerindedir.

const ILK_YIL: int = 1873
const KAYNAK_ADLARI: Dictionary = {"hazine": "Hazine", "borc": "Borç", "ordu": "Ordu", "donanma": "Donanma",
	"mesruiyet": "Meşruiyet", "itibar": "İtibar", "subay": "Subayların hoşnutsuzluğu", "sanayi": "Sanayi",
	"dogu_ikmal": "Doğu ikmali", "guney_ikmal": "Güney ikmali", "rumeli_ikmal": "Rumeli ikmali"}
const KAYNAK_ILK: Dictionary = {"hazine": 30, "borc": 55, "ordu": 45, "donanma": 60, "mesruiyet": 50, "itibar": 45,
	"subay": 10, "sanayi": 10, "dogu_ikmal": 15, "guney_ikmal": 15, "rumeli_ikmal": 35}
const UNSUR_ADLARI: Dictionary = {"ermeni": "Ermenilerin", "arap": "Arapların", "kurt": "Kürtlerin", "rum": "Rumların",
	"bulgar": "Bulgarların", "arnavut": "Arnavutların", "turk": "Türklerin", "yahudi": "Yahudilerin"}
const KOLTUK_ADLARI: Dictionary = {"saray": "Saray", "cemiyet": "Cemiyet", "ahrar": "Ahrar", "mutareke": "Mütareke hükûmeti"}
const DEVLET_ADLARI: Dictionary = {"RU": "Rusya", "IN": "İngiltere", "FR": "Fransa", "AL": "Almanya", "AV": "Avusturya",
	"IT": "İtalya", "YU": "Yunanistan", "BU": "Bulgaristan", "SR": "Sırbistan", "RO": "Romanya", "AB": "Arnavutluk", "RS": "Reşidîler", "OS": "Osmanlı"}
const BOS: Array = []

var oyun: RefCounted
var d: Dictionary = {}
var _yollar: Dictionary = {}   # yol -> PackedStringArray
# Modüllerin doğrudan okuduğu ortak sözlükler (aynı nesne, kopya değil).
var tohum: int: get = _tohum
var ordular: Dictionary: get = _ordu_d
var harpler: Dictionary: get = _harp_d
var skor: Dictionary: get = _skor_d
var hat: Dictionary: get = _hat_d


func _init(o: RefCounted = null) -> void:
	oyun = o


func _tohum() -> int: return int(d.get("tohum", 0))
func _ordu_d() -> Dictionary: return d.get("ordu", {})
func _harp_d() -> Dictionary: return d.get("harp", {})
func _skor_d() -> Dictionary: return d.get("skor", {})
func _hat_d() -> Dictionary: return d.get("hat", {})


# ---------------------------------------------------------------- kuruluş
func yeni(tohum: int) -> void:
	var v: Dictionary = oyun.veri
	d = {"surum": 3, "tohum": tohum, "t": 0, "koltuk": "saray", "kaynak": KAYNAK_ILK.duplicate(), "olgu": {}, "iliski": {},
		"guven": {}, "sahip": {}, "tutan": {}, "asayis": {}, "ordu": {}, "kisi": {}, "harp": {}, "hat": {}, "skor": {},
		"baski": {}, "nufus": {}, "olu": {}, "goc": {}, "sec": {}, "kayit": [], "iz": {}, "sira": [], "harp_ic": {}, "baris_ic": {}}
	for k: Variant in _liste(v.get("kaynaklar", [])):
		if k is Dictionary:
			d.kaynak[k.get("id", "")] = int(k.get("baslangic", 0))
	var olgular: Dictionary = v.get("olgular", {})
	for id: String in olgular:
		d.olgu[id] = str((olgular[id] as Dictionary).get("baslangic", "yok"))
	for kod: String in ["RU", "IN", "FR", "AL", "AV", "IT", "YU", "BU", "SR", "RO", "AB", "RS"]:
		d.iliski[kod] = 0
	var ilk: Variant = v.get("iliskiler", {})
	if ilk is Dictionary:
		for kod: String in ilk:
			d.iliski[kod] = int(ilk[kod]) if not (ilk[kod] is Dictionary) else int(ilk[kod].get("baslangic", 0))
	for g: String in UNSUR_ADLARI:
		d.guven[g] = 50
	var ilk_g: Variant = v.get("guvenler", {})
	if ilk_g is Dictionary:
		for g: String in ilk_g:
			d.guven[g] = int(ilk_g[g]) if not (ilk_g[g] is Dictionary) else int(ilk_g[g].get("baslangic", 50))
	for il: Variant in _liste(v.get("iller", [])):
		var i: Dictionary = il
		d.sahip[i.id] = str(i.get("sahip", "OS"))
		d.tutan[i.id] = str(i.get("tutan", i.get("sahip", "OS")))
		d.asayis[i.id] = int(i.get("asayis", 60))
	var ordular: Dictionary = v.get("ordular", {})
	for id: String in ordular:
		var o: Dictionary = (ordular[id] as Dictionary).duplicate(true)
		o.guc = _sayi(o.get("guc", 50)); o.moral = _sayi(o.get("moral", 50)); o.ikmal = _sayi(o.get("ikmal", 50))
		o.ust = _sayi(o.get("ust", 100)); o.yer = str(o.get("yer", "")); o.kumandan = str(o.get("kumandan", ""))
		for a: String in ["ad", "metin", "gorsel", "aciklama"]:
			o.erase(a)
		d.ordu[id] = o
	var kisiler: Dictionary = v.get("kisiler", {})
	for id: String in kisiler:
		var k: Variant = kisiler[id]
		if k is Dictionary:
			d.kisi[id] = {"tutum": int(_sayi(k.get("tutum", 50))), "durum": str(k.get("durum", "bosta"))}
	for id: String in v.get("harpler", {}):
		d.harp[id] = "yok"
		d.skor[id] = 0
	var nufus: Dictionary = v.get("nufus", {})
	for il: String in nufus:
		if nufus[il] is Dictionary:
			d.nufus[il] = (nufus[il] as Dictionary).duplicate()


# ---------------------------------------------------------------- zaman
func yil() -> int:
	return ILK_YIL + int(d.t) / 12


func ay() -> int:
	return int(d.t) % 12 + 1


static func ay_sirasi(y: int, m: int) -> int:
	return (y - ILK_YIL) * 12 + m - 1


# ---------------------------------------------------------------- okuma
func _parca(yol: String) -> PackedStringArray:
	var p: Variant = _yollar.get(yol)
	if p == null:
		var yeni_p: PackedStringArray = yol.split(".")
		_yollar[yol] = yeni_p
		return yeni_p
	return p


func deger(yol: String) -> Variant:
	var p: PackedStringArray = _parca(yol)
	if p.size() == 1:
		if d.kaynak.has(yol): return d.kaynak[yol]
		if d.olgu.has(yol): return d.olgu[yol]
		match yol:
			"koltuk": return d.koltuk
			"yil": return yil()
			"ay": return ay()
		return null
	var b: String = p[1]
	match p[0]:
		"kaynak": return d.kaynak.get(b)
		"olgu": return d.olgu.get(b)
		"iliski": return d.iliski.get(b, 0)
		"guven": return d.guven.get(b, 50)
		"tutan": return d.tutan.get(b, "")
		"sahip": return d.sahip.get(b, "")
		"asayis": return d.asayis.get(b, 50)
		"sec": return d.sec.get(b, 0)
		"harp": return d.harp.get(b, "yok")
		"hat": return d.hat.get(b, 0)
		"skor": return d.skor.get(b, 0)
		"baski", "cephe": return d.baski.get(b, 0)
		"ordu":
			if d.ordu.has(b):
				return d.ordu[b].get(p[2] if p.size() > 2 else "guc", 0)
			return 0 if p.size() < 3 or not (p[2] in ["yer", "kumandan"]) else ""
		"kisi":
			var alan: String = p[2] if p.size() > 2 else "durum"
			if d.kisi.has(b):
				return d.kisi[b].get(alan)
			return 50 if alan == "tutum" else "yok"
		"nufus": return nufus_toplam(b)
		"olu": return d.olu.get(b, 0.0)
		"goc": return d.goc.get(b, 0.0)
		"toprak", "il_sayisi":
			var n: int = 0
			for il: String in d.tutan:
				if d.tutan[il] == b: n += 1
			return n
	return null


func nufus_toplam(unsur: String) -> float:
	var n: float = 0.0
	for il: String in d.nufus:
		if unsur == "toplam":
			for g: String in d.nufus[il]: n += float(d.nufus[il][g])
		else:
			n += float(d.nufus[il].get(unsur, 0.0))
	return n


func tutar(k: Variant) -> bool:
	if not (k is Dictionary) or (k as Dictionary).is_empty():
		return true
	match k.get("op", ""):
		"and":
			for a: Variant in k.a:
				if not tutar(a): return false
			return true
		"or":
			for a: Variant in k.a:
				if tutar(a): return true
			return (k.a as Array).is_empty()
		"not":
			var ic: Variant = k.a
			if ic is Array: ic = ic[0] if not ic.is_empty() else null
			return not tutar(ic)
		"cmp":
			return _karsilastir(k)
	return true


func _karsilastir(k: Dictionary) -> bool:
	var sol: Variant = deger(k.sol)
	var sag: Variant = k.sag
	var c: String = k.c
	if c == "=" or c == "==" or c == "!=":
		var es: bool
		if _sayi_mi(sol) and _sayi_mi(sag): es = is_equal_approx(float(sol), float(sag))
		elif sol == null: es = str(sag) in ["yok", "0", ""]
		else: es = str(sol) == str(sag)
		return es if c != "!=" else not es
	var x: float = _sayi(sol)
	var y: float = _sayi(sag)
	match c:
		">=": return x >= y
		"<=": return x <= y
		">": return x > y
		"<": return x < y
	return true


func metin(m: Variant) -> String:
	if m is String: return m
	if not (m is Dictionary): return ""
	return str(m.get("t", "")) if tutar(m.get("k")) else ""


# ---------------------------------------------------------------- yazma ve iz
## Etkileri uygular; tek bir iz kaydı açar. neden = {olay, secenek, iz, y, m} (ek: baslik, tarihi, kosul, cunku:[no]).
func uygula(etkiler: Array, neden: Dictionary) -> Array:
	var no: int = _kayit_ac(neden)
	_uygula(etkiler, no)
	return _kayit_kapat(no)


## Tek bir yolu doğrudan yazar (harp ve barış modülleri için). neden boşsa iz tutulmaz.
func yaz(yol: String, v: Variant, neden: Dictionary = {}) -> void:
	if neden.is_empty():
		_ata(yol, v)
		return
	var no: int = _kayit_ac(neden)
	_yaz(no, yol, v)
	_kayit_kapat(no)


func _kayit_ac(neden: Dictionary) -> int:
	var cunku: Array = []
	for n: Variant in _liste(neden.get("cunku", [])):
		if not cunku.has(int(n)): cunku.append(int(n))
	if neden.get("kosul") is Dictionary:
		_cunku_ekle(cunku, neden.kosul)
	var olay_id: String = str(neden.get("olay", ""))
	var sec_no: int = int(neden.get("secenek", -1))
	if d.harp.has(olay_id):   # harp turunun kendi sonucu: oyuncu kararı değil, onu hazırlayan kararların ürünü
		sec_no = -1
		for n: int in _harp_sebepleri(olay_id):
			if not cunku.has(n): cunku.append(n)
	d.kayit.append({"no": d.kayit.size(), "olay": olay_id, "secenek": sec_no,
		"iz": str(neden.get("iz", "")), "y": int(neden.get("y", yil())), "m": int(neden.get("m", ay())),
		"baslik": str(neden.get("baslik", "")), "tarihi": bool(neden.get("tarihi", false)), "cunku": cunku, "degisim": []})
	return d.kayit.size() - 1


func _kayit_kapat(no: int) -> Array:
	var k: Dictionary = d.kayit[no]
	# İz bırakmayan ve hiçbir şey değiştirmeyen kayıt (yıllık kural vb.) defteri şişirmesin.
	if k.iz == "" and k.degisim.is_empty() and no == d.kayit.size() - 1:
		d.kayit.pop_back()
	return (k.degisim as Array).duplicate(true)


const HAZIRLIK: Array = ["ordu_reformu", "silah", "rumeli_ordusu", "demiryolu", "hicaz_hatti", "donanma_hal"]
const HARP_IKMAL: Dictionary = {"rus93": "rumeli_ikmal", "yunan97": "rumeli_ikmal", "balkan": "rumeli_ikmal", "trablus": "guney_ikmal", "buyuk": "dogu_ikmal"}

## Bir harbin gidişini hazırlayan izler: cepheye verilen son kararlar, harbi başlatan karar, ordu hazırlığı.
func _harp_sebepleri(harp_id: String) -> Array:
	var r: Array = []
	var yollar: Array = []
	var h: Variant = oyun.veri.get("harpler", {}).get(harp_id, {})
	if h is Dictionary:
		for c: Variant in _liste(h.get("cepheler", [])): yollar.append("baski." + str(c).get_slice("@", 0))
	yollar.append("harp." + harp_id)
	yollar.append_array(HAZIRLIK)
	if HARP_IKMAL.has(harp_id): yollar.append(HARP_IKMAL[harp_id])
	for y: String in yollar:
		var l: Array = d.iz.get(y, BOS)
		for i: int in range(l.size() - 1, -1, -1):
			var k: Dictionary = d.kayit[l[i][0]]
			if k.iz != "" and k.olay != harp_id:
				if not r.has(k.no): r.append(k.no)
				break
		if r.size() >= 6: break
	return r


func _cunku_ekle(cunku: Array, k: Variant) -> void:
	for n: Dictionary in nedenler(k):
		if not cunku.has(n.no): cunku.append(n.no)


func _ata(yol: String, v: Variant) -> void:
	var p: PackedStringArray = _parca(yol)
	if p.size() == 1:
		if yol == "koltuk": d.koltuk = v
		elif d.kaynak.has(yol): d.kaynak[yol] = v
		else: d.olgu[yol] = v
		return
	match p[0]:
		"ordu":
			if not d.ordu.has(p[1]): d.ordu[p[1]] = {"guc": 0, "ust": 100, "moral": 50, "ikmal": 50, "yer": "", "kumandan": ""}
			d.ordu[p[1]][p[2] if p.size() > 2 else "guc"] = v
		"kisi":
			if not d.kisi.has(p[1]): d.kisi[p[1]] = {"tutum": 50, "durum": "bosta"}
			d.kisi[p[1]][p[2] if p.size() > 2 else "durum"] = v
		"cephe": d.baski[p[1]] = v
		_:
			if not d.has(p[0]): d[p[0]] = {}
			d[p[0]][p[1]] = v


func _yaz(no: int, yol: String, v: Variant) -> void:
	var eski: Variant = deger(yol)
	var ayni: bool = typeof(eski) == typeof(v) and eski == v
	if not ayni and _sayi_mi(eski) and _sayi_mi(v): ayni = is_equal_approx(float(eski), float(v))
	if ayni:
		# Var olan hali koruyan ilk karar da o halin sebebidir ("donanmayı denizde tuttunuz").
		if v is String and not d.iz.has(yol): d.iz[yol] = [[no, eski, v]]
		return
	_ata(yol, v)
	_izle(no, yol, eski, v)


func _izle(no: int, yol: String, eski: Variant, v: Variant) -> void:
	if not d.iz.has(yol): d.iz[yol] = []
	var l: Array = d.iz[yol]
	if not l.is_empty() and l[-1][0] == no: l[-1][2] = v
	else: l.append([no, eski, v])
	var deg: Array = d.kayit[no].degisim
	for x: Dictionary in deg:
		if x.yol == yol:
			x.yeni = v
			return
	deg.append({"yol": yol, "eski": eski, "yeni": v})


func _artir(no: int, yol: String, fark: float, alt: float, ust: float) -> void:
	_yaz(no, yol, int(roundf(clampf(_sayi(deger(yol)) + fark, alt, ust))))


func _uygula(etkiler: Array, no: int) -> void:
	for e: Variant in etkiler:
		if e is Dictionary: _etki(e, no)


func _etki(e: Dictionary, no: int) -> void:
	var id: String = str(e.get("id", ""))
	match str(e.get("t", "")):
		"kaynak":
			if e.has("v"): _yaz(no, id, int(_sayi(e.v)))
			else: _kaynak(no, id, _kolayca(id, _sayi(e.get("d", 0))) if no >= 0 and no < d.kayit.size() and int(d.kayit[no].get("secenek", -1)) >= 0 else _sayi(e.get("d", 0)))
		"olgu": _yaz(no, id, str(e.get("v", "")))
		"iliski": _artir(no, "iliski." + id, _sayi(e.get("d", 0)), -100, 100)
		"guven": _artir(no, "guven." + id, _sayi(e.get("d", 0)), 0, 100)
		"asayis": _artir(no, "asayis." + id, _sayi(e.get("d", 0)), 0, 100)
		"il":
			_yaz(no, "tutan." + id, str(e.get("v", "OS")))
			if not bool(e.get("isgal", false)): _yaz(no, "sahip." + id, str(e.get("v", "OS")))
		"ordu":
			var alan: String = str(e.get("alan", "guc"))
			var yol: String = "ordu." + id + "." + alan
			if e.has("d"):
				_artir(no, yol, _sayi(e.d), 0, 100)
			else: _yaz(no, yol, e.get("v", ""))
		"kisi":
			if str(e.get("alan", "durum")) == "tutum":
				if e.has("d"): _artir(no, "kisi." + id + ".tutum", _sayi(e.d), 0, 100)
				else: _yaz(no, "kisi." + id + ".tutum", int(_sayi(e.get("v", 50))))
			else: _yaz(no, "kisi." + id, str(e.get("v", "bosta")))
		"koltuk":
			var hedef: String = str(e.get("v", ""))
			_yaz(no, "koltuk", hedef if KOLTUK_ADLARI.has(hedef) else id)
		"harp": _harp(no, id, str(e.get("v", "basla")))
		"cephe":
			var once: float = _sayi(deger("baski." + id))
			var fark: float = _sayi(e.get("d", 0))
			var h: Variant = oyun.harp
			if h != null and h.has_method("cephe_etki"): h.cephe_etki(id, fark)
			_ata("baski." + id, clampf(once + fark, -100, 100))   # olaylardan gelen toplam baskı; cephedeki anlık baskı harp.gd'dedir
			_izle(no, "baski." + id, once, deger("baski." + id))
		"baris": oyun.masa_ac(id, no)
		"son": oyun.son_iste(no)
		"nufus": _nufus(no, e)
		"sira":
			d.sira.append({"id": id, "t": int(d.t) + int(_sayi(e.get("ay", 0))), "no": no})
		"eger":
			if tutar(e.get("k")):
				_cunku_ekle(d.kayit[no].cunku, e.get("k"))
				d.kayit[no].cunku.erase(no)
				_uygula(_liste(e.get("etki", [])), no)
			elif e.has("degilse"): _uygula(_liste(e.degilse), no)


## Kolaylık ayarı (d.zorluk): "rahat" kazancı büyütür, kaybı küçültür; "cetin" tersini yapar. Borç ve subay hoşnutsuzluğunda artış kayıptır.
const KOLAYLIK: Dictionary = {"rahat": [1.12, 0.82], "olagan": [1.0, 1.0], "cetin": [0.85, 1.2]}
func _kolayca(id: String, fark: float) -> float:
	var c: Array = KOLAYLIK.get(str(d.get("zorluk", "olagan")), KOLAYLIK["olagan"])
	var iyi: bool = (fark < 0.0) if id in ["borc", "subay"] else (fark > 0.0)
	var x: float = fark * float(c[0] if iyi else c[1])
	return roundf(x) if absf(roundf(x)) >= 1.0 or fark == 0.0 else signf(fark)


func _kaynak(no: int, id: String, fark: float) -> void:
	var yeni_d: float = _sayi(deger(id)) + fark
	if id == "hazine" and yeni_d < 0.0:
		_artir(no, "borc", -yeni_d, 0, 100)   # ödenemeyen kısım borca yazılır
	_yaz(no, id, int(roundf(clampf(yeni_d, 0, 100))))


func _harp(no: int, id: String, v: String) -> void:
	var yol: String = "harp." + id
	var eski: Variant = deger(yol)
	var h: Variant = oyun.harp
	if v == "basla" or v == "suruyor":
		if eski == "suruyor": return
		if h != null and h.has_method("basla"):
			h.basla(id)
			# Tablosu eksik harp hiç başlamaz; "suruyor" yazıp oyunu yanıltmayalım.
			_ata(yol, "suruyor" if (h.suren() as Array).has(id) else "bitti")
		else: _ata(yol, "suruyor")
	else:
		if h != null and h.has_method("dur"): h.dur(id)
		if eski == "suruyor": _ata(yol, "bitti")
	if deger(yol) != eski: _izle(no, yol, eski, deger(yol))


func _nufus(no: int, e: Dictionary) -> void:
	var g: String = str(e.get("g", "turk"))
	var fark: float = _sayi(e.get("d", 0))
	var olum: bool = str(e.get("tur", "olum")) == "olum"
	var iller: Array = il_kumesi(e.get("hedef", []))
	var toplam: float = 0.0
	for il: String in iller:
		if d.nufus.has(il): toplam += float(d.nufus[il].get(g, 0.0))
	var degisen: float = 0.0
	if fark < 0.0:
		if toplam <= 0.0: return
		var oran: float = -fark / 100.0 if bool(e.get("yuzde", false)) else -fark / toplam
		oran = minf(oran, 1.0)
		for il: String in iller:
			if d.nufus.has(il) and d.nufus[il].has(g):
				var x: float = float(d.nufus[il][g]) * oran
				d.nufus[il][g] = float(d.nufus[il][g]) - x
				degisen += x
	else:
		var ekle: float = toplam * fark / 100.0 if bool(e.get("yuzde", false)) else fark
		var var_olan: Array = iller.filter(func(il: String) -> bool: return d.nufus.has(il))
		for il: String in var_olan:
			d.nufus[il][g] = float(d.nufus[il].get(g, 0.0)) + ekle / var_olan.size()
		degisen = ekle
	var yol: String = ("olu." if olum and fark < 0.0 else "goc.") + g
	var eski: float = _sayi(deger(yol))
	_yaz(no, yol, eski + degisen)


## Bölge adlarını (dogu, anadolu, rumeli, arap, adalar…) ve il id'lerini il listesine çevirir. Boşsa bizim iller.
func il_kumesi(hedef: Variant) -> Array:
	var sonuc: Array = []
	var ara: Array = _liste(hedef) if not (hedef is String) else [hedef]
	for h0: Variant in ara:
		var h: String = str(h0).trim_prefix("@")
		if d.tutan.has(h):
			if not sonuc.has(h): sonuc.append(h)
			continue
		var bolgeler: Array = {"anadolu": ["Anadolu"], "dogu": ["Doğu"], "rumeli": ["Rumeli"], "arap": ["Arabistan", "Irak"],
			"arabistan": ["Arabistan"], "irak": ["Irak"], "adalar": ["Adalar"], "afrika": ["Afrika"], "payitaht": ["Payitaht"]}.get(h, [h])
		for il: Dictionary in oyun.veri.get("iller", []):
			if il.get("bolge", "") in bolgeler and not sonuc.has(il.id): sonuc.append(il.id)
	if ara.is_empty():
		for il: String in d.sahip:
			if d.sahip[il] == "OS": sonuc.append(il)
	return sonuc


# ---------------------------------------------------------------- neden-sonuç
## Koşulun bugünkü sonucundan (tuttuysa tutmasından, tutmadıysa tutmamasından) sorumlu izler.
## [{no, yol, iz, y, m, olay, secenek, baslik, eski, yeni}]; olgular önce, sayılar sonra, aynı karar bir kez.
func nedenler(k: Variant) -> Array:
	var yapraklar: Array = []
	_sorumlu(k, tutar(k), yapraklar)
	var olgu_n: Array = []
	var sayi_n: Array = []
	var gorulen: Dictionary = {}
	for y: Array in yapraklar:
		var n: Dictionary = _yaprak_nedeni(y[0], y[1])
		if n.is_empty() or gorulen.has(n.no): continue
		gorulen[n.no] = true
		if _sayi_mi(y[0].sag): sayi_n.append(n)
		else: olgu_n.append(n)
	return olgu_n + sayi_n


## Tek bir yolu son değiştiren iz (yoksa {}).
func son_neden(yol: String) -> Dictionary:
	var l: Array = d.iz.get(yol, BOS)
	for i: int in range(l.size() - 1, -1, -1):
		var n: Dictionary = _neden_yap(yol, l[i])
		if not n.is_empty(): return n
	return {}


func _sorumlu(k: Variant, deger_: bool, cikti: Array) -> void:
	if not (k is Dictionary) or (k as Dictionary).is_empty(): return
	match k.get("op", ""):
		"cmp":
			if not (k as Dictionary).get("sessiz", false): cikti.append([k, deger_])
		"not":
			var ic: Variant = k.a
			if ic is Array: ic = ic[0] if not ic.is_empty() else null
			_sorumlu(ic, not deger_, cikti)
		"and", "or":
			for a: Variant in k.a:
				if tutar(a) == deger_: _sorumlu(a, deger_, cikti)


func _yaprak_nedeni(k: Dictionary, tuttu: bool) -> Dictionary:
	var yol: String = k.sol
	if yol == "yil" or yol == "ay": return {}
	if yol.begins_with("olgu.") or yol.begins_with("kaynak."): yol = yol.get_slice(".", 1)
	elif yol.begins_with("cephe."): yol = "baski." + yol.get_slice(".", 1)
	elif yol.begins_with("kisi.") and yol.ends_with(".durum"): yol = yol.trim_suffix(".durum")
	elif yol.begins_with("sec."):
		for i: int in range(d.kayit.size() - 1, -1, -1):
			if d.kayit[i].olay == yol.trim_prefix("sec.") and d.kayit[i].iz != "":
				return _neden_yap(yol, [i, 0, d.kayit[i].secenek])
		return {}
	if yol.begins_with("hat.") or yol.begins_with("skor."): return _harp_nedeni(yol)
	var l: Array = d.iz.get(yol, BOS)
	if l.is_empty(): return {}
	if not _sayi_mi(k.sag) or str(k.c) in ["=", "==", "!="]:
		return son_neden(yol)
	# Sayılar: sonucu doğuran yöndeki en ağır yakın değişiklik (son sekiz içinde).
	var yuksek: bool = (str(k.c) in [">=", ">"]) == tuttu
	var en: Array = []
	var agirlik: float = 0.0
	for i: int in range(l.size() - 1, maxi(-1, l.size() - 9), -1):
		var fark: float = _sayi(l[i][2]) - _sayi(l[i][1])
		if (fark > 0.0) == yuksek and absf(fark) > agirlik and not _neden_yap(yol, l[i]).is_empty():
			agirlik = absf(fark)
			en = l[i]
	return {} if en.is_empty() or agirlik < 2.0 else _neden_yap(yol, en)


## Cephe hattının ya da harp skorunun sebebi: cephede son düşen/alınan yer, yoksa cepheye verilen son karar, yoksa harbi başlatan karar.
func _harp_nedeni(yol: String) -> Dictionary:
	var id: String = yol.get_slice(".", 1)
	var harp_id: String = id
	var ad: String = ""
	if yol.begins_with("hat."):
		harp_id = ""
		ad = cephe_adi(id)
		for h: String in oyun.veri.get("harpler", {}):
			var t: Variant = oyun.veri.harpler[h]
			if t is Dictionary and deger("harp." + h) != "yok" and _liste(t.get("cepheler", [])).any(func(c: Variant) -> bool: return str(c).get_slice("@", 0) == id):
				if harp_id == "" or deger("harp." + h) == "suruyor": harp_id = h
	for i: int in range(d.kayit.size() - 1, -1, -1):
		var k: Dictionary = d.kayit[i]
		if k.olay == harp_id and k.iz != "" and harp_id != "" and (ad == "" or (k.iz as String).begins_with(ad)): return _neden_yap(yol, [i, 0, deger(yol)])
	var n: Dictionary = son_neden("baski." + id)
	return n if not n.is_empty() else son_neden("harp." + harp_id)


func _neden_yap(yol: String, g: Array) -> Dictionary:
	var no: int = _izli(int(g[0]), 0)
	if no < 0: return {}
	var k: Dictionary = d.kayit[no]
	return {"no": no, "yol": yol, "iz": k.iz, "y": k.y, "m": k.m, "olay": k.olay, "secenek": k.secenek, "baslik": k.baslik,
		"eski": g[1], "yeni": g[2]}


## İzi boş kayıtlar (yıllık kural, harp turu) sebebin kendisi değil taşıyıcısıdır: arkasındaki karara iner.
func _izli(no: int, derin: int) -> int:
	if no < 0 or no >= d.kayit.size() or derin > 6: return -1
	if d.kayit[no].iz != "": return no
	for c: int in d.kayit[no].cunku:
		if c < no:
			var r: int = _izli(c, derin + 1)
			if r >= 0: return r
	return -1


## Bu kayıt neden oldu? (doğrudan sebepler)
func onculer(no: int) -> Array:
	var r: Array = []
	if no < 0 or no >= d.kayit.size(): return r
	for c: int in d.kayit[no].cunku:
		var i: int = _izli(c, 0)
		if i >= 0 and i != no and not r.has(d.kayit[i]): r.append(d.kayit[i])
	return r


## Bu kayıt neyi doğurdu? (doğrudan sonuçlar; izi boş kayıtların içinden geçer)
func sonuclar(no: int) -> Array:
	var r: Array = []
	for i: int in range(no + 1, d.kayit.size()):
		if d.kayit[i].iz != "" and onculer(i).any(func(k: Dictionary) -> bool: return k.no == no): r.append(d.kayit[i])
	return r


## Geriye doğru tam zincir, eskiden yeniye.
func zincir(no: int, azami: int = 12) -> Array:
	var gorulen: Dictionary = {no: true}
	var kuyruk: Array = [no]
	while not kuyruk.is_empty() and gorulen.size() < azami:
		for k: Dictionary in onculer(kuyruk.pop_front()):
			if not gorulen.has(k.no) and gorulen.size() < azami:
				gorulen[k.no] = true
				kuyruk.append(k.no)
	var nolar: Array = gorulen.keys()
	nolar.sort()
	return nolar.filter(func(n: int) -> bool: return n >= 0 and n < d.kayit.size()).map(func(n: int) -> Dictionary: return d.kayit[n])


# ---------------------------------------------------------------- insan diline çeviri
## Tutmayan koşulu cümleye çevirir: "Hazine en az 15 olmalı (şimdi 8)".
func anlat(k: Variant) -> String:
	return _gerek(k, true)


## Koşulun `istenen` değeri alması için ne gerekirdi? Kısa cümle: "Doğu vilayetleri: “Karma jandarma” ya da “Islahat uygulandı”".
func _gerek(k: Variant, istenen: bool) -> String:
	if not (k is Dictionary) or (k as Dictionary).is_empty(): return ""
	var op: String = str(k.get("op", ""))
	if op == "not":
		var ic: Variant = k.a
		if ic is Array: ic = ic[0] if not (ic as Array).is_empty() else null
		return _gerek(ic, not istenen)
	if op == "cmp": return _gerek_yaprak(k, istenen)
	var hepsi: bool = (op == "and") == istenen   # hepsi mi gerekli, biri mi yeter
	var parca: PackedStringArray = []
	var ayni: Dictionary = {}                    # aynı olgunun değerleri tek yerde toplanır
	for a: Variant in k.a:
		if hepsi and tutar(a) == istenen: continue
		if a is Dictionary and a.get("op", "") == "cmp" and str(a.c) == "=" and istenen and not hepsi and not _sayi_mi(a.sag):
			var yol: String = str(a.sol)
			if not ayni.has(yol): ayni[yol] = PackedStringArray()
			ayni[yol].append("“%s”" % deger_adi(yol, a.sag))
			continue
		var t: String = _gerek(a, istenen)
		if t != "" and not parca.has(t): parca.append(t)
	for yol: String in ayni:
		parca.append("%s: %s" % [yol_adi(yol), " ya da ".join(ayni[yol])])
	if parca.size() > 3: parca = parca.slice(0, 3)
	return ("; " if hepsi else "; ya da ").join(parca)


func _gerek_yaprak(k: Dictionary, istenen: bool) -> String:
	var yol: String = str(k.sol)
	if yol == "ay": return ""
	var c: String = str(k.c)
	if not istenen: c = {"=": "!=", "!=": "=", ">=": "<", "<": ">=", "<=": ">", ">": "<="}.get(c, c)
	if yol.begins_with("sec."): return "daha önce başka bir karar"
	var ad: String = yol_adi(yol)
	if yol == "yil": ad = "Yıl"
	if not _sayi_mi(k.sag):
		return ("%s: “%s”" if c == "=" else "%s artık “%s” olmasaydı") % [ad, deger_adi(yol, k.sag)]
	var n: int = int(float(k.sag))
	match c:
		">=": return "%s en az %d (şimdi %s)" % [ad, n, str(deger(yol))]
		">": return "%s en az %d (şimdi %s)" % [ad, n + 1, str(deger(yol))]
		"<=": return "%s en çok %d (şimdi %s)" % [ad, n, str(deger(yol))]
		"<": return "%s en çok %d (şimdi %s)" % [ad, n - 1, str(deger(yol))]
	return "%s: %s" % [ad, str(k.sag)]


func yol_adi(yol: String) -> String:
	var p: PackedStringArray = _parca(yol)
	if p.size() == 1:
		if KAYNAK_ADLARI.has(yol): return KAYNAK_ADLARI[yol]
		if yol == "koltuk": return "Masada oturan"
		return str((oyun.veri.get("olgular", {}).get(yol, {}) as Dictionary).get("ad", yol))
	match p[0]:
		"iliski": return DEVLET_ADLARI.get(p[1], p[1]) + " ile ilişki"
		"guven": return UNSUR_ADLARI.get(p[1], p[1]) + " güveni"
		"asayis": return il_adi(p[1]) + " asayişi"
		"tutan", "sahip": return il_adi(p[1])
		"harp", "skor": return _tablo_adi("harpler", p[1])
		"hat", "baski", "cephe": return cephe_adi(p[1]) + " cephesi"
		"ordu":
			var alan: String = p[2] if p.size() > 2 else "guc"
			return _tablo_adi("ordular", p[1]) + {"guc": ": güç", "moral": ": moral", "ikmal": ": ikmal", "kumandan": ": kumandan", "yer": ": yeri"}.get(alan, "")
		"kisi": return _tablo_adi("kisiler", p[1]) + (": tutum" if p.size() > 2 and p[2] == "tutum" else "")
		"olu": return UNSUR_ADLARI.get(p[1], p[1]) + " ölüleri"
		"goc": return UNSUR_ADLARI.get(p[1], p[1]) + " göçü"
	return yol


func deger_adi(yol: String, v: Variant) -> String:
	var p: PackedStringArray = _parca(yol)
	if p.size() == 1:
		if yol == "koltuk": return KOLTUK_ADLARI.get(str(v), str(v))
		var g: Dictionary = (oyun.veri.get("olgular", {}).get(yol, {}) as Dictionary).get("degerler", {})
		var a: Variant = g.get(str(v), str(v))
		return str(a.get("ad", v)) if a is Dictionary else str(a)
	if p[0] in ["tutan", "sahip"]: return DEVLET_ADLARI.get(str(v), str(v))
	if p[0] == "harp": return {"yok": "başlamadı", "suruyor": "sürüyor", "bitti": "bitti"}.get(str(v), str(v))
	if p[0] == "kisi": return {"gorevde": "görevde", "bosta": "boşta", "surgun": "sürgünde", "oldu": "öldü", "yok": "sahnede değil"}.get(str(v), str(v))
	if p[0] == "ordu" and p.size() > 2 and p[2] == "kumandan": return _tablo_adi("kisiler", str(v))
	return str(v)


func il_adi(id: String) -> String:
	for il: Dictionary in oyun.veri.get("iller", []):
		if il.id == id: return str(il.get("ad", id))
	return id


func cephe_adi(id: String) -> String:
	var c: Dictionary = oyun.veri.get("cepheler", {})
	if c.has(id): return str(c[id].get("ad", id))
	for k: String in c:
		if c[k] is Dictionary and str(c[k].get("id", "")) == id: return str(c[k].get("ad", id))
	return id


func _tablo_adi(tablo: String, id: String) -> String:
	var x: Variant = oyun.veri.get(tablo, {}).get(id, {})
	return str(x.get("ad", id)) if x is Dictionary else id


func _yaprak_metni(k: Dictionary, tuttu: bool) -> String:
	var yol: String = k.sol
	var c: String = k.c
	if tuttu: c = {"=": "!=", "==": "!=", "!=": "=", ">=": "<", "<=": ">", ">": "<=", "<": ">="}.get(c, c)
	if yol.begins_with("sec."): return ""
	if yol == "yil" or yol == "ay":
		return "Vakti değil" if c != "<" and c != "<=" else "Vakti geçti"
	var ad: String = yol_adi(yol)
	if _sayi_mi(k.sag) and not (c in ["=", "==", "!="]):
		var simdi: int = int(_sayi(deger(yol)))
		if yol.begins_with("hat."):
			return ad + (" daha ileride olmalı" if c in [">=", ">"] else " bu kadar ileride olmamalı")
		return "%s en %s %d olmalı (şimdi %d)" % [ad, "az" if c in [">=", ">"] else "çok",
			int(_sayi(k.sag)) + (1 if c == ">" else (-1 if c == "<" else 0)), simdi]
	var va: String = deger_adi(yol, k.sag)
	if c == "!=": return "%s: “%s” iken olmaz" % [ad, va]
	return "%s: “%s” olmalı (şimdi “%s”)" % [ad, va, deger_adi(yol, deger(yol))]


# ---------------------------------------------------------------- yardımcı
static func _sayi_mi(v: Variant) -> bool:
	return v is int or v is float


static func _sayi(v: Variant) -> float:
	if v is int or v is float or v is bool: return float(v)
	if v is String: return (v as String).to_float()
	return 0.0


static func _liste(v: Variant) -> Array:
	return v if v is Array else []
