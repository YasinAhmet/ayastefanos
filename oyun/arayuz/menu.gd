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
const AYAR_YOL := "user://ayastefanos_ayar.cfg"
const YILLAR := [[1873, "1873 · Zırhlılar ve borçlar"], [1881, "1881 · Yıldız'ın gölgesi"], [1903, "1903 · Makedonya düğümü"],
	[1908, "1908 · Hürriyet"], [1912, "1912 · Balkan fırtınası"], [1914, "1914 · Büyük Harp"]]

static var hiz := 1.0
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
		Ses.acik = bool(c.get_value("oyun", "ses", true))


static func ayar_yaz() -> void:
	var c := ConfigFile.new()
	c.set_value("oyun", "hiz", hiz)
	c.set_value("oyun", "tempo", tempo)
	c.set_value("oyun", "ses", Ses.acik)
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
	p.custom_minimum_size = Vector2(620, 0)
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
	_kutu.add_child(_ortala(Tema.baslik("Ayastefanos Utancı", 52)))
	_kutu.add_child(_ortala(Tema.etiket("1873 – 1919", 22, Tema.PIRINC, "italik")))
	_kutu.add_child(_ortala(Tema.etiket("Harp gelecek. Nasıl bir memlekete geleceği sizin elinizde.", 18, Tema.SOLUK, "italik", true)))
	_kutu.add_child(Tema.ayrac())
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
	_kutu.add_child(_ortala(Tema.etiket("Sonraki yıllardan başlarsanız, önceki kararlar tarihteki gibi verilmiş sayılır.", 16, Tema.SOLUK, "italik", true)))
	var g := ButtonGroup.new()
	for q: Array in YILLAR:
		var b := Tema.dugme(str(q[1]), "pirinc", 18)
		b.toggle_mode = true
		b.button_group = g
		b.button_pressed = int(q[0]) == _yil
		var basili := Tema.duz(Tema.KIRMIZI, Tema.PIRINC_ACIK, 3, 8)
		b.add_theme_stylebox_override("pressed", basili)
		b.add_theme_stylebox_override("hover_pressed", basili)
		b.pressed.connect(func() -> void: _yil = int(q[0]))
		_kutu.add_child(b)
	_kutu.add_child(Tema.ayrac())
	var satir := Tema.yatay(10)
	satir.alignment = BoxContainer.ALIGNMENT_CENTER
	var g2 := ButtonGroup.new()
	for q: Array in [["ozlu", "Özlü", "Yalnız ağır kararlar masanıza gelir; ufak evrakı kâtip görenekle bitirir. Yaklaşık 2 saat."],
			["tam", "Ayrıntılı", "Her evrak masanıza gelir. Yaklaşık 5 saat."]]:
		var t := Tema.dugme(str(q[1]), "pirinc", 17)
		t.toggle_mode = true
		t.button_group = g2
		t.button_pressed = str(q[0]) == tempo
		t.tooltip_text = str(q[2])
		t.custom_minimum_size = Vector2(265, 42)
		var bs := Tema.duz(Tema.KIRMIZI, Tema.PIRINC_ACIK, 3, 8)
		t.add_theme_stylebox_override("pressed", bs)
		t.add_theme_stylebox_override("hover_pressed", bs)
		satir.add_child(t)
	_kutu.add_child(satir)
	var not_ := _ortala(Tema.etiket(_tempo_notu(), 15, Tema.SOLUK, "italik", true))
	_kutu.add_child(not_)
	g2.pressed.connect(func(b: BaseButton) -> void:
		tempo = "ozlu" if b.get_index() == 0 else "tam"
		not_.text = _tempo_notu()
		ayar_yaz())
	_dugme("Masaya otur", func() -> void: yeni_oyun.emit(_yil), "muhur").grab_focus()
	_dugme("Geri", _ana)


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
		_ayarlar())
	_dugme("Zamanın akışı: %s" % ("ağır" if hiz < 0.9 else ("olağan" if hiz < 1.5 else "hızlı")), func() -> void:
		hiz = 1.0 if hiz < 0.9 else (2.0 if hiz < 1.5 else 0.5)
		ayar_yaz()
		_ayarlar())
	_dugme("Tempo: %s" % ("özlü (yalnız ağır kararlar)" if tempo == "ozlu" else "ayrıntılı (her evrak)"), func() -> void:
		tempo = "tam" if tempo == "ozlu" else "ozlu"
		ayar_yaz()
		_ayarlar())
	var tam := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	_dugme("Ekran: %s" % ("tam" if tam else "pencere"), func() -> void:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if tam else DisplayServer.WINDOW_MODE_FULLSCREEN)
		_ayarlar())
	_kutu.add_child(Tema.ayrac())
	_kutu.add_child(Tema.etiket("Klavye:  1–4 seçenek  ·  boşluk devam / durdur  ·  T tarihte ne oldu\nD defter  ·  P payitaht  ·  Esc menü", 16, Tema.SOLUK, "italik", true))
	_dugme("Geri", _ana)


func _unhandled_key_input(e: InputEvent) -> void:
	var k := e as InputEventKey
	if k != null and k.pressed and not k.echo and k.keycode == KEY_ESCAPE and oyunda:
		kapandi.emit()
		get_viewport().set_input_as_handled()
