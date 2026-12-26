extends Control
## Masanın üstü: üst şerit (tarih, koltuk, altı kaynak), dosya yığını, köşe haberleri, zaman akışı, il kartı.

signal kapandi
signal dosya_acildi(olay_id: String)
signal defter_istendi
signal payitaht_istendi
signal menu_istendi
signal durdur_istendi

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")
const Evrak := preload("res://oyun/arayuz/evrak.gd")
const KOLTUK := {"saray": "Saray", "cemiyet": "İttihat ve Terakki", "ahrar": "Ahrar", "mutareke": "Mütareke"}

const YIGIN_EN := 272.0
const YIGIN_AZAMI := 5       ## dosya + teşebbüs, toplam satır

var oyun: RefCounted
var harita: Control
var _tarih: Label
var _koltuk: Label
var _kay: Dictionary = {}      # id → {sayi, cubuk, fark, kutu, deger}
var _yigin: VBoxContainer
var _yigin_kap: PanelContainer
var _haber: VBoxContainer
var _haber_kap: PanelContainer
var _dur: Button
var _il_kart: PanelContainer
var _yigin_ozet := "?"
var _haberler: Array[String] = []


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func kur(o: RefCounted, h: Control = null) -> void:
	oyun = o
	harita = h
	_serit()
	_yigin_yap()
	_haber_yap()
	yenile(false)


func _serit() -> void:
	var p := Tema.panel("ceviz", 9)
	var st: StyleBox = p.get_theme_stylebox("panel")
	st.content_margin_left = 24
	st.content_margin_right = 20
	p.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	p.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(p)
	var h := Tema.yatay(18)
	p.add_child(h)
	var sol := Tema.dikey(0)
	sol.custom_minimum_size = Vector2(196, 0)
	_tarih = Tema.baslik("", 26)
	_koltuk = Tema.etiket("", 16, Tema.SOLUK, "italik")
	sol.add_child(_tarih)
	sol.add_child(_koltuk)
	h.add_child(sol)
	_dur = Tema.dugme("Durdur", "pirinc", 15)
	_dur.custom_minimum_size = Vector2(92, 0)
	_dur.focus_mode = Control.FOCUS_NONE
	_dur.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_dur.tooltip_text = "Zamanı durdur ya da yürüt (boşluk)"
	_dur.pressed.connect(func() -> void: durdur_istendi.emit())
	h.add_child(_dur)
	h.add_child(Tema.ayrac(false, true))
	var veri: Dictionary = oyun.get("veri")
	for k: Dictionary in veri.get("kaynaklar", []):
		if not bool(k.get("gorunur", true)):
			continue
		var id := str(k["id"])
		var v := Tema.dikey(3)
		v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		v.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		v.tooltip_text = str(k.get("aciklama", "")) if str(k.get("aciklama", "")) != "" else str(k["ad"])
		v.mouse_filter = Control.MOUSE_FILTER_STOP
		var u := Tema.yatay(5)
		var ad := Tema.etiket(str(k["ad"]), 17, Tema.SOLUK)
		ad.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		u.add_child(ad)
		var fark := Tema.etiket("", 15, Tema.SOLUK, "kalin")
		u.add_child(fark)
		var sayi := Tema.etiket("0", 20, Tema.ACIK, "kalin")
		u.add_child(sayi)
		v.add_child(u)
		var c := Tema.cubuk(0, 100, Tema.kaynak_rengi(id), 7)
		v.add_child(c)
		h.add_child(v)
		_kay[id] = {"sayi": sayi, "cubuk": c, "fark": fark, "deger": 0.0}
	h.add_child(Tema.ayrac(false, true))
	for q: Array in [["Defter", "Kararlarınız ve doğurdukları (D)", defter_istendi], ["Payitaht", "Kişiler ve kabine (P)", payitaht_istendi], ["Menü", "Esc", menu_istendi]]:
		var b := Tema.dugme(str(q[0]), "pirinc", 16)
		b.tooltip_text = str(q[1])
		b.focus_mode = Control.FOCUS_NONE
		b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var s: Signal = q[2]
		b.pressed.connect(func() -> void: s.emit())
		h.add_child(b)


func _yigin_yap() -> void:
	_yigin_kap = Tema.panel("ince", 9)
	_yigin_kap.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	_yigin_kap.position = Vector2(18, 92)
	_yigin_kap.custom_minimum_size = Vector2(YIGIN_EN + 18.0, 0)
	add_child(_yigin_kap)
	_yigin = Tema.dikey(4)
	_yigin_kap.add_child(_yigin)


func _haber_yap() -> void:
	_haber_kap = Tema.panel("ince", 10)
	_haber_kap.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	_haber_kap.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_haber_kap.offset_left = 18
	_haber_kap.offset_bottom = -18
	_haber_kap.offset_top = -18
	_haber_kap.custom_minimum_size = Vector2(430, 0)
	_haber_kap.visible = false
	add_child(_haber_kap)
	_haber = Tema.dikey(3)
	_haber_kap.add_child(_haber)


# ---------------------------------------------------------------- yenileme
func tarih_yaz(y: int, m: int) -> void:
	_tarih.text = "%s %d" % [Evrak.AYLAR[clampi(m, 1, 12)], y]


func yenile(canli := true, tarih := true) -> void:
	var d: RefCounted = oyun.get("durum")
	if d == null:
		return
	if tarih:
		tarih_yaz(int(d.call("deger", "yil")), int(d.call("deger", "ay")))
	_koltuk.text = str(KOLTUK.get(str(d.call("deger", "koltuk")), ""))
	for id: String in _kay:
		var k: Dictionary = _kay[id]
		var yeni := float(d.call("deger", id))
		var eski := float(k["deger"])
		if absf(yeni - eski) < 0.5:
			continue
		k["deger"] = yeni
		var sayi: Label = k["sayi"]
		var c: ProgressBar = k["cubuk"]
		if not canli or not is_inside_tree():
			sayi.text = str(int(round(yeni)))
			c.value = yeni
			continue
		Tema.say(sayi, eski, yeni, 0.7)
		Tema.cubuk_ayarla(c, yeni, 0.7)
		var f: Label = k["fark"]
		f.text = "%s%d" % ["+" if yeni > eski else "−", int(absf(round(yeni - eski)))]
		f.add_theme_color_override("font_color", Tema.fark_rengi(yeni - eski, id in Evrak.TERS))
		f.modulate.a = 1.0
		var t := f.create_tween()
		t.tween_interval(1.8)
		t.tween_property(f, "modulate:a", 0.0, 0.6)
		var uyari: bool = yeni >= 85.0 if id in Evrak.TERS else yeni <= 15.0
		sayi.add_theme_color_override("font_color", Tema.KIRMIZI_ACIK if uyari else Tema.ACIK)
	_yigin_yenile()


func _yigin_yenile() -> void:
	var akis: RefCounted = oyun.get("akis")
	var d: RefCounted = oyun.get("durum")
	var acik: Array = akis.call("acik_olaylar")
	var simdi := int(d.call("deger", "yil")) * 12 + int(d.call("deger", "ay"))
	var satir: Array[Dictionary] = []
	for a: Variant in acik:
		var e: Dictionary = a if a is Dictionary else Evrak.olay_bul(oyun, str(a))
		if e.is_empty() or str(e.get("tur", "")) in ["zorunlu", "harekat"]:
			continue
		satir.append(e)
	var gir: Array = akis.call("girisimler")
	var ozet := "%d|" % simdi
	for e: Dictionary in satir:
		ozet += str(e["id"]) + ","
	ozet += "|%d" % gir.size()
	for a: Variant in gir:
		ozet += str((a as Dictionary).get("id")) if a is Dictionary else str(a)
	if ozet == _yigin_ozet:
		return
	_yigin_ozet = ozet
	Tema.temizle(_yigin)
	_yigin_kap.visible = not satir.is_empty() or not gir.is_empty()
	# süresi en az kalan dosya üstte
	var kalan_ay := func(e: Dictionary) -> int:
		var k := int(akis.call("kalan_ay", str(e["id"])))
		return k if k >= 0 else 999
	satir.sort_custom(func(x: Dictionary, y: Dictionary) -> bool: return int(kalan_ay.call(x)) < int(kalan_ay.call(y)))
	var dosya_n := mini(satir.size(), YIGIN_AZAMI if gir.is_empty() else YIGIN_AZAMI - mini(gir.size(), 2))
	var gir_n := mini(gir.size(), YIGIN_AZAMI - dosya_n)
	if not satir.is_empty():
		_yigin.add_child(_yigin_basi("Masadaki dosyalar", satir.size(), dosya_n))
	for e: Dictionary in satir.slice(0, dosya_n):
		var kalan := int(kalan_ay.call(e))
		_yigin.add_child(_dosya(str(e["baslik"]), str(e["id"]), "kagit", "" if kalan == 999 else ("%d ay" % kalan if kalan > 0 else "son ay")))
	if not gir.is_empty():
		_yigin.add_child(_yigin_basi("Elinizdeki teşebbüsler", gir.size(), gir_n))
	for a: Variant in gir.slice(0, gir_n):
		var e: Dictionary = a if a is Dictionary else Evrak.olay_bul(oyun, str(a))
		if not e.is_empty():
			_yigin.add_child(_dosya(str(e["baslik"]), str(e["id"]), "pirinc", _yer_adi(e)))
	if gir.size() > gir_n:
		_yigin.add_child(Tema.etiket("Ötekiler için haritada illere bakın.", 14, Tema.SOLUK, "italik", true))
	_yigin_kap.reset_size.call_deferred()


## "Masadaki dosyalar" ya da, hepsi sığmadıysa, "Masadaki dosyalar  3/7".
func _yigin_basi(ad: String, hepsi: int, gorunen: int) -> Label:
	return Tema.etiket(ad if hepsi <= gorunen else "%s  %d/%d" % [ad, gorunen, hepsi], 15, Tema.PIRINC, "kalin")


func _yer_adi(e: Dictionary) -> String:
	if e.get("yer") == null or str(e["yer"]) == "":
		return ""
	var yer := str(e["yer"])
	var y: Variant = ((oyun.get("veri") as Dictionary).get("yerler", {}) as Dictionary).get(yer)
	if y is Dictionary:
		for k: String in ["ad", "name"]:
			if str((y as Dictionary).get(k, "")) != "":
				return str((y as Dictionary)[k]).get_slice(" (", 0)
	return Evrak.il_adi(oyun, yer).get_slice(" (", 0)


## Yığındaki tek satır: solda ad, sağda küçük yazıyla yer ya da kalan süre.
func _dosya(ad: String, id: String, tur: String, yan := "") -> Button:
	var b := Tema.dugme(Evrak.tirnak(ad), tur, 15)
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.custom_minimum_size = Vector2(YIGIN_EN, 0)
	b.focus_mode = Control.FOCUS_NONE
	var pay := 10.0
	if yan != "":
		var l := Tema.etiket(yan, 13, Tema.KIRMIZI if tur == "kagit" else Tema.SOLUK, "italik")
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		b.add_child(l)
		l.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		l.offset_right = -10.0
		pay = Tema.yazi("italik").get_string_size(yan, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x + 20.0
	for hal: String in ["normal", "hover", "pressed", "hover_pressed", "disabled"]:
		var st: StyleBox = b.get_theme_stylebox(hal)
		st.content_margin_left = 10
		st.content_margin_right = pay
		st.content_margin_top = 5
		st.content_margin_bottom = 5
	b.pressed.connect(func() -> void: dosya_acildi.emit(id))
	return b


func haber(t: String) -> void:
	if t.strip_edges() == "" or (not _haberler.is_empty() and _haberler[_haberler.size() - 1] == t):
		return
	_haberler.append(t)
	var z := Tema.zengin(Evrak.tirnak(Evrak.bb(oyun, t)), 15, Tema.ACIK)
	z.custom_minimum_size = Vector2(410, 0)
	z.clip_contents = false   # ilk satırın başındaki Ü, İ noktaları kesilmesin
	_haber.add_child(z)
	Tema.belir(z, 0.5)
	while _haber.get_child_count() > 3:
		var c := _haber.get_child(0)
		_haber.remove_child(c)
		c.queue_free()
	for i in _haber.get_child_count():
		(_haber.get_child(i) as Control).self_modulate.a = 1.0 if i == _haber.get_child_count() - 1 else 0.6
	_haber_kap.visible = true
	_haber_kap.reset_size.call_deferred()


func durdu(d: bool) -> void:
	_dur.text = "Yürüt" if d else "Durdur"


## Ekran açıkken masanın yan parçaları çekilir, üst şerit kalır.
func sadelestir(s: bool) -> void:
	for p: Control in [_yigin_kap, _haber_kap]:
		p.modulate.a = 0.0 if s else 1.0
		p.process_mode = Node.PROCESS_MODE_DISABLED if s else Node.PROCESS_MODE_INHERIT
		p.z_index = 0
		for c: Node in p.find_children("*", "Button", true, false):
			(c as Button).mouse_filter = Control.MOUSE_FILTER_IGNORE if s else Control.MOUSE_FILTER_STOP
		p.mouse_filter = Control.MOUSE_FILTER_IGNORE if s else Control.MOUSE_FILTER_STOP
	_dur.disabled = s
	if s:
		il_kapat()


# ---------------------------------------------------------------- il kartı
func il_kapat() -> void:
	if _il_kart != null and is_instance_valid(_il_kart):
		_il_kart.queue_free()
	_il_kart = null


func il_karti(id: String) -> void:
	il_kapat()
	var veri: Dictionary = oyun.get("veri")
	var d: RefCounted = oyun.get("durum")
	var il: Dictionary = {}
	for p: Dictionary in veri.get("iller", []):
		if str(p["id"]) == id:
			il = p
	if il.is_empty():
		return
	_il_kart = Tema.belge("rapor", 24)
	_il_kart.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	_il_kart.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_il_kart.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_il_kart.offset_right = -30
	_il_kart.offset_bottom = -30
	_il_kart.custom_minimum_size = Vector2(450, 0)
	add_child(_il_kart)
	var v := Tema.dikey(7)
	_il_kart.add_child(v)
	var u := Tema.yatay(8)
	var bas := Tema.baslik(str(il["ad"]), 23, Tema.MUREKKEP, true)
	u.add_child(bas)
	var x := Tema.dugme("Kapat", "kagit", 13)
	x.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	x.pressed.connect(il_kapat)
	u.add_child(x)
	v.add_child(u)
	var tutan := str(d.call("deger", "tutan." + id))
	var sahip := str(d.call("deger", "sahip." + id))
	v.add_child(Tema.etiket(Tema.devlet_adi(tutan) + ("" if sahip == tutan else "  (kâğıt üstünde %s)" % Tema.devlet_adi(sahip)), 16, Tema.KIRMIZI, "kalin"))
	if tutan == "OS":
		var a := Tema.yatay(8)
		a.add_child(Tema.etiket("Asayiş", 15, Tema.MUREKKEP_SOLUK))
		a.add_child(Tema.cubuk(float(d.call("deger", "asayis." + id)), 100.0, Tema.YESIL, 8))
		v.add_child(a)
	var t := _bugune_kadar(str(il.get("metin", "")))
	if t.length() > 330:
		t = t.substr(0, t.rfind(" ", 330)) + "…"
	if t != "":
		v.add_child(Tema.zengin(Evrak.tirnak(Evrak.bb(oyun, t)), 17))
	_nufus_satiri(v, id)
	_il_izleri(v, id)
	var akis: RefCounted = oyun.get("akis")
	for g: Variant in akis.call("girisimler", id):
		var e: Dictionary = g if g is Dictionary else Evrak.olay_bul(oyun, str(g))
		if not e.is_empty():
			v.add_child(_dosya(str(e["baslik"]), str(e["id"]), "muhur"))
	Tema.belir(_il_kart, 0.2)
	Ses.cal(self, "kagit", -8.0)


## İl metinleri tarihi anlatır; oyuncunun geleceğini söylemesin: 1873'ten sonraki ilk yıl geçen cümlede kesilir.
static func _bugune_kadar(t: String) -> String:
	var parca := RegEx.create_from_string("[^.;]+(?:[.;]+|$)")
	var yil := RegEx.create_from_string("1[89]\\d\\d")
	var out := ""
	for m: RegExMatch in parca.search_all(t):
		var c := m.get_string()
		var ileri := false
		for y: RegExMatch in yil.search_all(c):
			if int(y.get_string()) > 1873:
				ileri = true
		for ad: String in ["Mustafa Kemal", "İttihat", "Enver", "Atatürk", "Cumhuriyet", "ihtilal", "93 Harbi", "Balkan Harbi", "Büyük Harp"]:
			if c.contains(ad):
				ileri = true
		if ileri:
			break
		out += c
	out = out.strip_edges()
	while out.ends_with(";") or out.ends_with(",") or out.ends_with("."):
		out = out.left(-1).strip_edges()
	return out + "." if out != "" else ""


const UNSUR := {"turk": "Türk ve Müslüman", "ermeni": "Ermeni", "arap": "Arap", "kurt": "Kürt", "rum": "Rum", "bulgar": "Bulgar",
	"arnavut": "Arnavut", "yahudi": "Yahudi", "diger": "öteki"}


## "Nüfus (tahminî): Türk ve Müslüman 300 bin · Rum 180 bin …" ve 1873'e göre fark.
func _nufus_satiri(v: VBoxContainer, id: String) -> void:
	var d: Dictionary = (oyun.get("durum") as RefCounted).get("d")
	var simdi: Dictionary = (d.get("nufus", {}) as Dictionary).get(id, {})
	if simdi.is_empty():
		return
	var ilk: Dictionary = ((oyun.get("veri") as Dictionary).get("nufus", {}) as Dictionary).get(id, {})
	var sira: Array = simdi.keys()
	sira.sort_custom(func(a: String, b: String) -> bool: return float(simdi[a]) > float(simdi[b]))
	var p: PackedStringArray = []
	for g: String in sira.slice(0, 5):
		var n := roundi(float(simdi[g]))
		var eski := roundi(float(ilk.get(g, 0.0)))
		if n < 1 and eski < 1:
			continue
		var s := "%s %d bin" % [str(UNSUR.get(g, g)), n]
		if absi(n - eski) >= maxi(3, roundi(eski * 0.04)):
			s += " [color=#%s](%s%d)[/color]" % [(Tema.YESIL if n > eski else Tema.KIRMIZI).to_html(false), "+" if n > eski else "−", absi(n - eski)]
		p.append(s)
	if not p.is_empty():
		v.add_child(Tema.zengin("[b]Nüfus[/b] (tahminî; ayraç içi 1873'e göre)\n" + " · ".join(p), 15, Tema.MUREKKEP_SOLUK))


## Bu ilde sizin izleriniz: sahipliği ya da asayişi değiştiren son kararlar.
func _il_izleri(v: VBoxContainer, id: String) -> void:
	var durum: RefCounted = oyun.get("durum")
	var gorulen := {}
	var satir: PackedStringArray = []
	for yol: String in ["tutan." + id, "sahip." + id, "asayis." + id]:
		var n: Dictionary = durum.call("son_neden", yol)
		var iz := str(n.get("iz", "")).strip_edges()
		if iz == "" or gorulen.has(iz):
			continue
		gorulen[iz] = true
		satir.append("[color=#%s]◂[/color] %d · %s" % [Tema.KIRMIZI.to_html(false), int(n.get("y", 0)), iz])
	if not satir.is_empty():
		v.add_child(Tema.zengin("[b]Bu ilde iziniz[/b]\n" + "\n".join(satir), 15, Tema.MUREKKEP))
