extends Control
## Olay belgesi. Sağdan süzülür; metin, danışmanlar, ◂ Çünkü satırları, seçenekler, mühür, sonuç, "Tarihte ne oldu?".
##   e.olay_id = "misir_bombardiman"; add_child(e); e.kur(oyun, harita)
## Klavye: 1–4 seçenek, boşluk/Enter devam, T tarihte ne oldu.

signal kapandi
signal sozluk_istendi(ad: String)
signal secildi(degisimler: Array)

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")

const AYLAR := ["", "Ocak", "Şubat", "Mart", "Nisan", "Mayıs", "Haziran", "Temmuz", "Ağustos", "Eylül", "Ekim", "Kasım", "Aralık"]
const TERS := ["borc", "subay"]
const GUVEN_AD := {"ermeni": "Ermeniler", "arap": "Araplar", "kurt": "Kürtler", "rum": "Rumlar", "bulgar": "Bulgarlar",
	"arnavut": "Arnavutlar", "turk": "Türkler", "yahudi": "Yahudiler"}
const DURUM_AD := {"gorevde": "görevde", "bosta": "boşta", "surgun": "sürgünde", "oldu": "öldü"}
const KOLTUK_AD := {"saray": "Saray", "cemiyet": "Cemiyet", "ahrar": "Ahrar", "mutareke": "Mütareke hükûmeti"}

var oyun: RefCounted
var harita: Control
var olay_id := ""
var olay: Dictionary = {}
var belge: PanelContainer
var bitti := false          # seçim yapıldı, sonuç ekranda
var ertelenebilir := false  # masadaki dosya: karar vermeden kapatılabilir

var _govde: VBoxContainer
var _alt: VBoxContainer
var _kaydir: ScrollContainer
var _ipucu: RichTextLabel
var _dugmeler: Array[Button] = []
var _satirlar: Array[Control] = []
var _tarih_kutu: Control
var _tarih_dugme: Button
var _kilit := false
var _kapaniyor := false


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func kur(o: RefCounted, h: Control = null) -> void:
	oyun = o
	harita = h
	olay = olay_bul(oyun, olay_id)
	if olay.is_empty():
		push_warning("evrak: olay yok: " + olay_id)
		kapandi.emit.call_deferred()
		return
	_yap()
	resized.connect(_yerles)
	await get_tree().process_frame
	await _yerles()
	Tema.sagdan_gel(belge)
	Ses.cal(self, "telgraf" if belge_turu(olay) == "telgraf" else "kagit")
	if harita != null and harita.has_method("odaklan") and olay.get("yer") != null and str(olay["yer"]) != "":
		harita.call("odaklan", str(olay["yer"]))


# ---------------------------------------------------------------- ortak yardımcılar (başka ekranlar da kullanır)
static var _dizin: Dictionary = {}
static var _dizin_veri: int = 0

static func olay_bul(o: RefCounted, id: String) -> Dictionary:
	var veri: Dictionary = o.get("veri")
	var liste: Array = veri.get("olaylar", [])
	if _dizin_veri != liste.size() or not _dizin.has(id):
		_dizin.clear()
		_dizin_veri = liste.size()
		for e: Dictionary in liste:
			_dizin[str(e["id"])] = e
	return _dizin.get(id, {})


## Belge görünümü: olayın türünden, yerinden ve başlığındaki işaretlerden.
static func belge_turu(e: Dictionary) -> String:
	if e.get("belge") != null:
		return str(e["belge"])
	var b: String = (str(e.get("baslik", "")) + " " + str(e.get("id", ""))).to_lower()
	match str(e.get("tur", "")):
		"harekat":
			return "telgraf"
		"girisim":
			return "irade"
		"tepki":
			return "mektup"
		"haber":
			return "gazete"
	for s: String in ["nota", "ultimatom", "ültimatom", "sefir", "elçi", "konferans", "kongre", "muahede", "antlaşma", "teklif"]:
		if s in b:
			return "nota"
	for s: String in ["telgraf", "harp", "isyan", "baskın", "cephe", "ordu", "top", "prut", "ayaklan", "bomba", "işgal", "çıkarma"]:
		if s in b:
			return "telgraf"
	for s: String in ["mektup", "rica", "arzuhal", "muhacir", "defter"]:
		if s in b:
			return "mektup"
	if str(e.get("tur", "")) == "evrak":
		return "rapor"
	return "irade" if e.get("cipa") != null else "mektup"


static func belge_basligi(tur: String, koltuk: String, ay := 99999) -> String:
	match tur:
		"telgraf":
			return "TELGRAFNAME  ·  ACELE"
		"nota":
			return "HARİCİYE NEZARETİ  ·  NOTA"
		"rapor":
			return "BABIÂLİ  ·  ARZ TEZKERESİ"
		"gazete":
			return "HAVADİS"
		"irade":
			return ("DOLMABAHÇE" if ay < 1876 * 12 + 8 else "YILDIZ") + "  ·  İRADE LÂYİHASI" if koltuk == "saray" else "MECLİS-İ VÜKELÂ  ·  KARAR LÂYİHASI"
	return "MAHREM  ·  MEKTUP"


static func gorsel_yolu(ad: Variant) -> String:
	if ad == null or str(ad) == "":
		return ""
	var s := str(ad)
	if s.begins_with("res://"):
		return s
	for k: String in ["res://oyun/gorsel/olay/", "res://oyun/gorsel/", "res://game/assets/images/"]:
		if ResourceLoader.exists(k + s) or FileAccess.file_exists(k + s):
			return k + s
	return ""


static func kisi_gorseli(o: RefCounted, id: String) -> String:
	for uz: String in ["png", "jpg", "webp"]:
		var p := "res://oyun/gorsel/portre/%s.%s" % [id, uz]
		if ResourceLoader.exists(p) or FileAccess.file_exists(p):
			return p
	var veri: Dictionary = o.get("veri")
	var k: Dictionary = (veri.get("kisiler", {}) as Dictionary).get(id, {})
	return gorsel_yolu(k.get("gorsel"))


static func kisi_adi(o: RefCounted, id: String) -> String:
	var veri: Dictionary = o.get("veri")
	var k: Dictionary = (veri.get("kisiler", {}) as Dictionary).get(id, {})
	return str(k.get("ad", id.capitalize()))


## [[Not|Görünen]] → tıklanabilir sözlük bağlantısı; kaynak simgeleri silinir.
static func bb(o: RefCounted, t: String) -> String:
	if t.contains("{i:"):
		for s: String in ["{i:book} ", "{i:wiki} ", "{i:guess} ", "{i:book}", "{i:wiki}", "{i:guess}"]:
			t = t.replace(s, "")
	t = t.replace("[color=#8db4e2]", "[color=#%s]" % Tema.MAVI.to_html(false))
	if not t.contains("[["):
		return t
	var veri: Dictionary = o.get("veri")
	var soz: Dictionary = veri.get("sozluk", {})
	var out := ""
	var i := 0
	while true:
		var a := t.find("[[", i)
		var b := t.find("]]", a) if a >= 0 else -1
		if a < 0 or b < 0:
			break
		out += t.substr(i, a - i)
		var ic := t.substr(a + 2, b - a - 2)
		var bol := ic.split("|")
		var hedef := bol[0].split("#")[0]
		var gor := bol[bol.size() - 1]
		out += ("[url=codex:%s][color=#%s]%s[/color][/url]" % [hedef, Tema.MAVI.to_html(false), gor]) if soz.has(hedef) else gor
		i = b + 2
	return out + t.substr(i)


## {yol, eski, yeni} → {tur, ad, eski, yeni, sayi, fark, ters, renk, kisi, il} — gösterilmeyecekse {}.
static func degisim_oku(o: RefCounted, d: Dictionary) -> Dictionary:
	var yol := str(d.get("yol", ""))
	var eski: Variant = d.get("eski")
	var yeni: Variant = d.get("yeni")
	var veri: Dictionary = o.get("veri")
	var sayi: bool = (yeni is int or yeni is float) and (eski is int or eski is float)
	var r := {"yol": yol, "eski": eski, "yeni": yeni, "sayi": sayi, "fark": 0.0, "ters": false, "tur": "", "ad": yol,
		"kisi": "", "il": "", "renk": Tema.PIRINC}
	if sayi:
		r["fark"] = float(yeni) - float(eski)
		if absf(float(r["fark"])) < 0.5:
			return {}
	elif eski == yeni:
		return {}
	var p := yol.split(".")
	if p.size() == 1:
		for k: Dictionary in veri.get("kaynaklar", []):
			if str(k["id"]) == yol:
				if not bool(k.get("gorunur", true)):
					return {}
				r["tur"] = "kaynak"
				r["ad"] = str(k["ad"])
				r["ters"] = yol in TERS
				r["renk"] = Tema.kaynak_rengi(yol)
				return r
		var olg: Dictionary = (veri.get("olgular", {}) as Dictionary).get(yol, {})
		if yol == "koltuk":
			r["tur"] = "olgu"
			r["ad"] = "Masada oturan"
			r["yeni"] = KOLTUK_AD.get(str(yeni), str(yeni))
			return r
		if olg.is_empty():
			return {}
		var dg: Dictionary = olg.get("degerler", {})
		r["tur"] = "olgu"
		r["ad"] = str(olg.get("ad", yol))
		r["yeni"] = str(dg.get(str(yeni), yeni))
		return r
	var b := p[1]
	match p[0]:
		"iliski":
			r["tur"] = "iliski"
			r["ad"] = Tema.devlet_adi(b)
			r["renk"] = Tema.devlet_rengi(b)
		"guven":
			r["tur"] = "guven"
			r["ad"] = str(GUVEN_AD.get(b, b.capitalize()))
		"asayis":
			r["tur"] = "asayis"
			r["il"] = b
			r["ad"] = il_adi(o, b) + " asayişi"
		"tutan", "sahip":
			r["tur"] = "il"
			r["il"] = b
			r["ad"] = il_adi(o, b)
			r["sayi"] = false
			r["eski"] = Tema.devlet_adi(str(eski))
			r["yeni"] = Tema.devlet_adi(str(yeni)) + (" işgali" if p[0] == "tutan" and str(yeni) != "OS" else "")
			r["renk"] = Tema.devlet_rengi(str(yeni))
		"kisi":
			r["tur"] = "kisi"
			r["kisi"] = b
			r["ad"] = kisi_adi(o, b)
			if not sayi:
				if p.size() > 2 and p[2] not in ["durum", "tutum"]:
					return {}
				r["yeni"] = str(DURUM_AD.get(str(yeni), str(yeni)))
		"ordu":
			var od: Dictionary = (veri.get("ordular", {}) as Dictionary).get(b, {})
			r["tur"] = "ordu"
			r["renk"] = Tema.kaynak_rengi("ordu")
			var alan := p[2] if p.size() > 2 else "guc"
			r["ad"] = "%s · %s" % [str(od.get("ad", b)), {"guc": "güç", "moral": "moral", "ikmal": "ikmal", "kumandan": "kumandan", "yer": "yer"}.get(alan, alan)]
			if alan == "kumandan":
				r["yeni"] = kisi_adi(o, str(yeni))
				r["kisi"] = str(yeni)
			elif alan == "yer":
				r["yeni"] = il_adi(o, str(yeni))
			elif not sayi:
				return {}
		"hat":
			var ce: Dictionary = (veri.get("cepheler", {}) as Dictionary).get(b, {})
			r["tur"] = "cephe"
			r["ad"] = "%s hattı" % str(ce.get("ad", b.capitalize()))
		"harp":
			var ha: Dictionary = (veri.get("harpler", {}) as Dictionary).get(b, {})
			r["tur"] = "olgu"
			r["ad"] = str(ha.get("ad", b.capitalize()))
			r["yeni"] = {"suruyor": "Harp başladı", "bitti": "Harp bitti"}.get(str(yeni), str(yeni))
		"nufus":
			r["tur"] = "nufus"
			r["ad"] = "Nüfus · " + str(GUVEN_AD.get(p[p.size() - 1], p[p.size() - 1].capitalize()))
			if not sayi:
				return {}
		_:
			return {}
	return r


static var _il_ad: Dictionary = {}

static func il_adi(o: RefCounted, id: String) -> String:
	if _il_ad.is_empty():
		var veri: Dictionary = o.get("veri")
		for p: Dictionary in veri.get("iller", []):
			_il_ad[str(p["id"])] = str(p["ad"])
	return str(_il_ad.get(id, id.capitalize()))


## Etkilerden kaba yön: "Hazine ferahlar · İtibar sarsılır". Kesin sayı verilmez.
static func ipucu_yaz(o: RefCounted, etkiler: Array) -> String:
	var par: PackedStringArray = []
	var veri: Dictionary = o.get("veri")
	var derin := false
	var devam := false
	for e: Dictionary in etkiler:
		var t := str(e.get("t", ""))
		var id := str(e.get("id", ""))
		var ad := ""
		var ters := false
		match t:
			"kaynak":
				for k: Dictionary in veri.get("kaynaklar", []):
					if str(k["id"]) == id and bool(k.get("gorunur", true)):
						ad = str(k["ad"])
				ters = id in TERS
				if ad == "":
					derin = true
			"iliski":
				ad = Tema.devlet_adi(id)
			"guven":
				ad = str(GUVEN_AD.get(id, id))
			"asayis":
				ad = il_adi(o, id) + " asayişi" if _il_ad.has(id) else "Asayiş"
			"cephe":
				ad = "Cephe"
			"ordu":
				ad = str(((veri.get("ordular", {}) as Dictionary).get(id, {}) as Dictionary).get("ad", "Ordu"))
			"kisi":
				ad = kisi_adi(o, id)
			"nufus":
				par.append("[color=#%s]Ahali etkilenir[/color]" % Tema.KIRMIZI.to_html(false))
			"il":
				par.append("%s el değiştirir" % il_adi(o, id))
			"harp":
				par.append("[color=#%s]Harp[/color]" % Tema.KIRMIZI.to_html(false))
			"baris":
				par.append("Barış masası")
			"olgu":
				derin = true
			"sira":
				devam = true
			"eger":
				derin = true
		if ad != "" and e.get("d") != null:
			var d := float(e["d"])
			if absf(d) < 0.5:
				continue
			var ok := ("↑" if d > 0.0 else "↓").repeat(1 if absf(d) <= 5.0 else (2 if absf(d) <= 12.0 else 3))
			par.append("[color=#%s]%s %s[/color]" % [Tema.fark_rengi(d, ters, false).to_html(false), ad, ok])
	if par.size() > 6:
		par = par.slice(0, 6)
		par.append("…")
	if devam:
		par.append("[i]arkası gelir[/i]")
	elif derin:
		par.append("[i]izi kalır[/i]")
	return "   ".join(par)


## Bir koşulun okuduğu yolları değiştiren izler → "◂ Çünkü…" satırları (yinelenmeden).
func _cunku(k: Variant, gorulen: Dictionary) -> Array[String]:
	var out: Array[String] = []
	if ozel.is_empty():
		for w: Variant in (oyun.get("veri") as Dictionary).get("ozel", []):
			ozel[str(w)] = true
	if k == null:
		return out
	var durum: RefCounted = oyun.get("durum")
	for n: Dictionary in durum.call("nedenler", k):
		var iz := str(n.get("iz", "")).strip_edges()
		if iz == "" or gorulen.has(iz):
			continue
		gorulen[iz] = true
		out.append(cunku_yaz(n))
	return out


## 1876 → "1876'da"
static func yilda(y: int) -> String:
	var b := y % 10
	var ek: String = ["", "de", "de", "te", "te", "te", "da", "de", "de", "da"][b]
	if b == 0:
		ek = ["de", "da", "de", "da", "ta", "de", "ta", "te", "de", "da"][int(y / 10.0) % 10]
	return "%d'%s" % [y, ek]


## "Asılsız jurnali…" → "asılsız jurnali…"; özel adlar (derleyicinin `ozel` listesi) büyük kalır.
static var ozel: Dictionary = {}
static func kucult(iz: String) -> String:
	if iz.length() < 2:
		return iz
	var kelime := iz.get_slice(" ", 0).get_slice("'", 0).get_slice("’", 0).trim_suffix(",")
	if ozel.has(kelime) or kelime == "" or kelime.left(1) in ["\"", "“", "'"] or (kelime.length() > 1 and kelime == kelime.to_upper()):
		return iz
	var h := iz.left(1)
	return ({"I": "ı", "İ": "i"}.get(h, h.to_lower()) as String) + iz.substr(1)


static func cunku_yaz(n: Dictionary) -> String:
	var iz := str(n.get("iz", "")).strip_edges().trim_suffix(".")
	var y := int(n.get("y", 0))
	var bas := ""
	if y > 0 and not iz.contains(str(y)):
		bas = "%s " % yilda(y)
	iz = kucult(iz)
	return "[color=#%s]◂ [i]Çünkü %s%s.[/i][/color]" % [Tema.KIRMIZI.to_html(false), bas, iz]


# ---------------------------------------------------------------- belge
func _yap() -> void:
	var durum: RefCounted = oyun.get("durum")
	var tur := belge_turu(olay)
	var koltuk := str(durum.call("deger", "koltuk"))
	belge = Tema.belge(tur, 30)
	belge.modulate.a = 0.0
	add_child(belge)
	var v := Tema.dikey(8)
	belge.add_child(v)

	var ust := Tema.yatay(10)
	v.add_child(ust)
	var y := int(durum.call("deger", "yil"))
	var m := int(durum.call("deger", "ay"))
	ust.add_child(Tema.etiket(belge_basligi(tur, koltuk, y * 12 + m - 1), 15, Tema.KIRMIZI, "daktilo_kalin" if tur == "telgraf" else "kalin"))
	ust.add_child(Tema.esnek())
	ust.add_child(Tema.etiket("%s %d" % [AYLAR[clampi(m, 0, 12)], y], 16, Tema.MUREKKEP_SOLUK, "daktilo" if tur == "telgraf" else "italik"))
	if ertelenebilir:
		var x := Tema.dugme("Sonra", "kagit", 14)
		x.tooltip_text = "Dosyayı yığına geri koy (Esc)"
		x.pressed.connect(kapat)
		ust.add_child(x)
	v.add_child(Tema.ayrac(true))
	var bas := Tema.baslik(str(olay.get("baslik", "")), 29, Tema.MUREKKEP, true)
	v.add_child(bas)
	if bool(olay.get("alternatif", false)):
		v.add_child(Tema.etiket("Tarihte yaşanmadı; sizin tarihinizde yaşanıyor.", 14, Tema.MOR, "italik"))

	_govde = Tema.dikey(10)
	_kaydir = Tema.kaydirma(_govde)
	v.add_child(_kaydir)

	var gorulen := {}
	var akis: RefCounted = oyun.get("akis")
	for n: Dictionary in (akis.call("olay_nedenleri", olay_id) as Array).slice(0, 3):
		var iz := str(n.get("iz", "")).strip_edges()
		if iz != "" and not gorulen.has(iz):
			gorulen[iz] = true
			_govde.add_child(Tema.zengin(cunku_yaz(n), 17))
	var resim := Tema.resim(gorsel_yolu(olay.get("gorsel")))
	if resim != null:
		var c := PanelContainer.new()
		c.add_theme_stylebox_override("panel", Tema.duz(Tema.KAGIT, Tema.MUREKKEP_SOLUK, 0, 4))
		var tr := TextureRect.new()
		tr.texture = resim
		tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		tr.custom_minimum_size = Vector2(0, 190)
		tr.modulate = Color(1.0, 0.95, 0.85)
		c.add_child(tr)
		_govde.add_child(c)
	var boy := 18 if tur != "telgraf" else 16
	var metinler: Array = olay.get("metin", [])
	for p: Dictionary in metinler:
		var t := str(durum.call("metin", p))
		if t.strip_edges() == "":
			continue
		_govde.add_child(_baglantili(bb(oyun, t), boy, "daktilo" if tur == "telgraf" else "govde"))
		for s: String in _cunku(p.get("k"), gorulen).slice(0, 2):
			_govde.add_child(Tema.zengin(s, 15))
	var gor: Array = olay.get("gorus", [])
	if not gor.is_empty():
		_govde.add_child(Tema.ayrac(true))
	for g: Dictionary in gor:
		var t := str(durum.call("metin", g))
		if t.strip_edges() == "":
			continue
		_govde.add_child(_danisman(g, t, gorulen))

	_alt = Tema.dikey(6)
	v.add_child(_alt)
	_alt.add_child(Tema.ayrac(true))
	_secenekleri_yaz(gorulen)


func _baglantili(t: String, boy: int, tur := "govde") -> RichTextLabel:
	var r := Tema.zengin(t, boy, Tema.MUREKKEP, tur)
	r.meta_underlined = false
	r.meta_clicked.connect(func(m: Variant) -> void:
		sozluk_istendi.emit(str(m).trim_prefix("codex:")))
	return r


func _danisman(g: Dictionary, t: String, gorulen: Dictionary) -> Control:
	var id := str(g.get("kisi", ""))
	var h := Tema.yatay(12)
	h.add_child(Tema.portre(kisi_gorseli(oyun, id), kisi_adi(oyun, id), Vector2(64, 78)))
	var v := Tema.dikey(1)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(v)
	var ust := Tema.yatay(8)
	ust.add_child(Tema.etiket(kisi_adi(oyun, id), 16, Tema.MUREKKEP, "kalin"))
	var durum: RefCounted = oyun.get("durum")
	var tt: Variant = durum.call("deger", "kisi.%s.tutum" % id)
	if tt is int or tt is float:
		var tf := float(tt)
		var soz := "size bağlı" if tf >= 70.0 else ("güveniyor" if tf >= 55.0 else ("mesafeli" if tf >= 35.0 else "size küskün"))
		if tf > 0.0:
			ust.add_child(Tema.etiket(soz, 14, Tema.YESIL if tf >= 55.0 else (Tema.MUREKKEP_SOLUK if tf >= 35.0 else Tema.KIRMIZI), "italik"))
	v.add_child(ust)
	v.add_child(_baglantili("“%s”" % bb(oyun, t).trim_prefix("“").trim_suffix("”").trim_prefix("\"").trim_suffix("\""), 17, "italik"))
	for s: String in _cunku(g.get("k"), gorulen).slice(0, 1):
		v.add_child(Tema.zengin(s, 14))
	return h


func _secenekleri_yaz(gorulen: Dictionary) -> void:
	var akis: RefCounted = oyun.get("akis")
	var ham: Array = olay.get("secenek", [])
	var liste: Array = akis.call("secenekler", olay_id)
	var no := 0
	for s: Dictionary in liste:
		var i := int(s.get("i", no))
		no += 1
		var sat := Tema.dikey(1)
		var acik := bool(s.get("acik", true))
		var b := Tema.dugme("%d.  %s" % [no, _sade(str(s.get("ad", "")))], "secenek", 17)
		b.disabled = not acik
		b.focus_mode = Control.FOCUS_ALL
		sat.add_child(b)
		var hs: Dictionary = ham[i] if i < ham.size() else {}
		var etki: Array = hs.get("etki", [])
		if acik:
			var ip := ipucu_yaz(oyun, etki)
			if bool(s.get("borca", false)):
				ip += "   [color=#%s]bedeli borca yazılır[/color]" % Tema.KIRMIZI.to_html(false)
			var goster := func() -> void: _ipucu.text = ip if ip != "" else "[i]Sonucu kestirilemiyor.[/i]"
			b.mouse_entered.connect(goster)
			b.focus_entered.connect(goster)
			b.mouse_exited.connect(func() -> void: _ipucu.text = _varsayilan())
			b.pressed.connect(_sec.bind(i, b))
			for c: String in _cunku(hs.get("k"), gorulen).slice(0, 1):
				sat.add_child(Tema.zengin("     " + c, 14))
		else:
			var kt := str(s.get("kilit_nedeni", "")).strip_edges().replace("\n", "   ")
			sat.add_child(Tema.zengin("     [color=#%s][i]%s[/i][/color]" % [Tema.KIRMIZI.to_html(false), ("Kapalı: " + kt) if kt != "" else "Bu yol bugün kapalı."], 14))
		_dugmeler.append(b)
		_satirlar.append(sat)
		_alt.add_child(sat)
	_ipucu = Tema.zengin(_varsayilan(), 15, Tema.MUREKKEP_SOLUK)
	_ipucu.fit_content = false
	_ipucu.custom_minimum_size = Vector2(0, 42)
	_ipucu.clip_contents = true
	_alt.add_child(_ipucu)
	if liste.is_empty():
		bitti = true
		_alt.add_child(_devam_dugmesi())


func _varsayilan() -> String:
	return "[i]Seçeneğin üstünde durun: kabaca nereye götüreceği yazar. (1–%d)[/i]" % maxi(1, _dugmeler.size() if not _dugmeler.is_empty() else 4)


static func _sade(t: String) -> String:
	t = t.replace("**", "")
	var re := RegEx.create_from_string("\\[/?[a-zA-Z][^\\]]*\\]")
	return re.sub(t.replace("[[", "").replace("]]", ""), "", true)


func _yerles() -> void:
	if belge == null:
		return
	var en := clampf(size.x * 0.45, 600.0, 760.0)
	var ust := 88.0
	var azami := size.y - ust - 32.0
	belge.size = Vector2(en, azami)
	if not _kapaniyor and belge.rotation == 0.0:
		belge.position = Vector2(size.x - en - 36.0, ust)
	# kısa evrak kısa kâğıda yazılır
	await get_tree().process_frame
	if not is_instance_valid(belge) or _kapaniyor:
		return
	var fazla := _kaydir.size.y - _govde.get_combined_minimum_size().y - 14.0
	if fazla > 0.0:
		belge.size.y = maxf(azami - fazla, minf(470.0, azami))


# ---------------------------------------------------------------- karar
func sec_no(n: int) -> void:
	if _kilit or bitti or n < 0 or n >= _dugmeler.size() or _dugmeler[n].disabled:
		return
	_dugmeler[n].pressed.emit()


func _sec(i: int, b: Button) -> void:
	if _kilit or bitti:
		return
	_kilit = true
	for d: Button in _dugmeler:
		d.disabled = true
	for s: Control in _satirlar:
		if s != b.get_parent():
			s.create_tween().tween_property(s, "modulate:a", 0.25, 0.2)
	var m := Tema.muhur("OS", 92)
	m.size = Vector2(92, 92)
	add_child(m)
	m.global_position = b.global_position + Vector2(b.size.x - 104.0, b.size.y / 2.0 - 46.0)
	Tema.muhur_bas(m)
	var akis: RefCounted = oyun.get("akis")
	await get_tree().create_timer(0.26).timeout
	Ses.cal(self, "muhur")
	Tema.titre(belge, 4.0, 0.22)
	await get_tree().create_timer(0.5).timeout
	var r: Dictionary = akis.call("sec", olay_id, i)
	Tema.kaybol(m, 0.25, true)
	bitti = true
	var deg: Array = r.get("degisimler", [])
	_sonucu_yaz(i, r, deg)
	_yerles()
	secildi.emit(deg)
	_kilit = false


func _sonucu_yaz(i: int, r: Dictionary, deg: Array) -> void:
	Tema.temizle(_govde)
	Tema.temizle(_alt)
	_kaydir.scroll_vertical = 0
	var ham: Array = olay.get("secenek", [])
	var hs: Dictionary = ham[i] if i < ham.size() else {}
	var karar := Tema.zengin("[b]Kararınız[/b]   [i]%s[/i]" % _sade(str(hs.get("ad", ""))), 17, Tema.MUREKKEP_SOLUK)
	_govde.add_child(karar)
	var sonuc := str(r.get("sonuc", hs.get("sonuc", "")))
	if sonuc != "":
		var s := _baglantili(bb(oyun, sonuc), 21)
		_govde.add_child(s)
		Tema.belir(s, 0.4)
	var iz := str(hs.get("iz", ""))
	if iz != "":
		var hz := Tema.zengin("[color=#%s]✒ [i]Deftere geçti: %s[/i][/color]" % [Tema.KIRMIZI.to_html(false), iz], 16)
		_govde.add_child(hz)
		Tema.belir(hz, 0.4, 0.2)
	_govde.add_child(Tema.ayrac(true))
	var k := degisim_listesi(oyun, deg, true)
	_govde.add_child(k)

	var tarihte := str(r.get("tarihte", olay.get("tarihte", "")) if r.get("tarihte", olay.get("tarihte")) != null else "")
	var tutulan := ""
	for q: Dictionary in ham:
		if bool(q.get("tarihi", false)):
			tutulan = _sade(str(q.get("ad", "")))
	if tarihte != "" or tutulan != "":
		_tarih_dugme = Tema.dugme("Tarihte ne oldu?  (T)", "kagit", 16)
		_tarih_dugme.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		_tarih_dugme.pressed.connect(tarihi_ac)
		_govde.add_child(_tarih_dugme)
		var kutu := PanelContainer.new()
		kutu.add_theme_stylebox_override("panel", Tema.duz(Color(Tema.KAGIT_KOYU, 0.55), Tema.MUREKKEP_SOLUK, 2, 12))
		var kv := Tema.dikey(5)
		kutu.add_child(kv)
		if bool(hs.get("tarihi", false)):
			kv.add_child(Tema.zengin("[b]Siz de tarihteki yolu tuttunuz.[/b]", 16, Tema.YESIL))
		elif tutulan != "":
			kv.add_child(Tema.zengin("[b]Tarihte tutulan yol:[/b] %s" % tutulan, 16))
		if tarihte != "":
			kv.add_child(_baglantili(bb(oyun, tarihte), 17))
		var kay: Array = olay.get("kaynak", [])
		if not kay.is_empty():
			var ks: PackedStringArray = []
			for q: Variant in kay:
				ks.append(str(q))
			kv.add_child(Tema.zengin("[i]%s[/i]" % bb(oyun, " · ".join(ks)), 13, Tema.MUREKKEP_SOLUK))
		kutu.visible = false
		_govde.add_child(kutu)
		_tarih_kutu = kutu
	_alt.add_child(Tema.ayrac(true))
	_alt.add_child(_devam_dugmesi())


func _devam_dugmesi() -> Button:
	var d := Tema.dugme("Devam  (boşluk)", "muhur", 19)
	d.focus_mode = Control.FOCUS_NONE
	d.pressed.connect(kapat)
	return d


func tarihi_ac() -> void:
	if _tarih_kutu == null or not is_instance_valid(_tarih_kutu):
		return
	if _tarih_kutu.visible:
		return
	_tarih_dugme.visible = false
	Tema.belir(_tarih_kutu, 0.3)
	Ses.cal(self, "sayfa")
	_yerles()
	await get_tree().process_frame
	await get_tree().process_frame
	if is_instance_valid(_tarih_kutu):
		_kaydir.ensure_control_visible(_tarih_kutu)


## Değişen her şeyin canlı listesi. kagitta: açık zemin.
static func degisim_listesi(o: RefCounted, deg: Array, kagitta := true) -> Control:
	var renk: Color = Tema.MUREKKEP if kagitta else Tema.ACIK
	var solgun: Color = Tema.MUREKKEP_SOLUK if kagitta else Tema.SOLUK
	var bir := {}
	var sira: Array[String] = []
	for d: Dictionary in deg:
		var y := str(d.get("yol", ""))
		if y.begins_with("sahip."):
			var ty := "tutan." + y.trim_prefix("sahip.")
			if bir.has(ty):
				continue
		if y.begins_with("tutan.") and bir.has("sahip." + y.trim_prefix("tutan.")):
			continue
		# bir kişinin görevi değiştiyse tutum satırı tekrar edilmez
		if y.begins_with("kisi.") and y.ends_with(".tutum"):
			var kok := y.trim_suffix(".tutum")
			if deg.any(func(q: Dictionary) -> bool: return str(q.get("yol", "")) in [kok, kok + ".durum"]):
				continue
		if bir.has(y):
			(bir[y] as Dictionary)["yeni"] = d.get("yeni")
		else:
			bir[y] = d.duplicate()
			sira.append(y)
	var kap := Tema.dikey(9)
	var izgara := GridContainer.new()
	izgara.columns = 2
	izgara.add_theme_constant_override("h_separation", 26)
	izgara.add_theme_constant_override("v_separation", 9)
	var satirlar := Tema.dikey(8)
	kap.add_child(izgara)
	kap.add_child(satirlar)
	var gec := 0.15
	var n := 0
	for y: String in sira:
		var r := degisim_oku(o, bir[y])
		if r.is_empty():
			continue
		n += 1
		if n > 14:
			break
		var fark := float(r["fark"])
		var fr := Tema.fark_rengi(fark, bool(r["ters"]), not kagitta)
		if bool(r["sayi"]) and str(r["tur"]) in ["kaynak", "iliski", "guven", "asayis", "ordu"]:
			var h := Tema.dikey(2)
			h.custom_minimum_size = Vector2(280, 0)
			h.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var ust := Tema.yatay(6)
			var ad := Tema.etiket(str(r["ad"]), 17, renk, "kalin")
			ad.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			ad.clip_text = true
			ust.add_child(ad)
			ust.add_child(Tema.etiket("%s%d" % ["+" if fark > 0.0 else "−", int(absf(round(fark)))], 17, fr, "kalin"))
			var sayi := Tema.etiket(str(int(float(r["eski"]))), 17, renk)
			sayi.custom_minimum_size = Vector2(34, 0)
			sayi.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			ust.add_child(sayi)
			h.add_child(ust)
			var il: bool = str(r["tur"]) == "iliski"
			var off := 100.0 if il else 0.0
			var c := Tema.cubuk(float(r["eski"]) + off, 200.0 if il else 100.0, r["renk"], 7)
			h.add_child(c)
			izgara.add_child(h)
			var eski := float(r["eski"])
			var yeni := float(r["yeni"])
			h.modulate.a = 0.0
			var g := gec
			h.ready.connect(func() -> void:
				var t := h.create_tween()
				t.tween_interval(g)
				t.tween_property(h, "modulate:a", 1.0, 0.2)
				t.tween_callback(func() -> void:
					Tema.say(sayi, eski, yeni)
					Tema.cubuk_ayarla(c, yeni + off)))
		else:
			var h := Tema.yatay(10)
			if str(r["kisi"]) != "":
				h.add_child(Tema.portre(kisi_gorseli(o, str(r["kisi"])), str(r["ad"]), Vector2(40, 48)))
			elif str(r["tur"]) == "il":
				var kare := Panel.new()
				kare.custom_minimum_size = Vector2(18, 18)
				kare.size_flags_vertical = Control.SIZE_SHRINK_CENTER
				kare.add_theme_stylebox_override("panel", Tema.duz(r["renk"], Tema.MUREKKEP, 2, 0))
				h.add_child(kare)
			var t := ""
			if bool(r["sayi"]):
				var ok := "yakınlaştı" if fark > 0.0 else "uzaklaştı"
				if str(r["tur"]) != "kisi":
					ok = "%s%d" % ["+" if fark > 0.0 else "−", int(absf(round(fark)))]
				t = "[b]%s[/b]  [color=#%s]%s[/color]" % [r["ad"], fr.to_html(false), ok]
			elif str(r["tur"]) == "il":
				t = "[b]%s[/b]  %s → [b]%s[/b]" % [r["ad"], r["eski"], r["yeni"]]
			else:
				t = "[b]%s[/b]  %s" % [r["ad"], r["yeni"]]
			var z := Tema.zengin(t, 17, renk)
			z.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			h.add_child(z)
			satirlar.add_child(h)
			var g := gec
			h.modulate.a = 0.0
			h.ready.connect(func() -> void: Tema.belir(h, 0.3, g))
		gec += 0.12
	if n == 0:
		satirlar.add_child(Tema.etiket("Bugün görünürde bir şey değişmedi.", 16, solgun, "italik"))
	return kap


func kapat() -> void:
	if _kapaniyor or _kilit:
		return
	if not bitti and not ertelenebilir:
		return
	_kapaniyor = true
	Ses.cal(self, "kagit", -6.0)
	Tema.saga_git(belge, 0.28)
	await get_tree().create_timer(0.3).timeout
	kapandi.emit()


func _unhandled_key_input(e: InputEvent) -> void:
	var k := e as InputEventKey
	if k == null or not k.pressed or k.echo or not is_visible_in_tree():
		return
	if k.keycode >= KEY_1 and k.keycode <= KEY_4:
		sec_no(k.keycode - KEY_1)
	elif k.keycode >= KEY_KP_1 and k.keycode <= KEY_KP_4:
		sec_no(k.keycode - KEY_KP_1)
	elif bitti and k.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
		kapat()
	elif bitti and k.keycode == KEY_T:
		tarihi_ac()
	elif k.keycode == KEY_ESCAPE and ertelenebilir and not bitti:
		kapat()
	else:
		return
	get_viewport().set_input_as_handled()
