extends RefCounted
## Olay akışı: hangi olay ne zaman gelir, seçenekler, süreler, sıraya konan tepkiler.
## Zorunlu ve tepki olayları teker teker gelir; ikincisinin koşulu birincinin sonucuna göre yeniden bakılır.

const YUVA_BEKLEME: int = 12

var oyun: RefCounted
var olay: Dictionary = {}          # id -> olay
var _ay: Dictionary = {}           # t -> [id] (zorunlu, evrak, haber)
var _yuva: Dictionary = {}         # yuva -> [id] (dosya sırası)
var _girisim: Array = []
var _harekat: Array = []


func _init(o: RefCounted = null) -> void:
	oyun = o


## Veri yüklenince bir kez: olayları aya göre dizine koyar.
func dizinle() -> void:
	olay.clear(); _ay.clear(); _yuva.clear(); _girisim.clear(); _harekat.clear()
	for o: Variant in oyun.veri.get("olaylar", []):
		if not (o is Dictionary) or not o.has("id"): continue
		olay[o.id] = o
		match str(o.get("tur", "zorunlu")):
			"girisim": _girisim.append(o.id)
			"harekat": _harekat.append(o.id)
			"tepki", "son_karti": pass
			_:
				if o.get("yuva"):
					if not _yuva.has(o.yuva): _yuva[o.yuva] = []
					_yuva[o.yuva].append(o.id)
				if o.get("y") != null:
					var t: int = bas(o)
					if not _ay.has(t): _ay[t] = []
					_ay[t].append(o.id)


func yeni() -> void:
	oyun.durum.d.merge({"acik": [], "evrak": [], "gorulen": {}, "yuva": {}, "yuva_bekler": {}, "olay_neden": {}, "haber": [], "yeni_evrak": false}, true)


func bas(o: Dictionary) -> int:
	if o.get("y") == null: return 0
	return oyun.durum.ay_sirasi(int(o.y), int(o.m) if o.get("m") != null else 1)


func son_ay(o: Dictionary, varsayilan: int) -> int:
	var b: Variant = o.get("bitis")
	if b is Array and b.size() >= 2: return oyun.durum.ay_sirasi(int(b[0]), int(b[1]))
	if b is Array and b.size() == 1: return oyun.durum.ay_sirasi(int(b[0]), 12)
	if b is int or b is float: return oyun.durum.ay_sirasi(int(b), 12)
	return bas(o) + varsayilan


# ---------------------------------------------------------------- sorgular
## Masadaki olayların id'leri; önce zamanı durduranlar, sonra evrak.
func acik_olaylar() -> Array:
	var r: Array = (oyun.durum.d.acik as Array).duplicate()
	for e: Dictionary in oyun.durum.d.evrak: r.append(e.id)
	return r


func olay_al(id: String) -> Dictionary:
	return olay.get(id, {})


## Evrakın cevap için kalan ayı (zorunluda -1).
func kalan_ay(id: String) -> int:
	for e: Dictionary in oyun.durum.d.evrak:
		if e.id == id: return maxi(0, int(e.son) - int(oyun.durum.d.t))
	return -1


func girisimler(yer: String = "") -> Array:
	var r: Array = []
	var t: int = int(oyun.durum.d.t)
	for id: String in _girisim:
		var o: Dictionary = olay[id]
		if oyun.durum.d.gorulen.has(id) or t < bas(o) or t > son_ay(o, 2000): continue
		if yer != "" and str(o.get("yer", "")) != yer and _il(str(o.get("yer", ""))) != yer: continue
		if oyun.durum.tutar(o.get("kosul")): r.append(id)
	return r


func harekatlar(cephe: String) -> Array:
	var r: Array = []
	var t: int = int(oyun.durum.d.t)
	for id: String in _harekat:
		var o: Dictionary = olay[id]
		if str(o.get("cephe", "")).get_slice("@", 0) != cephe or oyun.durum.d.gorulen.has(id): continue
		if o.get("yuva") and oyun.durum.d.yuva.has(o.yuva): continue
		if o.get("y") != null and (t < bas(o) or t > son_ay(o, 4)): continue
		if oyun.durum.tutar(o.get("kosul")): r.append(id)
	return r


func _il(yer: String) -> String:
	var y: Variant = oyun.veri.get("yerler", {}).get(yer)
	return str(y.get("province", y.get("il", ""))) if y is Dictionary else ""


## [{i, ad, acik, kilit_nedeni, ipucu, tarihi, nedenler, borca}]; i sıfırdan başlar ve sec()'e aynen verilir.
func secenekler(olay_id: String) -> Array:
	var r: Array = []
	var durum: RefCounted = oyun.durum
	var liste: Array = _secenek_listesi(olay_id)
	var acik_var: bool = false
	for i: int in liste.size():
		var s: Dictionary = liste[i]
		var acik: bool = durum.tutar(s.get("k"))
		acik_var = acik_var or acik
		var n: Array = durum.nedenler(s.get("k")) if s.get("k") is Dictionary else []
		var kilit: String = ""
		if not acik:
			kilit = durum.anlat(s.get("k"))
			if not n.is_empty(): kilit += ("\n" if kilit != "" else "") + "◂ Çünkü " + str(n[0].iz)
		var borca: bool = _hazine_farki(s) + int(durum.d.kaynak.get("hazine", 0)) < 0
		r.append({"i": i, "ad": str(s.get("ad", "Devam")), "acik": acik, "kilit_nedeni": kilit, "ipucu": _ipucu(s, borca),
			"tarihi": bool(s.get("tarihi", false)), "nedenler": n, "borca": borca})
	if not acik_var and not r.is_empty():
		var e: int = _zorla_acilan(liste)
		r[e].acik = true
		r[e].borca = true
		r[e].kilit_nedeni = ""
		r[e].ipucu = "Başka çare yok; bedeli borca yazılır. " + str(r[e].ipucu)
	return r


func _secenek_listesi(id: String) -> Array:
	var l: Variant = (olay.get(id, {}) as Dictionary).get("secenek", [])
	if l is Array and not l.is_empty(): return l
	return [{"ad": "Devam", "k": null, "etki": [], "sonuc": "", "iz": "", "tarihi": true}]


## Hiçbir koşul tutmuyorsa: yalnız para eksiği olan ilk seçenek, yoksa ilk seçenek.
func _zorla_acilan(liste: Array) -> int:
	for i: int in liste.size():
		var y: Array = []
		oyun.durum._sorumlu(liste[i].get("k"), false, y)
		if y.all(func(x: Array) -> bool: return str(x[0].sol) in ["hazine", "borc"]): return i
	return 0


func _hazine_farki(s: Dictionary) -> int:
	var n: float = 0.0
	for e: Variant in s.get("etki", []):
		if e is Dictionary and e.get("t") == "kaynak" and e.get("id") == "hazine": n += oyun.durum._sayi(e.get("d", 0))
	return int(n)


func _ipucu(s: Dictionary, borca: bool) -> String:
	var p: PackedStringArray = []
	_ipucu_topla(s.get("etki", []) if s.get("etki") is Array else [], p, false)
	if borca: p.append("bedeli borca yazılır")
	return " · ".join(p)


func _ipucu_topla(etkiler: Array, p: PackedStringArray, belki: bool) -> void:
	for e: Variant in etkiler:
		if not (e is Dictionary) or p.size() >= 6: continue
		var id: String = str(e.get("id", ""))
		var s: String = ""
		match str(e.get("t", "")):
			"kaynak":
				if id in ["hazine", "borc", "ordu", "donanma", "mesruiyet", "itibar"]: s = oyun.durum.KAYNAK_ADLARI[id] + " " + _ok(e.get("d", 0))
			"iliski": s = str(oyun.durum.DEVLET_ADLARI.get(id, id)) + " " + _ok(e.get("d", 0))
			"guven": s = str(oyun.durum.UNSUR_ADLARI.get(id, id)) + " güveni " + _ok(e.get("d", 0))
			"harp": s = "harp" if str(e.get("v", "")) == "basla" else "ateşkes"
			"baris": s = "barış masası"
			"il": s = oyun.durum.il_adi(id) + " el değiştirir"
			"sira": s = "arkası gelecek"
			"asayis": s = oyun.durum.il_adi(id) + " asayişi " + _ok(e.get("d", 0))
			"ordu":
				if str(e.get("alan", "")) in ["guc", "moral", "ikmal"] and e.has("d"): s = oyun.durum.yol_adi("ordu.%s.%s" % [id, e.alan]).replace(": ", " ") + " " + _ok(e.d)
			"kisi":
				var kisi_ad: String = str((oyun.veri.get("kisiler", {}).get(id, {}) as Dictionary).get("ad", id))
				if str(e.get("alan", "durum")) == "tutum": s = kisi_ad + " " + _ok(e.get("d", 0))
				else: s = kisi_ad + ": " + str({"surgun": "sürgün", "gorevde": "görevde", "bosta": "görevden alınır", "oldu": "ölür"}.get(str(e.get("v", "")), ""))
			"nufus": s = "can kaybı" if str(e.get("tur", "")) == "olum" else "göç"
			"olgu": s = "izi kalır"
			"eger": _ipucu_topla(e.get("etki", []), p, true)
		if s != "":
			if belki: s = "belki " + s
			if not p.has(s): p.append(s)


func _ok(v: Variant) -> String:
	var x: float = oyun.durum._sayi(v)
	return ("▲" if x > 0 else "▼").repeat(1 if absf(x) < 7 else (2 if absf(x) < 15 else 3))


## Olayın gelme sebebi: onu sıraya koyan karar ve koşulunun okuduğu izler.
func olay_nedenleri(id: String) -> Array:
	var durum: RefCounted = oyun.durum
	var r: Array = []
	if durum.d.olay_neden.has(id):
		var n: Dictionary = durum._neden_yap("sira", [int(durum.d.olay_neden[id]), "", ""])
		if not n.is_empty(): r.append(n)
	for n: Dictionary in durum.nedenler((olay.get(id, {}) as Dictionary).get("kosul")):
		if not r.any(func(x: Dictionary) -> bool: return x.no == n.no): r.append(n)
	return r


# ---------------------------------------------------------------- karar
func sec(olay_id: String, i: int) -> Dictionary:
	var bos: Dictionary = {"sonuc": "", "degisimler": [], "tarihte": "", "no": -1, "iz": ""}
	if not olay.has(olay_id): return bos
	var durum: RefCounted = oyun.durum
	var liste: Array = _secenek_listesi(olay_id)
	var acik: Array = secenekler(olay_id)
	if i < 0 or i >= liste.size() or not acik[i].acik:
		i = 0
		while i < acik.size() - 1 and not acik[i].acik: i += 1
	return _uygula(olay_id, i, durum, liste[i], "")


## Özlü tempo: kâtip görenekle (tarihî seçenek, yoksa ihmal, yoksa ilk açık) karar verir.
func katip(olay_id: String) -> Dictionary:
	var liste: Array = _secenek_listesi(olay_id)
	var i: int = -1
	var ilk: int = -1
	for x: Dictionary in secenekler(olay_id):
		if not x.acik: continue
		if ilk < 0: ilk = x.i
		if x.tarihi: i = x.i
	if i < 0: i = maxi(ilk, 0)
	var s: Dictionary = (liste[i] as Dictionary).duplicate()
	var iz: String = str(s.get("iz", "")).strip_edges().trim_suffix(".")
	if iz != "": s["iz"] = iz + " (kâtip eliyle)."
	return _uygula(olay_id, i, oyun.durum, s, "")


func _uygula(olay_id: String, i: int, durum: RefCounted, s: Dictionary, on_iz: String) -> Dictionary:
	var o: Dictionary = olay[olay_id]
	var cunku: Array = olay_nedenleri(olay_id).map(func(n: Dictionary) -> int: return n.no)
	# Önce olayı kapat: etkiler (sira, son, masa) zinciri aynı olayı yeniden açmasın.
	durum.d.acik.erase(olay_id)
	durum.d.evrak = (durum.d.evrak as Array).filter(func(e: Dictionary) -> bool: return e.id != olay_id)
	durum.d.gorulen[olay_id] = int(durum.d.t)
	if o.get("yuva"): durum.d.yuva[o.yuva] = olay_id
	durum.d.sec[olay_id] = i + 1
	var iz: String = str(s.get("iz", ""))
	if iz == "" and (o.get("secenek", []) as Array).size() > 0: iz = str(s.get("ad", ""))
	var degisim: Array = durum.uygula(s.get("etki", []) if s.get("etki") is Array else [], {"olay": olay_id, "secenek": i,
		"iz": on_iz + iz, "baslik": str(o.get("baslik", "")), "y": durum.yil(), "m": durum.ay(), "tarihi": bool(s.get("tarihi", false)),
		"kosul": s.get("k"), "cunku": cunku})
	var sonuc: Dictionary = {"sonuc": durum.metin(s.get("sonuc", "")), "degisimler": degisim, "tarihte": str(o.tarihte) if o.get("tarihte") != null else "",
		"no": durum.d.kayit.size() - 1, "iz": on_iz + iz}
	oyun.degisti.emit()
	return sonuc


# ---------------------------------------------------------------- zaman
## Şu ay sırası gelen bir sonraki zorunlu/tepki olayını masaya koyar; koyduysa id'si, yoksa "".
func siradaki_ac() -> String:
	var durum: RefCounted = oyun.durum
	var d: Dictionary = durum.d
	var t: int = int(d.t)
	# 1. Sıraya konmuş olanlar
	var i: int = 0
	while i < d.sira.size():
		var s: Dictionary = d.sira[i]
		if int(s.t) > t:
			i += 1
			continue
		d.sira.remove_at(i)
		var id: String = s.id
		if not olay.has(id) or d.gorulen.has(id) or d.acik.has(id) or _evrakta(id): continue
		var o: Dictionary = olay[id]
		if not durum.tutar(o.get("kosul")): continue
		d.olay_neden[id] = s.no
		match str(o.get("tur", "tepki")):
			"evrak": _evrak_ac(id, t + maxi(2, son_ay(o, 3) - bas(o)))
			"haber": _haber(id)
			_: return _ac(id)
	# 2. Takvimdekiler
	for id: String in _ay.get(t, []):
		var o: Dictionary = olay[id]
		if d.gorulen.has(id) or _evrakta(id): continue
		if o.get("yuva"):
			if not d.yuva.has(o.yuva) and not d.yuva_bekler.has(o.yuva): d.yuva_bekler[o.yuva] = t
			var acilan: String = _yuva_dene(str(o.yuva), t)   # aynı ayın olayları dosya sırasıyla gelir
			if acilan != "": return acilan
			continue
		if not durum.tutar(o.get("kosul")): continue
		var tur: String = str(o.get("tur", "zorunlu"))
		if tur == "zorunlu": return _ac(id)
		elif tur == "evrak": _evrak_ac(id, son_ay(o, 3))
		elif tur == "haber": _haber(id)
	# 3. Önceki aylardan bekleyen yuvalar
	for y: String in d.yuva_bekler.keys():
		var acilan: String = _yuva_dene(y, t)
		if acilan != "": return acilan
	return ""


## Bir yuvanın dosyada ilk tutan sürümünü açar; tarihi ilerideyse bekler. Zorunluyu açtıysa id'si, yoksa "".
func _yuva_dene(y: String, t: int) -> String:
	var durum: RefCounted = oyun.durum
	var d: Dictionary = durum.d
	if not d.yuva_bekler.has(y): return ""
	if d.yuva.has(y) or t - int(d.yuva_bekler[y]) > YUVA_BEKLEME:
		d.yuva_bekler.erase(y)
		return ""
	for id: String in _yuva[y]:
		var o: Dictionary = olay[id]
		if not durum.tutar(o.get("kosul")): continue
		if bas(o) > t: return ""
		d.yuva_bekler.erase(y)
		var tur: String = str(o.get("tur", "zorunlu"))
		if tur == "evrak":
			d.yuva[y] = id
			_evrak_ac(id, maxi(son_ay(o, 3), t + 1))
			return ""
		if tur == "haber":
			d.yuva[y] = id
			_haber(id)
			return ""
		return _ac(id)
	return ""


func _ac(id: String) -> String:
	oyun.durum.d.acik.append(id)
	return id


func _evrakta(id: String) -> bool:
	for e: Dictionary in oyun.durum.d.evrak:
		if e.id == id: return true
	return false


func _evrak_ac(id: String, son: int) -> void:
	oyun.durum.d.evrak.append({"id": id, "son": son, "uyari": false})
	oyun.durum.d.yeni_evrak = true
	oyun.olay_geldi.emit(id)


func _haber(id: String) -> void:
	var o: Dictionary = olay[id]
	var durum: RefCounted = oyun.durum
	durum.d.gorulen[id] = int(durum.d.t)
	var parcalar: PackedStringArray = []
	for m: Variant in o.get("metin", []) if o.get("metin") is Array else [o.get("metin", "")]:
		var s: String = durum.metin(m)
		if s != "": parcalar.append(s)
	if o.get("etki") is Array and not (o.etki as Array).is_empty():
		durum.uygula(o.etki, {"olay": id, "secenek": -1, "iz": str(o.get("iz", o.get("baslik", ""))) if o.get("iz") != null else str(o.get("baslik", "")),
			"baslik": str(o.get("baslik", "")), "y": durum.yil(), "m": durum.ay(), "kosul": o.get("kosul")})
	oyun.haber_ekle(id, str(o.get("baslik", "")), "\n".join(parcalar))


## Bir ay ilerler: süresi dolan evrak ihmal seçeneğine düşer, dünya takvimi işler.
func ay_ilerlet() -> void:
	var durum: RefCounted = oyun.durum
	var d: Dictionary = durum.d
	# Bu ay koşulu tutmayan ama süresi olan olaylar beklemeye alınır.
	for id: String in _ay.get(int(d.t), []):
		var o: Dictionary = olay[id]
		if o.get("bitis") != null and not o.get("yuva") and not d.gorulen.has(id) and not _evrakta(id):
			if not d.has("gec"): d["gec"] = []
			d.gec.append(id)
	d.t = int(d.t) + 1
	for e: Dictionary in (d.evrak as Array).duplicate():
		if int(e.son) < int(d.t): _ihmal(e.id)
		elif int(e.son) == int(d.t) and not e.uyari:
			e.uyari = true
			d.yeni_evrak = true
	oyun.dunya.ay()


func _ihmal(id: String) -> void:
	var o: Dictionary = olay[id]
	var liste: Array = _secenek_listesi(id)
	var i: int = int(o.ihmal) - 1 if o.get("ihmal") != null else liste.size() - 1
	i = clampi(i, 0, liste.size() - 1)
	var r: Dictionary = _uygula(id, i, oyun.durum, liste[i], "Cevapsız bıraktınız: ")
	oyun.haber_ekle(id, str(o.get("baslik", "")), "Cevapsız kaldı. " + str(r.sonuc))
