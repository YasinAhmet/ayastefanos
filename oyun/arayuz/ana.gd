extends Control
## Kök. EKRAN PROTOKOLÜ (harp_ekrani, baris_masasi, defter, payitaht, gazete, son, evrak, menu, masa hepsi uyar):
##   extends Control (tam ekran, arkası saydam olabilir; harita altta görünür)
##   signal kapandi                                  # ekran işini bitirince; ana.gd ekranı kaldırır ve akışı sürdürür
##   func kur(oyun, harita: Control = null) -> void  # add_child'dan SONRA bir kez çağrılır
## Durağı (harp turu, masa imzası, gazete okundu) ekran kendisi çekirdekte kapatır, sonra kapandi yayar.

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")
const Menu := preload("res://oyun/arayuz/menu.gd")
const Masa := preload("res://oyun/arayuz/masa.gd")
const Evrak := preload("res://oyun/arayuz/evrak.gd")
const OYUN_YOL := "res://oyun/cekirdek/oyun.gd"
const KAYIT := "user://ayastefanos_kayit.json"
const AY_SURE := 0.42          ## bir ayın ekrandaki süresi (sn)
const EKRAN_YOL := {
	"harp": "res://oyun/arayuz/harp_ekrani.gd", "masa": "res://oyun/arayuz/baris_masasi.gd",
	"gazete": "res://oyun/arayuz/gazete.gd", "son": "res://oyun/arayuz/son.gd",
	"defter": "res://oyun/arayuz/defter.gd", "payitaht": "res://oyun/arayuz/payitaht.gd",
}

var oyun: RefCounted
var harita: Control
var masa: Control
var ekran: Control            ## açık ekran (evrak, harp, …); yoksa null
var ekran_adi := ""
var _ust: Control             ## evrağın üstüne açılan defter/payitaht
var menu: Control
var durdu := false
var elle := false             ## testler: zaman kendiliğinden akmasın
var basladi := false
var _mesgul := false
var _perde: ColorRect
var _katman: Control
var _sozluk: Control


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	theme = Tema.tema()
	Menu.ayar_oku()
	add_child(Tema.masa_yuzeyi())
	oyun = _yeni_oyun_nesnesi()
	harita = _harita_kur()
	_perde = ColorRect.new()
	_perde.color = Tema.PERDE
	_perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	_perde.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_perde.modulate.a = 0.0
	add_child(_perde)
	_katman = Control.new()
	_katman.set_anchors_preset(Control.PRESET_FULL_RECT)
	_katman.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_katman)
	Ses.oda.call_deferred(self)
	menu_ac(false)


func _yeni_oyun_nesnesi() -> RefCounted:
	var s: GDScript = load(OYUN_YOL)
	var o: RefCounted = s.new()
	if not bool(o.call("yukle")):
		push_error("Oyun verisi yüklenemedi")
	o.call("yeni", 1)   # menünün arkasında 1873 haritası dursun
	if o.has_signal("haber_geldi"):
		o.connect("haber_geldi", _haber_geldi)
	return o


func _harita_kur() -> Control:
	var s: GDScript = load("res://oyun/arayuz/harita.gd")
	if s == null:
		return null
	var h: Control = s.new()
	h.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(h)
	if h.has_method("kur"):
		h.call("kur", oyun)
	for sg: String in ["il_tiklandi", "il_secildi", "province_clicked"]:
		if h.has_signal(sg):
			h.connect(sg, _il_tiklandi)
			break
	return h


# ---------------------------------------------------------------- menü, kayıt
func menu_ac(oyunda: bool) -> void:
	if menu != null:
		return
	menu = Menu.new()
	menu.set("oyunda", oyunda)
	menu.set("kayit_var", FileAccess.file_exists(KAYIT))
	add_child(menu)
	menu.connect("kapandi", menu_kapat)
	menu.connect("yeni_oyun", func(y: int) -> void: yeni(y))
	menu.connect("devam_et", devam)
	menu.connect("kaydet_istendi", func() -> void:
		kaydet()
		menu_kapat()
		if masa != null:
			masa.call("haber", "[i]Defter kaydedildi.[/i]"))
	menu.connect("ana_menu", func() -> void:
		kaydet()
		menu_kapat()
		_bosalt()
		menu_ac(false))
	menu.connect("cikis", func() -> void: get_tree().quit())
	menu.call("kur", oyun, harita)


func menu_kapat() -> void:
	if menu != null:
		menu.queue_free()
		menu = null


func _bosalt() -> void:
	basladi = false
	_ekran_kaldir()
	if masa != null:
		masa.queue_free()
		masa = null


func yeni(yil := 1873, tohum := -1) -> void:
	menu_kapat()
	_bosalt()
	oyun.call("yeni", tohum if tohum >= 0 else int(Time.get_unix_time_from_system()) % 1000000, yil)
	((oyun.get("durum") as RefCounted).get("d") as Dictionary)["zorluk"] = Menu.zorluk
	_basla()


func devam() -> void:
	menu_kapat()
	_bosalt()
	if not bool(oyun.call("ac", KAYIT)):
		menu_ac(false)
		return
	_basla()


func kaydet() -> void:
	if basladi and oyun.get("son") is Dictionary and not (oyun.get("son") as Dictionary).is_empty():
		return
	if basladi:
		oyun.call("kaydet", KAYIT)


func _basla() -> void:
	if harita != null and harita.has_method("kur"):
		harita.call("kur", oyun)
	if harita != null and harita.has_method("bosluklar"):
		harita.call("bosluklar", 0.0, 80.0, 0.0, 0.0)
	masa = Masa.new()
	add_child(masa)
	move_child(masa, _katman.get_index())
	masa.call("kur", oyun, harita)
	masa.connect("dosya_acildi", func(id: String) -> void: evrak_ac(id, true))
	masa.connect("defter_istendi", func() -> void: ekran_ac("defter"))
	masa.connect("payitaht_istendi", func() -> void: ekran_ac("payitaht"))
	masa.connect("menu_istendi", func() -> void: menu_ac(true))
	masa.connect("durdur_istendi", durdur)
	durdu = false
	basladi = true
	_harita_yenile()


func _simdi() -> int:
	var d: RefCounted = oyun.get("durum")
	return int(d.call("deger", "yil")) * 12 + int(d.call("deger", "ay")) - 1


# ---------------------------------------------------------------- zaman
func _process(_dt: float) -> void:
	if basladi and not elle and not durdu and not _mesgul and ekran == null and menu == null and _sozluk == null:
		adim()


## Bir ay yürür ya da bir durak açar. Ay geçişi ekranda AY_SURE kadar sürer.
func adim() -> void:
	if _mesgul or not basladi or ekran != null:
		return
	_mesgul = true
	oyun.set("tempo", Menu.tempo)
	var durak := str(oyun.call("adim"))
	if durak == "":
		masa.call("yenile", true)
		if _simdi() % 6 == 0:
			_harita_yenile()
		if not elle:
			await get_tree().create_timer(AY_SURE / maxf(Menu.hiz, 0.25)).timeout
		_mesgul = false
		return
	_mesgul = false
	masa.call("yenile", true)
	_harita_yenile()
	_durak_ac(durak)


func _haber_geldi(h: Dictionary) -> void:
	if masa == null or not basladi:
		return
	var b := str(h.get("baslik", ""))
	var t := str(h.get("metin", ""))
	masa.call("haber", ("[b]%s.[/b] %s" % [b.trim_suffix("."), t]) if b != "" else t)


func durdur() -> void:
	durdu = not durdu
	if masa != null:
		masa.call("durdu", durdu)


func _durak_ac(durak: String) -> void:
	match durak:
		"olay":
			var akis: RefCounted = oyun.get("akis")
			var acik: Array = akis.call("acik_olaylar")
			if not acik.is_empty():
				var bekler := int(akis.call("kalan_ay", str(acik[0]))) >= 0   # yalnız evrak var: en yenisi, ertelenebilir
				evrak_ac(str(acik[acik.size() - 1] if bekler else acik[0]), bekler)
		"harp", "masa", "gazete", "son":
			if durak == "son":
				DirAccess.remove_absolute(ProjectSettings.globalize_path(KAYIT))
			elif durak == "gazete":
				kaydet()
			ekran_ac(durak)


# ---------------------------------------------------------------- ekranlar
func evrak_ac(id: String, ertelenebilir := false) -> void:
	if ekran != null or _mesgul:
		return
	masa.call("yenile", true)
	var e: Control = Evrak.new()
	e.set("olay_id", id)
	e.set("ertelenebilir", ertelenebilir)
	e.connect("sozluk_istendi", sozluk_ac)
	e.connect("secildi", func(_d: Array) -> void:
		_harita_yenile()
		masa.call("yenile", true))
	_ekran_koy(e, "evrak")


func ekran_ac(ad: String) -> void:
	if not basladi or _ust != null:
		return
	if ekran != null:
		if ekran_adi in ["evrak", "harp", "masa"] and ad in ["defter", "payitaht"]:
			_ust_ac(ad)
		return
	var s: GDScript = load(EKRAN_YOL[ad]) if ResourceLoader.exists(EKRAN_YOL[ad]) else null
	if s == null or not s.can_instantiate():
		push_error("Ekran yüklenemedi: " + ad)
		_durak_atla(ad)
		return
	_ekran_koy(s.new(), ad)


## Karar verirken defterine ya da kabineye bakmak: evrak yerinde bekler.
func _ust_ac(ad: String) -> void:
	var s: GDScript = load(EKRAN_YOL[ad])
	if s == null or not s.can_instantiate():
		return
	_ust = s.new()
	ekran.visible = false
	_katman.add_child(_ust)
	_ust.connect("kapandi", func() -> void:
		if _ust != null:
			_ust.queue_free()
		_ust = null
		if ekran != null:
			ekran.visible = true)
	_ust.call("kur", oyun, harita)


## Ekranı olmayan durak oyunu kilitlemesin.
func _durak_atla(ad: String) -> void:
	match ad:
		"harp":
			(oyun.get("harp") as RefCounted).call("tur")
		"gazete":
			if oyun.has_method("gazete_kapat"):
				oyun.call("gazete_kapat")
		"son":
			_bosalt()
			menu_ac(false)


func _ekran_koy(e: Control, ad: String) -> void:
	ekran = e
	ekran_adi = ad
	masa.call("sadelestir", true)
	if ad != "evrak":
		_perde.create_tween().tween_property(_perde, "modulate:a", 1.0, 0.25)
	if ad == "evrak" and harita != null and harita.has_method("bosluklar"):
		harita.call("bosluklar", 0.0, 80.0, Evrak.eni(size.x) + 24.0, 0.0)
	_katman.add_child(e)
	e.connect("kapandi", _ekran_kapandi)
	e.call("kur", oyun, harita)


func _ekran_kaldir() -> void:
	if _ust != null:
		_ust.queue_free()
		_ust = null
	if ekran != null:
		ekran.queue_free()
		ekran = null
		ekran_adi = ""
	_perde.create_tween().tween_property(_perde, "modulate:a", 0.0, 0.25)


func _ekran_kapandi() -> void:
	var ad := ekran_adi
	_ekran_kaldir()
	if ad == "son":
		_bosalt()
		menu_ac(false)
		return
	if masa != null:
		masa.call("sadelestir", false)
		masa.call("yenile", true)
	_harita_yenile()
	if harita != null and ad in ["evrak", "harp", "masa"]:
		if harita.has_method("bosluklar"):
			harita.call("bosluklar", 0.0, 80.0, 0.0, 0.0)
		for f: String in ["genel", "sigdir", "tumu", "fit"]:
			if harita.has_method(f):
				harita.call(f)
				break


func _harita_yenile() -> void:
	if harita == null:
		return
	if harita.has_method("yenile"):
		harita.call("yenile")
	else:
		harita.queue_redraw()


func _il_tiklandi(id: String) -> void:
	if basladi and ekran == null and masa != null and id != "":
		masa.call("il_karti", id)


# ---------------------------------------------------------------- sözlük
func sozluk_ac(ad: String) -> void:
	sozluk_kapat()
	var veri: Dictionary = oyun.get("veri")
	var g: Dictionary = (veri.get("sozluk", {}) as Dictionary).get(ad, {})
	if g.is_empty():
		return
	_sozluk = Tema.belge("defter", 30)
	var en := minf(560.0, size.x * 0.42)
	_sozluk.position = Vector2(36, 100)
	_sozluk.size = Vector2(en, size.y - 150.0)
	add_child(_sozluk)
	var v := Tema.dikey(9)
	_sozluk.add_child(v)
	var u := Tema.yatay(8)
	u.add_child(Tema.baslik(str(g.get("name", g.get("ad", ad))), 25, Tema.MUREKKEP, true))
	var x := Tema.dugme("Kapat", "kagit", 14)
	x.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	x.pressed.connect(sozluk_kapat)
	u.add_child(x)
	v.add_child(u)
	var ic := Tema.dikey(10)
	v.add_child(Tema.kaydirma(ic))
	var metin: Variant = g.get("text", g.get("metin", []))
	for t: Variant in (metin if metin is Array else [metin]):
		var r := Tema.zengin(Evrak.bb(oyun, str(t)), 17)
		r.meta_clicked.connect(func(m: Variant) -> void: sozluk_ac(str(m).trim_prefix("codex:")))
		ic.add_child(r)
	for q: Variant in g.get("quotes", []):
		var qd: Dictionary = q
		ic.add_child(Tema.ayrac(true))
		ic.add_child(Tema.zengin("[i]%s[/i]" % Evrak.bb(oyun, str(qd.get("text", ""))), 16))
		ic.add_child(Tema.zengin(Evrak.bb(oyun, str(qd.get("source", ""))), 14, Tema.MUREKKEP_SOLUK))
	Tema.belir(_sozluk, 0.2)
	Ses.cal(self, "sayfa")


func sozluk_kapat() -> void:
	if _sozluk != null:
		_sozluk.queue_free()
		_sozluk = null


# ---------------------------------------------------------------- klavye
func _input(e: InputEvent) -> void:
	var k := e as InputEventKey
	if k != null and k.pressed and not k.echo and k.keycode == KEY_F11:   # menüde de çalışır
		var tam: bool = DisplayServer.window_get_mode() in [DisplayServer.WINDOW_MODE_FULLSCREEN, DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN]
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if tam else DisplayServer.WINDOW_MODE_FULLSCREEN)
		get_viewport().set_input_as_handled()
		return
	if _sozluk != null and k != null and k.pressed and k.keycode == KEY_ESCAPE:
		sozluk_kapat()
		get_viewport().set_input_as_handled()


func _unhandled_key_input(e: InputEvent) -> void:
	var k := e as InputEventKey
	if k == null or not k.pressed or k.echo or menu != null or not basladi:
		return
	match k.keycode:
		KEY_ESCAPE:
			menu_ac(true)
		KEY_SPACE:
			if ekran != null:
				return   # boşluk açık ekranındır
			durdur()
		KEY_D:
			ekran_ac("defter")
		KEY_P:
			ekran_ac("payitaht")
		KEY_F5:
			if ekran_adi == "son":
				return   # biten oyun kaydedilmez
			kaydet()
			masa.call("haber", "[i]Defter kaydedildi.[/i]")
		_:
			return
	get_viewport().set_input_as_handled()


func _notification(ne: int) -> void:
	if ne == NOTIFICATION_WM_CLOSE_REQUEST and basladi:
		kaydet()
