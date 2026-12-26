extends Control
## Son ekranı: hüküm ve beş eksen · 1873 ile bugünün haritası · nedenler zinciri · kartlar · kayıplar.

const Tema := preload("res://oyun/arayuz/tema.gd")
const Defter := preload("res://oyun/arayuz/defter.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")

signal kapandi

const EKSEN_AD := {"rejim": "Rejim", "sinir": "Sınır", "egemenlik": "Egemenlik", "toplum": "Toplum", "hafiza": "Hafıza"}
const EKSEN_SORU := {"rejim": "Kim yönetiyor?", "sinir": "Nereye kadar bizim?", "egemenlik": "Son söz kimin?",
	"toplum": "Kimler bir arada?", "hafiza": "Nasıl anılacak?"}
const SAYFALAR: Array[String] = ["Hüküm", "Harita", "Nasıl geldik", "Geride kalanlar", "Kayıplar"]
const TOPLULUK := {"turk": "Müslüman Türk", "arap": "Arap", "kurt": "Kürt", "ermeni": "Ermeni", "rum": "Rum",
	"bulgar": "Bulgar", "arnavut": "Arnavut", "yahudi": "Yahudi", "diger": "Öteki"}

## Sonun levhası: hangi görüntüyle hatırlanacağı (gorsel alanı boşsa).
const LEVHA := {"mondros_samsun": "Agamemnon_at_Mudros_140da0.jpg", "sessiz_masa": "Aspiotis_Moudros_Fleet_263665.jpg",
	"manda": "Aspiotis_Moudros_Fleet_263665.jpg", "gizli_el": "Averof_painting_1919_Bosporus_5e0740.jpg",
	"payitaht_yolda": "Averof_painting_1919_Bosporus_5e0740.jpg", "dagilmayan_ordu": "Agamemnon_at_Mudros_140da0.jpg",
	"galip_mesruti": "A_Sitting_of_the_New_Turkish_Parliament_at_Constantinople_IL_7679d9.jpg",
	"hanedan_meclis": "A_Sitting_of_the_New_Turkish_Parliament_at_Constantinople_IL_7679d9.jpg",
	"vilayetler": "A_Sitting_of_the_New_Turkish_Parliament_at_Constantinople_IL_7679d9.jpg",
	"yildiz": "Istanbul_Abdullah_brothers_Vicen_1820_1902_Hovsep_1830_1908__7bba41.jpg",
	"rumeli": "Baghdad_Railway_LOC_04665u_8c183d.jpg", "selanik_kongre": "Baghdad_Railway_LOC_04665u_8c183d.jpg",
	"alacaklilar": "Bagdadbahn_1903_a9e400.jpg"}
const EKSEN_RENK := {"rejim": Tema.PIRINC_ACIK, "sinir": Tema.KIRMIZI_ACIK, "egemenlik": Tema.MAVI_ACIK,
	"toplum": Tema.YESIL_ACIK, "hafiza": Tema.KAGIT_KOYU}

var oyun: Object
var son: Dictionary = {}
var _govde: Control
var _sekmeler: Array[Button] = []
var _sayfa := 0
var _ileri: Button
var _defter: Array = []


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
	Ses.cal(self, "can")


func _yil() -> int:
	if int(son.get("y", 0)) > 0:
		return int(son["y"])
	var d: Object = oyun.get("durum") as Object
	return int(d.call("deger", "yil")) if d != null and d.call("deger", "yil") != null else 1919


func _ac(i: int) -> void:
	if i >= SAYFALAR.size():
		kapandi.emit()
		return
	if i != _sayfa:
		Ses.cal(self, "sayfa")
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
	var v: VBoxContainer = Tema.dikey(10)
	var levha: String = str(son["gorsel"]) if son.get("gorsel") != null else ""
	if levha == "":
		levha = "res://oyun/gorsel/olay/" + str(LEVHA.get(str(son.get("id", "")), "Bab_i_Ali_05ee7f.jpg"))
	var gor: Texture2D = Tema.resim(levha)
	if gor != null:
		var r := TextureRect.new()
		r.texture = Defter.kirp(gor, 3.7, 0.045, 1.0 if levha.contains("Agamemnon") else -1.0)   # gemi karenin dibinde
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		r.custom_minimum_size = Vector2(0, 185)
		r.modulate = Color(1.0, 0.94, 0.82)   # kâğıda basılmış gibi
		v.add_child(r)
	v.add_child(Tema.etiket("Tarihin hükmü · %d" % _yil(), 18, Tema.KIRMIZI, "kalin"))
	v.add_child(Tema.baslik(str(son.get("ad", "Hesap")), 46, Tema.MUREKKEP, true))
	v.add_child(Tema.ayrac(true))
	v.add_child(Tema.zengin(Defter.temiz(str(son.get("metin", ""))), 21))
	# Hükmü en çok ağırlaştıran üç mühür
	var agir: Array = Defter._dizi(son.get("zincir")).duplicate()
	agir.sort_custom(func(a: Variant, b: Variant) -> bool: return float(Defter._sozluk(a).get("puan", 0)) > float(Defter._sozluk(b).get("puan", 0)))
	if not agir.is_empty():
		v.add_child(Tema.bosluk(2))
		v.add_child(Tema.etiket("Bu hükmü yazan mühürler", 17, Tema.KIRMIZI, "kalin"))
		for j: int in mini(3, agir.size()):
			var a0: Dictionary = agir[j]
			var sr: HBoxContainer = Tema.yatay(12)
			var yy: Label = Tema.baslik(str(int(a0.get("y", 0))), 20, Tema.KIRMIZI)
			yy.custom_minimum_size.x = 54
			sr.add_child(yy)
			sr.add_child(Tema.etiket(str(a0.get("iz", "")), 18, Tema.MUREKKEP, "govde", true))
			v.add_child(sr)
			Tema.belir(sr, 0.5, 1.2 + j * 0.45)
	belge.add_child(Tema.kaydirma(v))
	var mh: Control = Tema.muhur("", 92)
	mh.visible = false
	h.add_child.call_deferred(mh)
	mh.set_as_top_level(true)
	belge.resized.connect(func() -> void: mh.global_position = belge.global_position + Vector2(belge.size.x - 138.0, belge.size.y - 134.0))
	var tw: Tween = belge.create_tween()
	tw.tween_interval(2.6)
	tw.tween_callback(func() -> void:
		mh.global_position = belge.global_position + Vector2(belge.size.x - 138.0, belge.size.y - 134.0)
		mh.visible = true
		Tema.muhur_bas(mh)
		Ses.cal(self, "muhur"))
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
		var nd: Dictionary = _eksen_nedeni(e, str(d.get("ad", "")))
		if not nd.is_empty():
			var cl: Label = Tema.etiket("◂ Çünkü %d: %s" % [int(nd.get("y", 0)), str(nd.get("iz", ""))], 16, EKSEN_RENK[e], "italik", true)
			cl.max_lines_visible = 2
			cl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			ic.add_child(cl)
		sag.add_child(p)
		Tema.belir(p, 0.5, 0.5 + n * 0.35)
		n += 1
	return h


## Ekseni o hâle getiren en ağır karar: önce adını sonuç olarak taşıyan halka, yoksa eksene değen.
func _eksen_nedeni(e: String, ad: String) -> Dictionary:
	var en: Dictionary = {}
	var puan := -1.0
	for x: Variant in Defter._dizi(son.get("zincir")):
		var z: Dictionary = Defter._sozluk(x)
		if not (e in Defter._dizi(z.get("eksenler"))):
			continue
		var p: float = float(z.get("puan", 0)) + (100.0 if ad in Defter._dizi(z.get("sonuc")) else 0.0)
		if p > puan:
			puan = p
			en = z
	return en


# ------------------------------------------------------------------ 2: harita

const DEVLET_EK := {"MI": "Mısır Hıdivliği", "AR": "Arap emirlikleri", "ER": "Ermenistan", "KU": "Kuveyt", "AB": "Arnavutluk"}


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
	var ust: VBoxContainer = Tema.dikey(8)
	var bs: HBoxContainer = Tema.yatay(16)
	bs.add_child(Tema.baslik("Bu sona hangi iplerle geldik", 28))
	var alt: Label = Tema.etiket("Bir mührün ya da hükmün üstüne gelin: ipi belirir.", 17, Tema.SOLUK, "italik")
	alt.size_flags_vertical = Control.SIZE_SHRINK_END
	bs.add_child(alt)
	ust.add_child(bs)
	var liste: Array = Defter._dizi(son.get("zincir"))
	if liste.is_empty():
		for k: Dictionary in Defter.kararlar(oyun).slice(-10):
			liste.append({"iz": k["iz"], "y": k["y"], "m": k["m"], "olay": k["olay"], "eksenler": ["son"], "sonuc": []})
	if liste.is_empty():
		ust.add_child(Tema.etiket("Bu oyunda iz bırakan bir karar kaydedilmedi.", 19, Tema.SOLUK, "italik", true))
		return ust
	var p := IpTahtasi.new()
	p.kur(liste, Defter._sozluk(son.get("eksenler")), str(son.get("ad", "")))
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	p.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var sk: ScrollContainer = Tema.kaydirma(p)
	ust.add_child(sk)
	return ust


## Solda kararlar, sağda beş hüküm ve son; aralarında her kararı doğurduğu hükme bağlayan ipler.
class IpTahtasi extends Control:
	const T := preload("res://oyun/arayuz/tema.gd")
	const S := preload("res://oyun/arayuz/ses.gd")
	var _sol: Array[PanelContainer] = []
	var _hedef: Dictionary = {}       # eksen -> PanelContainer
	var _baglar: Array = []           # [{i, e, puan}]
	var _ip: Control
	var _ilerleme := 0.0
	var _uzeri_i := -1
	var _uzeri_e := ""

	func kur(liste: Array, eksenler: Dictionary, son_ad: String) -> void:
		mouse_filter = Control.MOUSE_FILTER_PASS
		_ip = Control.new()
		_ip.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_ip.draw.connect(_ciz)
		add_child(_ip)
		for i: int in liste.size():
			var h: Dictionary = liste[i]
			var k: PanelContainer = _kart(T.KAGIT, T.KAGIT_KOYU, 7)
			var s: HBoxContainer = T.yatay(12)
			k.add_child(s)
			var y: Label = T.baslik(str(int(h.get("y", 0))), 20, T.KIRMIZI)
			y.custom_minimum_size.x = 50
			y.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			s.add_child(y)
			var l: Label = T.etiket(str(h.get("iz", "")), 16, T.MUREKKEP, "govde", true)
			l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			l.custom_minimum_size.x = 300
			l.max_lines_visible = 2
			l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			l.add_theme_constant_override("line_spacing", -3)
			l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			s.add_child(l)
			var so: PackedStringArray = PackedStringArray()
			for x: Variant in h.get("sonuc", []):
				so.append(str(x))
			k.tooltip_text = "Doğurduğu: " + ", ".join(so) if not so.is_empty() else ""
			k.mouse_entered.connect(_uzerinde.bind(i, ""))
			k.mouse_exited.connect(_uzerinde.bind(-1, ""))
			add_child(k)
			_sol.append(k)
			var ek: Array = h.get("eksenler", [])
			for e: Variant in ek:
				_baglar.append({"i": i, "e": str(e), "puan": float(h.get("puan", 1.0))})
			T.belir(k, 0.35, 0.1 + i * 0.12)
		for e2: String in EKSEN_AD:
			var p: PanelContainer = _kart(Color(T.CEVIZ, 0.96), EKSEN_RENK[e2], 12)
			var v: VBoxContainer = T.dikey(0)
			v.alignment = BoxContainer.ALIGNMENT_CENTER
			p.add_child(v)
			v.add_child(T.etiket(str(EKSEN_AD[e2]), 15, EKSEN_RENK[e2], "kalin"))
			var ev: Variant = eksenler.get(e2, {})
			var hb: Label = T.baslik(str((ev as Dictionary).get("ad", "—")) if ev is Dictionary else str(ev), 19, T.ACIK, true)
			hb.custom_minimum_size.x = 240
			v.add_child(hb)
			_hedef_koy(e2, p)
		var sn: PanelContainer = _kart(T.KIRMIZI.darkened(0.15), T.PIRINC_ACIK, 12)
		var v2: VBoxContainer = T.dikey(0)
		v2.alignment = BoxContainer.ALIGNMENT_CENTER
		sn.add_child(v2)
		v2.add_child(T.etiket("Son", 15, T.PIRINC_ACIK, "kalin"))
		var sb: Label = T.baslik(son_ad, 23, T.ACIK, true)
		sb.custom_minimum_size.x = 240
		v2.add_child(sb)
		_hedef_koy("son", sn)
		custom_minimum_size.y = liste.size() * 48.0
		resized.connect(_yerles)

	func _kart(zemin: Color, cerceve: Color, ic: int) -> PanelContainer:
		var p := PanelContainer.new()
		var s: StyleBoxFlat = T.duz(zemin, cerceve, 3, ic)
		s.content_margin_top = 2
		s.content_margin_bottom = 2
		s.content_margin_left = 12
		s.shadow_color = T.GOLGE
		s.shadow_size = 4
		p.add_theme_stylebox_override("panel", s)
		return p

	func _hedef_koy(e: String, p: PanelContainer) -> void:
		p.mouse_entered.connect(_uzerinde.bind(-1, e))
		p.mouse_exited.connect(_uzerinde.bind(-1, ""))
		_hedef[e] = p
		add_child(p)

	func _ready() -> void:
		_gecir(self)
		_yerles()
		_oturt()
		var t: Tween = create_tween()
		t.tween_interval(0.5)
		t.tween_callback(func() -> void: S.cal(self, "kalem"))
		t.tween_method(_yuru, 0.0, 1.0, 2.6).set_trans(Tween.TRANS_SINE)

	## Sarılan yazıların boyu genişlik belli olunca küçülür; kartlar iki kare sonra yerine tam oturur.
	func _oturt() -> void:
		for q: int in 3:
			await get_tree().process_frame
			_yerles()

	func _gecir(n: Node) -> void:
		for c: Node in n.get_children():
			for a: Node in c.find_children("*", "Control", true, false):
				(a as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _yuru(o: float) -> void:
		_ilerleme = o
		_ip.queue_redraw()

	func _yerles() -> void:
		_ip.size = size
		var sw: float = size.x * 0.47
		var rh: float = size.y / maxf(_sol.size(), 1.0)
		for i: int in _sol.size():
			_sol[i].position = Vector2(0, i * rh + 2.0)
			_sol[i].size = Vector2(sw, rh - 5.0)
		var sx: float = size.x * 0.70
		var th: float = size.y / 6.0
		var j := 0
		for e: String in _hedef:
			var p: PanelContainer = _hedef[e]
			p.position = Vector2(sx, j * th + 3.0)
			p.size = Vector2(size.x - sx - 14.0, th - 9.0)
			j += 1
		_ip.queue_redraw()

	func _uzerinde(i: int, e: String) -> void:
		_uzeri_i = i
		_uzeri_e = e
		var secili: bool = i >= 0 or e != ""
		var acik_i := {}
		var acik_e := {}
		for b: Dictionary in _baglar:
			if int(b["i"]) == i or str(b["e"]) == e:
				acik_i[int(b["i"])] = true
				acik_e[str(b["e"])] = true
		for a: int in _sol.size():
			_sol[a].modulate = Color(0.5, 0.5, 0.5) if secili and not acik_i.has(a) and a != i else Color.WHITE
		for e2: String in _hedef:
			(_hedef[e2] as PanelContainer).modulate = Color(0.5, 0.5, 0.5) if secili and not acik_e.has(e2) and e2 != e else Color.WHITE
		_ip.queue_redraw()

	func _ciz() -> void:
		var secili: bool = _uzeri_i >= 0 or _uzeri_e != ""
		for tur: int in 2:                       # önce sönük ipler, üste seçili olanlar
			for b: Dictionary in _baglar:
				var i: int = int(b["i"])
				var e: String = str(b["e"])
				if not _hedef.has(e):
					continue
				var bu: bool = i == _uzeri_i or e == _uzeri_e
				if secili and bu != (tur == 1) or not secili and tur == 0:
					continue
				var yol: float = clampf(_ilerleme * 1.8 - 0.8 * float(i) / maxf(_sol.size(), 1.0), 0.0, 1.0)
				if yol <= 0.0:
					continue
				var a: Vector2 = _sol[i].position + Vector2(_sol[i].size.x, _sol[i].size.y * 0.5)
				var hp: PanelContainer = _hedef[e]
				var z: Vector2 = hp.position + Vector2(0, hp.size.y * (0.18 + 0.64 * float(i) / maxf(_sol.size() - 1.0, 1.0)))
				var dx: float = (z.x - a.x) * 0.5
				var pts := PackedVector2Array()
				var n: int = maxi(2, int(30.0 * yol) + 1)
				for q: int in n:
					pts.append(a.bezier_interpolate(a + Vector2(dx, 0), z - Vector2(dx, 0), z, yol * q / float(n - 1)))
				var r: Color = T.KIRMIZI_ACIK if e == "son" else EKSEN_RENK[e]
				var kal: float = clampf(1.6 + float(b["puan"]) * 0.22, 1.8, 4.6)
				var al: float = 0.8 if not secili else (1.0 if bu else 0.12)
				_ip.draw_polyline(pts, Color(T.GOLGE, 0.5 * al), kal + 3.0, true)
				_ip.draw_polyline(pts, Color(r, al), kal, true)
				_ip.draw_circle(a, 4.5, Color(T.KIRMIZI, maxf(al, 0.35)))
				if yol >= 1.0:
					_ip.draw_circle(z, 4.0, Color(r, al))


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
	sol.size_flags_stretch_ratio = 1.15
	sol.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(sol)
	var v: VBoxContainer = Tema.dikey(12)
	sol.add_child(_payli(v))
	var bas: HBoxContainer = Tema.yatay(8)
	bas.add_child(Tema.baslik("Ölenler", 32, Tema.MUREKKEP))
	bas.add_child(Tema.esnek())
	var top := 0.0
	for g0: Variant in kp["olum"]:
		top += float(kp["olum"][g0])
	if top >= 1.0:
		bas.add_child(Tema.baslik(_bin(top), 30, Tema.KIRMIZI))
	v.add_child(bas)
	v.add_child(Tema.etiket("Bu satırlar hiçbir hesapta kazanç hanesine yazılmaz.", 17, Tema.MUREKKEP_SOLUK, "italik", true))
	v.add_child(Tema.ayrac(true))
	var olum: Dictionary = kp["olum"]
	if olum.is_empty():
		v.add_child(Tema.etiket("Kararlarınız toplu bir ölüm kaydı bırakmadı.", 19, Tema.MUREKKEP, "govde", true))
	for g: Variant in olum:
		_satir(v, str(TOPLULUK.get(str(g), str(g).capitalize())), _bin(float(olum[g])), _yol_nedeni("olu." + str(g)))
	if not (kp["goc"] as Dictionary).is_empty():
		v.add_child(Tema.bosluk(6))
		v.add_child(Tema.baslik("Yerinden olanlar", 24, Tema.MUREKKEP))
		for g2: Variant in kp["goc"]:
			_satir(v, str(TOPLULUK.get(str(g2), str(g2).capitalize())), _bin(float(kp["goc"][g2])), _yol_nedeni("goc." + str(g2)))
	var sag: PanelContainer = Tema.belge("rapor", 40)
	sag.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(sag)
	var w: VBoxContainer = Tema.dikey(12)
	sag.add_child(_payli(w))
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


## Kaydırma çubuğu rakamların üstüne binmesin.
func _payli(v: VBoxContainer) -> ScrollContainer:
	var m := MarginContainer.new()
	m.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	m.add_theme_constant_override("margin_right", 20)
	m.add_child(v)
	return Tema.kaydirma(m)


## O hanenin en ağır kaydı: "1915 · olay: iz". Sebep iddiası değil, defterdeki yeri.
func _yol_nedeni(yol: String) -> String:
	if _defter.is_empty():
		_defter = Defter.kararlar(oyun)
	var en := 0.5
	var s := ""
	for k: Dictionary in _defter:
		for x: Variant in (k["degisim"] as Array):
			var g: Dictionary = Defter._sozluk(x)
			if str(g.get("yol", "")) != yol:
				continue
			var f: float = float(g.get("yeni", 0)) - float(g.get("eski", 0) if g.get("eski") != null else 0)
			if f > en:
				en = f
				s = "En ağır kayıt: %d · %s%s" % [int(k["y"]), str(k["baslik"]) + ": " if str(k["baslik"]) != "" and str(k["baslik"]) != str(k["iz"]) else "", str(k["iz"])]
	return s


func _satir(kap: VBoxContainer, ad: String, deger: String, neden := "") -> void:
	var s: HBoxContainer = Tema.yatay(8)
	s.add_child(Tema.etiket(ad, 21, Tema.MUREKKEP))
	s.add_child(Tema.esnek())
	s.add_child(Tema.etiket(deger, 22, Tema.KIRMIZI, "kalin"))
	kap.add_child(s)
	if neden != "":
		kap.add_child(Tema.etiket(neden, 15, Tema.MUREKKEP_SOLUK, "italik", true))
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
