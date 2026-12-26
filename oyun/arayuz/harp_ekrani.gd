extends Control
## Harp masası. Solda cepheler, ortada seçili cephenin hattı ve iki ordu, altta ihtiyat; emirler mühürlenince
## `harp.tur()` oynanır ve tur raporu perde perde açılır. Kural içermez; yalnız `oyun.harp` ve `oyun.akis` sorgularını kullanır.
## Protokol: signal kapandi · func kur(oyun, harita)

signal kapandi

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")
const Harita := preload("res://oyun/arayuz/harita.gd")
const AYAR := "user://ipucu.cfg"
const MUHUR_YAZI := Color("fbeedb")   ## kırmızı mühür düğmesinin üstündeki yazı
const DURUSLAR := [
	["tut", "Hattı tut", "Mevzide kal. Kayıp azdır; düşman yıpranır, ama hat kendiliğinden ilerlemez."],
	["taarruz", "Taarruz", "Bir sonraki durağa yürü. Kayıp ağırdır; ikmal ve moral yüksekse hat ilerler."],
	["oyala", "Oyala, çekil", "Toprak ver, orduyu koru. Hat geriler, kayıp en azdır."],
]
const IPUCU := [
	["Hattı okuyun", "Altın duraklar bizim, soluk duraklar düşmanın. Kırmızı bayrak cephenin durduğu yerdir; baskı onu iter. Üstteki çubuk iki tarafın kuvvetini tartar; kesikli ok ve alttaki cümle, bugünkü emirlerle ne olacağını söyler."],
	["Emir verin", "Her cepheye bir duruş seçin: tut, taarruz et ya da oyala. Her düğmenin altında o emrin sonucu ve kaybı yazar. İkmal önceliğini tek cepheye verebilirsiniz. Portreye tıklayınca kumandan değişir."],
	["İhtiyatı kaydırın", "Bir ordu kartını tutup soldaki cephelerden birine bırakın (ya da karta, sonra cepheye tıklayın). Yolda geçen aylara dikkat edin; sonra emirleri mühürleyin."],
]

var oyun: Object
var harita: Control
var harp_id := ""
var secili := ""
var secili_ordu := ""
var _bilgi: Dictionary = {}
var _ust: HBoxContainer
var _sol: VBoxContainer
var _orta: VBoxContainer
var _alt: HBoxContainer
var _not: Label
var _muhurle: Button
var _hat: HatCizimi
var _harita_kap: Control
var _kucuk: Control          ## seçili cephenin canlı haritası
var _mesgul := false
var _kapandi := false
## Kurmaya bırakılan harpler: anahtar -> o harpte oyuncuya bir kez sorulmuş harekâtlar. Harp bitince silinir.
static var _kurmayda: Dictionary = {}
var _huner: Dictionary = {}   # kişi -> {t, s, i}: taarruz, savunma, ikmal hüneri


# ------------------------------------------------------------------ küçük çizim ve sürükleme sınıfları
class HatCizimi extends Control:
	## Cephe durakları: solda payitaht tarafı, sağda düşman tarafı.
	const ARAZI := {"siper": "siper hattı", "kale": "kale", "ova": "açık ova", "dag": "dağ geçidi", "nehir": "nehir hattı", "col": "çöl", "sehir": "şehir", "kiyi": "kıyı"}
	var c: Dictionary = {}
	var konum := 0.0
	var kucuk := false
	var _z := 0.0

	func _init(cephe: Dictionary, mini := false) -> void:
		c = cephe
		kucuk = mini
		konum = hedef(cephe)
		custom_minimum_size = Vector2(0, 16 if mini else 162)
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		mouse_filter = Control.MOUSE_FILTER_IGNORE if mini else Control.MOUSE_FILTER_PASS

	static func hedef(cephe: Dictionary) -> float:
		var d: Array = cephe.get("duraklar", [])
		var son := -1
		for i in d.size():
			var v: Variant = d[i]
			var bizde: bool = bool((v as Dictionary).get("bizde", false)) if v is Dictionary else i < int(cephe.get("hat", 0))
			if bizde:
				son = i
		return clampf(son + 0.5 + clampf(float(cephe.get("baski", 0)), -100.0, 100.0) / 100.0 * 0.45, -0.45, d.size() - 0.55)

	func _process(delta: float) -> void:
		if not kucuk:
			_z += delta
			queue_redraw()

	func _get_tooltip(at: Vector2) -> String:
		var d: Array = c.get("duraklar", [])
		for i in d.size():
			if absf(_x(i, d.size()) - at.x) < 45.0 and d[i] is Dictionary:
				var s: Dictionary = d[i]
				return "%s\n%s\nArazi: %s" % [s.get("ad", ""), "Bizim elimizde" if s.get("bizde", false) else "Düşman elinde", str(ARAZI.get(str(s.get("arazi", "")), str(s.get("arazi", "—"))))]
		return ""

	func _x(i: float, n: int) -> float:
		var pay := 8.0 if kucuk else 74.0
		return pay + (size.x - 2.0 * pay) * (i + 0.5) / maxf(1.0, n) if kucuk else pay + (size.x - 2.0 * pay) * i / maxf(1.0, n - 1.0)

	func _draw() -> void:
		var d: Array = c.get("duraklar", [])
		if d.is_empty():
			return
		var n := d.size()
		var y := size.y * 0.5 if kucuk else size.y * 0.52
		var kod: String = str((c.get("dusman", {}) as Dictionary).get("kod", "")) if c.get("dusman") is Dictionary else ""
		var dus: Color = Tema.devlet_rengi(kod)
		var fx := _x(konum, n)
		var bas := 2.0 if kucuk else 24.0
		var son := size.x - bas
		var kal := 4.0 if kucuk else 12.0
		draw_line(Vector2(bas, y), Vector2(fx, y), Tema.PIRINC, kal)
		draw_line(Vector2(fx, y), Vector2(son, y), Color(dus, 0.85), kal)
		if not kucuk:
			draw_line(Vector2(bas, y), Vector2(son, y), Color(Tema.ZEMIN, 0.6), 2.0)
			# baskı okları: kim itiyor
			var b := float(c.get("baski", 0))
			if absf(b) > 4.0:
				var yon := signf(b)
				for k in 3:
					var f := fposmod(_z * 0.8 + k / 3.0, 1.0)
					var ox := fx - yon * (62.0 - 48.0 * f)
					var r := Color(Tema.PIRINC_ACIK if yon > 0 else Tema.KIRMIZI_ACIK, sin(f * PI) * clampf(absf(b) / 45.0, 0.35, 1.0))
					draw_polyline(PackedVector2Array([Vector2(ox - yon * 8, y - 28), Vector2(ox, y - 20), Vector2(ox - yon * 8, y - 12)]), r, 3.0, true)
		var yazi: Font = Tema.yazi("kalin")
		for i in n:
			var s: Dictionary = d[i] if d[i] is Dictionary else {"ad": str(d[i]), "bizde": i < int(c.get("hat", 0))}
			var p := Vector2(_x(i, n), y)
			var bizde: bool = bool(s.get("bizde", false))
			if kucuk:
				draw_circle(p, 4.0, Tema.PIRINC_ACIK if bizde else dus)
				continue
			var kale: bool = str(s.get("arazi", "")) == "kale" or (s.get("kale") is Dictionary and not (s.get("kale") as Dictionary).is_empty())
			var rr := 15.0 if kale else 11.0
			draw_circle(p, rr + 3.0, Tema.ZEMIN)
			if kale:
				var kare := Rect2(p - Vector2(rr, rr), Vector2(rr, rr) * 2.0)
				draw_rect(kare, Tema.PIRINC if bizde else dus)
				draw_rect(kare.grow(-5.0), Tema.ZEMIN)
			else:
				draw_circle(p, rr, Tema.PIRINC if bizde else dus)
				draw_circle(p, rr - 5.0, Tema.PIRINC_ACIK if bizde else dus.darkened(0.32))
			var renk: Color = Tema.ACIK if bizde else Tema.SOLUK
			# adlar bir üstte bir altta: uzun hatlarda çakışmasın
			var ty := y + 40.0 if i % 2 == 0 or n <= 5 else y + 60.0
			var ad: String = str(s.get("ad", ""))
			var gen := maxf(130.0, (size.x - 148.0) / maxf(1.0, n - 1.0) * (1.0 if n <= 5 else 1.9))
			draw_string(yazi, Vector2(p.x - gen / 2.0, ty), ad, HORIZONTAL_ALIGNMENT_CENTER, gen, 17, renk)
			for v: Variant in c.get("kusatmalar", []):
				if v is Dictionary and str((v as Dictionary).get("ad", "")) == ad:
					draw_arc(p, rr + 9.0 + sin(_z * 3.0) * 1.5, 0, TAU, 32, Tema.KIRMIZI_ACIK, 3.0, true)
					draw_string(yazi, Vector2(p.x - 80, y + 62 if ty < y + 50 else y + 80), "kuşatmada: %s ay" % str((v as Dictionary).get("kalan", "?")), HORIZONTAL_ALIGNMENT_CENTER, 160, 14, Tema.KIRMIZI_ACIK)
		if kucuk:
			draw_line(Vector2(fx, 0), Vector2(fx, size.y), Tema.KIRMIZI_ACIK, 3.0)
			return
		# harbin başladığı yer
		if c.has("baslangic"):
			var bx := _x(clampf(float(c["baslangic"]) + 0.5, -0.45, n - 0.55), n)
			draw_dashed_line(Vector2(bx, y - 40), Vector2(bx, y + 18), Color(Tema.ACIK, 0.45), 2.0, 5.0)
			if absf(bx - fx) > 70.0:
				draw_string(yazi, Vector2(bx - 70, y - 46), "harbin başı", HORIZONTAL_ALIGNMENT_CENTER, 140, 14, Color(Tema.ACIK, 0.6))
		# bu dönem ne olur: tahminin oku, gidilen durağa kavis çizer
		var th: Dictionary = c.get("tahmin", {}) if c.get("tahmin") is Dictionary else {}
		var ty_ := str(th.get("yon", ""))
		if ty_ == "ileri" or ty_ == "geri":
			var hx := _x(clampf(ceilf(konum) if ty_ == "ileri" else floorf(konum), 0.0, n - 1.0), n)
			var or_ := Tema.YESIL_ACIK if ty_ == "ileri" else Tema.KIRMIZI_ACIK
			var kv := PackedVector2Array()
			for k in 17:
				var u := k / 16.0
				kv.append(Vector2(lerpf(fx, hx, u), y - 20.0 - sin(u * PI) * 26.0))
			for k in range(0, 16, 2):
				draw_line(kv[k], kv[k + 1], or_, 4.0, true)
			draw_colored_polygon(PackedVector2Array([Vector2(hx - 9, y - 27), Vector2(hx + 9, y - 27), Vector2(hx, y - 14)]), or_)
		# cephe bayrağı
		var dal := sin(_z * 2.4) * 3.0
		draw_line(Vector2(fx, y + 16), Vector2(fx, y - 68), Tema.PIRINC_ACIK, 3.0)
		draw_colored_polygon(PackedVector2Array([Vector2(fx, y - 68), Vector2(fx + 40, y - 60 + dal), Vector2(fx, y - 44)]), Tema.KIRMIZI)
		draw_string(yazi, Vector2(24, 18), "◂ PAYİTAHT", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Tema.SOLUK)
		draw_string(yazi, Vector2(son - 220, 18), Tema.devlet_adi(kod).replace("i", "İ").replace("ı", "I").to_upper() + " ▸", HORIZONTAL_ALIGNMENT_RIGHT, 220, 14, dus.darkened(0.32))


## İki tarafın gücü karşı karşıya: ilk bakışta kim ağır basıyor.
class Denge extends Control:
	var biz := 0.0
	var dus := 0.0
	var ad := ""
	var renk := Color.WHITE

	func _init(p_biz: float, p_dus: float, p_ad: String, p_renk: Color) -> void:
		biz = p_biz
		dus = p_dus
		ad = p_ad
		renk = p_renk
		custom_minimum_size = Vector2(560, 36)
		size_flags_vertical = Control.SIZE_SHRINK_CENTER
		tooltip_text = "Cephedeki kuvvetler. Hat, ağır basan tarafın istediği yöne kayar; arazi, ikmal, moral ve mevsim de tartıya girer."

	func _draw() -> void:
		var f: Font = Tema.yazi("kalin")
		var o := clampf(biz / maxf(biz + dus, 1.0), 0.04, 0.96)
		var r := Rect2(118, 8, size.x - 262, 20)
		draw_string(f, Vector2(0, 25), "Biz  %d" % int(biz), HORIZONTAL_ALIGNMENT_RIGHT, 108, 20, Tema.PIRINC_ACIK)
		draw_string(f, Vector2(size.x - 134, 25), "%d  %s" % [int(dus), ad], HORIZONTAL_ALIGNMENT_LEFT, 134, 20 if ad.length() < 9 else 17, renk.darkened(0.32))
		draw_rect(r.grow(2.0), Tema.ZEMIN)
		draw_rect(Rect2(r.position, Vector2(r.size.x * o, r.size.y)), Tema.PIRINC)
		draw_rect(Rect2(r.position + Vector2(r.size.x * o, 0), Vector2(r.size.x * (1.0 - o), r.size.y)), renk)
		draw_line(Vector2(r.get_center().x, 3), Vector2(r.get_center().x, 33), Color(Tema.ACIK, 0.55), 1.5)
		var x := r.position.x + r.size.x * o
		draw_colored_polygon(PackedVector2Array([Vector2(x - 7, 1), Vector2(x + 7, 1), Vector2(x, 10)]), Tema.KIRMIZI_ACIK)


class OrduKarti extends PanelContainer:
	signal tiklandi(id: String)
	var id := ""
	var ad := ""

	func _get_drag_data(_at: Vector2) -> Variant:
		if id == "":
			return null
		var p := Tema.panel("ince", 10)
		p.add_child(Tema.etiket("⚑ " + ad, 18, Tema.PIRINC_ACIK, "kalin"))
		set_drag_preview(p)
		return {"ordu": id}

	## Kartın üstüne bırakılan ordu, kartın durduğu cepheye gider.
	func _alici() -> Birakma:
		var n: Node = get_parent()
		while n != null and not n is Birakma:
			n = n.get_parent()
		return n as Birakma

	func _can_drop_data(_at: Vector2, v: Variant) -> bool:
		return v is Dictionary and (v as Dictionary).has("ordu") and _alici() != null

	func _drop_data(_at: Vector2, v: Variant) -> void:
		var a := _alici()
		if a != null:
			a.ordu_geldi.emit(str((v as Dictionary)["ordu"]), a.cephe)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseButton and not (e as InputEventMouseButton).pressed and (e as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			tiklandi.emit(id)


class Birakma extends PanelContainer:
	signal ordu_geldi(ordu: String, cephe: String)
	signal tiklandi(cephe: String)
	var cephe := ""

	func _can_drop_data(_at: Vector2, v: Variant) -> bool:
		return v is Dictionary and (v as Dictionary).has("ordu")

	func _drop_data(_at: Vector2, v: Variant) -> void:
		ordu_geldi.emit(str((v as Dictionary)["ordu"]), cephe)

	func _gui_input(e: InputEvent) -> void:
		if e is InputEventMouseButton and (e as InputEventMouseButton).pressed and (e as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			tiklandi.emit(cephe)


# ------------------------------------------------------------------ kuruluş
func kur(p_oyun: Object, p_harita: Control = null) -> void:
	oyun = p_oyun
	harita = p_harita
	theme = Tema.tema()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var perde := ColorRect.new()
	perde.color = Tema.PERDE
	perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(perde)
	var cer := Tema.panel("mesin", 26)
	cer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 26)
	add_child(cer)
	var ana := Tema.dikey(12)
	cer.add_child(ana)
	_ust = Tema.yatay(22)
	ana.add_child(_ust)
	ana.add_child(Tema.ayrac())
	var govde := Tema.yatay(18)
	govde.size_flags_vertical = Control.SIZE_EXPAND_FILL
	ana.add_child(govde)
	_sol = Tema.dikey(8)
	var sk := Tema.dikey(10)
	sk.custom_minimum_size.x = 330
	govde.add_child(sk)
	var ks := Tema.kaydirma(_sol)
	ks.size_flags_vertical = Control.SIZE_EXPAND_FILL
	ks.size_flags_stretch_ratio = 1.0
	sk.add_child(ks)
	var mp := Tema.panel("ince", 3)
	mp.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sk.add_child(mp)
	_harita_kap = mp
	_kucuk = Harita.new()
	_kucuk.set("etkilesim", false)
	_kucuk.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mp.add_child(_kucuk)
	_kucuk.call("kur", oyun)
	_kucuk.resized.connect(func() -> void: _kucuk.call_deferred("cepheyi_goster", secili, 0.0))
	_orta = Tema.dikey(10)
	govde.add_child(Tema.kaydirma(_orta))
	ana.add_child(Tema.ayrac())
	_alt = Tema.yatay(12)
	_alt.custom_minimum_size.y = 118
	ana.add_child(_alt)
	var suren: Array = oyun.harp.suren()
	if suren.is_empty():
		_kapat.call_deferred()
		return
	harp_id = str(suren[0])
	if oyun.harp.has_method("hazir"):   # sırası gelen harp önce
		var hz: Array = oyun.harp.hazir()
		if not hz.is_empty():
			harp_id = str(hz[0])
	_tazele()
	Tema.belir(self, 0.3)
	if not _ipucu_goruldu("harp"):
		_ipucu.call_deferred(0)
	elif _kurmayda.has(_anahtar()):
		_kurmay_dene.call_deferred()


func _kapat() -> void:
	if _kapandi:
		return
	_kapandi = true
	kapandi.emit()


# ------------------------------------------------------------------ kurmay
func _anahtar() -> String:
	return "%d:%s" % [oyun.get_instance_id(), harp_id]


func _oneri(cephe: String) -> String:
	return str(oyun.harp.akilli_durus(cephe)) if cephe != "" and oyun.harp.has_method("akilli_durus") else ""


## Bütün açık cephelere kurmayın duruşunu verir ve turu oynatır.
func _kurmaya_birak() -> void:
	if _mesgul:
		return
	for c: Variant in _cepheler():
		var d := _oneri(str(c))
		if d != "" and not bool(_cephe(str(c)).get("bitti", false)):
			oyun.harp.emir(str(c), d)
	_tur_oyna()


func _kurmay_ayarla(acik: bool) -> void:
	if acik:
		_kurmayda[_anahtar()] = []
		_soyle("Sonraki safhaları kurmay yürütür; harekâtları size sorar.")
	else:
		_kurmayda.erase(_anahtar())
		_soyle("Komuta yine sizde.")


## Kurmayın sorduğu harekât cevaplandıysa tura devam eder; oyuncunun kendi açtığı kartta bekler.
func _kurmay_surdur(harekat: String) -> void:
	if (_kurmayda.get(_anahtar(), []) as Array).has(harekat):
		_kurmay_dene()


## Harp kurmaydaysa turu kendiliğinden oynatır; sorulmamış bir harekât varsa önce oyuncuya sorar.
func _kurmay_dene() -> void:
	if _mesgul or _kapandi or not _kurmayda.has(_anahtar()):
		return
	var sorulan: Array = _kurmayda[_anahtar()]
	for c: Variant in _cepheler():
		for h: Variant in _cephe(str(c)).get("harekatlar", []):
			var hid := str((h as Dictionary).get("id", "")) if h is Dictionary else str(h)
			if hid != "" and not sorulan.has(hid):
				sorulan.append(hid)
				secili = str(c)
				_tazele()
				_soyle("Kurmay bu harekâtı size soruyor.")
				_harekat_ac(hid)
				return
	_kurmaya_birak()


func _cepheler() -> Array:
	return _bilgi.get("cepheler", [])


func _tazele() -> void:
	_bilgi = oyun.harp.bilgi(harp_id)
	var liste := _cepheler()
	if not liste.has(secili):
		secili = str(liste[0]) if not liste.is_empty() else ""
		for c: Variant in liste:
			if not bool(_cephe(str(c)).get("bitti", false)):
				secili = str(c)
				break
	_harita_kap.size_flags_stretch_ratio = 1.35 if liste.size() <= 2 else 0.72
	_kucuk.call("guncelle")
	_ust_ciz()
	_sol_ciz()
	_orta_ciz()
	_alt_ciz()


func _cephe(id: String) -> Dictionary:
	var v: Variant = oyun.harp.cephe(id)
	return v if v is Dictionary else {}


static func binlik(v: Variant) -> String:
	var s := str(absi(int(v)))
	var r := ""
	while s.length() > 3:
		r = "." + s.right(3) + r
		s = s.left(s.length() - 3)
	return s + r


# ------------------------------------------------------------------ üst şerit
func _ust_ciz() -> void:
	Tema.temizle(_ust)
	_ust.add_child(Tema.baslik(str(_bilgi.get("ad", "Harp")), 32))
	var suren: Array = oyun.harp.suren()
	if suren.size() > 1:
		for h: Variant in suren:
			var hid := str(h)
			if hid == harp_id:
				continue
			var b := Tema.dugme("▸ " + str((oyun.harp.bilgi(hid) as Dictionary).get("ad", hid)), "sade", 16)
			b.pressed.connect(func() -> void:
				harp_id = hid
				secili = ""
				_tazele())
			_ust.add_child(b)
	_ust.add_child(Tema.esnek())
	_ust.add_child(_ust_sayi("Tur", "%d / %d" % [maxi(1, int(_bilgi.get("tur", 1))), int(_bilgi.get("azami_tur", 0))], Tema.ACIK, "Harp en geç bu turda masaya gelir."))
	var skor := int(_bilgi.get("skor", 0))
	_ust.add_child(_ust_sayi("Harbin gidişi", "%+d" % skor, Tema.fark_rengi(skor), "Barış masasındaki kozunuz buradan gelir: cephe hattı ve kayıplar."))
	_ust.add_child(_ust_sayi("Bizim kayıp", binlik(_bilgi.get("kayip_biz", 0)), Tema.KIRMIZI_ACIK, "Şehit, yaralı, esir ve hastalıktan ölenler."))
	_ust.add_child(_ust_sayi("Düşman kaybı", binlik(_bilgi.get("kayip_dusman", 0)), Tema.SOLUK, str(_bilgi.get("dusman_ad", ""))))
	var s := Tema.dugme("?", "sade", 20)
	s.tooltip_text = "Üç adımda harp masası"
	s.pressed.connect(_ipucu.bind(0))
	_ust.add_child(s)


func _ust_sayi(ad: String, deger: String, renk: Color, ip: String) -> Control:
	var v := Tema.dikey(0)
	v.tooltip_text = ip
	v.mouse_filter = Control.MOUSE_FILTER_PASS
	var a := Tema.etiket(ad, 14, Tema.SOLUK)
	var d := Tema.etiket(deger, 21, renk, "kalin")
	a.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	d.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	v.add_child(a)
	v.add_child(d)
	return v


# ------------------------------------------------------------------ sol: cepheler
func _sol_ciz() -> void:
	Tema.temizle(_sol)
	_sol.add_child(Tema.etiket("CEPHELER", 14, Tema.SOLUK, "kalin"))
	for v: Variant in _cepheler():
		var id := str(v)
		var c := _cephe(id)
		var k := Birakma.new()
		k.cephe = id
		var on: bool = id == secili
		k.add_theme_stylebox_override("panel", Tema.duz(Tema.CEVIZ_ACIK if on else Color(Tema.CEVIZ, 0.9), Tema.PIRINC_ACIK if on else Tema.PIRINC_KOYU, 3, 7, 2 if on else 1))
		k.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		k.ordu_geldi.connect(_kaydir)
		k.tiklandi.connect(_cephe_tik)
		var kol := Tema.dikey(2)
		kol.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ust := Tema.yatay(6)
		ust.mouse_filter = Control.MOUSE_FILTER_IGNORE
		ust.add_child(Tema.etiket(str(c.get("ad", id)), 19, Tema.ACIK, "kalin", true))
		if not (c.get("harekatlar", []) as Array).is_empty():
			ust.add_child(Tema.etiket("✦ harekât", 14, Tema.PIRINC_ACIK, "kalin"))
		kol.add_child(ust)
		kol.add_child(HatCizimi.new(c, true))
		var t: Dictionary = c.get("tahmin", {}) if c.get("tahmin") is Dictionary else {}
		var yon := str(t.get("yon", "tutunma"))
		var alt := Tema.yatay(6)
		alt.mouse_filter = Control.MOUSE_FILTER_IGNORE
		if bool(c.get("bitti", false)):
			alt.add_child(Tema.etiket("Cephe kapandı", 15, Tema.SOLUK, "italik"))
		else:
			alt.add_child(Tema.etiket(_durus_ad(str(c.get("durus", "tut"))), 15, Tema.SOLUK))
			alt.add_child(Tema.esnek())
			alt.add_child(Tema.etiket(_yon_ad(yon), 15, _yon_renk(yon), "kalin"))
		kol.add_child(alt)
		k.add_child(kol)
		_sol.add_child(k)
	var hz: Array = _bilgi.get("hazirlik", []) if _bilgi.get("hazirlik") is Array else []
	if not hz.is_empty():
		var hp := Tema.panel("ince", 12)
		var hv := Tema.dikey(3)
		hv.add_child(Tema.etiket("BU HARBE BÖYLE GİRDİK", 14, Tema.SOLUK, "kalin"))
		for n: Variant in hz:
			var nd: Dictionary = n if n is Dictionary else {"iz": str((n as Array)[-1]) if n is Array and not (n as Array).is_empty() else str(n)}
			var sebep := str(nd.get("metin", nd.get("iz", nd.get("ad", ""))))
			if sebep != "":
				hv.add_child(Tema.etiket("◂ " + sebep, 16, Tema.PIRINC_ACIK, "govde", true))
		hp.add_child(hv)
		_sol.add_child(hp)


func _durus_ad(d: String) -> String:
	for x: Array in DURUSLAR:
		if x[0] == d:
			return str(x[1])
	return d


func _yon_ad(y: String) -> String:
	return "▲ ilerliyor" if y == "ileri" else ("▼ geriliyor" if y == "geri" else "■ tutunuyor")


func _yon_renk(y: String) -> Color:
	return Tema.YESIL_ACIK if y == "ileri" else (Tema.KIRMIZI_ACIK if y == "geri" else Tema.PIRINC_ACIK)


func _cephe_tik(id: String) -> void:
	if _mesgul:
		return
	if secili_ordu != "":
		_kaydir(secili_ordu, id)
		return
	secili = id
	_sol_ciz.call_deferred()
	_orta_ciz.call_deferred()
	_kucuk.call("cepheyi_goster", id, 0.7)


# ------------------------------------------------------------------ orta: seçili cephe
func _orta_ciz() -> void:
	Tema.temizle(_orta)
	if secili == "":
		_orta.add_child(Tema.etiket("Açık cephe yok.", 20, Tema.SOLUK))
		return
	var c := _cephe(secili)
	var bitti: bool = bool(c.get("bitti", false))
	var ust := Tema.yatay(12)
	ust.add_child(Tema.baslik(str(c.get("ad", secili)), 26))
	if bool(c.get("kis", false)):
		ust.add_child(Tema.etiket("❄ Kış: taarruz pahalı, ikmal zor", 16, Tema.MAVI_ACIK, "kalin"))
	ust.add_child(Tema.esnek())
	var kb: Dictionary = c.get("bizim", {}) if c.get("bizim") is Dictionary else {}
	var kd: Dictionary = c.get("dusman", {}) if c.get("dusman") is Dictionary else {}
	ust.add_child(Denge.new(float(kb.get("guc", 0)), float(kd.get("guc", 0)), str(kd.get("ad", Tema.devlet_adi(str(kd.get("kod", ""))))), Tema.devlet_rengi(str(kd.get("kod", "")))))
	_orta.add_child(ust)

	var hatp := Tema.panel("ince", 6)
	_hat = HatCizimi.new(c)
	hatp.add_child(_hat)
	_orta.add_child(hatp)

	# tahmin
	var t: Dictionary = c.get("tahmin", {}) if c.get("tahmin") is Dictionary else {"metin": str(c.get("tahmin", ""))}
	var yon := str(t.get("yon", "tutunma"))
	var th := Tema.yatay(14)
	th.add_child(Tema.etiket(_yon_ad(yon), 20, _yon_renk(yon), "kalin"))
	th.add_child(Tema.etiket(str(t.get("metin", "")), 20, Tema.ACIK, "italik", true))
	if t.has("kayip_biz"):
		var ky := Tema.etiket("beklenen kayıp: %s · onların: %s" % [binlik(t.get("kayip_biz", 0)), binlik(t.get("kayip_dusman", 0))], 15, Tema.SOLUK)
		th.add_child(ky)
	_orta.add_child(th)

	# duruş ve ikmal
	var emir := Tema.yatay(10)
	var durus := str(c.get("durus", "tut"))
	var oneri := "" if bitti else _oneri(secili)
	for x: Array in DURUSLAR:
		var kod := str(x[0])
		var b := Tema.dugme("", "muhur" if kod == durus else "pirinc", 19)
		b.custom_minimum_size = Vector2(236, 70)
		var bi := Tema.dikey(0)
		bi.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 2)
		bi.alignment = BoxContainer.ALIGNMENT_CENTER
		bi.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ba := Tema.etiket(("● " if kod == durus else "") + str(x[1]), 19, MUHUR_YAZI if kod == durus else Tema.ACIK, "kalin")
		ba.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		bi.add_child(ba)
		b.add_child(bi)
		b.tooltip_text = str(x[2])
		if not bitti and oyun.harp.has_method("tahmin"):
			var on_t: Variant = oyun.harp.call("tahmin", secili, kod)
			if on_t is Dictionary:
				var oy := str((on_t as Dictionary).get("yon", "tutunma"))
				var bs := Tema.etiket("%s · kayıp %s" % [_yon_ad(oy), binlik((on_t as Dictionary).get("kayip_biz", 0))], 15, MUHUR_YAZI if kod == durus else _yon_renk(oy))
				bs.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				bi.add_child(bs)
				b.tooltip_text += "\n\nTahmin: %s\nKayıp: biz %s, onlar %s" % [str((on_t as Dictionary).get("metin", "")), binlik((on_t as Dictionary).get("kayip_biz", 0)), binlik((on_t as Dictionary).get("kayip_dusman", 0))]
		if kod == oneri:
			b.tooltip_text += "\n\nKurmayın tavsiyesi budur."
			var rz := Tema.etiket("✦ kurmayın tavsiyesi", 13, MUHUR_YAZI if kod == durus else Tema.PIRINC_ACIK, "italik")
			rz.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			bi.add_child(rz)
			bi.move_child(rz, 0)
		b.disabled = bitti
		b.pressed.connect(func() -> void:
			oyun.harp.emir(secili, kod)
			_kucuk.call("guncelle")
			_sol_ciz()
			_orta_ciz())
		emir.add_child(b)
	emir.add_child(Tema.esnek())
	var on: Variant = c.get("oncelik", false)
	var oncelikli: bool = (on is bool and on) or (on is String and str(on) == secili) or ((on is int or on is float) and float(on) > 0.0)
	var ik := Tema.dugme("✓ İkmal önceliği burada" if oncelikli else "İkmal önceliği ver", "pirinc", 17)
	ik.tooltip_text = "Yalnız bir cephe önceliklidir: orada ikmal artar, ötekilerde biraz düşer."
	ik.disabled = bitti or oncelikli
	ik.pressed.connect(func() -> void:
		oyun.harp.ikmal_onceligi(secili)
		_tazele())
	emir.add_child(ik)
	_orta.add_child(emir)

	# iki taraf
	var iki := Tema.yatay(14)
	iki.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var biz: Dictionary = c.get("bizim", {}) if c.get("bizim") is Dictionary else {}
	var dus: Dictionary = c.get("dusman", {}) if c.get("dusman") is Dictionary else {}
	var bk := Birakma.new()
	bk.cephe = secili
	bk.add_theme_stylebox_override("panel", Tema.panel_stili("ince", 12))
	bk.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bk.size_flags_stretch_ratio = 2.75
	bk.ordu_geldi.connect(_kaydir)
	bk.tiklandi.connect(_cephe_tik)
	var bv := Tema.dikey(8)
	bv.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var bb := Tema.yatay(8)
	bb.add_child(Tema.etiket("Bizim kuvvet  %d" % int(biz.get("guc", 0)), 19, Tema.PIRINC_ACIK, "kalin"))
	bb.add_child(Tema.esnek())
	bb.add_child(Tema.etiket("moral %d · ikmal %d" % [int(biz.get("moral", 0)), int(biz.get("ikmal", 0))], 16, Tema.SOLUK))
	bv.add_child(bb)
	var akan := HFlowContainer.new()
	akan.add_theme_constant_override("h_separation", 10)
	akan.add_theme_constant_override("v_separation", 10)
	akan.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var ordular: Array = biz.get("ordular", [])
	for o: Variant in ordular:
		if o is Dictionary:
			akan.add_child(_ordu_karti(o))
	if ordular.is_empty():
		akan.add_child(Tema.etiket("Bu cephede ordu yok. İhtiyattan bir ordu bırakın.", 17, Tema.KIRMIZI_ACIK, "italik"))
	bv.add_child(akan)
	bk.add_child(bv)
	iki.add_child(bk)

	var sag := Tema.dikey(10)
	sag.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var dp := Tema.panel("ince", 12)
	var dv := Tema.dikey(8)
	dv.add_child(Tema.etiket("%s  %d" % [str(dus.get("ad", Tema.devlet_adi(str(dus.get("kod", ""))))), int(dus.get("guc", 0))], 19, Tema.devlet_rengi(str(dus.get("kod", ""))).darkened(0.32), "kalin", true))
	var taar: bool = str(dus.get("niyet", "S")) == "T"
	dv.add_child(Tema.etiket("⚔ Taarruza hazırlanıyor" if taar else "Mevzide bekliyor", 16, Tema.KIRMIZI_ACIK if taar else Tema.SOLUK, "italik", true))
	dp.add_child(dv)
	sag.add_child(dp)
	for h: Variant in c.get("harekatlar", []):
		sag.add_child(_harekat_karti(str(h) if not (h is Dictionary) else str((h as Dictionary).get("id", ""))))
	iki.add_child(sag)
	_orta.add_child(iki)


func _ordu_karti(o: Dictionary) -> Control:
	var id := str(o.get("id", ""))
	var k := OrduKarti.new()
	k.id = id
	k.ad = str(o.get("ad", id))
	var on: bool = id == secili_ordu
	k.add_theme_stylebox_override("panel", Tema.duz(Tema.CEVIZ_ACIK, Tema.KIRMIZI_ACIK if on else Tema.PIRINC_KOYU, 3, 8, 2))
	k.custom_minimum_size = Vector2(252, 100)
	k.mouse_default_cursor_shape = Control.CURSOR_DRAG
	k.tooltip_text = "Sürükleyip bir cepheye bırakın; ya da tıklayın, sonra cepheye tıklayın."
	k.tiklandi.connect(_ordu_tik)
	var h := Tema.yatay(10)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var kk := str(o.get("kumandan", "")) if o.get("kumandan") != null else ""
	var ki := _kisi(kk)
	var pb := Button.new()
	pb.flat = true
	pb.custom_minimum_size = Vector2(66, 84)
	pb.tooltip_text = "Kumandan: %s\nDeğiştirmek için tıklayın." % str(ki.get("ad", o.get("kumandan_ad", "yok")))
	pb.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	var por := Tema.portre(_gorsel(ki), str(ki.get("ad", o.get("kumandan_ad", "") if str(o.get("kumandan_ad", "")) != "" else "?")), Vector2(66, 84))
	por.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pb.add_child(por)
	pb.pressed.connect(_kumandan_sec.bind(id, k.ad, kk))
	h.add_child(pb)
	var v := Tema.dikey(3)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_child(Tema.etiket(k.ad, 17, Tema.ACIK, "kalin", true))
	var kl := Tema.etiket(str(ki.get("ad", "Kumandansız")), 14, Tema.SOLUK, "italik")
	kl.clip_text = true
	kl.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	v.add_child(kl)
	if ki.is_empty() and str(o.get("kumandan_ad", "")) != "":
		kl.text = str(o["kumandan_ad"])
	v.add_child(_olcu("Güç", float(o.get("guc", 0)), float(o.get("ust", 100)), Tema.PIRINC))
	v.add_child(_olcu("Moral", float(o.get("moral", 0)), 100.0, Tema.YESIL_ACIK))
	v.add_child(_olcu("İkmal", float(o.get("ikmal", 0)), 100.0, Tema.MAVI_ACIK))
	var yol := int(o.get("yol_ay", 0))
	if yol > 0 or bool(o.get("yolda", false)):
		v.add_child(Tema.etiket(("➜ yolda, %d ay sonra varır" % yol) if yol > 0 else "➜ yolda, bu tur varır", 14, Tema.PIRINC_ACIK, "kalin"))
	h.add_child(v)
	k.add_child(h)
	return k


func _olcu(ad: String, d: float, azami: float, renk: Color) -> Control:
	var h := Tema.yatay(6)
	h.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var l := Tema.etiket(ad, 14, Tema.SOLUK)
	l.custom_minimum_size.x = 40
	h.add_child(l)
	h.add_child(Tema.cubuk(d, maxf(azami, 1.0), Tema.KIRMIZI_ACIK if d < azami * 0.3 else renk, 7))
	var s := Tema.etiket(str(int(d)), 14, Tema.ACIK)
	s.custom_minimum_size.x = 24
	s.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	h.add_child(s)
	return h


func _kisi(id: String) -> Dictionary:
	var t: Dictionary = (oyun.veri as Dictionary).get("kisiler", {})
	return t[id] if id != "" and t.get(id) is Dictionary else {}


func _gorsel(k: Dictionary) -> String:
	var g := str(k.get("gorsel", "")) if k.get("gorsel") != null else ""
	if g != "" and not g.begins_with("res://"):
		for kok: String in ["res://oyun/gorsel/portre/", "res://oyun/gorsel/", "res://oyun/gorsel/olay/"]:
			if FileAccess.file_exists(kok + g) or ResourceLoader.exists(kok + g):
				return kok + g
	return g


# ------------------------------------------------------------------ alt: ihtiyat ve mühür
func _alt_ciz() -> void:
	Tema.temizle(_alt)
	var sol := Tema.dikey(4)
	sol.custom_minimum_size.x = 150
	sol.add_child(Tema.etiket("İHTİYAT", 14, Tema.SOLUK, "kalin"))
	sol.add_child(Tema.etiket("Kartı cepheye sürükleyin", 15, Tema.SOLUK, "italik", true))
	_alt.add_child(sol)
	var sira := Tema.yatay(10)
	var liste: Array = _bilgi.get("ihtiyat", [])
	for o: Variant in liste:
		if o is Dictionary:
			sira.add_child(_ordu_karti(o))
	if liste.is_empty():
		sira.add_child(Tema.etiket("İhtiyatta ordu kalmadı; bir cepheden ötekine kaydırabilirsiniz.", 17, Tema.SOLUK, "italik"))
	var kay := ScrollContainer.new()
	kay.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	kay.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	kay.add_child(sira)
	_alt.add_child(kay)
	var sag := Tema.dikey(6)
	sag.custom_minimum_size.x = 490
	_not = Tema.etiket("", 15, Tema.PIRINC_ACIK, "italik", true)
	_not.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sag.add_child(_not)
	_muhurle = Tema.dugme("Emirleri mühürle ▸", "muhur", 23)
	_muhurle.custom_minimum_size = Vector2(280, 56)
	_muhurle.tooltip_text = "Emirler gider, harbin bir safhası oynanır."
	_muhurle.pressed.connect(_tur_oyna)
	var ds := Tema.yatay(10)
	var km := Tema.dugme("Kurmaya bırak ▸", "pirinc", 19)
	km.custom_minimum_size = Vector2(200, 56)
	km.tooltip_text = "Kurmay her cepheye kendi tavsiye ettiği duruşu verir ve safha oynanır."
	km.pressed.connect(_kurmaya_birak)
	ds.add_child(km)
	ds.add_child(_muhurle)
	sag.add_child(ds)
	var ck := CheckBox.new()
	ck.text = "Harbi sonuna kadar kurmaya bırak"
	ck.tooltip_text = "Sonraki safhalar kendiliğinden oynanır. Harekât kararları yine size sorulur."
	ck.add_theme_font_size_override("font_size", 15)
	ck.add_theme_icon_override("unchecked", _kutu_resmi(false))
	ck.add_theme_icon_override("checked", _kutu_resmi(true))
	for rk: String in ["font_color", "font_pressed_color", "font_hover_color", "font_hover_pressed_color", "font_focus_color"]:
		ck.add_theme_color_override(rk, Tema.ACIK)
	ck.set_pressed_no_signal(_kurmayda.has(_anahtar()))
	ck.toggled.connect(_kurmay_ayarla)
	sag.add_child(ck)
	_alt.add_child(sag)


static func _kutu_resmi(dolu: bool) -> ImageTexture:
	var g := Image.create_empty(18, 18, false, Image.FORMAT_RGBA8)
	g.fill(Tema.PIRINC_ACIK)
	g.fill_rect(Rect2i(2, 2, 14, 14), Color.TRANSPARENT)
	if dolu:
		g.fill_rect(Rect2i(5, 5, 8, 8), Tema.PIRINC_ACIK)
	return ImageTexture.create_from_image(g)


func _ordu_tik(id: String) -> void:
	if _mesgul:
		return
	secili_ordu = "" if secili_ordu == id else id
	_orta_ciz.call_deferred()
	_alt_ciz.call_deferred()
	if secili_ordu != "":
		_soyle.call_deferred("Şimdi gideceği cepheye tıklayın.")


func _kaydir(ordu: String, cephe: String) -> void:
	if _mesgul or cephe == "":
		return
	secili_ordu = ""
	var burada := false
	var biz: Variant = _cephe(cephe).get("bizim")
	if biz is Dictionary:
		for o: Variant in (biz as Dictionary).get("ordular", []):
			burada = burada or (o is Dictionary and str((o as Dictionary).get("id", "")) == ordu)
	secili = cephe
	var mesaj := "Bu ordu zaten o cephede."
	if not burada:
		var ay := int(oyun.harp.ordu_kaydir(ordu, cephe))
		mesaj = "Bu ordu oraya gönderilemez." if ay < 0 else ("Ordu bu tur cephede olur." if ay == 0 else "Ordu yola çıktı: %d ay sonra varır." % ay)
	_sonra_tazele.call_deferred(mesaj)


func _sonra_tazele(mesaj: String) -> void:
	_tazele()
	_soyle(mesaj)


func _soyle(m: String) -> void:
	if is_instance_valid(_not):
		_not.text = m
		Tema.belir(_not, 0.25)


# ------------------------------------------------------------------ açılır pencereler
## Ortada kâğıt pencere; döndürdüğü VBox'a içerik eklenir. meta "perde": kapatılacak düğüm.
func _pencere(gen: float, tur := "rapor") -> VBoxContainer:
	var p := ColorRect.new()
	p.color = Tema.PERDE
	p.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(p)
	var o := CenterContainer.new()
	o.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	p.add_child(o)
	var b := Tema.belge(tur, 36)
	b.custom_minimum_size.x = gen
	o.add_child(b)
	var v := Tema.dikey(12)
	b.add_child(v)
	v.set_meta("perde", p)
	Tema.belir(p, 0.22)
	return v


func _pencere_kapat(v: Node) -> void:
	Tema.kaybol(v.get_meta("perde"), 0.18, true)


func _kumandan_sec(ordu: String, ordu_ad: String, simdiki: String) -> void:
	if _mesgul:
		return
	var v := _pencere(760, "irade")
	v.add_child(Tema.baslik("%s kumandanlığı" % ordu_ad, 26, Tema.MUREKKEP))
	v.add_child(Tema.zengin("Kumandan değişince ordu birkaç hafta duraksar; iyi kumandan aylarca kazandırır.", 17, Tema.MUREKKEP_SOLUK))
	var g := GridContainer.new()
	g.columns = 2
	g.add_theme_constant_override("h_separation", 10)
	g.add_theme_constant_override("v_separation", 8)
	var adaylar := _adaylar(simdiki)
	for a: Variant in adaylar:
		var kid := str(a)
		var ki := _kisi(kid)
		var b := Tema.dugme("", "kagit", 17)
		b.custom_minimum_size = Vector2(336, 84)
		b.tooltip_text = str(ki.get("savunur", ""))
		var h := Tema.yatay(10)
		h.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 6)
		h.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var por := Tema.portre(_gorsel(ki), str(ki.get("ad", "?")), Vector2(56, 70))
		por.mouse_filter = Control.MOUSE_FILTER_IGNORE
		h.add_child(por)
		var yz := Tema.dikey(2)
		yz.mouse_filter = Control.MOUSE_FILTER_IGNORE
		yz.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var l1 := Tema.etiket(str(ki.get("ad", kid)), 17, Tema.MUREKKEP, "kalin")
		var l2 := Tema.etiket(str(ki.get("unvan", "")), 14, Tema.MUREKKEP_SOLUK)
		for l: Label in [l1, l2]:
			l.clip_text = true
			l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			yz.add_child(l)
		var hu: Dictionary = _huner.get(kid, {})
		if hu.has("t"):
			yz.add_child(Tema.etiket("taarruz %+d · savunma %+d · ikmal %+d" % [int(hu.get("t", 0)), int(hu.get("s", 0)), int(hu.get("i", 0))], 15, Tema.KIRMIZI, "kalin"))
		else: yz.add_child(Tema.etiket("Tutumu: %d%s" % [int(oyun.durum.deger("kisi.%s.tutum" % kid)), "  · şimdiki kumandan" if kid == simdiki else ""], 14, Tema.MUREKKEP_SOLUK))
		h.add_child(yz)
		b.add_child(h)
		b.disabled = kid == simdiki
		b.pressed.connect(func() -> void:
			oyun.harp.kumandan(ordu, kid)
			_pencere_kapat(v)
			_sonra_tazele("%s kumandayı aldı." % str(ki.get("ad", kid))))
		g.add_child(b)
	var kay := Tema.kaydirma(g)
	kay.custom_minimum_size.y = minf(430.0, ceilf(adaylar.size() / 2.0) * 92.0)
	v.add_child(kay)
	if adaylar.is_empty():
		v.add_child(Tema.etiket("Boşta kumandan yok.", 18, Tema.MUREKKEP_SOLUK))
	kay.visible = not adaylar.is_empty()
	var kap := Tema.dugme("Vazgeç", "kagit")
	kap.pressed.connect(_pencere_kapat.bind(v))
	v.add_child(kap)


func _adaylar(simdiki: String) -> Array:
	for ad: String in ["kumandan_adaylari", "kumandanlar"]:
		if oyun.harp.has_method(ad):
			var r: Variant = oyun.harp.call(ad)
			if r is Array:
				var l: Array = []
				for x: Variant in r:
					if x is Dictionary:
						_huner[str((x as Dictionary).get("id", ""))] = x
					l.append(str((x as Dictionary).get("id", "")) if x is Dictionary else str(x))
				return l
	var out: Array = []
	var yil := int(oyun.durum.deger("yil"))
	var t: Dictionary = (oyun.veri as Dictionary).get("kisiler", {})
	for id: Variant in t:
		var k: Dictionary = t[id] if t[id] is Dictionary else {}
		var don: Array = k.get("donem", [1873, 1919]) if k.get("donem") is Array else [1873, 1919]
		var u := (str(k.get("unvan", "")) + " " + str(k.get("savunur", "")) + " " + str(k.get("rol", ""))).to_lower()
		var asker := false
		for s: String in ["kumandan", "komutan", "serasker", "müşir", "ferik", "harbiye", "ordu", "general", "mareşal", "miralay", "kolordu", "tümen"]:
			asker = asker or s in u
		var d := str(oyun.durum.deger("kisi.%s" % str(id)))
		if (asker and yil >= int(don[0]) and yil <= int(don[1]) and not d in ["oldu", "surgun"]) or str(id) == simdiki:
			out.append(str(id))
		if out.size() >= 14:
			break
	return out


# ------------------------------------------------------------------ harekât kartı
func _olay(id: String) -> Dictionary:
	if oyun.akis.has_method("olay"):
		var r: Variant = oyun.akis.call("olay", id)
		if r is Dictionary and not (r as Dictionary).is_empty():
			return r
	for o: Variant in (oyun.veri as Dictionary).get("olaylar", []):
		if o is Dictionary and str((o as Dictionary).get("id", "")) == id:
			return o
	return {}


func _harekat_karti(id: String) -> Control:
	var o := _olay(id)
	var b := Tema.dugme("✦  Harekât: %s" % str(o.get("baslik", id)), "kagit", 18)
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.custom_minimum_size.y = 62
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.tooltip_text = "Kurmayın önerdiği harekât. Karar bu turu, belki bütün harbi değiştirir."
	b.pressed.connect(_harekat_ac.bind(id))
	Tema.nabiz(b, 0.8, 1.0)
	return b


func _harekat_ac(id: String) -> void:
	if _mesgul:
		return
	var o := _olay(id)
	var v := _pencere(900, "telgraf")
	v.add_child(Tema.baslik(str(o.get("baslik", id)), 28, Tema.MUREKKEP, true))
	var ic := Tema.dikey(9)
	for m: Variant in o.get("metin", []):
		var s := str(oyun.durum.metin(m)) if m is Dictionary else str(m)
		if s != "":
			ic.add_child(Tema.zengin(s, 18))
	for g: Variant in o.get("gorus", []):
		if g is Dictionary:
			var gs := str(oyun.durum.metin(g))
			if gs != "":
				ic.add_child(Tema.zengin("[b]%s:[/b] [i]%s[/i]" % [str(_kisi(str((g as Dictionary).get("kisi", ""))).get("ad", (g as Dictionary).get("kisi", ""))), gs], 17, Tema.MUREKKEP_SOLUK))
	var kay := Tema.kaydirma(ic)
	kay.custom_minimum_size.y = 300 if ic.get_child_count() > 0 else 0
	v.add_child(kay)
	for s: Variant in oyun.akis.secenekler(id):
		var se: Dictionary = s if s is Dictionary else {}
		var acik: bool = bool(se.get("acik", true))
		var kn: Variant = se.get("kilit_nedeni", "")
		var ks := ", ".join((kn as Array).map(func(x: Variant) -> String: return str((x as Dictionary).get("iz", x)) if x is Dictionary else str(x))) if kn is Array else str(kn if kn != null else "")
		var b := Tema.dugme(str(se.get("ad", "")).replace("**", "") + ("" if acik else "\n◂ " + ks), "secenek", 18)
		b.disabled = not acik
		b.tooltip_text = str(se.get("ipucu", "")) if se.get("ipucu") != null else ""
		b.pressed.connect(_harekat_karar.bind(v, id, int(se.get("i", 0))))
		v.add_child(b)
	var kap := Tema.dugme("Kararı beklet", "kagit", 16)
	kap.pressed.connect(func() -> void:
		_pencere_kapat(v)
		_kurmay_surdur(id))
	v.add_child(kap)


func _harekat_karar(v: VBoxContainer, id: String, i: int) -> void:
	var r: Variant = oyun.akis.sec(id, i)
	var s: Dictionary = r if r is Dictionary else {}
	Tema.temizle(v)
	v.add_child(Tema.baslik("Emir cepheye ulaştı", 26, Tema.MUREKKEP))
	v.add_child(Tema.zengin(str(s.get("sonuc", "")), 20))
	if str(s.get("tarihte", "")) != "" and s.get("tarihte") != null:
		v.add_child(Tema.ayrac(true))
		v.add_child(Tema.zengin("[i]Tarihte: %s[/i]" % str(s.get("tarihte")), 16, Tema.MUREKKEP_SOLUK))
	var b := Tema.dugme("Haritaya dön", "muhur", 19)
	b.pressed.connect(func() -> void:
		_pencere_kapat(v)
		if (oyun.harp.suren() as Array).has(harp_id):
			_tazele()
			_kurmay_surdur(id)
		else:
			_kurmayda.erase(_anahtar())
			_kapat())
	v.add_child(b)


# ------------------------------------------------------------------ tur ve rapor
func _tur_oyna() -> void:
	if _mesgul:
		return
	_mesgul = true
	_muhurle.disabled = true
	Ses.cal(self, "top")
	var once := {}
	for c: Variant in _cepheler():
		once[str(c)] = HatCizimi.hedef(_cephe(str(c)))
	var rapor: Array = oyun.harp.tur()
	var devam: bool = (oyun.harp.suren() as Array).has(harp_id)
	var oto: bool = _kurmayda.has(_anahtar())
	if not devam:
		_kurmayda.erase(_anahtar())
	var v := _pencere(1040, "rapor")
	v.add_child(Tema.baslik("Cephelerden telgraf", 28, Tema.MUREKKEP))
	v.add_child(Tema.ayrac(true))
	var liste := Tema.dikey(14)
	var kay := Tema.kaydirma(liste)
	kay.custom_minimum_size.y = clampf(rapor.size() * 170.0, 190.0, 520.0)
	v.add_child(kay)
	var gec := 0.25
	var tb := 0.0
	var td := 0.0
	for r: Variant in rapor:
		if not r is Dictionary:
			continue
		var s: Dictionary = r
		var id := str(s.get("cephe", ""))
		tb += float(s.get("kayip_biz", 0))
		td += float(s.get("kayip_dusman", 0))
		var p := Tema.dikey(5)
		var u := Tema.yatay(12)
		var yon := str(s.get("yon", "tutunma"))
		var renk: Color = Tema.YESIL if yon == "ileri" else (Tema.KIRMIZI if yon == "geri" else Tema.MUREKKEP_SOLUK)
		u.add_child(Tema.etiket(str(s.get("ad", id)), 21, Tema.MUREKKEP, "kalin"))
		u.add_child(Tema.etiket("▲ ilerledik" if yon == "ileri" else ("▼ geriledik" if yon == "geri" else "■ hat tuttu"), 18, renk, "kalin"))
		u.add_child(Tema.esnek())
		u.add_child(Tema.etiket("kayıp: biz %s · onlar %s" % [binlik(s.get("kayip_biz", 0)), binlik(s.get("kayip_dusman", 0))], 15, Tema.MUREKKEP_SOLUK))
		p.add_child(u)
		var c := _cephe(id)
		if not (c.get("duraklar", []) as Array).is_empty():
			var h := HatCizimi.new(c, true)
			var hd := h.konum
			h.konum = float(once.get(id, hd))
			p.add_child(h)
			var tw := create_tween()
			tw.tween_interval(gec + 0.35)
			tw.tween_method(func(x: float) -> void:
				if is_instance_valid(h):
					h.konum = x
					h.queue_redraw(), h.konum, hd, 0.9).set_trans(Tween.TRANS_CUBIC)
		if str(s.get("metin", "")) != "":
			p.add_child(Tema.zengin(str(s.get("metin", "")), 18))
		for ol: Variant in s.get("olaylar", []):
			p.add_child(Tema.zengin("• " + (str((ol as Dictionary).get("metin", "")) if ol is Dictionary else str(ol)), 17, Tema.KIRMIZI.darkened(0.15)))
		p.add_child(Tema.ayrac(true))
		liste.add_child(p)
		Tema.belir(p, 0.35, gec)
		gec += 0.15 if oto else 0.55
	if rapor.is_empty():
		liste.add_child(Tema.etiket("Cephelerde değişiklik yok.", 19, Tema.MUREKKEP_SOLUK))
	var alt := Tema.yatay(14)
	alt.add_child(Tema.etiket("Bu safhada %s asker yitirdik; düşman %s." % [binlik(tb), binlik(td)], 18, Tema.MUREKKEP, "italik", true))
	var b := Tema.dugme("Devam ▸" if devam else "Silahlar sustu ▸", "muhur", 21)
	b.custom_minimum_size = Vector2(210, 52)
	b.pressed.connect(_kapat)
	if oto and devam:   # kurmayda: rapor kısa görünür ve geçer
		var gt := create_tween()
		gt.tween_interval(gec + 2.4)
		gt.tween_callback(_kapat)
		var al := Tema.dugme("Komutayı geri al", "kagit", 17)
		al.pressed.connect(func() -> void:
			_kurmayda.erase(_anahtar())
			gt.kill()
			al.disabled = true
			al.text = "Komuta sizde")
		alt.add_child(al)
	alt.add_child(b)
	v.add_child(alt)
	b.grab_focus()


# ------------------------------------------------------------------ ipucu
static func _ipucu_goruldu(ad: String) -> bool:
	var cf := ConfigFile.new()
	return cf.load(AYAR) == OK and bool(cf.get_value("ipucu", ad, false))


static func _ipucu_yaz(ad: String) -> void:
	var cf := ConfigFile.new()
	cf.load(AYAR)
	cf.set_value("ipucu", ad, true)
	cf.save(AYAR)


func _ipucu(i: int) -> void:
	_ipucu_yaz("harp")
	if i >= IPUCU.size():
		return
	var v := _pencere(620, "mektup")
	v.add_child(Tema.etiket("%d / %d" % [i + 1, IPUCU.size()], 15, Tema.MUREKKEP_SOLUK))
	v.add_child(Tema.baslik(str(IPUCU[i][0]), 26, Tema.MUREKKEP))
	v.add_child(Tema.zengin(str(IPUCU[i][1]), 20))
	var h := Tema.yatay(10)
	var g := Tema.dugme("Atla", "kagit")
	g.pressed.connect(_pencere_kapat.bind(v))
	h.add_child(g)
	h.add_child(Tema.esnek())
	var d := Tema.dugme("Anladım" if i == IPUCU.size() - 1 else "Sonraki ▸", "muhur")
	d.pressed.connect(func() -> void:
		_pencere_kapat(v)
		_ipucu(i + 1))
	h.add_child(d)
	v.add_child(h)


func _unhandled_key_input(e: InputEvent) -> void:
	if _mesgul or not e.is_pressed() or e.is_echo() or secili == "":
		return
	var k := (e as InputEventKey).keycode
	if k >= KEY_1 and k <= KEY_3:
		oyun.harp.emir(secili, str(DURUSLAR[k - KEY_1][0]))
		_sol_ciz()
		_orta_ciz()
		get_viewport().set_input_as_handled()
