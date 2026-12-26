extends Control
## Payitaht: hükümdar, kabine ve dönemin kişileri; tutumları, görevleri, savundukları ve son sözleri.

const Tema := preload("res://oyun/arayuz/tema.gd")
const Defter := preload("res://oyun/arayuz/defter.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")

signal kapandi

const GOREV_AD := {"hukumdar": "Hükümdar", "sadrazam": "Sadrazam", "maliye": "Maliye", "harbiye": "Harbiye",
	"bahriye": "Bahriye", "hariciye": "Hariciye", "dahiliye": "Dahiliye"}
const GOREV_SIRA: Array[String] = ["hukumdar", "sadrazam", "harbiye", "bahriye", "hariciye", "dahiliye", "maliye"]
const DURUM_AD := {"gorevde": "", "bosta": "Görevde değil", "surgun": "Sürgünde", "oldu": "Hayatta değil"}

var oyun: Object
var _veri: Dictionary = {}
var _kisiler: Dictionary = {}
var _gorevler: Dictionary = {}
var _y := 1873
var _m := 1
var _kararlar: Array = []
var _degen: Dictionary = {}
var _ayrinti: VBoxContainer
var _ayrinti_kaydir: ScrollContainer
var _kartlar: Dictionary = {}


func kur(o: Object, _harita: Control = null) -> void:
	oyun = o
	theme = Tema.tema()
	_veri = Defter._sozluk(o.get("veri"))
	_kisiler = Defter._sozluk(_veri.get("kisiler"))
	_y = int(_deger("yil", 1873))
	_m = int(_deger("ay", 1))
	_kararlar = Defter.kararlar(o)
	for k: Dictionary in _kararlar:
		for x: Variant in (k["degisim"] as Array):
			_degen[str(Defter._sozluk(x).get("yol", ""))] = true
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var perde := ColorRect.new()
	perde.color = Tema.PERDE
	perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	perde.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
			_kapat())
	add_child(perde)
	var kenar := MarginContainer.new()
	kenar.set_anchors_preset(Control.PRESET_FULL_RECT)
	kenar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for t: String in ["left", "right"]:
		kenar.add_theme_constant_override("margin_" + t, 80)
	for t: String in ["top", "bottom"]:
		kenar.add_theme_constant_override("margin_" + t, 40)
	add_child(kenar)
	var p: PanelContainer = Tema.panel("mesin", 30)
	kenar.add_child(p)
	var kok: VBoxContainer = Tema.dikey(12)
	p.add_child(kok)
	var ust: HBoxContainer = Tema.yatay(16)
	kok.add_child(ust)
	ust.add_child(Tema.baslik("Payitaht", 34))
	var alt: Label = Tema.etiket(Defter.tarih(_y, _m) + " · kim nerede duruyor", 18, Tema.SOLUK, "italik")
	alt.size_flags_vertical = Control.SIZE_SHRINK_END
	ust.add_child(alt)
	ust.add_child(Tema.esnek())
	var kap: Button = Tema.dugme("Kapat  (Esc)")
	kap.pressed.connect(_kapat)
	ust.add_child(kap)
	kok.add_child(Tema.ayrac())

	var orta: HBoxContainer = Tema.yatay(24)
	orta.size_flags_vertical = Control.SIZE_EXPAND_FILL
	kok.add_child(orta)
	var sol: VBoxContainer = Tema.dikey(12)
	var sk: ScrollContainer = Tema.kaydirma(sol)
	sk.size_flags_stretch_ratio = 1.55
	orta.add_child(sk)

	var kabine: Dictionary = _kabine()
	for g0: Variant in kabine:
		_gorevler[kabine[g0]] = str(GOREV_AD.get(g0, g0))
	var ilk := ""
	if not kabine.is_empty():
		sol.add_child(Tema.baslik("Masadakiler", 21, Tema.PIRINC))
		var ak: HFlowContainer = _akis()
		sol.add_child(ak)
		for g: String in GOREV_SIRA:
			if kabine.has(g):
				var kid: String = str(kabine[g])
				ak.add_child(_kart(kid, str(GOREV_AD[g])))
				if ilk == "":
					ilk = kid
	var gruplar: Dictionary = {"gorevde": [], "surgun": [], "oldu": []}
	for id: Variant in _kisiler.keys():
		var kid2: String = str(id)
		if kid2.begins_with("_") or not (_kisiler[id] is Dictionary) or kid2 in kabine.values() or not _donemde(kid2):
			continue
		var du: String = _durum(kid2)
		var g2: String = du if du in ["surgun", "oldu"] else "gorevde"
		(gruplar[g2] as Array).append(kid2)
	var baslik_: Dictionary = {"gorevde": "Kapıdakiler ve taşradakiler", "surgun": "Sürgündekiler", "oldu": "Yitirdiklerimiz"}
	for g3: String in ["gorevde", "surgun", "oldu"]:
		var l: Array = gruplar[g3]
		if l.is_empty():
			continue
		l.sort_custom(func(a: Variant, b: Variant) -> bool: return _agirlik(str(a)) > _agirlik(str(b)))
		sol.add_child(Tema.baslik(str(baslik_[g3]), 21, Tema.PIRINC))
		var ak2: HFlowContainer = _akis()
		sol.add_child(ak2)
		for kid3: Variant in l:
			ak2.add_child(_kart(str(kid3), ""))
			if ilk == "":
				ilk = str(kid3)

	orta.add_child(Tema.ayrac(false, true))
	var belge: PanelContainer = Tema.belge("mektup", 30)
	belge.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	belge.size_flags_vertical = Control.SIZE_EXPAND_FILL
	orta.add_child(belge)
	_ayrinti = Tema.dikey(10)
	_ayrinti_kaydir = Tema.kaydirma(_ayrinti)
	belge.add_child(_ayrinti_kaydir)
	_sec(ilk)
	Tema.belir(self, 0.25)
	Ses.cal(self, "sayfa")


## Yüzü bilinenler ve tutumu keskin olanlar öne.
func _agirlik(id: String) -> float:
	var yol: String = _portre_yolu(_kisiler[id])
	return absf(_tutum(id) - 50.0) + (60.0 if yol != "" and not yol.contains("_siluet") else 0.0) - (200.0 if _yabanci(id) else 0.0)


## Aranızdan hiçbir karar geçmemiş ve veride tutumu boş bırakılmış kişi: düşman değil, yabancıdır.
func _yabanci(id: String) -> bool:
	return _tutum(id) <= 0.0 and not _degen.has("kisi.%s.tutum" % id)


func _akis() -> HFlowContainer:
	var h := HFlowContainer.new()
	h.add_theme_constant_override("h_separation", 10)
	h.add_theme_constant_override("v_separation", 10)
	return h


func _deger(yol: String, yedek: Variant) -> Variant:
	var d: Object = oyun.get("durum") as Object
	if d == null or not d.has_method("deger"):
		return yedek
	var v: Variant = d.call("deger", yol)
	return yedek if v == null else v


func _kabine() -> Dictionary:
	if not oyun.has_method("kabine"):
		return {}
	var c: Dictionary = {}
	var ham: Dictionary = Defter._sozluk(oyun.call("kabine"))
	for g: Variant in ham:
		if _kisiler.has(ham[g]) and not (_durum(str(ham[g])) in ["surgun", "oldu"]):
			c[str(g)] = str(ham[g])
	return c


func _donemde(id: String) -> bool:
	var a: Array = Defter._dizi((_kisiler[id] as Dictionary).get("donem"))
	return a.size() < 2 or (_y >= int(a[0]) and _y <= int(a[1]))


func _tutum(id: String) -> float:
	var v: Variant = _deger("kisi.%s.tutum" % id, (_kisiler.get(id, {}) as Dictionary).get("tutum", 50))
	return float(v) if v is int or v is float else 50.0


func _durum(id: String) -> String:
	return str(_deger("kisi.%s" % id, (_kisiler.get(id, {}) as Dictionary).get("durum", "gorevde")))


func _tutum_sozu(t: float) -> String:
	if t >= 80: return "Size bağlı"
	if t >= 62: return "Yanınızda"
	if t >= 42: return "Tartıyor"
	if t >= 24: return "Kırgın"
	return "Karşınızda"


func _tutum_rengi(t: float) -> Color:
	if t >= 62: return Tema.YESIL
	if t >= 42: return Tema.PIRINC
	return Tema.KIRMIZI


func _portre_yolu(k: Dictionary) -> String:
	return str(k["gorsel"]) if k.get("gorsel") != null else ""


func _kart(id: String, gorev: String) -> Control:
	var k: Dictionary = _kisiler[id]
	var b := Button.new()
	Tema.dugme_giydir(b)
	b.custom_minimum_size = Vector2(250, 114)
	b.toggle_mode = true
	b.pressed.connect(_sec.bind(id))
	_kartlar[id] = b
	var h: HBoxContainer = Tema.yatay(10)
	h.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 8)
	b.add_child(h)
	h.add_child(Tema.portre(_portre_yolu(k), str(k.get("ad", id)), Vector2(72, 94)))
	var v: VBoxContainer = Tema.dikey(2)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	h.add_child(v)
	var ust: String = gorev if gorev != "" else str(DURUM_AD.get(_durum(id), ""))
	if ust != "":
		v.add_child(Tema.etiket(ust, 14, Tema.PIRINC_ACIK if gorev != "" else Tema.SOLUK, "kalin"))
	var ad: Label = Tema.etiket(str(k.get("ad", id)), 16, Tema.ACIK, "kalin", true)
	ad.max_lines_visible = 2
	ad.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	v.add_child(ad)
	if _durum(id) != "oldu":
		if _yabanci(id):
			v.add_child(Tema.etiket("Henüz sözünüz geçmedi", 14, Tema.SOLUK, "italik"))
			_tiklama_gecir(h)
			return b
		var t: float = _tutum(id)
		v.add_child(Tema.etiket(_tutum_sozu(t), 14, Tema.SOLUK, "italik"))
		v.add_child(Tema.cubuk(t, 100.0, _tutum_rengi(t), 5))
	else:
		b.modulate = Color(0.8, 0.8, 0.8)
	_tiklama_gecir(h)
	return b


func _tiklama_gecir(n: Node) -> void:
	if n is Control:
		(n as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
	for c: Node in n.get_children():
		_tiklama_gecir(c)


func _sec(id: String) -> void:
	for a: Variant in _kartlar.keys():
		(_kartlar[a] as Button).set_pressed_no_signal(str(a) == id)
	Tema.temizle(_ayrinti)
	if not _kisiler.has(id):
		_ayrinti.add_child(Tema.etiket("Bu ay masada kimse yok.", 18, Tema.MUREKKEP_SOLUK, "italik", true))
		return
	var k: Dictionary = _kisiler[id]
	var ad: String = str(k.get("ad", id))
	var h: HBoxContainer = Tema.yatay(16)
	h.add_child(Tema.portre(_portre_yolu(k), ad, Vector2(140, 178)))
	var v: VBoxContainer = Tema.dikey(5)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(v)
	v.add_child(Tema.baslik(ad, 25, Tema.MUREKKEP, true))
	var unvan: String = str(k.get("unvan", ""))
	if unvan != "" and unvan != ad:
		v.add_child(Tema.etiket(unvan, 16, Tema.MUREKKEP_SOLUK, "italik", true))
	var du: String = str(_gorevler.get(id, DURUM_AD.get(_durum(id), "")))
	if du != "" and du != unvan:
		v.add_child(Tema.etiket(du, 16, Tema.KIRMIZI, "kalin"))
	if _durum(id) != "oldu" and _yabanci(id):
		v.add_child(Tema.etiket("Henüz sözünüz geçmedi", 17, Tema.MUREKKEP_SOLUK, "italik"))
	elif _durum(id) != "oldu":
		var t: float = _tutum(id)
		v.add_child(Tema.etiket(_tutum_sozu(t), 18, _tutum_rengi(t).darkened(0.3), "kalin"))
		v.add_child(Tema.cubuk(t, 100.0, _tutum_rengi(t), 9))
	_ayrinti.add_child(h)
	if str(k.get("savunur", "")) != "":
		_ayrinti.add_child(Tema.baslik("Neyi savunur", 18, Tema.KIRMIZI))
		_ayrinti.add_child(Tema.zengin(Defter.temiz(str(k["savunur"])), 17))
	if str(k.get("metin", "")) != "":
		_ayrinti.add_child(Tema.zengin(Defter.temiz(str(k["metin"])), 17))
	var izler: Array = _kisi_izleri(id)
	if not izler.is_empty():
		_ayrinti.add_child(Tema.baslik("Aranızda geçenler", 18, Tema.KIRMIZI))
		for s: Dictionary in izler:
			var r: Label = Tema.etiket("%d  %s" % [int(s["y"]), str(s["t"])], 16, (Tema.YESIL if int(s["yon"]) > 0 else (Tema.KIRMIZI if int(s["yon"]) < 0 else Tema.MUREKKEP)).darkened(0.15), "govde", true)
			_ayrinti.add_child(r)
	var sozler: Array = _sozleri(id)
	if not sozler.is_empty():
		_ayrinti.add_child(Tema.baslik("Son sözleri", 18, Tema.KIRMIZI))
		for s2: Dictionary in sozler:
			_ayrinti.add_child(Tema.zengin("“%s”  [color=#%s]%s[/color]" % [Defter.temiz(str(s2["t"])), Tema.MUREKKEP_SOLUK.to_html(false), str(s2["ne"])], 17, Tema.MUREKKEP, "italik"))
	_ayrinti_kaydir.scroll_vertical = 0
	Tema.belir(_ayrinti, 0.2)


## Bu kişinin tutumunu ya da görevini değiştiren son dört karar.
func _kisi_izleri(id: String) -> Array:
	var c: Array = []
	for i: int in range(_kararlar.size() - 1, -1, -1):
		var k: Dictionary = _kararlar[i]
		for x: Variant in (k["degisim"] as Array):
			var d: Dictionary = Defter._sozluk(x)
			var yol: String = str(d.get("yol", ""))
			if yol == "kisi." + id or yol == "kisi.%s.tutum" % id:
				var yon := 0
				if yol.ends_with(".tutum"):
					yon = signi(int(d.get("yeni", 0)) - int(d.get("eski", 0)))
				c.append({"y": k["y"], "t": k["iz"], "yon": yon})
				break
		if c.size() >= 4:
			break
	return c


func _sozleri(id: String) -> Array:
	var c: Array = []
	var dizin: Dictionary = Defter.olay_dizini(oyun)
	for i: int in range(_kararlar.size() - 1, -1, -1):
		var ol: Dictionary = dizin.get(str(_kararlar[i]["olay"]), {})
		for g: Variant in Defter._dizi(ol.get("gorus")):
			if g is Dictionary and str((g as Dictionary).get("kisi", "")) == id and (g as Dictionary).get("k") == null:
				c.append({"t": str((g as Dictionary).get("t", "")), "ne": "%s, %d" % [str(ol.get("baslik", "")), int(_kararlar[i]["y"])]})
				break
		if c.size() >= 3:
			break
	return c


func _kapat() -> void:
	kapandi.emit()


func _unhandled_key_input(ev: InputEvent) -> void:
	if ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_kapat()
