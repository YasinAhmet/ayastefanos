extends RefCounted
## Son hesabı: rejim × sınır × egemenlik × toplum × hafıza (01-OMURGA madde 7).
## Koşulların okuduğu olguların izlerinden neden zinciri çıkarır.

const EKSENLER: Array[String] = ["rejim", "sinir", "egemenlik", "toplum", "hafiza"]
const EKSEN_AD: Dictionary = {"rejim": "Rejim", "sinir": "Sınır", "egemenlik": "Egemenlik",
	"toplum": "Toplum", "hafiza": "Hafıza", "son": "Son"}
const AZ: int = 8
const COK: int = 12

var oyun: Variant = null
var _eksen: Dictionary = {}       # eksen -> seçilen satır
var _kurucu: Dictionary = {}      # eksen -> [[koşul, ağırlık]] (o satırı seçtiren koşullar)
var _puan: Dictionary = {}        # anahtar -> zincir halkası


func _init(o: Variant = null) -> void:
	oyun = o


func bagla(o: Variant) -> void:
	oyun = o


func hesapla() -> Dictionary:
	_eksen = {}
	_kurucu = {}
	_puan = {}
	var veri: Dictionary = {}
	if oyun != null and oyun.veri is Dictionary:
		veri = oyun.veri
	var kok: Dictionary = {}
	var ham: Variant = veri.get("sonlar", {})
	if ham is Dictionary:
		kok = ham
	var tablo: Dictionary = kok.get("eksenler", {}) if kok.get("eksenler") is Dictionary else {}
	var eksenler: Dictionary = {}
	for e: String in EKSENLER:
		var satirlar: Array = tablo.get(e, []) if tablo.get(e) is Array else []
		var s: Dictionary = _ilk_tutan(satirlar, e)
		if s.is_empty():
			s = {"id": "belirsiz", "ad": "—"}
		_eksen[e] = s
		eksenler[e] = {"id": str(s.get("id", "")), "ad": str(s.get("ad", "")),
			"metin": _yazi(s.get("metin", "")), "baslik": EKSEN_AD[e]}
	var adaylar: Array = _son_listesi(kok)
	var son: Dictionary = _ilk_tutan(adaylar, "son")
	if son.is_empty():
		son = {"id": "adsiz", "ad": "Hesap", "metin": ""}
	var kartlar: Array = []
	var kart_ham: Array = kok.get("kartlar", []) if kok.get("kartlar") is Array else []
	for kv: Variant in kart_ham:
		if not (kv is Dictionary):
			continue
		var kart: Dictionary = kv
		var k: Variant = _kosul(kart)
		if not tutar(k):
			continue
		kartlar.append({"id": str(kart.get("id", "")), "eksen": str(kart.get("eksen", "")),
			"baslik": _yazi(kart.get("baslik", "")), "metin": _yazi(kart.get("metin", "")),
			"nedenler": _iz_listesi(k)})
		_iz_topla(k, 2.0, str(kart.get("eksen", "")), str(kart.get("baslik", "")))
	for e: String in EKSENLER:
		for cift: Array in _kurucu.get(e, []):
			_iz_topla(cift[0], 3.0 * float(cift[1]), e, str(_eksen[e].get("ad", "")))
	for cift: Array in _kurucu.get("son", []):
		_iz_topla(cift[0], 5.0 * float(cift[1]), "son", str(son.get("ad", "")))
	if _puan.size() < AZ:
		_bosluk_doldur(veri, kok)
	return {"id": str(son.get("id", "")), "ad": str(son.get("ad", "")),
		"metin": _yazi(son.get("metin", "")), "gorsel": son.get("gorsel"),
		"eksenler": eksenler, "kartlar": kartlar, "zincir": _zincir(),
		"y": int(_sayi(_deger("yil"))), "m": int(_sayi(_deger("ay")))}


## Koşul ağacı; son satırları eksenleri de okuyabilsin diye "eksen.rejim" / "son.rejim" / "rejim" burada çözülür.
func tutar(k: Variant) -> bool:
	if k == null or (k is String and str(k) == "") or not (k is Dictionary):
		return true
	var d: Dictionary = k
	if d.is_empty():
		return true
	match str(d.get("op", "")):
		"and":
			for a: Variant in d.get("a", []):
				if not tutar(a):
					return false
			return true
		"or":
			for a: Variant in d.get("a", []):
				if tutar(a):
					return true
			return false
		"not":
			return not tutar(d.get("a"))
		"cmp":
			var e: String = _eksen_yolu(str(d.get("sol", "")))
			if e != "":
				var esit: bool = str(_eksen.get(e, {}).get("id", "")) == str(d.get("sag", ""))
				return not esit if str(d.get("c", "=")) == "!=" else esit
	if oyun == null or oyun.durum == null:
		return false
	return bool(oyun.durum.tutar(d))


func _eksen_yolu(yol: String) -> String:
	var u: String = yol
	for on: String in ["eksen.", "son."]:
		if u.begins_with(on):
			u = u.substr(on.length())
	return u if u in EKSENLER else ""


func _ilk_tutan(satirlar: Array, eksen: String) -> Dictionary:
	var elenen: Array = []
	for v: Variant in satirlar:
		if not (v is Dictionary):
			continue
		var s: Dictionary = v
		var k: Variant = _kosul(s)
		if tutar(k):
			var kurucu: Array = []
			if k != null:
				kurucu.append([k, 1.0])
			# Üstteki satırların tutmaması da nedendir; koşulsuz son satırda asıl neden odur.
			var agirlik: float = 0.25 if k != null else 0.6
			for i: int in range(maxi(0, elenen.size() - 4), elenen.size()):
				kurucu.append([elenen[i], agirlik])
			_kurucu[eksen] = kurucu
			return s
		elenen.append(k)
	return {}


func _son_listesi(kok: Dictionary) -> Array:
	var liste: Array = []
	if kok.get("sonlar") is Array:
		liste = (kok["sonlar"] as Array).duplicate()
	else: # eski biçim: {id: {ad, sira, k, metin}}
		for id: Variant in kok:
			if kok[id] is Dictionary and (kok[id] as Dictionary).has("ad"):
				var s: Dictionary = (kok[id] as Dictionary).duplicate()
				s["id"] = str(id)
				liste.append(s)
	var sirali: Array = []
	for i: int in liste.size():
		if liste[i] is Dictionary:
			var sira: Variant = (liste[i] as Dictionary).get("sira")
			sirali.append([_sayi(sira) if sira != null else float(i), i, liste[i]])
	sirali.sort_custom(func(a: Array, b: Array) -> bool:
		return a[0] < b[0] if a[0] != b[0] else a[1] < b[1])
	var cikti: Array = []
	for s: Array in sirali:
		cikti.append(s[2])
	return cikti


func _kosul(s: Dictionary) -> Variant:
	var k: Variant = s.get("kosul", s.get("k"))
	return k if k is Dictionary and not (k as Dictionary).is_empty() else null


## Eksen okuyan dalları o ekseni kuran koşullara açar, gerisini Durum.nedenler'e sorar.
func _nedenler(k: Variant, derin: int = 0) -> Array:
	if not (k is Dictionary) or derin > 3 or oyun == null or oyun.durum == null:
		return []
	var cikti: Array = []
	if not _eksen_okur(k):
		var n: Variant = oyun.durum.nedenler(k)
		return n if n is Array else []
	var d: Dictionary = k
	if str(d.get("op", "")) == "cmp":
		for cift: Array in _kurucu.get(_eksen_yolu(str(d["sol"])), []):
			if float(cift[1]) >= 0.6:
				cikti.append_array(_nedenler(cift[0], derin + 1))
	elif d.get("a") is Array:
		for a: Variant in d["a"]:
			cikti.append_array(_nedenler(a, derin))
	else:
		cikti.append_array(_nedenler(d.get("a"), derin))
	return cikti


func _eksen_okur(k: Variant) -> bool:
	if k is Array:
		for a: Variant in k:
			if _eksen_okur(a):
				return true
	elif k is Dictionary:
		if str(k.get("op", "")) == "cmp":
			return _eksen_yolu(str(k.get("sol", ""))) != ""
		return _eksen_okur(k.get("a"))
	return false


func _iz_listesi(k: Variant) -> Array:
	var gorulen: Dictionary = {}
	var cikti: Array = []
	for v: Variant in _nedenler(k):
		if v is Dictionary and str(v.get("iz", "")) != "" and not gorulen.has(v["iz"]):
			gorulen[v["iz"]] = true
			cikti.append(v)
	return cikti


func _iz_topla(k: Variant, agirlik: float, eksen: String, sonuc: String) -> void:
	for v: Variant in _iz_listesi(k):
		_halka(v, agirlik, eksen, sonuc)


func _halka(n: Dictionary, agirlik: float, eksen: String, sonuc: String) -> void:
	if str(n.get("iz", "")) != "":
		var olay: String = str(n.get("olay", ""))
		var anahtar: String = olay + "|" + str(n["iz"])
		if not _puan.has(anahtar):
			_puan[anahtar] = {"iz": str(n["iz"]), "y": int(_sayi(n.get("y", 0))), "m": int(_sayi(n.get("m", 0))),
				"olay": olay, "no": int(_sayi(n.get("no", -1))), "yol": str(n.get("yol", "")), "eksenler": [], "sonuc": [], "puan": 0.0}
		var h: Dictionary = _puan[anahtar]
		h["puan"] = float(h["puan"]) + agirlik
		if eksen != "" and not (eksen in h["eksenler"]):
			(h["eksenler"] as Array).append(eksen)
		if sonuc != "" and not (sonuc in h["sonuc"]):
			(h["sonuc"] as Array).append(sonuc)


## Koşullar az iz verdiyse: son tablosunda adı en çok geçen, sonra kalan olguların izleri.
func _bosluk_doldur(veri: Dictionary, kok: Dictionary) -> void:
	var sayim: Dictionary = {}
	_yollari_say(kok, sayim)
	var olgular: Variant = veri.get("olgular", {})
	if olgular is Dictionary and oyun.durum.has_method("son_neden"):
		for id: Variant in olgular:
			var n: Dictionary = oyun.durum.son_neden(str(id))
			if not n.is_empty():
				_halka(n, 0.1 + 0.1 * float(sayim.get(str(id), 0)), "", "")
	if _puan.size() < AZ and "d" in oyun.durum: # hâlâ kısa: izi olan kararlardan en çok şey değiştirenler
		for v: Variant in oyun.durum.d.get("kayit", []):
			if int(v.get("secenek", -1)) >= 0 and str(v.get("iz", "")) != "":
				_halka(v, 0.005 * float((v.get("degisim", []) as Array).size()), "", "")


func _yollari_say(v: Variant, sayim: Dictionary) -> void:
	if v is Array:
		for u: Variant in v:
			_yollari_say(u, sayim)
	elif v is Dictionary:
		if (v as Dictionary).has("sol"):
			sayim[str(v["sol"])] = int(sayim.get(str(v["sol"]), 0)) + 1
		else:
			for a: Variant in v:
				_yollari_say(v[a], sayim)


func _zincir() -> Array:
	var h: Array = _puan.values()
	h.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if float(a["puan"]) != float(b["puan"]):
			return float(a["puan"]) > float(b["puan"])
		return str(a["olay"]) < str(b["olay"]))
	# Zincir bütün oyunu anlatsın: her dönemden en çok dördü, sonra boş kalan yer puan sırasıyla.
	var secilen: Array = []
	var kalan: Array = []
	var donem: Array[int] = [0, 0, 0]
	for u: Dictionary in h:
		var i: int = 0 if int(u["y"]) < 1900 else (1 if int(u["y"]) < 1914 else 2)
		if donem[i] < 4:
			donem[i] += 1
			secilen.append(u)
		else:
			kalan.append(u)
	secilen.append_array(kalan.slice(0, COK - secilen.size()))
	h = secilen
	h.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var x: int = int(a["y"]) * 12 + int(a["m"])
		var y: int = int(b["y"]) * 12 + int(b["m"])
		return x < y if x != y else str(a["olay"]) < str(b["olay"]))
	return h


func _yazi(m: Variant) -> String:
	if m == null:
		return ""
	if m is Array:
		var p: PackedStringArray = PackedStringArray()
		for u: Variant in m:
			var s: String = _yazi(u)
			if s != "":
				p.append(s)
		return "\n\n".join(p)
	if m is Dictionary:
		return str(m.get("t", "")) if tutar(m.get("k")) else ""
	return str(m)


func _deger(yol: String) -> Variant:
	return oyun.durum.deger(yol) if oyun != null and oyun.durum != null else 0


func _sayi(v: Variant) -> float:
	return float(v) if v is int or v is float else str(v).to_float()
