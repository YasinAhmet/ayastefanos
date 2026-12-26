extends RefCounted
## Bot politikaları. Her durakta oyuncunun vereceği bütün kararları verir: olay, girişim, harp emri, barış masası.
##   var oto := Oto.new(oyun, "sahin", tohum);  oto.adim(oyun.ilerle())

const BOTLAR: Array[String] = ["tarihi", "rastgele", "sahin", "guvercin", "tutumlu", "reformcu", "karisik"]
const TEMEL: Dictionary = {"hazine": 1.0, "borc": -0.8, "ordu": 1.0, "donanma": 0.7, "mesruiyet": 1.0,
	"itibar": 1.0, "subay": 0.6, "sanayi": 0.8, "dogu_ikmal": 0.7, "guney_ikmal": 0.7, "rumeli_ikmal": 0.7,
	"iliski": 0.4, "guven": 0.7, "asayis": 0.5, "ordu_guc": 0.8, "il": -8.0, "isgal": -5.0,
	"olum": -20.0, "goc": -3.0, "tutum": 0.1, "cephe": 0.8, "harp": -4.0, "taarruz": 1.0, "koz": 0.6}
const HUY: Dictionary = {
	"sahin": {"ordu": 2.2, "donanma": 1.6, "ordu_guc": 2.0, "iliski": 0.1, "harp": 10.0, "cephe": 1.8,
		"il": -16.0, "hazine": 0.4, "borc": -0.3, "taarruz": 1.35, "koz": 1.0},
	"guvercin": {"iliski": 1.2, "itibar": 1.8, "ordu": 0.4, "ordu_guc": 0.5, "harp": -25.0, "guven": 1.2,
		"il": -3.0, "taarruz": 0.55, "koz": 0.25},
	"tutumlu": {"hazine": 2.5, "borc": -2.2, "ordu": 0.5, "donanma": 0.2, "harp": -12.0, "taarruz": 0.8, "koz": 0.5},
	"reformcu": {"mesruiyet": 1.9, "guven": 1.8, "asayis": 1.4, "sanayi": 2.0, "subay": 1.4, "hazine": 0.6,
		"dogu_ikmal": 1.4, "guney_ikmal": 1.4, "rumeli_ikmal": 1.4, "taarruz": 0.9, "koz": 0.7}}

var oyun: Variant = null
var ad: String = "tarihi"
var agirlik: Dictionary = {}
var rng: RandomNumberGenerator = RandomNumberGenerator.new()
var secimler: Array = []          # [[olay, i]] bu oyunda verilenler
var masalar: Dictionary = {}      # baris -> "imza" | "kalk" | "kapanmadi"
var _girisim_ay: int = 0
var saf: String = ""              # bu oyunda gözettiği saf: alman | itilaf | tarafsiz (dalları taramak için)

## Politikanın 1914'te gözettiği saf: [alman, itilaf, tarafsiz] payı.
const SAF: Dictionary = {"sahin": [0.6, 0.3, 0.1], "guvercin": [0.15, 0.3, 0.55], "tutumlu": [0.2, 0.3, 0.5], "reformcu": [0.25, 0.45, 0.3]}


func _init(o: Variant = null, politika: String = "tarihi", tohum: int = 0) -> void:
	oyun = o
	kur(politika, tohum)


func kur(politika: String, tohum: int) -> void:
	ad = politika if politika in BOTLAR else "tarihi"
	agirlik = TEMEL.duplicate()
	agirlik.merge(HUY.get(ad, {}), true)
	rng.seed = hash("%s/%d" % [ad, tohum])
	saf = ""
	if SAF.has(ad):
		var z: float = rng.randf()
		saf = "alman" if z < float(SAF[ad][0]) else ("itilaf" if z < float(SAF[ad][0]) + float(SAF[ad][1]) else "tarafsiz")
	secimler = []
	masalar = {}
	_girisim_ay = 0


## Bir durağı oynar. Yapacak bir şey bulamadıysa false.
func adim(durak: String) -> bool:
	match durak:
		"olay":
			return _olaylar()
		"harp":
			return _harp()
		"masa":
			return _masa()
		"gazete":
			_girisim_dene()
			if oyun.has_method("gazete_kapat"):
				oyun.call("gazete_kapat")
			return true
		"son":
			return true
	return false


# ---------- olaylar

func _olaylar() -> bool:
	var oynandi: bool = false
	var atlanan: int = 0
	for v: Variant in oyun.akis.acik_olaylar():
		var id: String = _id(v)
		# evrak ara sıra cevapsız kalır; zorunlu olay kalmaz
		if ad != "tarihi" and _olay_turu(id) == "evrak" and rng.randf() < 0.05:
			atlanan += 1
			continue
		if olay_oyna(id):
			oynandi = true
	_girisim_dene()
	return oynandi or atlanan > 0


func olay_oyna(id: String) -> bool:
	var i: int = secim(id)
	if i < 0:
		return false
	var r: Variant = oyun.akis.sec(id, i)
	secimler.append([id, i])
	return not (r is Dictionary) or not (r as Dictionary).is_empty()


## Açık seçenekler arasından politikanın seçtiği numara (-1: açık seçenek yok).
func secim(id: String) -> int:
	var acik: Array = []
	for v: Variant in oyun.akis.secenekler(id):
		if v is Dictionary and bool(v.get("acik", true)):
			acik.append(v)
	if acik.is_empty():
		return -1
	# karisik: tarihe yakın durur, kararların üçte birinde sapar (tarihe komşu dalları tarar)
	var tarihe_uy: bool = ad == "tarihi" or (ad == "karisik" and rng.randf() < 0.67)
	if tarihe_uy:
		for s: Dictionary in acik:
			if bool(s.get("tarihi", false)):
				return int(s["i"])
	if ad == "rastgele" or ad == "karisik":
		return int(acik[rng.randi() % acik.size()]["i"])
	var ham: Array = _olay(id).get("secenek", [])
	var en: float = -INF
	var sonuc: int = int(acik[0]["i"])
	for s: Dictionary in acik:
		var i: int = int(s["i"])
		var p: float = rng.randf_range(-3.0, 3.0)
		# "i" sıfırdan başlar; birden başlayan bir uygulamada da taşmasın
		if i >= 0 and i < ham.size():
			p += puan((ham[i] as Dictionary).get("etki", []))
		if p > en:
			en = p
			sonuc = i
	return sonuc


func puan(etkiler: Variant) -> float:
	var p: float = 0.0
	if not (etkiler is Array):
		return p
	for v: Variant in etkiler:
		if not (v is Dictionary):
			continue
		var e: Dictionary = v
		var d: float = float(e.get("d", 0)) if e.get("d") is int or e.get("d") is float else 0.0
		match str(e.get("t", "")):
			"kaynak":
				p += d * _w(str(e.get("id", "")))
			"iliski", "guven", "asayis", "cephe":
				p += d * _w(str(e["t"]))
			"ordu":
				p += d * _w("ordu_guc")
			"kisi":
				p += d * _w("tutum")
			"il":
				var w: float = _w("isgal") if bool(e.get("isgal", false)) else _w("il")
				p += -w if str(e.get("v", "")) == "OS" else w
			"olgu":
				if saf != "" and str(e.get("id", "")) == "ittifak":
					p += 22.0 if str(e.get("v", "")) == saf else -22.0
			"harp":
				if str(e.get("v", "")) == "basla":
					p += _w("harp")
			"nufus":
				if d != 0.0:
					p += _w("olum") if str(e.get("tur", "")) == "olum" else _w("goc") * 0.5
			"eger":
				if bool(oyun.durum.tutar(e.get("k"))):
					p += puan(e.get("etki", []))
	return p


func _girisim_dene() -> void:
	if ad == "tarihi":
		return
	var ay: int = int(oyun.durum.deger("yil")) * 12 + int(oyun.durum.deger("ay"))
	if ay < _girisim_ay:
		return
	var liste: Array = oyun.akis.girisimler()
	if liste.is_empty():
		return
	_girisim_ay = ay + rng.randi_range(4, 14)
	var id: String = _id(liste[rng.randi() % liste.size()])
	var i: int = secim(id)
	if i >= 0:
		oyun.akis.sec(id, i)
		secimler.append([id, i])


# ---------- harp

func _harp() -> bool:
	var h: Variant = oyun.harp
	for hv: Variant in h.suren():
		var b: Dictionary = h.bilgi(str(hv)) if h.has_method("bilgi") else {}
		var cepheler: Array = b.get("cepheler", [])
		var zayif: String = ""
		var en_oran: float = INF
		for cv: Variant in cepheler:
			var id: String = _id(cv)
			var c: Dictionary = h.cephe(id)
			if c.is_empty() or bool(c.get("bitti", false)):
				continue
			for o: Variant in c.get("harekatlar", []):
				if ad == "tarihi" or rng.randf() < 0.85:
					olay_oyna(_id(o))
			var biz: Dictionary = c.get("bizim", {})
			var onlar: Dictionary = c.get("dusman", {})
			var oran: float = float(biz.get("guc", 0)) * (0.4 + float(biz.get("moral", 60)) / 100.0) \
				/ maxf(1.0, float(onlar.get("guc", 1)))
			if oran < en_oran:
				en_oran = oran
				zayif = id
			h.emir(id, _durus(c, oran))
			_kumanda(biz)
		if zayif != "" and ad != "tarihi":
			h.ikmal_onceligi(zayif)
			for ov: Variant in b.get("ihtiyat", []):
				if rng.randf() < 0.7:
					h.ordu_kaydir(_id(ov), zayif)
	h.tur()
	return true


func _durus(c: Dictionary, oran: float) -> String:
	if ad == "rastgele":
		return ["tut", "taarruz", "oyala"][rng.randi() % 3]
	var moral: float = float((c.get("bizim", {}) as Dictionary).get("moral", 60))
	var istek: float = oran * _w("taarruz") * (0.7 + moral / 200.0)
	if ad == "tarihi":
		return "taarruz" if istek > 1.25 else "tut"
	if istek > 1.05:
		return "taarruz"
	return "oyala" if oran < 0.45 and ad != "sahin" else "tut"


func _kumanda(biz: Dictionary) -> void:
	var h: Variant = oyun.harp
	if ad == "tarihi" or not h.has_method("kumandan_adaylari") or rng.randf() > 0.1:
		return
	for ov: Variant in biz.get("ordular", []):
		var a: Variant = h.call("kumandan_adaylari", _id(ov))
		if a is Array and not (a as Array).is_empty():
			h.kumandan(_id(ov), _id(a[rng.randi() % (a as Array).size()]))
			return


# ---------- barış masası

func _masa() -> bool:
	var id: String = _id(oyun.acik_masa)
	var bm: Variant = oyun.baris
	var m: Dictionary = bm.masa(id)
	if m.is_empty():
		return false
	if (ad == "sahin" or ad == "rastgele") and rng.randf() < 0.1:
		bm.kalk()
		masalar[id] = "kalk"
		return true
	var maddeler: Array = (m.get("maddeler", []) as Array).duplicate()
	if ad == "rastgele":
		for i: int in range(maddeler.size() - 1, 0, -1):
			var j: int = rng.randi() % (i + 1)
			var gecici: Variant = maddeler[i]
			maddeler[i] = maddeler[j]
			maddeler[j] = gecici
	else: # toprak maddesi önce, ucuz olan önce
		maddeler.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return _madde_deger(a) > _madde_deger(b))
	var butce: float = float(m.get("kalan", m.get("koz", 0))) * (0.0 if ad == "tarihi" else 1.0)
	for md: Dictionary in maddeler:
		var mid: String = str(md.get("id", ""))
		if str(md.get("durum", "bekliyor")) != "bekliyor":
			continue
		var ret: float = float(md.get("bedel_ret", md.get("bedel_reddet", 999)))
		var yum: float = float(md.get("bedel_yumusat", 999))
		var istek: float = rng.randf() if ad == "rastgele" else float(_w("koz")) * rng.randf_range(0.7, 1.3)
		var oldu: bool = false
		if istek > 0.55 and ret <= butce:
			oldu = bool(bm.karar(mid, "reddet"))
			if oldu:
				butce -= ret
		if not oldu and istek > 0.2 and yum <= butce:
			oldu = bool(bm.karar(mid, "yumusat"))
			if oldu:
				butce -= yum
		if not oldu:
			bm.karar(mid, "kabul")
	m = bm.masa(id)
	if not bool(m.get("imzalanir", true)): # koz yetmedi: bekleyeni ve reddi kabule çevir
		for mv: Variant in m.get("maddeler", []):
			bm.karar(str(mv.get("id", "")), "kabul")
	bm.imzala()
	masalar[id] = "imza"
	if _id(oyun.acik_masa) == id and not bool(bm.masa(id).get("kapandi", true)):
		bm.kalk()
		masalar[id] = "kalk"
	return true


func _madde_deger(m: Dictionary) -> float:
	var iller: Variant = m.get("iller", [])
	var n: float = float((iller as Array).size()) if iller is Array else 0.0
	return (n * 4.0 + 6.0) / maxf(1.0, float(m.get("bedel_yumusat", m.get("israr", 10))))


# ---------- yardımcı

func _w(ad_: String) -> float:
	return float(agirlik.get(ad_, 0.0))


func _id(v: Variant) -> String:
	if v is Dictionary:
		return str(v.get("id", ""))
	return "" if v == null else str(v)


var _dizin: Dictionary = {}

func _olay(id: String) -> Dictionary:
	if _dizin.is_empty():
		for o: Variant in oyun.veri.get("olaylar", []):
			_dizin[str(o["id"])] = o
	return _dizin.get(id, {})


func _olay_turu(id: String) -> String:
	return str(_olay(id).get("tur", ""))
