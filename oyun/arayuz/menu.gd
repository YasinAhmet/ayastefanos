extends Control
## Ana menü ve oyun içi menü (Esc). oyunda = true ise "Oyuna dön / Kaydet" görünür.

signal kapandi
signal yeni_oyun(yil: int)
signal devam_et
signal kaydet_istendi
signal ana_menu
signal cikis

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")
const Evrak := preload("res://oyun/arayuz/evrak.gd")
const AYAR_YOL := "user://ayastefanos_ayar.cfg"
const YILLAR := [
	[1873, "Zırhlılar ve borçlar", "Abdülaziz tahtta. Haliç dünyanın sayılı donanmalarından biriyle dolu, hazine onun faiziyle boş."],
	[1881, "Yıldız’ın gölgesi", "Harp kaybedildi, Meclis kapalı. Alacaklılar kapıda, memleketi Yıldız’daki jurnaller tartıyor."],
	[1903, "Makedonya düğümü", "Dağda komita, kışlada maaşını alamayan subay. Avrupa ıslahat listesiyle bekliyor."],
	[1908, "Hürriyet", "Meclis açılacak. Sokak bayram ediyor; kimin iktidar olduğunu kimse bilmiyor."],
	[1912, "Balkan fırtınası", "Trablus’ta harp sürüyor. Dört Balkan komşusu birbirine yaklaşıyor."],
	[1914, "Büyük Harp", "Rumeli gitti. Avrupa saf tutuyor; tarafsız kalmanın da bir bedeli var."]]

static var hiz := 1.0
static var zorluk := "rahat"    ## "rahat" · "olagan" · "cetin"
static var tempo := "ozlu"      ## "ozlu": yalnız ağır kararlar masaya gelir · "tam": her evrak
static var kaynakca := true

var oyunda := false
var kayit_var := false
var _yil := 1873
var _kutu: VBoxContainer


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP


static func ayar_oku() -> void:
	var c := ConfigFile.new()
	if c.load(AYAR_YOL) == OK:
		hiz = float(c.get_value("oyun", "hiz", 1.0))
		tempo = str(c.get_value("oyun", "tempo", "ozlu"))
		zorluk = str(c.get_value("oyun", "zorluk", "rahat"))
		Ses.acik = bool(c.get_value("oyun", "ses", true))
		Evrak.yazi_ek = int(c.get_value("oyun", "yazi", 0))


static func ayar_yaz() -> void:
	var c := ConfigFile.new()
	c.set_value("oyun", "hiz", hiz)
	c.set_value("oyun", "tempo", tempo)
	c.set_value("oyun", "zorluk", zorluk)
	c.set_value("oyun", "ses", Ses.acik)
	c.set_value("oyun", "yazi", Evrak.yazi_ek)
	c.save(AYAR_YOL)


func kur(_oyun: RefCounted = null, _harita: Control = null) -> void:
	var perde := ColorRect.new()
	perde.color = Tema.PERDE if oyunda else Color(Tema.PERDE, 0.6)
	perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(perde)
	var orta := CenterContainer.new()
	orta.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(orta)
	var p := Tema.panel("mesin", 40)
	p.custom_minimum_size = Vector2(700, 0)
	orta.add_child(p)
	_kutu = Tema.dikey(12)
	p.add_child(_kutu)
	_ana()
	Tema.belir(self, 0.35)


func _ortala(l: Label) -> Label:
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return l


func _dugme(metin: String, is_: Callable, tur := "pirinc") -> Button:
	var b := Tema.dugme(metin, tur, 20)
	b.custom_minimum_size = Vector2(0, 46)
	b.pressed.connect(func() -> void:
		Ses.cal(self, "tik")
		is_.call())
	_kutu.add_child(b)
	return b


func _ana() -> void:
	Tema.temizle(_kutu)
	if oyunda:
		_kutu.add_child(_ortala(Tema.baslik("Masa bekliyor", 34)))
		_kutu.add_child(Tema.ayrac())
		_dugme("Oyuna dön", func() -> void: kapandi.emit(), "muhur").grab_focus()
		_dugme("Kaydet", func() -> void: kaydet_istendi.emit())
		_dugme("Ayarlar", _ayarlar)
		_dugme("Kaydet ve ana menüye dön", func() -> void: ana_menu.emit())
		return
	var mk := CenterContainer.new()
	var mh := Tema.muhur("☪", 96)
	mk.add_child(mh)
	_kutu.add_child(mk)
	_kutu.add_child(_ortala(Tema.baslik("Ayastefanos Utancı", 60)))
	var ar := Tema.yatay(16)
	for i in 3:
		if i == 1:
			ar.add_child(Tema.etiket("1873 – 1919", 24, Tema.PIRINC_ACIK, "italik"))
			continue
		var cz := Tema.ayrac()
		cz.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cz.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		ar.add_child(cz)
	_kutu.add_child(ar)
	_kutu.add_child(_ortala(Tema.etiket("Harp gelecek. Nasıl bir memlekete geleceği sizin elinizde.", 20, Tema.ACIK, "italik", true)))
	_kutu.add_child(Tema.bosluk(6))
	if kayit_var:
		_dugme("Kaldığınız yerden devam", func() -> void: devam_et.emit(), "muhur").grab_focus()
	var y := _dugme("Yeni oyun", _yeni, "pirinc" if kayit_var else "muhur")
	if not kayit_var:
		y.grab_focus()
	_dugme("Ayarlar", _ayarlar)
	_dugme("Çıkış", func() -> void: cikis.emit())


func _yeni() -> void:
	Tema.temizle(_kutu)
	_kutu.add_child(_ortala(Tema.baslik("Defteri hangi yıl açalım?", 32)))
	_kutu.add_child(_ortala(Tema.etiket("Sonraki yıllardan başlarsanız, önceki kararlar tarihteki gibi verilmiş sayılır.", 17, Tema.SOLUK, "italik", true)))
	var anlat := _ortala(Tema.etiket("", 18, Tema.ACIK, "italik", true))
	anlat.custom_minimum_size = Vector2(0, 56)
	anlat.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var g := ButtonGroup.new()
	var iz := GridContainer.new()
	iz.columns = 3
	iz.add_theme_constant_override("h_separation", 12)
	iz.add_theme_constant_override("v_separation", 12)
	_kutu.add_child(iz)
	for q: Array in YILLAR:
		var b := Tema.dugme("", "pirinc", 18)
		b.toggle_mode = true
		b.button_group = g
		b.custom_minimum_size = Vector2(0, 92)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.focus_mode = Control.FOCUS_ALL
		var ic := Tema.dikey(0)
		ic.alignment = BoxContainer.ALIGNMENT_CENTER
		ic.set_anchors_preset(Control.PRESET_FULL_RECT)
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var yl := _ortala(Tema.baslik(str(q[0]), 32))
		var ad := _ortala(Tema.etiket(str(q[1]), 17, Tema.SOLUK, "italik"))
		ic.add_child(yl)
		ic.add_child(ad)
		b.add_child(ic)
		var basili := Tema.duz(Tema.KAGIT, Tema.PIRINC_ACIK, 3, 8, 2)
		for d: String in ["pressed", "hover_pressed"]:
			b.add_theme_stylebox_override(d, basili)
		b.toggled.connect(func(a: bool) -> void:
			yl.add_theme_color_override("font_color", Tema.KIRMIZI if a else Tema.PIRINC_ACIK)
			ad.add_theme_color_override("font_color", Tema.MUREKKEP if a else Tema.SOLUK)
			if a:
				_yil = int(q[0])
				anlat.text = str(q[2]))
		b.pressed.connect(func() -> void: Ses.cal(self, "tik"))
		iz.add_child(b)
		b.button_pressed = int(q[0]) == _yil
	_kutu.add_child(anlat)
	var satir := Tema.yatay(10)
	satir.alignment = BoxContainer.ALIGNMENT_CENTER
	satir.add_child(_satir_adi("Tempo"))
	var g2 := ButtonGroup.new()
	for q: Array in [["ozlu", "Özlü", "Yalnız ağır kararlar masanıza gelir; ufak evrakı kâtip görenekle bitirir. Yaklaşık 2 saat."],
			["tam", "Ayrıntılı", "Her evrak masanıza gelir. Yaklaşık 5 saat."]]:
		var t := Tema.dugme(str(q[1]), "pirinc", 17)
		t.toggle_mode = true
		t.button_group = g2
		t.button_pressed = str(q[0]) == tempo
		t.tooltip_text = str(q[2])
		t.custom_minimum_size = Vector2(255, 40)
		var bs := Tema.duz(Tema.KAGIT, Tema.PIRINC_ACIK, 3, 8, 2)
		for d: String in ["font_pressed_color", "font_hover_pressed_color"]:
			t.add_theme_color_override(d, Tema.KIRMIZI)
		t.add_theme_stylebox_override("pressed", bs)
		t.add_theme_stylebox_override("hover_pressed", bs)
		satir.add_child(t)
	_kutu.add_child(satir)
	var not_ := _ortala(Tema.etiket(_tempo_notu(), 17, Tema.SOLUK, "italik", true))
	_kutu.add_child(not_)
	var satir2 := Tema.yatay(10)
	satir2.alignment = BoxContainer.ALIGNMENT_CENTER
	satir2.add_child(_satir_adi("Kolaylık"))
	var g3 := ButtonGroup.new()
	var zor_not := _ortala(Tema.etiket(_zorluk_notu(), 16, Tema.SOLUK, "italik", true))
	for q: Array in [["rahat", "Rahat"], ["olagan", "Olağan"], ["cetin", "Çetin"]]:
		var z := Tema.dugme(str(q[1]), "pirinc", 17)
		z.toggle_mode = true
		z.button_group = g3
		z.button_pressed = str(q[0]) == zorluk
		z.custom_minimum_size = Vector2(166.6, 40)
		var bz := Tema.duz(Tema.KAGIT, Tema.PIRINC_ACIK, 3, 8, 2)
		for d: String in ["font_pressed_color", "font_hover_pressed_color"]:
			z.add_theme_color_override(d, Tema.KIRMIZI)
		z.add_theme_stylebox_override("pressed", bz)
		z.add_theme_stylebox_override("hover_pressed", bz)
		z.pressed.connect(func() -> void:
			zorluk = str(q[0])
			zor_not.text = _zorluk_notu()
			ayar_yaz())
		satir2.add_child(z)
	_kutu.add_child(satir2)
	_kutu.add_child(zor_not)
	g2.pressed.connect(func(b: BaseButton) -> void:
		tempo = "ozlu" if b.get_index() <= 1 else "tam"
		not_.text = _tempo_notu()
		ayar_yaz())
	_dugme("Masaya otur", func() -> void: yeni_oyun.emit(_yil), "muhur").grab_focus()
	_dugme("Geri", _ana)


func _satir_adi(ad: String) -> Label:
	var l := Tema.etiket(ad, 17, Tema.PIRINC, "kalin")
	l.custom_minimum_size = Vector2(84, 0)
	return l


func _zorluk_notu() -> String:
	return {"rahat": "Kararların getirisi büyür, bedeli küçülür; ordu ve masadaki koz güçlenir.", "olagan": "Dönemin kendi ağırlığı.",
		"cetin": "Her hata pahalı; ordu yorgun, masada az koz."}[zorluk]


func _tempo_notu() -> String:
	return "Yalnız ağır kararlar masanıza gelir; ufak evrakı kâtip bitirir. Aşağı yukarı iki saat." if tempo == "ozlu" else "Her evrak masanıza gelir. Aşağı yukarı beş saat."


func _ayarlar() -> void:
	Tema.temizle(_kutu)
	_kutu.add_child(_ortala(Tema.baslik("Ayarlar", 32)))
	_dugme("Ses: %s" % ("açık" if Ses.acik else "kapalı"), func() -> void:
		Ses.ayarla(not Ses.acik, self)
		if Ses.acik:
			Ses.oda(self)
		ayar_yaz()
		_ayarlar()).tooltip_text = "Masa ve oda seslerini açar ya da kapatır."
	_dugme("Zamanın akışı: %s" % ("ağır" if hiz < 0.9 else ("olağan" if hiz < 1.5 else "hızlı")), func() -> void:
		hiz = 1.0 if hiz < 0.9 else (2.0 if hiz < 1.5 else 0.5)
		ayar_yaz()
		_ayarlar()).tooltip_text = "Günlerin ne hızla geçeceği: ağır, olağan, hızlı."
	_dugme("Tempo: %s" % ("özlü (yalnız ağır kararlar)" if tempo == "ozlu" else "ayrıntılı (her evrak)"), func() -> void:
		tempo = "tam" if tempo == "ozlu" else "ozlu"
		ayar_yaz()
		_ayarlar()).tooltip_text = "Özlü: yalnız ağır kararlar masanıza gelir.\nAyrıntılı: her evrak masanıza gelir."
	_dugme("Evrak yazısı: %s" % ("büyük" if Evrak.yazi_ek > 0 else "olağan"), func() -> void:
		Evrak.yazi_ek = 0 if Evrak.yazi_ek > 0 else 2
		ayar_yaz()
		_ayarlar()).tooltip_text = "Evrak metnini büyütür ya da olağan boya döndürür."
	var tam := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	_dugme("Ekran: %s" % ("tam" if tam else "pencere"), func() -> void:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if tam else DisplayServer.WINDOW_MODE_FULLSCREEN)
		_ayarlar()).tooltip_text = "Tam ekran ile pencere arasında geçer."
	_kutu.add_child(Tema.ayrac())
	_kutu.add_child(_ortala(Tema.etiket("1–4 seçenek  ·  boşluk devam/durdur  ·  T tarihte ne oldu  ·  D defter\nP payitaht  ·  F5 kaydet  ·  F11 tam ekran  ·  Esc menü", 17, Tema.SOLUK, "italik", true)))
	_dugme("Geri", _ana).tooltip_text = "Menüye döner."


func _unhandled_key_input(e: InputEvent) -> void:
	var k := e as InputEventKey
	if k != null and k.pressed and not k.echo and k.keycode == KEY_ESCAPE and oyunda:
		kapandi.emit()
		get_viewport().set_input_as_handled()
