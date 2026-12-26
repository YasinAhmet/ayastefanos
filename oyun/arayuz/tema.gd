extends RefCounted
## Palet, yazı tipleri, belge/düğme/çubuk üreticileri ve animasyon yardımcıları. Hepsi `static`.
##
##   const Tema := preload("res://oyun/arayuz/tema.gd")
##   kok.theme = Tema.tema()                              # kök denetime bir kez
##   Tema.etiket("Hazine", 16, Tema.SOLUK)                # Label
##   Tema.baslik("İskenderiye'nin topları", 28)           # süslü başlık Label'ı
##   Tema.zengin("[b]…[/b]", 17)                          # RichTextLabel (içeriğe göre uzar)
##   Tema.belge("telgraf")                                # PanelContainer: telgraf irade nota gazete mektup rapor defter
##   Tema.panel("mesin")                                  # PanelContainer: mesin ceviz kagit ince saydam
##   Tema.dugme("Mühürle", "muhur")                       # Button: pirinc kagit muhur sade secenek
##   Tema.cubuk(40, 100, Tema.kaynak_rengi("hazine"))     # ProgressBar;  Tema.cubuk_ayarla(c, 55) akarak değiştirir
##   Tema.muhur("A", 96)                                  # Control: kırmızı balmumu mühür
##   Tema.belir(n) / kaybol(n) / sagdan_gel(n) / muhur_bas(n) / say(label, 10, 25) / titre(n) / nabiz(n)

# ---------------------------------------------------------------- palet
const ZEMIN := Color("d8c8a3")        ## en koyu masa
const CEVIZ := Color("eee3c9")        ## koyu panel
const CEVIZ_ACIK := Color("e2d2ad")
const PIRINC := Color("5f4a30")       ## çerçeve, vurgu
const PIRINC_ACIK := Color("84261d")
const PIRINC_KOYU := Color("8d7550")
const ACIK := Color("2a1e14")         ## koyu zeminde yazı
const SOLUK := Color("6b5840")        ## koyu zeminde ikincil yazı
const KAGIT := Color("ecdfc2")
const KAGIT_KOYU := Color("d3c09a")
const MUREKKEP := Color("2a1e14")     ## kâğıtta yazı
const MUREKKEP_SOLUK := Color("6d5a43")
const KIRMIZI := Color("9c2f27")      ## mühür, tehlike
const KIRMIZI_ACIK := Color("a93528")
const YESIL := Color("5d7d46")
const YESIL_ACIK := Color("4c6b36")
const MAVI := Color("3f5f78")
const MAVI_ACIK := Color("3f6480")
const MOR := Color("75609a")          ## alternatif tarih
const GOLGE := Color(0.05, 0.03, 0.02, 0.55)
const PERDE := Color(0.05, 0.035, 0.025, 0.72)  ## açılır ekranın arkasındaki karartma

# harita
const DENIZ := Color("9fb6b1")
const DENIZ_DERIN := Color("7f9c99")
const KARA := Color("dccfae")
const SINIR := Color("4a3a2a")
const DEVLET := {
	"OS": Color("c0694c"), "RU": Color("839a66"), "IN": Color("d59a9a"), "FR": Color("7d93b6"),
	"AL": Color("968d80"), "AV": Color("d6bb6b"), "IT": Color("bd98b8"), "YU": Color("8ab3cb"),
	"BU": Color("a5b564"), "SR": Color("b08564"), "RO": Color("d8b586"), "MI": Color("d9bc68"),
	"IR": Color("a0b89a"), "AR": Color("cab888"), "ER": Color("b79b9b"), "KU": Color("b09f78"),
	"RS": Color("cf6f5f"), "AB": Color("93a3c4"), "KA": Color("b4a488"),
}
const DEVLET_AD := {
	"OS": "Osmanlı", "RU": "Rusya", "IN": "İngiltere", "FR": "Fransa", "AL": "Almanya", "AV": "Avusturya",
	"IT": "İtalya", "YU": "Yunanistan", "BU": "Bulgaristan", "SR": "Sırbistan", "RO": "Romanya",
	"AB": "Amerika", "RS": "Sovyet Rusya", "IR": "İran", "KA": "Karadağ",
}
const KAYNAK := {
	"hazine": Color("d2a64f"), "borc": Color("a8483c"), "ordu": Color("7f8f55"), "donanma": Color("5c86a0"),
	"mesruiyet": Color("a9793f"), "itibar": Color("8d76ad"),
}

# yazı boyları
const BOY_KUCUK := 14
const BOY := 17
const BOY_BUYUK := 21
const BOY_BASLIK := 30

const _YAZI_YOL := "res://oyun/gorsel/yazi/"
const _DOKU_YOL := "res://oyun/gorsel/doku/"
const _YAZI := {
	"govde": "OldStandard-Regular.ttf", "kalin": "OldStandard-Bold.ttf",
	"italik": "OldStandard-Italic.ttf", "kalin_italik": "OldStandard-Italic.ttf",
	"baslik": "OldStandard-Bold.ttf", "gazete": "PlayfairDisplay_900Black.ttf",
	"daktilo": "CourierPrime_400Regular.ttf", "daktilo_kalin": "CourierPrime_700Bold.ttf",
	"simge": "DejaVuSans.ttf",
}
const _BELGE := ["telgraf", "irade", "nota", "gazete", "mektup", "rapor", "defter"]

static var _yazilar: Dictionary = {}
static var _dokular: Dictionary = {}
static var _tema: Theme


static func devlet_rengi(kod: String) -> Color:
	return DEVLET.get(kod, Color("cfc2a2"))


static func devlet_adi(kod: String) -> String:
	return DEVLET_AD.get(kod, kod)


static func kaynak_rengi(id: String) -> Color:
	return KAYNAK.get(id, PIRINC)


## Artış yeşil, düşüş kırmızı (borç gibi ters kaynaklar için ters = true).
static func fark_rengi(d: float, ters := false, koyu_zemin := true) -> Color:
	if absf(d) < 0.01:
		return SOLUK if koyu_zemin else MUREKKEP_SOLUK
	var iyi: bool = (d > 0.0) != ters
	if koyu_zemin:
		return YESIL_ACIK if iyi else KIRMIZI_ACIK
	return YESIL.darkened(0.15) if iyi else KIRMIZI


# ---------------------------------------------------------------- varlıklar
## tur: govde kalin italik kalin_italik baslik gazete daktilo daktilo_kalin
static func yazi(tur := "govde") -> Font:
	if _yazilar.has(tur):
		return _yazilar[tur]
	var yol: String = _YAZI_YOL + str(_YAZI.get(tur, _YAZI["govde"]))
	var f: Font = null
	if ResourceLoader.exists(yol):
		f = load(yol) as Font
	if f == null and FileAccess.file_exists(yol):
		var ff := FontFile.new()
		if ff.load_dynamic_font(yol) == OK:
			f = ff
	if f == null:
		var s := SystemFont.new()
		s.font_names = PackedStringArray(["Courier New", "Liberation Mono", "monospace"]) if tur.begins_with("daktilo") \
			else PackedStringArray(["EB Garamond", "Georgia", "Liberation Serif", "DejaVu Serif", "serif"])
		s.font_weight = 700 if ("kalin" in tur or tur in ["baslik", "gazete"]) else 400
		s.font_italic = "italik" in tur
		f = s
	elif tur != "simge" and FileAccess.file_exists(_YAZI_YOL + "DejaVuSans.ttf"):
		f.fallbacks = [yazi("simge")]   # ok, köşe işareti gibi simgeler
	if tur in ["govde", "italik", "kalin_italik"] and f is FontFile:
		var v := FontVariation.new()   # ince dizgi harfleri ekranda okunaklı dursun
		v.base_font = f
		v.variation_embolden = 0.55 if tur == "kalin_italik" else 0.28
		v.spacing_top = 2
		f = v
	_yazilar[tur] = f
	return f


## oyun/gorsel/doku/<ad>.png; yoksa null.
static func doku(ad: String) -> Texture2D:
	if _dokular.has(ad):
		return _dokular[ad]
	var t: Texture2D = resim(_DOKU_YOL + ad + ".png")
	_dokular[ad] = t
	return t


## Herhangi bir görseli yükler (içe aktarılmış olsun olmasın); bulunamazsa null.
static func resim(yol: String) -> Texture2D:
	if yol == "":
		return null
	if ResourceLoader.exists(yol):
		var r: Texture2D = load(yol) as Texture2D
		if r != null:
			return r
	if FileAccess.file_exists(yol):
		var img := Image.load_from_file(ProjectSettings.globalize_path(yol) if yol.begins_with("res://") else yol)
		if img != null and not img.is_empty():
			return ImageTexture.create_from_image(img)
	return null


# ---------------------------------------------------------------- stiller
static func duz(renk: Color, cerceve := Color.TRANSPARENT, kose := 3, ic := 10, kalinlik := 1) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = renk
	s.border_color = cerceve
	s.set_border_width_all(kalinlik if cerceve.a > 0.0 else 0)
	s.set_corner_radius_all(kose)
	s.set_content_margin_all(ic)
	return s


static func bos_stil(ic := 0) -> StyleBoxEmpty:
	var s := StyleBoxEmpty.new()
	s.set_content_margin_all(ic)
	return s


## Dokulu 9 parçalı stil. Belge dokularının çevresinde 48 piksel pişmiş gölge vardır; dışa taşar.
static func dokulu(ad: String, ic := 28, kenar := 112, tasma := 48) -> StyleBox:
	var t := doku(ad)
	if t == null:
		var yedek := duz(CEVIZ if ad in ["mesin", "ceviz"] else KAGIT, PIRINC_KOYU, 0, ic)
		yedek.shadow_color = GOLGE
		yedek.shadow_size = 10
		return yedek
	var s := StyleBoxTexture.new()
	s.texture = t
	s.set_texture_margin_all(kenar)
	s.set_expand_margin_all(tasma)
	s.set_content_margin_all(ic)
	s.axis_stretch_horizontal = StyleBoxTexture.AXIS_STRETCH_MODE_TILE_FIT
	s.axis_stretch_vertical = StyleBoxTexture.AXIS_STRETCH_MODE_TILE_FIT
	return s


## tur: mesin ceviz kagit ince saydam
static func panel_stili(tur := "ceviz", ic := 14) -> StyleBox:
	match tur:
		"mesin":
			return dokulu("mesin", maxi(ic, 20))
		"kagit":
			return dokulu("belge_rapor", maxi(ic, 18))
		"ince":
			return duz(Color(CEVIZ, 0.97), Color(PIRINC, 0.55), 0, ic)
		"saydam":
			return duz(Color(CEVIZ, 0.93), Color(PIRINC, 0.5), 0, ic)
	var s := duz(CEVIZ, PIRINC, 0, ic, 2)
	s.shadow_color = GOLGE
	s.shadow_size = 6
	return s


static func panel(tur := "ceviz", ic := 14) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", panel_stili(tur, ic))
	return p


## Olay türüne göre belge: telgraf irade nota gazete mektup rapor defter
static func belge(tur := "mektup", ic := 34) -> PanelContainer:
	var p := PanelContainer.new()
	var ad: String = tur if tur in _BELGE else "mektup"
	p.add_theme_stylebox_override("panel", dokulu("belge_" + ad, ic))
	return p


## Masa yüzeyi: tam ekran TextureRect (koyu ceviz).
static func masa_yuzeyi() -> Control:
	var t := doku("masa")
	if t == null:
		var c := ColorRect.new()
		c.color = ZEMIN
		c.set_anchors_preset(Control.PRESET_FULL_RECT)
		c.mouse_filter = Control.MOUSE_FILTER_IGNORE
		return c
	var r := TextureRect.new()
	r.texture = t
	r.stretch_mode = TextureRect.STRETCH_TILE
	r.set_anchors_preset(Control.PRESET_FULL_RECT)
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return r


# ---------------------------------------------------------------- denetimler
static func etiket(metin: String, boy := BOY, renk := ACIK, tur := "govde", sar := false) -> Label:
	var l := Label.new()
	l.text = metin
	l.add_theme_font_override("font", yazi(tur))
	l.add_theme_font_size_override("font_size", boy)
	l.add_theme_color_override("font_color", renk)
	if sar:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return l


static func baslik(metin: String, boy := BOY_BASLIK, renk := PIRINC_ACIK, sar := false) -> Label:
	return etiket(metin, boy, renk, "baslik", sar)


## İçeriğe göre uzayan BBCode metni; yükseklik için genişliği kap belirler.
static func zengin(bb: String, boy := BOY, renk := MUREKKEP, tur := "govde") -> RichTextLabel:
	var r := RichTextLabel.new()
	r.bbcode_enabled = true
	r.fit_content = true
	r.scroll_active = false
	r.clip_contents = false   # Ü, İ noktaları ilk satırda kesilmesin
	r.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r.mouse_filter = Control.MOUSE_FILTER_PASS
	var dak: bool = tur.begins_with("daktilo")
	r.add_theme_font_override("normal_font", yazi(tur))
	r.add_theme_font_override("bold_font", yazi("daktilo_kalin" if dak else "kalin"))
	r.add_theme_font_override("italics_font", yazi("daktilo" if dak else "italik"))
	r.add_theme_font_override("bold_italics_font", yazi("kalin_italik"))
	r.add_theme_font_override("mono_font", yazi("daktilo"))
	for k in ["normal_font_size", "bold_font_size", "italics_font_size", "bold_italics_font_size", "mono_font_size"]:
		r.add_theme_font_size_override(k, boy)
	r.add_theme_color_override("default_color", renk)
	r.add_theme_constant_override("line_separation", 3)
	r.text = bb
	return r


## tur: pirinc (koyu zemin) · kagit (kâğıtta) · muhur (kırmızı, ana eylem) · sade (çerçevesiz) · secenek (kâğıtta geniş, sola dayalı)
static func dugme(metin: String, tur := "pirinc", boy := BOY) -> Button:
	var b := Button.new()
	b.text = metin
	dugme_giydir(b, tur, boy)
	return b


static func dugme_giydir(b: Button, tur := "pirinc", boy := BOY) -> void:
	var zemin := CEVIZ_ACIK
	var cerceve := PIRINC_KOYU
	var ust := PIRINC
	var renk := ACIK
	var kose := 0
	match tur:
		"kagit":
			zemin = Color("e2d1ab"); cerceve = Color("8d7550"); ust = KIRMIZI; renk = MUREKKEP
		"secenek":
			zemin = Color(1.0, 0.97, 0.88, 0.42); cerceve = Color("a68f68"); ust = KIRMIZI; renk = MUREKKEP
		"muhur":
			zemin = KIRMIZI; cerceve = Color("5e1813"); ust = PIRINC_ACIK; renk = Color("fbeedb"); kose = 0
		"sade":
			zemin = Color(PIRINC, 0.0); cerceve = Color.TRANSPARENT; ust = Color(PIRINC, 0.35); renk = SOLUK
	var n := duz(zemin, cerceve, kose, 8)
	n.content_margin_left = 14
	n.content_margin_right = 14
	if tur in ["pirinc", "muhur", "kagit"]:
		n.border_width_bottom = 3
		n.shadow_color = Color(0, 0, 0, 0.28)
		n.shadow_size = 2
		n.shadow_offset = Vector2(0, 1)
	var h: StyleBoxFlat = n.duplicate()
	h.bg_color = Color(PIRINC, 0.14) if tur == "sade" else (Color(1.0, 0.98, 0.9, 0.85) if tur == "secenek" else zemin.lightened(0.1))
	h.border_color = ust
	var p: StyleBoxFlat = n.duplicate()
	p.bg_color = Color(PIRINC, 0.22) if tur == "sade" else zemin.darkened(0.16)
	p.border_width_bottom = 1
	p.content_margin_top = 10
	p.content_margin_bottom = 6
	var d: StyleBoxFlat = n.duplicate()
	d.bg_color = Color(zemin, zemin.a * 0.4)
	d.border_color = Color(cerceve, cerceve.a * 0.45)
	d.shadow_size = 0
	var f := duz(Color.TRANSPARENT, PIRINC_ACIK if tur != "secenek" else KIRMIZI, kose, 0, 2)
	f.draw_center = false
	b.add_theme_stylebox_override("normal", n)
	b.add_theme_stylebox_override("hover", h)
	b.add_theme_stylebox_override("pressed", p)
	b.add_theme_stylebox_override("hover_pressed", p)
	b.add_theme_stylebox_override("disabled", d)
	b.add_theme_stylebox_override("focus", f)
	b.add_theme_font_override("font", yazi("govde" if tur in ["secenek", "sade"] else "kalin"))
	b.add_theme_font_size_override("font_size", boy)
	b.add_theme_color_override("font_color", renk)
	b.add_theme_color_override("font_hover_color", PIRINC_ACIK if tur == "sade" else renk)
	b.add_theme_color_override("font_pressed_color", renk)
	b.add_theme_color_override("font_hover_pressed_color", renk)
	b.add_theme_color_override("font_focus_color", renk)
	b.add_theme_color_override("font_disabled_color", Color(renk, 0.62))
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	if tur == "secenek":
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL


static func cubuk(deger: float, azami := 100.0, renk := PIRINC, yukseklik := 8) -> ProgressBar:
	var c := ProgressBar.new()
	c.max_value = azami
	c.step = 0.01
	c.value = deger
	c.show_percentage = false
	c.custom_minimum_size = Vector2(60, yukseklik)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	c.mouse_filter = Control.MOUSE_FILTER_PASS
	var a := duz(Color(0.25, 0.17, 0.1, 0.2), Color(PIRINC_KOYU, 0.6), 0, 0)
	var b := duz(renk, renk.darkened(0.2), 0, 0)
	b.border_width_left = 0
	b.border_width_right = 0
	b.border_width_bottom = 0
	c.add_theme_stylebox_override("background", a)
	c.add_theme_stylebox_override("fill", b)
	return c


static func cubuk_ayarla(c: ProgressBar, deger: float, sure := 0.6) -> void:
	if not c.is_inside_tree():
		c.value = deger
		return
	c.create_tween().tween_property(c, "value", deger, sure).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


## Kırmızı balmumu mühür; harf kısa olmalı (1–3 harf).
static func muhur(harf := "", cap := 96) -> Control:
	var k := Control.new()
	k.custom_minimum_size = Vector2(cap, cap)
	k.size = Vector2(cap, cap)
	k.pivot_offset = Vector2(cap, cap) / 2.0
	k.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var t := doku("muhur")
	if t != null:
		var r := TextureRect.new()
		r.texture = t
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		r.set_anchors_preset(Control.PRESET_FULL_RECT)
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		k.add_child(r)
	else:
		var p := Panel.new()
		p.add_theme_stylebox_override("panel", duz(KIRMIZI, KIRMIZI.darkened(0.4), int(cap / 2.0), 0, 3))
		p.set_anchors_preset(Control.PRESET_FULL_RECT)
		p.mouse_filter = Control.MOUSE_FILTER_IGNORE
		k.add_child(p)
	if harf != "":
		var l := etiket(harf, int(cap * 0.34), Color("f0b9a6"), "baslik")
		l.add_theme_color_override("font_shadow_color", Color(0.2, 0.02, 0.02, 0.8))
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.set_anchors_preset(Control.PRESET_FULL_RECT)
		k.add_child(l)
	return k


## Pirinç ya da mürekkep renkli ince ayırıcı.
static func ayrac(kagitta := false, dikey := false) -> Control:
	var c := ColorRect.new()
	c.color = Color(MUREKKEP_SOLUK, 0.45) if kagitta else Color(PIRINC, 0.35)
	c.custom_minimum_size = Vector2(1, 0) if dikey else Vector2(0, 1)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return c


static func bosluk(px := 8) -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(px, px)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return c


static func esnek() -> Control:
	var c := bosluk(0)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.size_flags_vertical = Control.SIZE_EXPAND_FILL
	return c


static func dikey(ara := 8) -> VBoxContainer:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", ara)
	return v


static func yatay(ara := 8) -> HBoxContainer:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", ara)
	return h


static func kaydirma(icerik: Control) -> ScrollContainer:
	var s := ScrollContainer.new()
	s.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	s.size_flags_vertical = Control.SIZE_EXPAND_FILL
	icerik.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	s.add_child(icerik)
	return s


## Belgeye iliştirilen arşiv resmi: orana kırpar (dikey resimde yüzler üstte kalır), tek renge indirir.
static func belge_resmi(yol: String, boyut: Vector2) -> Texture2D:
	var an := "belge|%s|%d|%d" % [yol, int(boyut.x), int(boyut.y)]
	if _portreler.has(an):
		return _portreler[an]
	var t := resim(yol)
	if t == null:
		return null
	var img := t.get_image()
	if img == null or img.is_empty():
		return t
	if img.is_compressed():
		img.decompress()
	img.convert(Image.FORMAT_L8)
	var w := float(img.get_width())
	var h := float(img.get_height())
	var oran := boyut.x / maxf(boyut.y, 1.0)
	var gen := minf(w, h * oran)
	var yuk := gen / oran
	var ust := (h - yuk) * (0.14 if h > w * 0.95 else 0.42)
	img = img.get_region(Rect2i(int((w - gen) / 2.0), int(ust), int(gen), int(yuk)))
	img.generate_mipmaps()
	_portreler[an] = ImageTexture.create_from_image(img)
	return _portreler[an]


static var _portreler: Dictionary = {}
## Gravür çizgileri küçük boyda karıncalanmasın: yüze kırpar, tam boya Lanczos ile indirir, saklar.
static func portre_doku(yol: String, boyut: Vector2) -> Texture2D:
	var an := "%s|%d|%d" % [yol, int(boyut.x), int(boyut.y)]
	if _portreler.has(an):
		return _portreler[an]
	var t := resim(yol)
	if t == null:
		return null
	var img := t.get_image()
	if img == null or img.is_empty():
		return t
	if img.is_compressed():
		img.decompress()
	img.convert(Image.FORMAT_RGB8)
	var w := float(img.get_width())
	var h := float(img.get_height())
	var oran := boyut.x / maxf(boyut.y, 1.0)
	var gen := w * (0.72 if yol.contains("/portre/") and boyut.x < 150.0 else 0.98)
	var yuk := minf(gen / oran, h * 0.98)
	gen = minf(gen, yuk * oran)
	var ust := h * 0.09 if yol.contains("/portre/") else 0.0
	ust = minf(ust, h - yuk)
	img = img.get_region(Rect2i(int((w - gen) / 2.0), int(ust), int(gen), int(yuk)))
	var hedef := boyut * 2.0
	if gen > hedef.x:
		img.resize(int(hedef.x), int(hedef.y), Image.INTERPOLATE_LANCZOS)
	img.generate_mipmaps()
	_portreler[an] = ImageTexture.create_from_image(img)
	return _portreler[an]


## Pirinç çerçeveli portre; yol bulunamazsa baş harf gösterir.
static func portre(yol: String, ad := "", boyut := Vector2(72, 90)) -> Control:
	var p := PanelContainer.new()
	p.custom_minimum_size = boyut
	p.clip_contents = true
	p.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	p.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	p.add_theme_stylebox_override("panel", duz(CEVIZ_ACIK, PIRINC_KOYU, 2, 3, 2))
	var t := portre_doku(yol, boyut)
	if t != null:
		var r := TextureRect.new()
		r.texture = t
		r.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		p.add_child(r)
	else:
		var l := baslik(ad.substr(0, 1), int(boyut.y * 0.42), PIRINC)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		p.add_child(l)
	return p


static func temizle(kap: Node) -> void:
	for c in kap.get_children():
		kap.remove_child(c)
		c.queue_free()


# ---------------------------------------------------------------- Theme kaynağı
static func tema() -> Theme:
	if _tema != null:
		return _tema
	var t := Theme.new()
	t.default_font = yazi("govde")
	t.default_font_size = BOY
	t.set_color("font_color", "Label", ACIK)
	t.set_color("default_color", "RichTextLabel", ACIK)
	t.set_font("bold_font", "RichTextLabel", yazi("kalin"))
	t.set_font("italics_font", "RichTextLabel", yazi("italik"))
	t.set_font("bold_italics_font", "RichTextLabel", yazi("kalin_italik"))
	t.set_stylebox("panel", "PanelContainer", panel_stili())
	t.set_stylebox("panel", "Panel", panel_stili())
	t.set_stylebox("panel", "TooltipPanel", duz(KAGIT, PIRINC_KOYU, 2, 9))
	t.set_color("font_color", "TooltipLabel", MUREKKEP)
	t.set_font_size("font_size", "TooltipLabel", 16)
	for sinif in ["Button", "OptionButton"]:
		var b := dugme("", "pirinc")
		for s in ["normal", "hover", "pressed", "hover_pressed", "disabled", "focus"]:
			t.set_stylebox(s, sinif, b.get_theme_stylebox(s))
		t.set_color("font_color", sinif, ACIK)
		b.free()
	for eksen in ["VScrollBar", "HScrollBar"]:
		t.set_stylebox("scroll", eksen, duz(Color(0, 0, 0, 0.16), Color.TRANSPARENT, 4, 4))
		t.set_stylebox("grabber", eksen, duz(Color(PIRINC_KOYU, 0.75), Color.TRANSPARENT, 4, 4))
		t.set_stylebox("grabber_highlight", eksen, duz(PIRINC, Color.TRANSPARENT, 4, 4))
		t.set_stylebox("grabber_pressed", eksen, duz(PIRINC_ACIK, Color.TRANSPARENT, 4, 4))
	t.set_stylebox("panel", "PopupMenu", duz(CEVIZ, PIRINC_KOYU, 2, 8))
	_tema = t
	return t


# ---------------------------------------------------------------- animasyon
static func belir(n: CanvasItem, sure := 0.3, gecikme := 0.0) -> Tween:
	n.modulate.a = 0.0
	n.visible = true
	var t := n.create_tween()
	if gecikme > 0.0:
		t.tween_interval(gecikme)
	t.tween_property(n, "modulate:a", 1.0, sure)
	return t


static func kaybol(n: CanvasItem, sure := 0.2, sil := false) -> Tween:
	var t := n.create_tween()
	t.tween_property(n, "modulate:a", 0.0, sure)
	t.tween_callback(n.queue_free if sil else n.hide)
	return t


## Belge masaya sağdan, hafif dönerek gelir. Kap içinde değil, serbest konumlu denetimde kullanın.
static func sagdan_gel(n: Control, sure := 0.45) -> Tween:
	var x := n.position.x
	n.pivot_offset = n.size / 2.0
	n.position.x = x + 620.0
	n.rotation = 0.05
	n.modulate.a = 0.0
	n.visible = true
	var t := n.create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	t.tween_property(n, "position:x", x, sure)
	t.tween_property(n, "rotation", 0.0, sure)
	t.tween_property(n, "modulate:a", 1.0, sure * 0.5)
	return t


static func saga_git(n: Control, sure := 0.3, sil := false) -> Tween:
	var x := n.position.x
	var t := n.create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	t.tween_property(n, "position:x", x + 620.0, sure)
	t.tween_property(n, "modulate:a", 0.0, sure)
	t.chain().tween_callback(func() -> void:
		if sil:
			n.queue_free()
		else:
			n.hide()
			n.position.x = x
			n.modulate.a = 1.0)
	return t


## Mühür yukarıdan iner ve basılır.
static func muhur_bas(n: Control, sure := 0.28) -> Tween:
	n.pivot_offset = n.size / 2.0
	n.scale = Vector2(2.4, 2.4)
	n.rotation = -0.25
	n.modulate.a = 0.0
	n.visible = true
	var t := n.create_tween().set_parallel(true)
	t.tween_property(n, "scale", Vector2(0.94, 0.94), sure).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	t.tween_property(n, "rotation", -0.12, sure)
	t.tween_property(n, "modulate:a", 1.0, sure * 0.6)
	t.chain().tween_property(n, "scale", Vector2.ONE, 0.12)
	return t


## Sayıyı akıtarak yazar; bicim "%d" ya da "%d%%" gibi.
static func say(l: Label, eski: float, yeni: float, sure := 0.6, bicim := "%d") -> Tween:
	var t := l.create_tween()
	t.tween_method(func(v: float) -> void: l.text = bicim % int(round(v)), eski, yeni, sure)
	return t


## Denetimi yerinde titretir (hata, darbe). Bittiğinde yerine döner.
static func titre(n: Control, guc := 7.0, sure := 0.35) -> Tween:
	var yer := n.position
	var t := n.create_tween()
	t.tween_method(func(k: float) -> void:
		n.position = yer + Vector2(sin(k * 47.0), cos(k * 39.0)) * guc * (1.0 - k), 0.0, 1.0, sure)
	t.tween_callback(func() -> void: n.position = yer)
	return t


## Sürekli hafif parlama (bekleyen evrak). Dönen Tween'i kill() ile durdurun.
static func nabiz(n: CanvasItem, alt := 0.6, sure := 0.8) -> Tween:
	var t := n.create_tween().set_loops()
	t.tween_property(n, "modulate:a", alt, sure).set_trans(Tween.TRANS_SINE)
	t.tween_property(n, "modulate:a", 1.0, sure).set_trans(Tween.TRANS_SINE)
	return t
