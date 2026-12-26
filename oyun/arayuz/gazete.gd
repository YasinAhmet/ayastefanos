extends Control
## Yıl sonu gazetesi: manşet, yılın kararları, haberler ve kasanın yılı. Sekiz saniyede kendiliğinden katlanır;
## üstüne gelince durur, tıklama ya da boşluk geçer. "Bundan sonra kısa göster" işaretliyse 2,5 saniyede kapanır.

const Tema := preload("res://oyun/arayuz/tema.gd")
const Defter := preload("res://oyun/arayuz/defter.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")

signal kapandi

const KAYNAK_AD := {"hazine": "Hazine", "borc": "Borç", "ordu": "Ordu", "donanma": "Donanma", "mesruiyet": "Meşruiyet", "itibar": "İtibar"}
const KOLTUK_SOZ := {"saray": "Zât-ı Şâhâne'nin müsaadesiyle neşrolunur", "cemiyet": "Hürriyet, müsavat, uhuvvet",
	"ahrar": "Her fırkaya açık, hiçbirine bağlı değil", "mutareke": "Sansürden geçmiştir"}

const KISA_SURE := 2.5

## Oyuncunun tercihi: sonraki gazeteler kısa gösterilir.
static var kisa := false

var oyun: Object
var _g: Dictionary = {}
var _kalan := 8.0
var _sure := 8.0
var _cubuk: ProgressBar
var _kagit: PanelContainer
var _bitti := false
var _kutu: CheckBox
var _kisa_mi := false
var _uzun := 8.0


func kur(o: Object, _harita: Control = null) -> void:
	oyun = o
	theme = Tema.tema()
	_g = Defter._sozluk(o.get("son_gazete"))
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var perde := ColorRect.new()
	perde.color = Color(Tema.PERDE, 0.6)
	perde.mouse_filter = Control.MOUSE_FILTER_IGNORE
	perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(perde)
	var orta := CenterContainer.new()
	orta.set_anchors_preset(Control.PRESET_FULL_RECT)
	orta.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(orta)
	_kagit = Tema.belge("gazete", 38)
	var en: float = minf(1060.0, get_viewport_rect().size.x - 80.0)
	_kagit.custom_minimum_size = Vector2(en, minf(690.0, get_viewport_rect().size.y - 70.0))
	orta.add_child(_kagit)
	_dizgi()
	_gecir(_kagit)
	_kutu.mouse_filter = Control.MOUSE_FILTER_STOP   # tıklaması gazeteyi kapatmasın
	Tema.belir(self, 0.2)
	Ses.cal(self, "sayfa")
	_ac_animasyonu.call_deferred()


func _dizgi() -> void:
	var v: VBoxContainer = Tema.dikey(8)
	_kagit.add_child(v)
	var y: int = int(_g.get("y", 1873))
	var mansetler: Array = Defter._dizi(_g.get("mansetler"))
	var kararlar: Array = Defter._dizi(_g.get("kararlar"))
	var haberler: Array = Defter._dizi(_g.get("haberler"))

	# künye
	var ks: HBoxContainer = Tema.yatay(10)
	ks.add_child(Tema.etiket("Dersaadet, 31 Kânunuevvel %d" % y, 15, Tema.MUREKKEP_SOLUK, "italik"))
	ks.add_child(Tema.esnek())
	ks.add_child(Tema.etiket(str(KOLTUK_SOZ.get(str(_g.get("koltuk", "")), "")), 15, Tema.MUREKKEP_SOLUK, "italik"))
	ks.add_child(Tema.esnek())
	ks.add_child(Tema.etiket("Nüshası 10 para", 15, Tema.MUREKKEP_SOLUK, "italik"))
	v.add_child(ks)
	var ad: Label = Tema.etiket(str(_g.get("ad", "Takvim-i Vekayi")), 60, Tema.MUREKKEP, "gazete")
	ad.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(ad)
	v.add_child(_cizgi(4))
	v.add_child(_cizgi(1))

	# manşet: ana haber ve onu doğuran karar
	var ana: String = ""
	if not mansetler.is_empty():
		ana = str(Defter._sozluk(mansetler[0]).get("t", ""))
	elif not haberler.is_empty():
		ana = _haber(haberler[0])[0]
	elif not kararlar.is_empty():
		ana = str(Defter._sozluk(kararlar[-1]).get("iz", ""))
	else:
		ana = "%d senesi sükûnetle kapandı" % y
	var m: Label = Tema.etiket(Defter.temiz(ana), 38 if ana.length() < 70 else 30, Tema.MUREKKEP, "gazete", true)
	m.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	m.max_lines_visible = 3
	v.add_child(m)
	if not mansetler.is_empty():
		var n: Array = Defter._dizi(Defter._sozluk(mansetler[0]).get("nedenler"))
		if not n.is_empty():
			var c: Label = Tema.etiket("◂ Çünkü: " + str(Defter._sozluk(n[0]).get("iz", "")), 18, Tema.KIRMIZI, "italik", true)
			c.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			v.add_child(c)
	v.add_child(_cizgi(1))

	# üç sütun
	var s: HBoxContainer = Tema.yatay(18)
	s.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(s)
	var a: VBoxContainer = _sutun(s, "Memleketten", 1.25)
	for x: Variant in mansetler.slice(1, 4):
		_kisa(a, Defter.temiz(str(Defter._sozluk(x).get("t", ""))), "", 20)
	for x2: Variant in haberler.slice(0 if not mansetler.is_empty() else 1, (4 if ana.length() > 48 else 5) - mini(mansetler.size(), 3)):
		var hb: Array = _haber(x2)
		_kisa(a, hb[0], hb[1], 19)
	if a.get_child_count() <= 1:
		_kisa(a, "Taşradan mühim haber yok.", "", 18)
	s.add_child(_sutun_cizgisi())
	var b: VBoxContainer = _sutun(s, "Babıâli'nin yılı", 1.25)
	if kararlar.is_empty():
		_kisa(b, "Bu sene mühürlenen mühim bir evrak olmadı.", "", 18)
	# Yılın levhası: resmi olan son karar gazeteye basılır (az haberli yılda; yer kalsın diye).
	var dizin: Dictionary = Defter.olay_dizini(oyun)
	var levhali := false
	for q: int in range(kararlar.size() - 1, -1, -1):
		var ol: Dictionary = dizin.get(str(Defter._sozluk(kararlar[q]).get("olay", "")), {})
		var gor: Texture2D = Tema.resim(Defter._s(ol.get("gorsel")))
		if gor == null:
			continue
		var r2 := TextureRect.new()
		r2.texture = Defter.kirp(gor, 2.0)
		r2.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r2.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		r2.custom_minimum_size = Vector2(0, 170 if get_viewport_rect().size.y >= 800.0 else 120)
		r2.modulate = Color(0.95, 0.88, 0.74)
		r2.clip_contents = true
		b.add_child(r2)
		levhali = true
		break
	for k: Variant in kararlar.slice(-3 if levhali else -5):
		var kd: Dictionary = Defter._sozluk(k)
		var l: Label = Tema.etiket("%s. %s" % [Defter.AYLAR[clampi(int(kd.get("m", 0)), 0, 12)], str(kd.get("iz", ""))], 17, Tema.MUREKKEP, "govde", true)
		l.max_lines_visible = 3
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		b.add_child(l)
	s.add_child(_sutun_cizgisi())
	var c2: VBoxContainer = _sutun(s, "Yılın hesabı", 0.8)
	var on: Dictionary = Defter._sozluk(_g.get("kaynak_once"))
	var so: Dictionary = Defter._sozluk(_g.get("kaynak_sonra"))
	for id: String in KAYNAK_AD:
		if not so.has(id):
			continue
		var fark: int = roundi(float(so[id]) - float(on.get(id, so[id])))
		var r: HBoxContainer = Tema.yatay(6)
		r.add_child(Tema.etiket(str(KAYNAK_AD[id]), 18, Tema.MUREKKEP))
		r.add_child(Tema.esnek())
		r.add_child(Tema.etiket(str(roundi(float(so[id]))), 18, Tema.MUREKKEP, "kalin"))
		var ok: Label = Tema.etiket("—" if fark == 0 else ("▲ %d" % fark if fark > 0 else "▼ %d" % -fark), 16,
			Tema.MUREKKEP_SOLUK if fark == 0 else Tema.fark_rengi(float(fark), id == "borc", false), "kalin")
		ok.custom_minimum_size.x = 48
		ok.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		r.add_child(ok)
		c2.add_child(r)

	# ayak
	v.add_child(_cizgi(1))
	var ayak: HBoxContainer = Tema.yatay(12)
	ayak.add_child(Tema.etiket("Tıklayın ya da boşluğa basın", 14, Tema.MUREKKEP_SOLUK, "italik"))
	_cubuk = Tema.cubuk(100.0, 100.0, Tema.KIRMIZI, 4)
	ayak.add_child(_cubuk)
	_kutu = _kisa_kutusu()
	ayak.add_child(_kutu)
	v.add_child(ayak)
	# okuma süresi yazı miktarına göre 6–10 sn
	_sure = clampf(5.0 + 0.5 * (mansetler.size() + mini(kararlar.size(), 5) + mini(haberler.size(), 4)), 6.0, 10.0)
	_uzun = _sure
	_kisa_mi = kisa
	if _kisa_mi:
		_sure = KISA_SURE
	_kalan = _sure


## Ayaktaki onay kutusu; tercih sonraki gazetelerde geçerlidir.
func _kisa_kutusu() -> CheckBox:
	var k := CheckBox.new()
	k.text = "Bundan sonra kısa göster"
	k.button_pressed = kisa
	k.focus_mode = Control.FOCUS_NONE   # boşluk yine gazeteyi geçsin
	k.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	k.add_theme_font_override("font", Tema.yazi("italik"))
	k.add_theme_font_size_override("font_size", 14)
	for st: String in ["normal", "hover", "pressed", "hover_pressed", "disabled", "focus"]:
		k.add_theme_stylebox_override(st, Tema.bos_stil())
	for r1: String in ["font_color", "font_pressed_color", "checkbox_unchecked_color"]:
		k.add_theme_color_override(r1, Tema.MUREKKEP)
	for r2: String in ["font_hover_color", "font_hover_pressed_color", "checkbox_checked_color"]:
		k.add_theme_color_override(r2, Tema.KIRMIZI)
	k.toggled.connect(_kutu_degisti)
	return k


## İşaret kaldırılırsa açık gazete de uzun süresine döner.
func _kutu_degisti(acik: bool) -> void:
	kisa = acik
	if not acik and _kisa_mi:
		_kisa_mi = false
		_sure = _uzun
		_kalan = _uzun


## Haber sözlüğünün alan adları kaynağa göre değişir: başlık ve gövde olarak döndürür.
func _haber(x: Variant) -> Array[String]:
	var h: Dictionary = Defter._sozluk(x)
	var bas: String = ""
	for a: String in ["baslik", "ad", "t"]:
		if bas == "" and h.get(a) != null:
			bas = str(h[a])
	var gov: String = ""
	var m: Variant = h.get("metin", h.get("t"))
	if m is String:
		gov = m
	elif m is Array:
		for p: Variant in m:
			if gov == "":
				gov = str(p.get("t", "")) if p is Dictionary else str(p)
	if gov == bas:
		gov = ""
	return [Defter.temiz(bas), Defter.temiz(gov)]


## Kâğıt hafif eğik durduğu için ince çizgi kopuk çıkar: iki piksel, soluk.
func _sutun_cizgisi() -> Control:
	var c: ColorRect = Tema.ayrac(true, true) as ColorRect
	c.custom_minimum_size.x = 2
	c.color.a = 0.4
	return c


func _sutun(kap: HBoxContainer, baslik_: String, oran: float) -> VBoxContainer:
	var v: VBoxContainer = Tema.dikey(7)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.size_flags_stretch_ratio = oran
	v.clip_contents = true
	v.add_child(Tema.etiket(baslik_, 17, Tema.KIRMIZI, "kalin"))
	kap.add_child(v)
	return v


func _kisa(kap: VBoxContainer, bas: String, gov: String, boy: int) -> void:
	var l: Label = Tema.etiket(bas, boy, Tema.MUREKKEP, "kalin", true)
	l.max_lines_visible = 3
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	kap.add_child(l)
	if gov != "":
		var g: Label = Tema.etiket(gov, 16, Tema.MUREKKEP_SOLUK, "govde", true)
		g.max_lines_visible = 2
		g.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		kap.add_child(g)


func _cizgi(kalin: int) -> Control:
	var c := ColorRect.new()
	c.color = Tema.MUREKKEP
	c.custom_minimum_size = Vector2(0, maxi(kalin, 2))
	return c


func _gecir(n: Node) -> void:
	if n is Control:
		(n as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
	for c: Node in n.get_children():
		_gecir(c)


## Gazete masaya dönerek düşer.
func _ac_animasyonu() -> void:
	await get_tree().process_frame
	_kagit.pivot_offset = _kagit.size / 2.0
	_kagit.scale = Vector2(0.55, 0.55)
	_kagit.rotation = -0.16
	var t: Tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	t.tween_property(_kagit, "scale", Vector2.ONE, 0.42)
	t.tween_property(_kagit, "rotation", -0.006, 0.42)


func _process(dt: float) -> void:
	if _bitti or _kagit == null:
		return
	if not _kisa_mi and _kagit.get_global_rect().has_point(get_global_mouse_position()):
		return   # okuyan bekletilir
	_kalan -= dt
	_cubuk.value = 100.0 * maxf(_kalan, 0.0) / _sure
	if _kalan <= 0.0:
		_kapat()


func _kapat() -> void:
	if _bitti:
		return
	_bitti = true
	if oyun != null and oyun.has_method("gazete_kapat"):
		oyun.call("gazete_kapat")
	var t: Tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	t.tween_property(_kagit, "position:y", _kagit.position.y + 260.0, 0.22)
	t.tween_property(self, "modulate:a", 0.0, 0.22)
	t.chain().tween_callback(func() -> void: kapandi.emit())


func _gui_input(ev: InputEvent) -> void:
	if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed and (ev as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		_kapat()


func _unhandled_key_input(ev: InputEvent) -> void:
	if ev.is_action_pressed("ui_accept") or ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_kapat()
