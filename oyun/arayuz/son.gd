extends Control
## Son ekranı: hüküm ve beş eksen · 1873 ile bugünün haritası · nedenler zinciri · kartlar · kayıplar.

const Tema := preload("res://oyun/arayuz/tema.gd")
const Defter := preload("res://oyun/arayuz/defter.gd")

signal kapandi

const EKSEN_AD := {"rejim": "Rejim", "sinir": "Sınır", "egemenlik": "Egemenlik", "toplum": "Toplum", "hafiza": "Hafıza"}
const EKSEN_SORU := {"rejim": "Kim yönetiyor?", "sinir": "Nereye kadar bizim?", "egemenlik": "Son söz kimin?",
	"toplum": "Kimler bir arada?", "hafiza": "Nasıl anılacak?"}
const SAYFALAR: Array[String] = ["Hüküm", "Harita", "Nasıl geldik", "Geride kalanlar", "Kayıplar"]
const TOPLULUK := {"turk": "Müslüman Türk", "arap": "Arap", "kurt": "Kürt", "ermeni": "Ermeni", "rum": "Rum",
	"bulgar": "Bulgar", "arnavut": "Arnavut", "yahudi": "Yahudi", "diger": "Öteki"}

var oyun: Object
var son: Dictionary = {}
var _govde: Control
var _sekmeler: Array[Button] = []
var _sayfa := 0
var _ileri: Button


func kur(o: Object, _harita: Control = null) -> void:
	oyun = o
	theme = Tema.tema()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	son = Defter._sozluk(o.get("son"))
	var zemin := ColorRect.new()
	zemin.color = Tema.ZEMIN
	zemin.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(zemin)
	add_child(Tema.masa_yuzeyi())
	var kenar := MarginContainer.new()
	kenar.set_anchors_preset(Control.PRESET_FULL_RECT)
	for t: String in ["left", "right"]:
		kenar.add_theme_constant_override("margin_" + t, 70)
	for t: String in ["top", "bottom"]:
		kenar.add_theme_constant_override("margin_" + t, 28)
	add_child(kenar)
	var kok: VBoxContainer = Tema.dikey(14)
	kenar.add_child(kok)
	var ust: HBoxContainer = Tema.yatay(8)
	kok.add_child(ust)
	for i: int in SAYFALAR.size():
		var b: Button = Tema.dugme(SAYFALAR[i], "sade", 18)
		b.pressed.connect(_ac.bind(i))
		_sekmeler.append(b)
		ust.add_child(b)
	ust.add_child(Tema.esnek())
	ust.add_child(Tema.etiket("Devlet-i Aliyye · 1873–%d" % _yil(), 17, Tema.SOLUK, "italik"))
	_govde = Control.new()
	_govde.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_govde.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	kok.add_child(_govde)
	var altta: HBoxContainer = Tema.yatay(12)
	kok.add_child(altta)
	var menu: Button = Tema.dugme("Menüye dön")
	menu.pressed.connect(func() -> void: kapandi.emit())
	altta.add_child(menu)
	altta.add_child(Tema.esnek())
	_ileri = Tema.dugme("", "muhur", 19)
	_ileri.pressed.connect(func() -> void: _ac(_sayfa + 1))
	altta.add_child(_ileri)
	_ac(0)
	Tema.belir(self, 0.8)


func _yil() -> int:
	if int(son.get("y", 0)) > 0:
		return int(son["y"])
	var d: Object = oyun.get("durum") as Object
	return int(d.call("deger", "yil")) if d != null and d.call("deger", "yil") != null else 1919


func _ac(i: int) -> void:
	if i >= SAYFALAR.size():
		kapandi.emit()
		return
	_sayfa = i
	for j: int in _sekmeler.size():
		_sekmeler[j].add_theme_color_override("font_color", Tema.PIRINC_ACIK if j == i else Tema.SOLUK)
		_sekmeler[j].add_theme_font_override("font", Tema.yazi("kalin" if j == i else "govde"))
	_ileri.text = "%s  ▸" % SAYFALAR[i + 1] if i + 1 < SAYFALAR.size() else "Defteri kapat"
	Tema.temizle(_govde)
	var s: Control
	match i:
		0: s = _hukum()
		1: s = _harita_sayfasi()
		2: s = _zincir()
		3: s = _kartlar()
		_: s = _kayiplar()
	s.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_govde.add_child(s)
	Tema.belir(s, 0.4)


# ------------------------------------------------------------------ 1: hüküm

func _hukum() -> Control:
	var h: HBoxContainer = Tema.yatay(28)
	var belge: PanelContainer = Tema.belge("irade", 48)
	belge.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	belge.size_flags_vertical = Control.SIZE_EXPAND_FILL
	belge.size_flags_stretch_ratio = 1.25
	h.add_child(belge)
	var v: VBoxContainer = Tema.dikey(16)
	var gor: Texture2D = Tema.resim(str(son.get("gorsel", "")) if son.get("gorsel") != null else "")
	if gor != null:
		var r := TextureRect.new()
		r.texture = gor
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		r.custom_minimum_size = Vector2(0, 230)
		v.add_child(r)
	v.add_child(Tema.etiket("Tarihin hükmü · %d" % _yil(), 18, Tema.KIRMIZI, "kalin"))
	v.add_child(Tema.baslik(str(son.get("ad", "Hesap")), 46, Tema.MUREKKEP, true))
	v.add_child(Tema.ayrac(true))
	v.add_child(Tema.zengin(Defter.temiz(str(son.get("metin", ""))), 21))
	belge.add_child(Tema.kaydirma(v))
	var sag: VBoxContainer = Tema.dikey(10)
	sag.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(sag)
	var eks: Dictionary = Defter._sozluk(son.get("eksenler"))
	var n := 0
	for e: String in EKSEN_AD:
		var ev: Variant = eks.get(e, {})
		var d: Dictionary = ev if ev is Dictionary else {"ad": str(ev)}
		var p: PanelContainer = Tema.panel("ince", 14)
		p.size_flags_vertical = Control.SIZE_EXPAND_FILL
		var ic: VBoxContainer = Tema.dikey(3)
		ic.alignment = BoxContainer.ALIGNMENT_CENTER
		p.add_child(ic)
		var u: HBoxContainer = Tema.yatay(10)
		u.add_child(Tema.etiket(str(EKSEN_AD[e]), 16, Tema.PIRINC, "kalin"))
		u.add_child(Tema.etiket(str(EKSEN_SORU[e]), 16, Tema.SOLUK, "italik"))
		ic.add_child(u)
		ic.add_child(Tema.baslik(str(d.get("ad", "—")), 23, Tema.ACIK, true))
		if str(d.get("metin", "")) != "":
			ic.add_child(Tema.etiket(Defter.temiz(str(d["metin"])), 16, Tema.SOLUK, "govde", true))
		sag.add_child(p)
		Tema.belir(p, 0.5, 0.5 + n * 0.35)
		n += 1
	return h


# ------------------------------------------------------------------ 2: harita

const DEVLET_EK := {"MI": "Mısır Hıdivliği", "AR": "Arap emirlikleri", "ER": "Ermenistan", "KU": "Kuveyt"}


func _devlet(kod: String) -> String:
	return str(DEVLET_EK.get(kod, Tema.devlet_adi(kod)))


func _harita_sayfasi() -> Control:
	var v: VBoxContainer = Tema.dikey(10)
	var eski: Dictionary = {}
	var yeni: Dictionary = {}
	var isgal: Dictionary = {}
	var giden: Dictionary = {}       # devlet -> [il adı]
	var kazanc: Array[String] = []
	var giden_n := 0
	var elde := 0
	var d: Object = oyun.get("durum") as Object
	for x: Variant in Defter._dizi(Defter._sozluk(oyun.get("veri")).get("iller")):
		var p: Dictionary = Defter._sozluk(x)
		var id: String = str(p.get("id", ""))
		var s0: String = str(p.get("sahip", "OS"))
		var t0: String = str(p.get("tutan", s0))
		var s1: String = _yol(d, "sahip." + id, s0)
		var t1: String = _yol(d, "tutan." + id, s1)
		eski[id] = t0
		yeni[id] = t1
		if s1 != t1 and t0 == "OS":
			isgal[id] = true
		if t1 == "OS":
			elde += 1
			if t0 != "OS":
				kazanc.append(str(p.get("ad", id)))
		elif t0 == "OS" or (s0 == "OS" and s1 != "OS"):
			giden_n += 1
			if not giden.has(t1):
				giden[t1] = []
			(giden[t1] as Array).append(str(p.get("ad", id)) + (" (işgal)" if isgal.has(id) else ""))
	v.add_child(Tema.baslik("Ne devraldınız, ne bırakıyorsunuz", 28))
	var h: HBoxContainer = Tema.yatay(22)
	h.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(h)
	var cerceve: PanelContainer = Tema.panel("ince", 5)
	cerceve.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cerceve.size_flags_stretch_ratio = 2.3
	h.add_child(cerceve)
	var k := Karsilastirma.new()
	k.hazirla(eski, yeni, isgal, _yil())
	cerceve.add_child(k)
	var yan: PanelContainer = Tema.belge("rapor", 28)
	yan.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(yan)
	var l: VBoxContainer = Tema.dikey(8)
	yan.add_child(Tema.kaydirma(l))
	l.add_child(Tema.baslik("%d vilayet elde" % elde, 24, Tema.MUREKKEP))
	l.add_child(Tema.etiket("%d vilayet elden çıktı" % giden_n if giden_n > 0 else "Hiçbir vilayet elden çıkmadı", 19, Tema.KIRMIZI if giden_n > 0 else Tema.YESIL, "kalin", true))
	l.add_child(Tema.ayrac(true))
	var kodlar: Array = giden.keys()
	kodlar.sort_custom(func(a: Variant, b: Variant) -> bool: return (giden[a] as Array).size() > (giden[b] as Array).size())
	for kod: Variant in kodlar:
		l.add_child(_devlet_satiri(str(kod), _devlet(str(kod)) if str(kod) != "OS" else "Osmanlı"))
		l.add_child(Tema.etiket(", ".join(PackedStringArray(giden[kod] as Array)), 16, Tema.MUREKKEP_SOLUK, "govde", true))
	if not kazanc.is_empty():
		l.add_child(_devlet_satiri("OS", "Yeniden bizde"))
		l.add_child(Tema.etiket(", ".join(PackedStringArray(kazanc)), 16, Tema.MUREKKEP_SOLUK, "govde", true))
	v.add_child(Tema.etiket("Pirinç çizgiyi sürükleyin: solu 1873, sağı %d. Taralı yerler işgal altındadır." % _yil(), 16, Tema.SOLUK, "italik"))
	return v


func _devlet_satiri(kod: String, ad: String) -> Control:
	var r: HBoxContainer = Tema.yatay(8)
	var c := ColorRect.new()
	c.color = Tema.devlet_rengi(kod)
	c.custom_minimum_size = Vector2(15, 15)
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	r.add_child(c)
	r.add_child(Tema.etiket(ad, 18, Tema.MUREKKEP, "kalin"))
	return r


func _yol(d: Object, yol: String, yedek: String) -> String:
	if d == null:
		return yedek
	var v: Variant = d.call("deger", yol)
	return yedek if v == null or str(v) == "" else str(v)


## İki haritayı üst üste çizer; sürüklenen çizginin solu 1873, sağı bugün.
class Karsilastirma extends Control:
	const T := preload("res://oyun/arayuz/tema.gd")
	var _ucgen: Dictionary = {}       # il -> [PackedVector2Array üçgen noktaları]
	var _kenar: Dictionary = {}       # il -> [PackedVector2Array]
	var _notr: Array = []
	var _kutu := Rect2()
	var _oran := 1.0
	var eski: Dictionary = {}
	var yeni: Dictionary = {}
	var isgal: Dictionary = {}
	var yil := 1919
	var _sol: Control
	var _sag: Control
	var _yuzey_eski: Control
	var _yuzey_yeni: Control
	var _elle := false

	func hazirla(e: Dictionary, y: Dictionary, i: Dictionary, yy: int) -> void:
		eski = e
		yeni = y
		isgal = i
		yil = yy
		clip_contents = true
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		size_flags_vertical = Control.SIZE_EXPAND_FILL
		mouse_default_cursor_shape = Control.CURSOR_HSIZE
		_yukle()
		_yuzey_yeni = Control.new()
		_sol = Control.new()
		_sol.clip_contents = true
		_yuzey_eski = Control.new()
		for n: Control in [_yuzey_yeni, _sol, _yuzey_eski]:
			n.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_yuzey_yeni)
		add_child(_sol)
		_sol.add_child(_yuzey_eski)
		_sag = Control.new()
		_sag.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_sag.set_anchors_preset(Control.PRESET_FULL_RECT)
		add_child(_sag)
		_yuzey_yeni.draw.connect(_ciz.bind(_yuzey_yeni, true))
		_yuzey_eski.draw.connect(_ciz.bind(_yuzey_eski, false))
		_sag.draw.connect(_cizgi)
		resized.connect(_yerles)

	func _ready() -> void:
		_yerles()
		_oran = 0.98
		var t: Tween = create_tween()
		t.tween_interval(0.9)
		t.tween_method(_oto, 0.98, 0.42, 3.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	func _oto(o: float) -> void:
		if not _elle:
			_oran = o
			_yerles()

	func _yerles() -> void:
		_yuzey_yeni.size = size
		_yuzey_eski.size = size
		_sol.size = Vector2(size.x * _oran, size.y)
		_yuzey_yeni.queue_redraw()
		_yuzey_eski.queue_redraw()
		_sag.queue_redraw()

	func _gui_input(ev: InputEvent) -> void:
		var bas: bool = ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT
		var sur: bool = ev is InputEventMouseMotion and ((ev as InputEventMouseMotion).button_mask & MOUSE_BUTTON_MASK_LEFT) != 0
		if bas or sur:
			_elle = true
			_oran = clampf((ev as InputEventMouse).position.x / maxf(size.x, 1.0), 0.0, 1.0)
			_yerles()
			accept_event()

	func _yukle() -> void:
		var f := FileAccess.open("res://oyun/veri/harita.json", FileAccess.READ)
		if f == null:
			return
		var j: Variant = JSON.parse_string(f.get_as_text())
		if not (j is Dictionary):
			return
		var d: Dictionary = j
		var kx: float = cos(deg_to_rad(float(d.get("ref_lat", 38.0))))
		var iller: Dictionary = d.get("provinces", {})
		var ilk := true
		for id: Variant in iller:
			var tl: Array = []
			var kl: Array = []
			var py: Variant = (iller[id] as Dictionary).get("polys", [])
			for poly: Variant in (py as Array):
				var pts := PackedVector2Array()
				for n: Variant in (poly as Array):
					var q := Vector2(float(n[0]) * kx, -float(n[1]))
					pts.append(q)
				if pts.size() > 1 and pts[0].is_equal_approx(pts[-1]):
					pts.remove_at(pts.size() - 1)
				if pts.size() < 3:
					continue
				for q2: Vector2 in pts:
					if ilk:
						_kutu = Rect2(q2, Vector2.ZERO)
						ilk = false
					else:
						_kutu = _kutu.expand(q2)
				kl.append(pts)
				tl.append(_ucgenle(pts))
			_ucgen[str(id)] = tl
			_kenar[str(id)] = kl
		for poly2: Variant in (d.get("neutral", []) as Array):
			var np := PackedVector2Array()
			for n2: Variant in (poly2 as Array):
				np.append(Vector2(float(n2[0]) * kx, -float(n2[1])))
			if np.size() > 3:
				_notr.append(_ucgenle(np))

	func _ucgenle(pts: PackedVector2Array) -> PackedVector2Array:
		var c := PackedVector2Array()
		for ix: int in Geometry2D.triangulate_polygon(pts):
			c.append(pts[ix])
		return c

	func _ciz(yz: Control, simdi: bool) -> void:
		yz.draw_rect(Rect2(Vector2.ZERO, yz.size), T.DENIZ)
		if _kutu.size.x <= 0.0 or yz.size.x <= 0.0:
			return
		# Çerçeveyi doldur, 1873 imparatorluğunun ortasına bak (33.5 D, 30 K).
		var ol: float = maxf(yz.size.x / _kutu.size.x, yz.size.y / _kutu.size.y)
		var od := Vector2(31.0 * cos(deg_to_rad(38.0)), -31.0)
		var ot: Vector2 = yz.size / 2.0 - od * ol
		ot.x = clampf(ot.x, yz.size.x - _kutu.end.x * ol, -_kutu.position.x * ol)
		ot.y = clampf(ot.y, yz.size.y - _kutu.end.y * ol, -_kutu.position.y * ol)
		var tr := Transform2D(0.0, Vector2(ol, ol), 0.0, ot)
		for n: PackedVector2Array in _notr:
			_boya(yz, tr * n, T.KARA)
		var sah: Dictionary = yeni if simdi else eski
		for id: Variant in _ucgen:
			var kod: String = str(sah.get(id, ""))
			var r: Color = T.devlet_rengi(kod) if kod != "" else T.KARA
			if simdi and isgal.has(id):
				r = r.lerp(T.devlet_rengi("OS"), 0.3)
			if kod == "OS":
				r = r.lerp(T.KIRMIZI, 0.22)
			else:
				r = r.lerp(T.KARA, 0.3)
			for u: PackedVector2Array in _ucgen[id]:
				_boya(yz, tr * u, r)
		for id2: Variant in _kenar:
			for k: PackedVector2Array in _kenar[id2]:
				var kk: PackedVector2Array = tr * k
				kk.append(kk[0])
				yz.draw_polyline(kk, Color(T.SINIR, 0.55), 1.0, true)
				if simdi and isgal.has(id2):
					_tara(yz, kk)

	## İşgal altındaki ile çapraz tarama.
	func _tara(yz: Control, kk: PackedVector2Array) -> void:
		var kt := Rect2(kk[0], Vector2.ZERO)
		for q: Vector2 in kk:
			kt = kt.expand(q)
		var x: float = kt.position.x - kt.size.y
		while x < kt.end.x:
			for parca: PackedVector2Array in Geometry2D.intersect_polyline_with_polygon(PackedVector2Array([Vector2(x, kt.end.y), Vector2(x + kt.size.y, kt.position.y)]), kk):
				yz.draw_polyline(parca, Color(T.KIRMIZI, 0.6), 1.5, true)
			x += 9.0

	func _boya(yz: Control, u: PackedVector2Array, r: Color) -> void:
		if u.size() < 3:
			return
		var ren := PackedColorArray()
		ren.resize(u.size())
		ren.fill(r)
		RenderingServer.canvas_item_add_triangle_array(yz.get_canvas_item(), PackedInt32Array(range(u.size())), u, ren)

	func _cizgi() -> void:
		var x: float = size.x * _oran
		_sag.draw_line(Vector2(x, 0), Vector2(x, size.y), Color(T.GOLGE, 0.5), 9.0)
		_sag.draw_line(Vector2(x, 0), Vector2(x, size.y), T.PIRINC_ACIK, 3.0)
		_sag.draw_circle(Vector2(x, size.y / 2.0), 15.0, T.PIRINC_KOYU)
		_sag.draw_circle(Vector2(x, size.y / 2.0), 11.0, T.PIRINC_ACIK)
		var f: Font = T.yazi("gazete")
		var s2: String = str(yil)
		if x > 110:
			_sag.draw_string(f, Vector2(x - 24 - f.get_string_size("1873", 0, -1, 38).x, size.y - 24), "1873", 0, -1, 38, T.MUREKKEP)
		if size.x - x > 110:
			_sag.draw_string(f, Vector2(x + 24, size.y - 24), s2, 0, -1, 38, T.KIRMIZI)


# ------------------------------------------------------------------ 3: zincir

func _zincir() -> Control:
	var v: VBoxContainer = Tema.dikey(0)
	var ust: VBoxContainer = Tema.dikey(10)
	ust.add_child(Tema.baslik("Bu sona hangi taşlarla geldik", 28))
	var liste: Array = Defter._dizi(son.get("zincir"))
	if liste.is_empty():
		for k: Dictionary in Defter.kararlar(oyun).slice(-10):
			liste.append({"iz": k["iz"], "y": k["y"], "m": k["m"], "olay": k["olay"], "eksenler": [], "sonuc": []})
	if liste.is_empty():
		v.add_child(Tema.etiket("Bu oyunda iz bırakan bir karar kaydedilmedi.", 19, Tema.SOLUK, "italik", true))
	for i: int in liste.size():
		var h: Dictionary = Defter._sozluk(liste[i])
		var s: HBoxContainer = Tema.yatay(18)
		var yl: Label = Tema.baslik(str(int(h.get("y", 0))), 26, Tema.PIRINC_ACIK)
		yl.custom_minimum_size.x = 76
		yl.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		s.add_child(yl)
		var ip := Halka.new()
		ip.ilk = i == 0
		ip.son = i == liste.size() - 1
		s.add_child(ip)
		var mk := MarginContainer.new()
		mk.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		mk.add_theme_constant_override("margin_top", 5)
		mk.add_theme_constant_override("margin_bottom", 5)
		var kart: PanelContainer = Tema.panel("ince", 12)
		mk.add_child(kart)
		var ic: VBoxContainer = Tema.dikey(3)
		kart.add_child(ic)
		ic.add_child(Tema.etiket(str(h.get("iz", "")), 20, Tema.ACIK, "govde", true))
		var et: PackedStringArray = PackedStringArray()
		for e: Variant in Defter._dizi(h.get("eksenler")):
			if EKSEN_AD.has(str(e)):
				et.append(str(EKSEN_AD[str(e)]))
		var so: PackedStringArray = PackedStringArray()
		for x: Variant in Defter._dizi(h.get("sonuc")):
			if str(x) != "" and str(x) != "—" and so.size() < 3:
				so.append(str(x))
		if not so.is_empty():
			ic.add_child(Tema.etiket("▸ " + "  ·  ".join(so), 17, Tema.PIRINC_ACIK, "italik", true))
		if not et.is_empty():
			ic.add_child(Tema.etiket(", ".join(et), 14, Tema.SOLUK))
		s.add_child(mk)
		v.add_child(s)
		Tema.belir(s, 0.45, 0.15 + i * 0.22)
	ust.add_child(Tema.kaydirma(v))
	return ust


class Halka extends Control:
	const T := preload("res://oyun/arayuz/tema.gd")
	var ilk := false
	var son := false

	func _init() -> void:
		custom_minimum_size = Vector2(26, 0)

	func _draw() -> void:
		var o := Vector2(13, size.y / 2.0)
		draw_line(Vector2(13, o.y if ilk else 0.0), Vector2(13, o.y if son else size.y), T.PIRINC_KOYU, 3.0)
		draw_circle(o, 11.0, T.KIRMIZI if son else T.PIRINC_KOYU)
		draw_circle(o, 6.0, T.PIRINC_ACIK)


# ------------------------------------------------------------------ 4: kartlar

func _kartlar() -> Control:
	var ust: VBoxContainer = Tema.dikey(10)
	ust.add_child(Tema.baslik("Geride kalanlar", 28))
	var g := GridContainer.new()
	g.columns = 3
	g.add_theme_constant_override("h_separation", 22)
	g.add_theme_constant_override("v_separation", 22)
	var liste: Array = Defter._dizi(son.get("kartlar"))
	if liste.is_empty():
		var bos: VBoxContainer = Tema.dikey(0)
		bos.add_child(Tema.etiket("Bu sonun ardından anlatılacak bir kart yok.", 19, Tema.SOLUK, "italik", true))
		ust.add_child(bos)
		return ust
	for x: Variant in liste:
		var k: Dictionary = x if x is Dictionary else {"metin": str(x)}
		var p: PanelContainer = Tema.belge("mektup", 24)
		p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		p.size_flags_vertical = Control.SIZE_FILL
		var v: VBoxContainer = Tema.dikey(6)
		p.add_child(v)
		if EKSEN_AD.has(str(k.get("eksen", ""))):
			v.add_child(Tema.etiket(str(EKSEN_AD[str(k["eksen"])]), 15, Tema.KIRMIZI, "kalin"))
		if str(k.get("baslik", "")) != "":
			v.add_child(Tema.baslik(str(k["baslik"]), 21, Tema.MUREKKEP, true))
		v.add_child(Tema.zengin(Defter.temiz(str(k.get("metin", ""))), 17))
		for n: Variant in Defter._dizi(k.get("nedenler")).slice(0, 2):
			if n is Dictionary:
				v.add_child(Tema.etiket("◂ Çünkü: %s" % str((n as Dictionary).get("iz", "")), 15, Tema.MUREKKEP_SOLUK, "italik", true))
		g.add_child(p)
	var pay := MarginContainer.new()
	for t: String in ["left", "right", "top", "bottom"]:
		pay.add_theme_constant_override("margin_" + t, 12)
	pay.add_child(g)
	g.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ust.add_child(Tema.kaydirma(pay))
	return ust


# ------------------------------------------------------------------ 5: kayıplar

func _kayiplar() -> Control:
	var h: HBoxContainer = Tema.yatay(30)
	var kp: Dictionary = _kayip_verisi()
	var sol: PanelContainer = Tema.belge("rapor", 40)
	sol.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(sol)
	var v: VBoxContainer = Tema.dikey(12)
	sol.add_child(Tema.kaydirma(v))
	v.add_child(Tema.baslik("Ölenler", 32, Tema.MUREKKEP))
	v.add_child(Tema.etiket("Bu satırlar hiçbir hesapta kazanç hanesine yazılmaz.", 17, Tema.MUREKKEP_SOLUK, "italik", true))
	v.add_child(Tema.ayrac(true))
	var olum: Dictionary = kp["olum"]
	if olum.is_empty():
		v.add_child(Tema.etiket("Kararlarınız toplu bir ölüm kaydı bırakmadı.", 19, Tema.MUREKKEP, "govde", true))
	for g: Variant in olum:
		_satir(v, str(TOPLULUK.get(str(g), str(g).capitalize())), _bin(float(olum[g])))
	if not (kp["goc"] as Dictionary).is_empty():
		v.add_child(Tema.bosluk(6))
		v.add_child(Tema.baslik("Yerinden olanlar", 24, Tema.MUREKKEP))
		for g2: Variant in kp["goc"]:
			_satir(v, str(TOPLULUK.get(str(g2), str(g2).capitalize())), _bin(float(kp["goc"][g2])))
	var sag: PanelContainer = Tema.belge("rapor", 40)
	sag.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(sag)
	var w: VBoxContainer = Tema.dikey(12)
	sag.add_child(Tema.kaydirma(w))
	w.add_child(Tema.baslik("Cepheden dönmeyenler", 32, Tema.MUREKKEP))
	w.add_child(Tema.ayrac(true))
	var harpler: Array = kp["harp"]
	if harpler.is_empty():
		w.add_child(Tema.etiket("Harp kaydı yok.", 19, Tema.MUREKKEP, "govde", true))
	for x: Dictionary in harpler:
		_satir(w, str(x["ad"]), _bin(float(x["n"])))
	var oluler: PackedStringArray = PackedStringArray()
	var kisiler: Dictionary = Defter._sozluk(Defter._sozluk(oyun.get("veri")).get("kisiler"))
	var d: Object = oyun.get("durum") as Object
	for id: Variant in kisiler:
		if not str(id).begins_with("_") and kisiler[id] is Dictionary and _yol(d, "kisi." + str(id), "") == "oldu":
			oluler.append(str((kisiler[id] as Dictionary).get("ad", id)))
	if not oluler.is_empty():
		w.add_child(Tema.bosluk(6))
		w.add_child(Tema.baslik("Masadan eksilenler", 24, Tema.MUREKKEP))
		w.add_child(Tema.etiket(", ".join(oluler) + ".", 18, Tema.MUREKKEP, "govde", true))
	return h


func _satir(kap: VBoxContainer, ad: String, deger: String) -> void:
	var s: HBoxContainer = Tema.yatay(8)
	s.add_child(Tema.etiket(ad, 21, Tema.MUREKKEP))
	s.add_child(Tema.esnek())
	s.add_child(Tema.etiket(deger, 22, Tema.KIRMIZI, "kalin"))
	kap.add_child(s)
	kap.add_child(Tema.ayrac(true))


## Sayılar bin kişidir (GD 05 tablosu).
func _bin(n: float) -> String:
	if n >= 1000.0:
		return "yaklaşık %s milyon" % ("%.1f" % (n / 1000.0)).replace(".", ",")
	if n >= 1.0:
		return "yaklaşık %d bin" % roundi(n)
	return "binden az"


func _kayip_verisi() -> Dictionary:
	var olum: Dictionary = {}
	var goc: Dictionary = {}
	var harpler: Array = []
	var du: Object = oyun.get("durum") as Object
	var d: Dictionary = Defter._sozluk(du.get("d")) if du != null else {}
	for cift: Array in [["olu", olum], ["goc", goc]]:
		var kaynak: Dictionary = Defter._sozluk(d.get(cift[0]))
		var adlar: Array = kaynak.keys()
		adlar.sort_custom(func(a: Variant, b: Variant) -> bool: return absf(float(kaynak[a])) > absf(float(kaynak[b])))
		for g: Variant in adlar:
			if absf(float(kaynak[g])) >= 0.5:
				(cift[1] as Dictionary)[g] = absf(float(kaynak[g]))
	var hp: Object = oyun.get("harp") as Object
	if hp != null and hp.has_method("bilgi"):
		for id: Variant in Defter._sozluk(Defter._sozluk(oyun.get("veri")).get("harpler")):
			if _yol(du, "harp." + str(id), "yok") == "yok":
				continue
			var b: Dictionary = Defter._sozluk(hp.call("bilgi", str(id)))
			if float(b.get("kayip_biz", 0)) > 0.0:
				harpler.append({"ad": str(b.get("ad", id)), "n": float(b["kayip_biz"]) / 1000.0})
	return {"olum": olum, "goc": goc, "harp": harpler}
