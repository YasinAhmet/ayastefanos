extends RefCounted
## Barış masası: koz, maddeler, imza ve masanın devrilmesi.
##
## Akış: ac(id) → masa(id) okunur → karar(madde, …) (imzaya kadar geri alınabilir) → imzala() ya da kalk().
## Karar verilmemiş madde imzada kabul sayılır; böylece masa hiçbir durumda oyunu kilitlemez.
## Reddetmek maddenin israrı kadar, yumuşatmak yumusat kadar koz yer. Toplam kozu aşarsa imza kapanır.

const KABUL := "kabul"
const YUMUSAK := "yumusak"
const RET := "ret"
const BEKLIYOR := "bekliyor"

## Masa başına dostluğu koz sayılan devletler (Barislar.json `dostlar` yazarsa o geçer).
const DOSTLAR: Dictionary = {
	"ayastefanos": ["IN", "AV", "AL"],
	"berlin": ["IN", "AV", "AL", "FR"],
	"yunan97": ["AL", "RU", "IN", "FR"],
	"usi": ["AL", "AV", "IN", "FR"],
	"londra": ["IN", "FR", "AL", "AV", "RU"],
	"bukres": ["AL", "AV", "IN", "RO"],
	"hesap_maglup": ["IN", "FR", "IT"],
	"hesap_galip": ["FR", "RU", "IT", "IN"],
	"hesap_tarafsiz": ["IN", "FR", "AL", "AV"],
}

var _oyun: Object = null
var _yedek: Dictionary = {}         # durum yokken (sınama) kullanılan sözlük

# Değişken durumun tamamı durum.d["baris_masa"] içindedir; kayıt dosyasına kendiliğinden girer.
var _s: Dictionary:
	get:
		var d: Object = _parca("durum")
		var kok: Variant = d.get("d") if d != null else null
		if not (kok is Dictionary):
			if _yedek.is_empty():
				_yedek = _bos()
			return _yedek
		var k: Dictionary = kok
		if not (k.get("baris_masa") is Dictionary):
			k["baris_masa"] = _bos()
		return k["baris_masa"]
var _id: String:
	get: return String(_s["id"])
	set(v): _s["id"] = v
var _kararlar: Dictionary:          # madde_id -> kabul | yumusak | ret
	get: return _s["kararlar"]
	set(v): _s["kararlar"] = v
var _koz: int:                      # masa açılırken donar
	get: return int(_s["koz"])
	set(v): _s["koz"] = v
var _kirilim: Array:
	get: return _s["kirilim"]
	set(v): _s["kirilim"] = v
var _kapanan: Dictionary:           # masa_id -> "imza" | "dayatma" | "kalkildi"
	get: return _s["kapanan"]
var _kalkis: Dictionary:            # masa_id -> kaç kez kalkıldı
	get: return _s["kalkis"]
var _defter: Array:                 # imzalananların özeti: [{id, ad, y, m, sonuc, maddeler}]
	get: return _s["defter"]


func _bos() -> Dictionary:
	return {"id": "", "kararlar": {}, "koz": 0, "kirilim": [], "kapanan": {}, "kalkis": {}, "defter": []}


## Yeni oyun: masalar temizlenir.
func yeni() -> void:
	yukle({})


func kur(oyun) -> void:
	_oyun = oyun


# --- açma / kapama ---------------------------------------------------------

## Masayı açar. Bilinmeyen id sessizce geçilir (oyun kilitlenmesin).
func ac(id: String) -> void:
	var b: Dictionary = _baris(id)
	if b.is_empty():
		push_warning("baris: bilinmeyen masa: " + id)
		return
	if _id == id:
		return
	_id = id
	_kararlar = {}
	_kapanan.erase(id)
	var hesap: Dictionary = _koz_hesapla(id)
	_koz = int(hesap["koz"])
	_kirilim = hesap["kirilim"]


## Açık masanın id'si; yoksa "".
func acik() -> String:
	return _id


## Bir masa daha önce kapandı mı: "" | "imza" | "dayatma" | "kalkildi" (harp sürüyor)
func sonuc(id: String) -> String:
	return String(_kapanan.get(id, ""))


## İmzalanmış ya da dayatılmış barışların özeti (defter ve son ekranı için).
func defter() -> Array:
	return _defter.duplicate(true)


# --- arayüzün okuduğu sözlük ------------------------------------------------

func masa(id: String = "") -> Dictionary:
	var mid: String = id if id != "" else _id
	var b: Dictionary = _baris(mid)
	if b.is_empty():
		return {"id": mid, "ad": "", "karsi": "", "karsi_ad": "", "giris": "", "koz": 0, "kalan": 0, "maddeler": [],
			"imzalanir": true, "devrilme": "", "kapandi": true, "koz_kirilimi": []}
	var bu_acik: bool = mid == _id
	var koz: int = _koz
	var kirilim: Array = _kirilim
	if not bu_acik:
		var hesap: Dictionary = _koz_hesapla(mid)
		koz = int(hesap["koz"])
		kirilim = hesap["kirilim"]
	var liste: Array = []
	var harcanan: int = 0
	for m: Dictionary in _maddeler(mid):
		var d: String = String(_kararlar.get(m["id"], BEKLIYOR)) if bu_acik else BEKLIYOR
		var ret: int = _bedel_ret(mid, m)
		var yum: int = _bedel_yumusat(mid, m)
		if d == RET:
			harcanan += ret
		elif d == YUMUSAK:
			harcanan += maxi(yum, 0)
		liste.append({"id": m["id"], "ad": String(m.get("ad", m["id"])), "metin": String(m.get("metin", "")), "israr": ret,
			"bedel_ret": ret, "bedel_yumusat": yum, "yumusak_ad": String(m.get("yumusak_ad", "")), "iller": _dizi(m.get("iller")),
			"durum": d})
	var karsi: String = String(b.get("karsi", ""))
	return {"id": mid, "ad": String(b.get("ad", mid)), "karsi": karsi, "karsi_ad": _devlet_adi(karsi), "giris": _yazi(b.get("giris", "")),
		"koz": koz, "kalan": koz - harcanan, "maddeler": liste, "imzalanir": harcanan <= koz, "devrilme": _devrilme_metni(mid),
		"kapandi": _kapanan.has(mid), "koz_kirilimi": kirilim.duplicate(true)}


# --- oyuncunun eylemleri ----------------------------------------------------

## Kararı yazar; imzaya kadar değiştirilebilir. Koz aşılsa da karar durur, yalnız imza kapanır.
## Geçersiz madde ya da yumuşak hâli olmayan maddeyi yumuşatma isteği false döner.
func karar(madde_id: String, ne: String) -> bool:
	if _id == "":
		return false
	var m: Dictionary = _madde(_id, madde_id)
	if m.is_empty():
		return false
	match ne:
		"kabul":
			_kararlar[madde_id] = KABUL
		"yumusat", "yumusak":
			if _bedel_yumusat(_id, m) < 0:
				return false
			_kararlar[madde_id] = YUMUSAK
		"reddet", "ret":
			_kararlar[madde_id] = RET
		"bekliyor", "":
			_kararlar.erase(madde_id)
		_:
			return false
	return true


## İmza. Koz yetmiyorsa hiçbir şey uygulanmaz: {ok:false, neden}.
func imzala() -> Dictionary:
	if _id == "":
		return {"ok": false, "neden": "Açık masa yok."}
	var g: Dictionary = masa(_id)
	if not bool(g["imzalanir"]):
		return {"ok": false, "neden": "Kozunuz %d; istekleriniz %d. Bir maddeden vazgeçin." % [int(g["koz"]), int(g["koz"]) - int(g["kalan"])]}
	return _kapat(_id, "imza")


## Masadan kalkış. Harp sürüyorsa harp devam eder, masa sonra yeniden kurulur; harp bittiyse
## ya da ikinci kez kalkılıyorsa şartlar en ağır hâliyle dayatılır.
func kalk() -> Dictionary:
	if _id == "":
		return {"ok": false, "neden": "Açık masa yok."}
	var id: String = _id
	var b: Dictionary = _baris(id)
	var surer: bool = _harp_surer(id)
	_kalkis[id] = int(_kalkis.get(id, 0)) + 1
	var y: int = _yil()
	var iz: String = "%s %s masasından kalktınız." % [_yil_eki(y), String(b.get("ad", id))]
	var degisim: Array = _uygula(b.get("devril_etki"), iz, id, "kalk")
	if surer:
		_kapanan[id] = "kalkildi"
		_id = ""
		_kararlar = {}
		return {"ok": true, "sonuc": "harp", "id": id, "ad": String(b.get("ad", id)), "iz": iz, "degisimler": degisim, "maddeler": [],
			"metin": "Murahhaslar eldivenlerini giydi. Mütareke bozuldu; masa, cephenin vereceği yeni rakamla bir daha kurulacak."}
	var r: Dictionary = _kapat(id, "dayatma")
	r["degisimler"] = degisim + _dizi(r["degisimler"])
	r["iz"] = iz
	r["metin"] = "Siz kalktınız, kalem masada kaldı. Karşı taraf maddelerin en ağır hâlini yürürlüğe koydu."
	return r


# --- kayıt ------------------------------------------------------------------

func kaydet() -> Dictionary:
	return _s.duplicate(true)


func yukle(d: Dictionary) -> void:
	var y: Dictionary = _bos()
	for k: String in y:
		if d.has(k) and typeof(d[k]) == typeof(y[k]):
			y[k] = d[k].duplicate(true) if (d[k] is Dictionary or d[k] is Array) else d[k]
	var s: Dictionary = _s
	for k: String in y:
		s[k] = y[k]


# --- içeride ----------------------------------------------------------------

func _kapat(id: String, nasil: String) -> Dictionary:
	var b: Dictionary = _baris(id)
	var y: int = _yil()
	var degisim: Array = []
	var ozet: Array = []
	var harp_id: String = _yazi_ya(b.get("harp"))
	if harp_id != "" and _harp_durumu(harp_id) == "suruyor":
		degisim.append_array(_uygula([{"t": "harp", "id": harp_id, "v": "dur"}], "%s %s imzalandı." % [_yil_eki(y), String(b.get("ad", id))], id, "dur"))
	# Madde listesi önce sabitlenir: bir maddenin etkisi ötekinin koşulunu masadan silmesin.
	for m: Dictionary in _maddeler(id):
		var d: String = String(_kararlar.get(m["id"], KABUL))
		if nasil == "dayatma":
			d = KABUL
		var iz: String = _madde_izi(m, d, y, nasil)
		var etki: Array = []
		match d:
			RET:
				etki = _dizi(m.get("ret_etki"))
			YUMUSAK:
				etki = _dizi(m.get("yumusak_etki"))
			_:
				etki = _dizi(m.get("etki"))
		if d != RET:
			etki = _fiili_devir(m) + etki
		degisim.append_array(_uygula(etki, iz, id, String(m["id"])))
		ozet.append({"id": m["id"], "ad": String(m.get("ad", m["id"])), "durum": d, "iz": iz})
	degisim.append_array(_uygula(b.get("imza_etki"), "%s %s imzalandı." % [_yil_eki(y), String(b.get("ad", id))], id, "imza"))
	_kapanan[id] = nasil
	_defter.append({"id": id, "ad": String(b.get("ad", id)), "y": y, "m": _ay(), "sonuc": nasil, "maddeler": ozet.duplicate(true)})
	_id = ""
	_kararlar = {}
	return {"ok": true, "sonuc": nasil, "id": id, "ad": String(b.get("ad", id)), "maddeler": ozet, "degisimler": degisim,
		"metin": _yazi(b.get("imza_metni", "Mühür basıldı. Harita bu gece yeniden boyanacak.")), "iz": "%s %s imzalandı." % [_yil_eki(y), String(b.get("ad", id))]}


## `fiili` listesindeki iller, bugün kimin elindeyse kâğıtta da ona geçer (bizdekiler bizde kalır).
func _fiili_devir(m: Dictionary) -> Array:
	var sonuc_dizi: Array = []
	for il: Variant in _dizi(m.get("fiili")):
		var tutan: String = _yazi_ya(_deger("tutan." + String(il)))
		if tutan != "" and tutan != "OS":
			sonuc_dizi.append({"t": "il", "id": String(il), "v": tutan, "isgal": false})
	return sonuc_dizi


## Koz 0–100: taban, harp skoru, hattın yeri, itibar, dost devletler, eldeki iller, kalan ordu, masaya özgü kozlar.
func _koz_hesapla(id: String) -> Dictionary:
	var b: Dictionary = _baris(id)
	var harp_id: String = _yazi_ya(b.get("harp"))
	var k: Array = []
	_ekle(k, "Masanın kendisi", int(b.get("taban", 20)))
	_ekle(k, "Kolaylık ayarı", int({"rahat": 14, "cetin": -5}.get(str(_oyun.durum.d.get("zorluk", "olagan")), 0)))
	if harp_id != "":
		var skor: int = _skor(harp_id)
		_ekle(k, "Harbin gidişi", clampi(roundi(skor * 0.28), -14, 26))
		var hat: Dictionary = _hat_farki(harp_id)
		_ekle(k, "Hattın durduğu yer", clampi(int(hat["fark"]) * 4, -12, 14))
		_ekle(k, "Ayakta kalan ordu", clampi(roundi(float(hat["guc"]) / 8.0), 0, 14))
	else:
		_ekle(k, "Ayakta kalan ordu", clampi(roundi(_sayi(_deger("ordu")) / 8.0), 0, 12))
	_ekle(k, "Devletin itibarı", clampi(roundi((_sayi(_deger("itibar")) - 40.0) / 4.0), -8, 12))
	var dost: Array = _dizi(b.get("dostlar"))
	if dost.is_empty():
		dost = _dizi(DOSTLAR.get(id, []))
	for kod: Variant in dost:
		var il: float = _sayi(_deger("iliski." + String(kod)))
		if String(kod) == String(b.get("karsi", "")):
			continue
		_ekle(k, "%s sizinle" % _devlet_adi(String(kod)) if il > 0.0 else "%s karşınızda" % _devlet_adi(String(kod)), clampi(roundi(il / 9.0), -4, 8))
	var elde: int = 0
	var gorulen: Dictionary = {}
	for m: Dictionary in _maddeler(id):
		for il_id: Variant in _dizi(m.get("iller")):
			if not gorulen.has(il_id):
				gorulen[il_id] = true
				if _yazi_ya(_deger("tutan." + String(il_id))) == "OS":
					elde += 1
	_ekle(k, "İstenen yerlerde bizim asker var", mini(elde * 2, 12))
	for ek: Variant in _dizi(b.get("koz_ek")):
		var e: Dictionary = _sozluk(ek)
		if e.has("puan") and _tutar(e.get("kosul")):
			_ekle(k, String(e.get("ad", "")), int(e["puan"]))
	var top: int = 0
	for x: Dictionary in k:
		top += int(x["puan"])
	return {"koz": clampi(top, 0, 100), "kirilim": k}


func _ekle(k: Array, ad: String, puan: int) -> void:
	if puan != 0:
		k.append({"ad": ad, "puan": puan})


## Cephelerin başlangıca göre durak farkı ve cephedeki toplam güç.
func _hat_farki(harp_id: String) -> Dictionary:
	var fark: int = 0
	var guc: float = 0.0
	var h: Object = _parca("harp")
	var tanim: Dictionary = _sozluk(_sozluk(_veri().get("harpler")).get(harp_id))
	for c: Variant in _dizi(tanim.get("cepheler")):
		var cid: String = String(c)
		var ic: String = cid.get_slice("@", 0)
		var g: Dictionary = {}
		if h != null and h.has_method("cephe"):
			g = _sozluk(h.call("cephe", ic))
		if g.is_empty():
			continue
		fark += int(_sayi(g.get("hat", 0))) - int(_sayi(g.get("baslangic", g.get("hat", 0))))
		guc += _sayi(_sozluk(g.get("bizim")).get("guc", 0))
	return {"fark": fark, "guc": guc}


func _bedel_ret(id: String, m: Dictionary) -> int:
	return _zor(id, int(_sayi(m.get("israr", 10))))


## Yumuşak hâli olmayan madde için -1.
func _bedel_yumusat(id: String, m: Dictionary) -> int:
	if String(m.get("yumusak_ad", "")) == "" or m.get("yumusat") == null:
		return -1
	return _zor(id, int(_sayi(m.get("yumusat", 0))))


## Her kalkıştan sonra karşı taraf biraz daha katıdır.
func _zor(id: String, n: int) -> int:
	return roundi(n * (1.0 + 0.15 * mini(int(_kalkis.get(id, 0)), 3)))


func _madde_izi(m: Dictionary, d: String, y: int, nasil: String) -> String:
	var ad: String = String(m.get("ad", m.get("id", "")))
	var hazir: String = ""
	match d:
		RET:
			hazir = String(m.get("iz_ret", "\"%s\" maddesini masada geri çevirdiniz." % ad))
		YUMUSAK:
			hazir = String(m.get("iz_yumusak", "\"%s\" maddesini masada yumuşattınız." % ad))
		_:
			hazir = String(m.get("iz_kabul", "\"%s\" maddesini kabul ettiniz." % ad))
			if nasil == "dayatma":
				hazir = "masadan kalktınız; \"%s\" maddesi dayatıldı." % ad
	return "%s %s" % [_yil_eki(y), hazir]


func _devrilme_metni(id: String) -> String:
	var ozel: String = _yazi(_baris(id).get("devril_metni", ""))
	if ozel != "":
		return ozel
	if _harp_surer(id):
		return "Harp sürer. Masa, cephenin vereceği yeni rakamla bir daha kurulur."
	return "Şartlar, kabul etmişsiniz gibi en ağır hâliyle yürürlüğe girer."


## Kalkınca harp gerçekten sürebilir mi: harp açık ve ilk kalkış.
func _harp_surer(id: String) -> bool:
	var harp_id: String = _yazi_ya(_baris(id).get("harp"))
	return harp_id != "" and _harp_durumu(harp_id) == "suruyor" and int(_kalkis.get(id, 0)) == 0


func _harp_durumu(harp_id: String) -> String:
	return _yazi_ya(_deger("harp." + harp_id))


func _skor(harp_id: String) -> int:
	var h: Object = _parca("harp")
	if h != null and h.has_method("skor"):
		return int(_sayi(h.call("skor", harp_id)))
	return int(_sayi(_deger("skor." + harp_id)))


# --- veriye ve duruma erişim ------------------------------------------------

func _veri() -> Dictionary:
	return _sozluk(_oyun.get("veri")) if _oyun != null else {}


func _baris(id: String) -> Dictionary:
	return _sozluk(_sozluk(_veri().get("barislar")).get(id))


## Koşulu bugün tutan maddeler.
func _maddeler(id: String) -> Array:
	var r: Array = []
	for m: Variant in _dizi(_baris(id).get("maddeler")):
		var d: Dictionary = _sozluk(m)
		if d.has("id") and _tutar(d.get("kosul")):
			r.append(d)
	return r


func _madde(id: String, madde_id: String) -> Dictionary:
	for m: Dictionary in _maddeler(id):
		if String(m["id"]) == madde_id:
			return m
	return {}


func _parca(ad: String) -> Object:
	if _oyun == null:
		return null
	var p: Variant = _oyun.get(ad)
	return p if p is Object else null


func _deger(yol: String) -> Variant:
	var d: Object = _parca("durum")
	return d.call("deger", yol) if d != null else null


func _tutar(k: Variant) -> bool:
	if k == null or (k is String and String(k) == "") or (k is Dictionary and (k as Dictionary).is_empty()):
		return true
	var d: Object = _parca("durum")
	return bool(d.call("tutar", k)) if d != null else true


func _uygula(etki: Variant, iz: String, masa_id: String, madde_id: String) -> Array:
	var liste: Array = _dizi(etki)
	var d: Object = _parca("durum")
	if liste.is_empty() or d == null:
		return []
	return _dizi(d.call("uygula", liste, {"olay": masa_id, "secenek": madde_id, "iz": iz, "y": _yil(), "m": _ay(), "tur": "baris"}))


func _yil() -> int:
	return int(_sayi(_deger("yil")))


func _ay() -> int:
	return int(_sayi(_deger("ay")))


func _devlet_adi(kod: String) -> String:
	var d: Variant = _sozluk(_veri().get("devletler")).get(kod)
	if d is Dictionary:
		return String((d as Dictionary).get("ad", (d as Dictionary).get("name", kod)))
	return String(d) if d is String else kod


## {k,t}, [{k,t}] ya da düz metin → görünür metin.
func _yazi(m: Variant) -> String:
	if m is String:
		return m
	if m is Array:
		var parca: PackedStringArray = []
		for x: Variant in m:
			var s: String = _yazi(x)
			if s != "":
				parca.append(s)
		return "\n\n".join(parca)
	if m is Dictionary:
		var s2: Dictionary = m
		return String(s2.get("t", "")) if _tutar(s2.get("k", s2.get("kosul"))) else ""
	return ""


## null güvenli: null → ""
func _yazi_ya(v: Variant) -> String:
	return "" if v == null else str(v)


func _sayi(v: Variant) -> float:
	return float(v) if (v is int or v is float or v is bool) else 0.0


func _dizi(v: Variant) -> Array:
	return v if v is Array else []


func _sozluk(v: Variant) -> Dictionary:
	return v if v is Dictionary else {}


## 1878 → "1878'de", 1913 → "1913'te", 1919 → "1919'da"
func _yil_eki(y: int) -> String:
	var birler: Array = ["", "'de", "'de", "'te", "'te", "'te", "'da", "'de", "'de", "'da"]
	var onlar: Array = ["'de", "'da", "'de", "'da", "'ta", "'de", "'ta", "'te", "'de", "'da"]
	return str(y) + String(birler[y % 10] if y % 10 != 0 else onlar[(y / 10) % 10])
