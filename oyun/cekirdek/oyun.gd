extends RefCounted
## Kapı: arayüz ve testler yalnız bunu tanır.
## var o := preload("res://oyun/cekirdek/oyun.gd").new(); o.yukle(); o.yeni(tohum); while o.ilerle() != "son": …

signal degisti
signal olay_geldi(id: String)
signal harp_turu(harp_id: String)
signal masa_acildi(baris_id: String)
signal gazete(y: int)
signal haber_geldi(haber: Dictionary)
signal bitti(son_: Dictionary)

const Durum := preload("res://oyun/cekirdek/durum.gd")
const Akis := preload("res://oyun/cekirdek/akis.gd")
const Dunya := preload("res://oyun/cekirdek/dunya.gd")
const VERI: String = "res://oyun/veri/oyun.json"
const ORNEK: String = "res://oyun/veri/ornek.json"
const SON_AY: int = (1919 - 1873) * 12 + 11

var veri: Dictionary = {}
var durum: Durum
var akis: Akis
var dunya: Dunya
var harp: RefCounted
var baris: RefCounted
var sonlar: RefCounted
var rng: RandomNumberGenerator = RandomNumberGenerator.new()
var acik_masa: String = ""
var son_gazete: Dictionary = {}
var son: Dictionary = {}


func _init() -> void:
	durum = Durum.new(self)
	akis = Akis.new(self)
	dunya = Dunya.new(self)


# ---------------------------------------------------------------- yükleme
func yukle(yol: String = VERI) -> bool:
	if not FileAccess.file_exists(yol): yol = ORNEK
	var j: Variant = JSON.parse_string(FileAccess.get_file_as_string(yol))
	if not (j is Dictionary) and yol != ORNEK:
		push_error("Veri okunamadı: " + yol)
		j = JSON.parse_string(FileAccess.get_file_as_string(ORNEK))
	if not (j is Dictionary): return false
	veri = j
	akis.dizinle()
	harp = _modul("res://oyun/cekirdek/harp.gd")
	baris = _modul("res://oyun/cekirdek/baris.gd")
	sonlar = _modul("res://oyun/cekirdek/sonlar.gd")
	return true


## Modülü yükler ve bu nesneye bağlar: _init(oyun), bagla(oyun), kur(oyun) ya da `oyun` değişkeni.
func _modul(yol: String) -> RefCounted:
	if not ResourceLoader.exists(yol): return null
	var s: GDScript = load(yol) as GDScript
	if s == null or not s.can_instantiate():
		push_error("Modül derlenmedi: " + yol)
		return null
	var arg: int = 0
	for m: Dictionary in s.get_script_method_list():
		if m.name == "_init": arg = (m.args as Array).size()
	var n: RefCounted = s.new(self) if arg >= 1 else s.new()
	if "oyun" in n: n.set("oyun", self)
	for ad: String in ["bagla", "kur"]:
		if n.has_method(ad) and n.get_method_argument_count(ad) == 1:
			n.call(ad, self)
			break
	return n


# ---------------------------------------------------------------- yeni oyun, kayıt
func yeni(tohum: int, baslangic_yili: int = 1873) -> void:
	rng.seed = tohum
	acik_masa = ""
	son_gazete = {}
	son = {}
	durum.yeni(tohum)
	durum.d.merge({"masa": "", "masa_no": -1, "gazete_bekler": false, "harp_bekler": false, "harp_imza": -1, "harp_sonraki": 0.0, "son_iste": false,
		"yil_basi": durum.d.kaynak.duplicate(), "sonuc": {}, "gazete": {}}, true)
	akis.yeni()
	for m: RefCounted in [harp, baris, sonlar]:
		if m != null and m.has_method("yeni"): m.call("yeni")
	dunya.yeni(rng)
	if baslangic_yili > 1873: _tarihi_oyna((baslangic_yili - 1873) * 12)
	degisti.emit()


## Geç başlangıç: o yıla kadar tarihî seçenekler uygulanır.
func _tarihi_oyna(hedef: int) -> void:
	var guvenlik: int = 0
	while int(durum.d.t) < hedef and guvenlik < 6000:
		guvenlik += 1
		match ilerle():
			"olay":
				for id: String in akis.acik_olaylar():
					var l: Array = akis.secenekler(id)
					var sec_i: int = 0
					for s: Dictionary in l:
						if s.tarihi and s.acik: sec_i = s.i
					akis.sec(id, sec_i)
			"harp": if harp.has_method("tur"): harp.call("tur")
			"masa":
				if baris != null: baris.call("imzala")
				masa_kapat()
			"son": return


func kaydet(yol: String) -> void:
	var f: FileAccess = FileAccess.open(yol, FileAccess.WRITE)
	if f == null:
		push_error("Kayıt yazılamadı: " + yol)
		return
	durum.d["rng"] = [rng.seed, rng.state]
	f.store_var(durum.d)


func ac(yol: String) -> bool:
	if not FileAccess.file_exists(yol): return false
	var f: FileAccess = FileAccess.open(yol, FileAccess.READ)
	if f == null: return false
	var v: Variant = f.get_var()
	if not (v is Dictionary) or int(v.get("surum", 0)) != 3 or not v.has("kayit"): return false
	if veri.is_empty() and not yukle(): return false
	durum.d = v
	rng.seed = int(v.rng[0])
	rng.state = int(v.rng[1])
	acik_masa = str(v.get("masa", ""))
	son_gazete = v.get("gazete", {})
	son = v.get("sonuc", {})
	for m: RefCounted in [harp, baris, sonlar]:
		if m != null and m.has_method("acildi"): m.call("acildi")
	degisti.emit()
	return true


# ---------------------------------------------------------------- akış
## Bir sonraki durağa kadar akar: "olay" | "harp" | "masa" | "gazete" | "son".
## Zorunlu olay, harp turu ve masa kapanmadan aynı durağı döndürür. Evrak ve gazete bir kez durdurur; tekrar çağrılınca zaman yürür.
func ilerle() -> String:
	for _adim: int in 2000:
		var r: String = _adim_at()
		if r != "": return r
	push_error("Akış ilerlemedi")
	return _bitir()


## Bir ay ya da bir durak ilerler; arayüz ayı görünür kılmak isterse ilerle() yerine bunu çağırır ("" = ay geçti, durak yok).
func adim() -> String:
	return _adim_at()


func _adim_at() -> String:
	var d: Dictionary = durum.d
	if not son.is_empty(): return "son"
	if d.masa != "":
		if not _masa_kapandi(): return "masa"
		masa_kapat()
	if d.son_iste: return _bitir()
	if not d.acik.is_empty(): return "olay"
	if d.harp_bekler:
		if _harp_suren() and _harp_imza() == int(d.harp_imza): return "harp"
		d.harp_bekler = false
	if akis.siradaki_ac() != "":
		olay_geldi.emit(d.acik[-1])
		return "olay"
	if d.yeni_evrak:
		d.yeni_evrak = false
		if not d.evrak.is_empty(): return "olay"
	if _harp_suren():
		if float(d.harp_sonraki) < float(d.t): d.harp_sonraki = float(d.t)
		if float(d.harp_sonraki) < float(d.t) + 1.0:
			d.harp_sonraki = float(d.harp_sonraki) + _harp_adimi()
			d.harp_bekler = true
			d.harp_imza = _harp_imza()
			harp_turu.emit(str(harp.call("suren")[0]))
			return "harp"
	if d.gazete_bekler:
		d.gazete_bekler = false
		gazete.emit(int(son_gazete.get("y", 0)))
		return "gazete"
	if int(d.t) >= SON_AY: return _bitir()
	var y: int = durum.yil()
	if durum.ay() == 12: _gazete_bas(y)
	akis.ay_ilerlet()
	degisti.emit()
	return ""


func _harp_suren() -> bool:
	return harp != null and not (harp.call("suren") as Array).is_empty()


func _harp_adimi() -> float:
	var en_az: float = 99.0
	for id: String in harp.call("suren"):
		var h: Variant = veri.get("harpler", {}).get(id, {})
		en_az = minf(en_az, float(h.get("ay", 1)) if h is Dictionary else 1.0)
	return clampf(en_az, 0.25, 12.0)


## Süren harplerin tur sayısı: harp.tur() çağrıldığında değişir, durak böyle kapanır.
func _harp_imza() -> int:
	var n: int = 0
	for id: String in harp.call("suren"):
		var b: Dictionary = harp.call("bilgi", id)
		n += 1000 + int(b.get("tur", 0))
	return n


# ---------------------------------------------------------------- masa, son, haber
## Barış masasını açar (etki `baris` ve harp modülü çağırır). Masa zaten açıksa yenisi kapanışından sonra açılır.
func masa_ac(id: String, neden_no: int = -1) -> void:
	if durum.d.masa != "" and durum.d.masa != id:
		if not durum.d.has("masa_sira"): durum.d["masa_sira"] = []
		durum.d.masa_sira.append([id, neden_no])
		return
	if baris == null or not (veri.get("barislar", {}) as Dictionary).has(id):
		push_warning("Masa yok: " + id)
		return
	durum.d.masa = id
	durum.d.masa_no = neden_no
	acik_masa = id
	for ad: String in ["ac", "baslat"]:
		if baris.has_method(ad):
			baris.call(ad, id)
			break
	masa_acildi.emit(id)


func _masa_kapandi() -> bool:
	if baris == null: return true
	return bool((baris.call("masa", durum.d.masa) as Dictionary).get("kapandi", false))


func masa_kapat() -> void:
	durum.d.masa = ""
	acik_masa = ""
	var s: Array = durum.d.get("masa_sira", [])
	if not s.is_empty():
		var g: Array = s.pop_front()
		masa_ac(g[0], g[1])


func son_iste(_neden_no: int = -1) -> void:
	durum.d.son_iste = true


func _bitir() -> String:
	if son.is_empty():
		if sonlar != null: son = sonlar.call("hesapla")
		if son.is_empty(): son = {"ad": "Defter kapandı", "eksenler": {}, "kartlar": [], "zincir": []}
		durum.d.sonuc = son
		bitti.emit(son)
	return "son"


func haber_ekle(id: String, baslik: String, metin: String) -> void:
	var h: Dictionary = {"id": id, "y": durum.yil(), "m": durum.ay(), "baslik": baslik, "metin": metin}
	durum.d.haber.append(h)
	haber_geldi.emit(h)


# ---------------------------------------------------------------- gazete ve kabine
func _gazete_bas(y: int) -> void:
	var g: Variant = veri.get("gazete", {})
	var adlar: Array = g.get("adlar", []) if g is Dictionary else []
	var satirlar: Array = g.get("mansetler", []) if g is Dictionary else (g if g is Array else [])
	var ad: String = "Takvim-i Vekayi"
	for a: Variant in adlar:
		if a is Dictionary and durum.tutar(a.get("kosul", a.get("k"))):
			ad = str(a.get("ad", ad))
			break
	var basilan: Dictionary = durum.d.get("basilan", {})
	var mansetler: Array = []
	for i: int in satirlar.size():
		var s: Variant = satirlar[i]
		if not (s is Dictionary): continue
		var y1: int = int(s.get("y1", s.get("y", y)))
		if y < y1 or y > int(s.get("y2", s.get("y", y1))) or basilan.has(i) or not durum.tutar(s.get("kosul", s.get("k"))): continue
		mansetler.append({"t": str(s.get("t", "")), "agirlik": durum._sayi(s.get("agirlik", 1)), "sira": i, "nedenler": durum.nedenler(s.get("kosul", s.get("k")))})
	mansetler.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.agirlik > b.agirlik or (a.agirlik == b.agirlik and a.sira < b.sira))
	mansetler = mansetler.slice(0, 4)
	for s: Dictionary in mansetler: basilan[s.sira] = true
	durum.d["basilan"] = basilan
	var kararlar: Array = []
	for i: int in range(durum.d.kayit.size() - 1, -1, -1):
		var k: Dictionary = durum.d.kayit[i]
		if k.y < y: break
		if k.iz != "" and k.secenek >= 0: kararlar.push_front({"no": k.no, "iz": k.iz, "baslik": k.baslik, "m": k.m, "olay": k.olay})
	var haberler: Array = (durum.d.haber as Array).filter(func(h: Dictionary) -> bool: return h.y == y)
	son_gazete = {"y": y, "ad": ad, "koltuk": durum.d.koltuk, "mansetler": mansetler, "kararlar": kararlar, "haberler": haberler,
		"kaynak_once": durum.d.yil_basi, "kaynak_sonra": durum.d.kaynak.duplicate()}
	durum.d.gazete = son_gazete
	durum.d.yil_basi = durum.d.kaynak.duplicate()
	durum.d.gazete_bekler = not (mansetler.is_empty() and kararlar.is_empty() and haberler.is_empty())


## Bugün masada kim var: {gorev: kisi_id}.
func kabine() -> Dictionary:
	var r: Dictionary = {}
	var l: Variant = veri.get("kabine", [])
	if not (l is Array): return r
	for k: Variant in l:
		if not (k is Dictionary) or r.has(k.get("gorev", "")): continue
		var t: int = int(durum.d.t)
		if t < durum.ay_sirasi(_tam(k.get("y1"), 1873), _tam(k.get("m1"), 1)) or t > durum.ay_sirasi(_tam(k.get("y2"), 1919), _tam(k.get("m2"), 12)): continue
		if durum.tutar(k.get("kosul")): r[k.gorev] = str(k.get("kisi", ""))
	return r


func _tam(v: Variant, varsayilan: int) -> int:
	return int(v) if v is int or v is float else varsayilan
