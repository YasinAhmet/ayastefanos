extends Control
## Hafıza defteri: hikâye iplikleri, kararlar ve tıklanabilir neden-sonuç zinciri.
## Statik yardımcıları (kararlar, graf, degisim_sozu) gazete.gd ve son.gd de kullanır.

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")

signal kapandi

const OTEKILER := "Ötekiler"
const AYLAR: Array[String] = ["", "Ocak", "Şubat", "Mart", "Nisan", "Mayıs", "Haziran", "Temmuz", "Ağustos", "Eylül", "Ekim", "Kasım", "Aralık"]
const IPLIK_AD := {
	"dogu": "Doğu vilayetleri", "subay": "Subaylar", "yildiz": "Yıldız", "ray": "Raylar", "misir": "Mısır",
	"kasa": "Kasa ve borç", "borc": "Kasa ve borç", "girit": "Girit ve Yunan", "rumeli": "Rumeli", "makedonya": "Makedonya",
	"meclis": "Meclis", "mesrutiyet": "Meclis", "arap": "Arap vilayetleri", "hicaz": "Hicaz", "harp": "Harp",
	"donanma": "Donanma", "deniz": "Donanma", "averof_deniz": "Donanma", "saf": "Hangi safta", "ittifaklar": "Hangi safta", "tabur": "Taburlar", "isgal": "İşgal", "kisla": "Kışla", "kisla_meclis": "Kışla ve meclis", "baris": "Barış", "sulh": "Barış", "soz": "Verilen söz", "verilen_soz": "Verilen söz", "para": "Kasa ve borç", "rejim": "Rejim", "hesap": "Hesap", "toplum": "Toplum", "devlet": "Devlet", "muhacir": "Muhacirler", "ekmek": "Ekmek", "basin": "Basın", "taht": "Taht", "balkan": "Balkanlar",
	"trablus": "Trablus", "cemiyet": "Cemiyet", "ermeni": "Doğu vilayetleri", "ittifak": "Hangi safta", "anadolu": "Anadolu",
	"payitaht": "Payitaht", "saray": "Saray", "arnavut": "Arnavutluk", "bogaz": "Boğazlar", "kibris": "Kıbrıs", "ordu": "Ordu",
}

var oyun: Object
var _kararlar: Array = []
var _bag: Dictionary = {}
var _secili := -1
var _iplik := ""
var _aranan := ""
var _kucukler: Dictionary = {}
var _iplik_kap: HFlowContainer
var _liste: VBoxContainer
var _sag: VBoxContainer
var _sag_kaydir: ScrollContainer
var _yol: Array[int] = []


# ------------------------------------------------------------------ statik: karar listesi ve graf

## Çekirdeğin hafızası (durum.d.kayit), arayüzün okuyacağı biçimde ve yalnız iz bırakanlar:
## [{no, olay, secenek, iz, y, m, baslik, iplik, ad, sonuc, tarihte, etki:Array, degisim:Array, yollar:{}, dunya:bool}]
static func kararlar(o: Object) -> Array:
	var cikti: Array = []
	var du: Object = (o.get("durum") as Object) if o != null else null
	if du == null:
		return cikti
	var dizin: Dictionary = olay_dizini(o)
	for h: Variant in _dizi(_sozluk(du.get("d")).get("kayit")):
		var d: Dictionary = _sozluk(h)
		var iz: String = str(d.get("iz", ""))
		if iz == "":
			continue
		var oid: String = str(d.get("olay", ""))
		var si: int = int(d.get("secenek", -1))
		var ol: Dictionary = dizin.get(oid, {})
		var secler: Array = _dizi(ol.get("secenek"))
		var sec: Dictionary = _sozluk(secler[si]) if si >= 0 and si < secler.size() else {}
		var yollar: Dictionary = {}
		_kosul_yollari(ol.get("kosul"), yollar)
		_kosul_yollari(sec.get("k"), yollar)
		for b: Variant in _dizi(ol.get("metin")):
			_kosul_yollari(_sozluk(b).get("k"), yollar)
		var bas: String = str(d.get("baslik", ""))
		cikti.append({"no": int(d.get("no", cikti.size())), "olay": oid, "secenek": si, "iz": iz,
			"y": int(d.get("y", 0)), "m": int(d.get("m", 0)), "baslik": bas if bas != "" else _s(ol.get("baslik")),
			"iplik": _s(ol.get("iplik")) if not ol.is_empty() else "dunya", "degisim": _dizi(d.get("degisim")),
			"ad": _s(sec.get("ad")), "sonuc": _s(sec.get("sonuc")), "tarihi": bool(d.get("tarihi", false)),
			"tarihte": _s(ol.get("tarihte")), "yollar": yollar, "dunya": si < 0})
	return cikti


static func _s(v: Variant) -> String:
	return "" if v == null else str(v)


static func olay_dizini(o: Object) -> Dictionary:
	var c: Dictionary = {}
	for e: Variant in _dizi(_sozluk(o.get("veri")).get("olaylar")):
		if e is Dictionary:
			c[str((e as Dictionary).get("id", ""))] = e
	return c


static func _dizi(v: Variant) -> Array:
	return v if v is Array else []


static func _sozluk(v: Variant) -> Dictionary:
	return v if v is Dictionary else {}


static func _kosul_yollari(k: Variant, c: Dictionary) -> void:
	var d: Dictionary = _sozluk(k)
	match str(d.get("op", "")):
		"cmp":
			c[str(d.get("sol", ""))] = true
		"not", "and", "or":
			var a: Variant = d.get("a")
			for x: Variant in (a if a is Array else [a]):
				_kosul_yollari(x, c)


## {once: {i: [{i, yol}]}, sonra: {i: [{i, yol}]}}: hangi karar hangisini doğurdu (çekirdeğin `cunku` bağları).
static func graf(o: Object, liste: Array) -> Dictionary:
	var once: Dictionary = {}
	var sonra: Dictionary = {}
	var yer: Dictionary = {}
	for i: int in liste.size():
		once[i] = []
		sonra[i] = []
		yer[int(liste[i]["no"])] = i
	var du: Object = (o.get("durum") as Object) if o != null else null
	if du == null or not du.has_method("onculer"):
		return {"once": once, "sonra": sonra}
	for i: int in liste.size():
		for k: Variant in _dizi(du.call("onculer", int(liste[i]["no"]))):
			var j: int = int(yer.get(int(_sozluk(k).get("no", -1)), -1))
			if j < 0 or j == i:
				continue
			var yol: String = _ortak_yol(liste[j], liste[i])
			(once[i] as Array).append({"i": j, "yol": yol})
			(sonra[j] as Array).append({"i": i, "yol": yol})
	# Önce oyuncunun kararları, sonra dünya ve cephe kayıtları.
	for harita_: Dictionary in [once, sonra]:
		for i: int in harita_:
			(harita_[i] as Array).sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
				var da: bool = bool(liste[a["i"]]["dunya"])
				var db: bool = bool(liste[b["i"]]["dunya"])
				return int(a["i"]) < int(b["i"]) if da == db else db)
	return {"once": once, "sonra": sonra}


## İki kararı bağlayan halka: birincinin değiştirdiği, ikincinin okuduğu yol ("" = doğrudan tepki).
static func _ortak_yol(a: Dictionary, b: Dictionary) -> String:
	for x: Variant in (a["degisim"] as Array):
		var y: String = str(_sozluk(x).get("yol", ""))
		if (b["yollar"] as Dictionary).has(y):
			return y
	return ""


static func iplik_adi(id: String) -> String:
	if id == "":
		return "Öteki işler"
	if id == "dunya":
		return "Dünya ve cephe"
	return str(IPLIK_AD.get(id.replace("-", "_").replace(" ", "_"), id.replace("-", "_").replace("_", " ").capitalize()))


static func tarih(y: int, m: int) -> String:
	return ("%s %d" % [AYLAR[clampi(m, 0, 12)], y]).strip_edges()


## Bir kaydın gerçekten değiştirdiklerini insan diliyle anlatır: [{t, iyi: -1|0|1}]; önemliler önce.
static func degisim_sozu(o: Object, degisim: Array) -> Array:
	var c: Array = []
	var du: Object = o.get("durum") as Object
	var iller: Dictionary = {}
	for x: Variant in degisim:
		var d: Dictionary = _sozluk(x)
		var yol: String = str(d.get("yol", ""))
		var p: PackedStringArray = yol.split(".")
		var ad: String = str(du.call("yol_adi", yol))
		var yeni_v: Variant = d.get("yeni")
		var sayi: bool = (yeni_v is int or yeni_v is float) and (d.get("eski") is int or d.get("eski") is float or d.get("eski") == null)
		var fark: float = float(yeni_v) - float(d.get("eski") if d.get("eski") != null else 0) if sayi else 0.0
		match p[0]:
			"tutan", "sahip":
				if not iller.has(p[1]):
					iller[p[1]] = true
					c.append({"t": "%s: %s" % [ad, str(du.call("deger_adi", yol, yeni_v))], "iyi": 1 if str(yeni_v) == "OS" else -1, "o": 0})
			"olu":
				c.append({"t": "%s: yaklaşık %d bin" % [ad, roundi(fark)] if fark >= 1.0 else ad, "iyi": -1, "o": 0})
			"goc":
				c.append({"t": "%s: yaklaşık %d bin" % [ad, roundi(fark)] if fark >= 1.0 else ad, "iyi": 0, "o": 1})
			"iliski", "guven", "asayis", "ordu", "baski":
				if sayi and absf(fark) >= 6.0:
					c.append({"t": ad + (" ▲" if fark > 0 else " ▼"), "iyi": 1 if fark > 0 else -1, "o": 3})
				elif not sayi and p.size() > 2 and p[2] == "kumandan":
					c.append({"t": "%s: %s" % [ad, str(du.call("deger_adi", yol, yeni_v))], "iyi": 0, "o": 1})
			"kisi":
				if p.size() > 2:
					if absf(fark) >= 6.0:
						c.append({"t": ad.trim_suffix(": tutum") + (" size yaklaştı" if fark > 0 else " uzaklaştı"), "iyi": 1 if fark > 0 else -1, "o": 2})
				else:
					c.append({"t": "%s: %s" % [ad, str(du.call("deger_adi", yol, yeni_v))], "iyi": 0, "o": 1})
			"hat", "skor", "sec", "nufus":
				pass
			_:
				if sayi:
					if absf(fark) >= 4.0:
						var ters: bool = yol in ["borc", "subay"]
						c.append({"t": ad + (" ▲" if fark > 0 else " ▼"), "iyi": 1 if (fark > 0) != ters else -1, "o": 2})
				else:
					c.append({"t": "%s: %s" % [ad, str(du.call("deger_adi", yol, yeni_v))], "iyi": 0, "o": 0})
	c.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return int(a["o"]) < int(b["o"]))
	return c


## Resmi verilen en/boy oranına kırpar; dikey resimde (portre) başın kaldığı üst taraf seçilir. ic: kenardan atılan pay.
static func kirp(g: Texture2D, oran: float, ic := 0.0, dik := -1.0) -> Texture2D:
	var b: Vector2 = g.get_size() * (1.0 - 2.0 * ic)
	var k: Vector2 = Vector2(b.x, b.x / oran) if b.x / b.y < oran else Vector2(b.y * oran, b.y)
	var a := AtlasTexture.new()
	a.atlas = g
	a.region = Rect2(g.get_size() * ic + Vector2((b.x - k.x) * 0.5, (b.y - k.y) * (dik if dik >= 0.0 else (0.12 if b.y > b.x else 0.55))), k)
	return a


static func bag_sozu(o: Object, yol: String) -> String:
	if yol == "":
		return "doğrudan karşılığı"
	if yol.begins_with("sec."):
		return "aynı masa"
	return str((o.get("durum") as Object).call("yol_adi", yol))


# ------------------------------------------------------------------ ekran

func kur(o: Object, _harita: Control = null) -> void:
	oyun = o
	theme = Tema.tema()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var perde := ColorRect.new()
	perde.color = Tema.PERDE
	perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(perde)
	perde.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
			_kapat())
	_kararlar = kararlar(o)
	_bag = graf(o, _kararlar)

	var kenar := MarginContainer.new()
	kenar.set_anchors_preset(Control.PRESET_FULL_RECT)
	kenar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for t: String in ["left", "right"]:
		kenar.add_theme_constant_override("margin_" + t, 90)
	for t: String in ["top", "bottom"]:
		kenar.add_theme_constant_override("margin_" + t, 44)
	add_child(kenar)
	var kitap: PanelContainer = Tema.belge("defter", 40)
	kenar.add_child(kitap)
	var kok: VBoxContainer = Tema.dikey(10)
	kitap.add_child(kok)

	var ust: HBoxContainer = Tema.yatay(16)
	kok.add_child(ust)
	ust.add_child(Tema.baslik("Defter", 34, Tema.MUREKKEP))
	var alt: Label = Tema.etiket("Bir karara dokunun: onu ne doğurdu, o neyi doğurdu.", 18, Tema.MUREKKEP_SOLUK, "italik")
	alt.size_flags_vertical = Control.SIZE_SHRINK_END
	ust.add_child(alt)
	ust.add_child(Tema.esnek())
	var kap: Button = Tema.dugme("Kapat  (Esc)", "kagit")
	kap.pressed.connect(_kapat)
	ust.add_child(kap)
	kok.add_child(Tema.ayrac(true))

	var orta: HBoxContainer = Tema.yatay(26)
	orta.size_flags_vertical = Control.SIZE_EXPAND_FILL
	kok.add_child(orta)
	var sol: VBoxContainer = Tema.dikey(10)
	sol.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sol.size_flags_stretch_ratio = 0.82
	orta.add_child(sol)
	_iplik_kap = HFlowContainer.new()
	_iplik_kap.add_theme_constant_override("h_separation", 6)
	_iplik_kap.add_theme_constant_override("v_separation", 6)
	sol.add_child(_iplik_kap)
	sol.add_child(_arama_kutusu())
	_liste = Tema.dikey(3)
	sol.add_child(Tema.kaydirma(_liste))
	orta.add_child(Tema.ayrac(true, true))
	_sag = Tema.dikey(8)
	_sag_kaydir = Tema.kaydirma(_sag)
	orta.add_child(_sag_kaydir)

	_iplikleri_ciz()
	_listeyi_ciz()
	_sec(_en_bagli())
	Tema.belir(self, 0.25)
	Ses.cal(self, "sayfa")
	_listede_goster.call_deferred()


## Seçili karar listede görünür olsun: defter o yılın sayfasından açılır.
func _listede_goster() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	for c: Node in _liste.get_children():
		if c is Button and int(c.get_meta("i", -1)) == _secili:
			var sk: ScrollContainer = _ata_kaydirma(c)
			if sk != null:
				sk.scroll_vertical = maxi(0, int((c as Button).position.y - sk.size.y * 0.35))
			return


func _ata_kaydirma(n: Node) -> ScrollContainer:
	var p: Node = n.get_parent()
	while p != null and not (p is ScrollContainer):
		p = p.get_parent()
	return p as ScrollContainer


## Seçili kararın içinden geçen en uzun neden-sonuç yolu (en eski kökten en yeni dala); bağlar hep ileri bakar.
func _soy(i: int) -> Array[int]:
	var c: Array[int] = [i]
	for yon: String in ["once", "sonra"]:
		var bag: Dictionary = _bag[yon]
		var uz: Dictionary = {}
		var sonraki: Dictionary = {}
		var sira: Array = range(_kararlar.size()) if yon == "once" else range(_kararlar.size() - 1, -1, -1)
		for j: int in sira:
			uz[j] = 0
			sonraki[j] = -1
			for b: Dictionary in (bag[j] as Array):
				var h: int = int(b["i"])
				if not uz.has(h):
					continue
				var u: int = int(uz[h]) + 1 + 100 * absi(int(_kararlar[j]["y"]) - int(_kararlar[h]["y"]))   # önce yıl, sonra halka sayısı
				if u > int(uz[j]):
					uz[j] = u
					sonraki[j] = h
		var n: int = int(sonraki[i])
		while n >= 0:
			if yon == "once":
				c.push_front(n)
			else:
				c.append(n)
			n = int(sonraki[n])
	return c


## Kökten dala: yılların üstünde yürüyen kırmızı ip; her durak bir karardır.
func _soy_seridi() -> void:
	var soy: Array[int] = _soy(_secili)
	if soy.size() < 3:
		return
	var bas: int = int(_kararlar[soy[0]]["y"])
	var bit: int = int(_kararlar[soy[-1]]["y"])
	_sag.add_child(Tema.baslik("Kökten dala: %d halka%s" % [soy.size(), ", %d yıl" % (bit - bas) if bit > bas else ""], 19, Tema.KIRMIZI))
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 4)
	f.add_theme_constant_override("v_separation", 4)
	# Uzun soyda baş, son ve seçilinin çevresi kalır.
	var yer: int = soy.find(_secili)
	var atlandi := false
	for q: int in soy.size():
		if soy.size() > 9 and q > 1 and q < soy.size() - 2 and absi(q - yer) > 2:
			if not atlandi:
				f.add_child(Tema.etiket("…", 18, Tema.KIRMIZI, "kalin"))
			atlandi = true
			continue
		atlandi = false
		var k: Dictionary = _kararlar[soy[q]]
		if q > 0:
			var ok: Label = Tema.etiket("▸", 17, Tema.KIRMIZI, "kalin")
			ok.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			f.add_child(ok)
		var b: Button = Tema.dugme(str(int(k["y"])), "muhur" if soy[q] == _secili else "kagit", 15)
		b.tooltip_text = str(k["iz"])
		b.pressed.connect(_sec.bind(soy[q]))
		f.add_child(b)
	_sag.add_child(f)
	if yer > 0:
		_sag.add_child(Tema.etiket("%d'%s kökü: %s" % [bas, _iyelik(bas), str(_kararlar[soy[0]]["iz"])], 16, Tema.MUREKKEP_SOLUK, "italik", true))
	_sag.add_child(Tema.ayrac(true))


## Yılın iyelik eki yerine -deki: 1873'teki, 1908'deki, 1916'daki.
static func _iyelik(y: int) -> String:
	if y % 10 != 0:
		return ["", "deki", "deki", "teki", "teki", "teki", "daki", "deki", "deki", "daki"][y % 10]
	return {10: "daki", 20: "deki", 30: "daki", 40: "taki", 50: "deki", 60: "taki", 70: "teki", 80: "deki", 90: "daki"}.get(y % 100, "deki")


## Açılışta zinciri en uzun yılı aşan, sonra en çok sonuç doğurmuş karar seçilir: ekran boş değil, bir hikâyeyle açılır.
func _en_bagli() -> int:
	var en := -1
	var puan := -1.0
	var kok: Dictionary = {}          # karar -> soyunun ilk yılı
	for i0: int in _kararlar.size():
		kok[i0] = int(_kararlar[i0]["y"])
		for b: Dictionary in ((_bag["once"] as Dictionary)[i0] as Array):
			if kok.has(int(b["i"])):
				kok[i0] = mini(int(kok[i0]), int(kok[int(b["i"])]))
	for i: int in _kararlar.size():
		if bool(_kararlar[i]["dunya"]):
			continue
		var p: float = 2.0 * ((_bag["sonra"] as Dictionary)[i] as Array).size() + ((_bag["once"] as Dictionary)[i] as Array).size() + i * 0.01
		p = minf(p, 30.0) + 3.0 * float(int(_kararlar[i]["y"]) - int(kok[i]))
		if p >= puan:
			puan = p
			en = i
	return en


func _iplikleri_ciz() -> void:
	Tema.temizle(_iplik_kap)
	var say: Dictionary = {}
	for k: Dictionary in _kararlar:
		var ad: String = iplik_adi(str(k["iplik"]))
		say[ad] = int(say.get(ad, 0)) + 1
	var adlar: Array = say.keys()
	adlar.sort_custom(func(a: Variant, b: Variant) -> bool: return int(say[a]) > int(say[b]))
	# En kalabalık sekiz iplik; gerisi tek düğmede toplanır.
	_kucukler.clear()
	if adlar.size() > 9:
		var kalan := 0
		for a0: Variant in adlar.slice(8):
			_kucukler[str(a0)] = true
			kalan += int(say[a0])
		adlar = adlar.slice(0, 8)
		adlar.append(OTEKILER)
		say[OTEKILER] = kalan
	adlar.push_front("")
	for a: Variant in adlar:
		var ad2: String = str(a)
		var b: Button = Tema.dugme("Hepsi  %d" % _kararlar.size() if ad2 == "" else "%s  %d" % [ad2, int(say[a])], "muhur" if ad2 == _iplik else "kagit", 14)
		b.pressed.connect(func() -> void:
			_iplik = ad2
			_iplikleri_ciz.call_deferred()
			_listeyi_ciz.call_deferred())
		_iplik_kap.add_child(b)


## Süzgeçlerin altındaki arama: iz ve başlıkta, büyük/küçük harf ve ı/i ayırmadan.
func _arama_kutusu() -> LineEdit:
	var a := LineEdit.new()
	a.placeholder_text = "Defterde ara…"
	a.clear_button_enabled = true
	a.add_theme_font_size_override("font_size", 16)
	for r: String in ["font_color", "font_selected_color", "caret_color"]:
		a.add_theme_color_override(r, Tema.MUREKKEP)
	for r: String in ["font_placeholder_color", "clear_button_color"]:
		a.add_theme_color_override(r, Tema.MUREKKEP_SOLUK)
	a.add_theme_color_override("clear_button_color_pressed", Tema.KIRMIZI)
	a.add_theme_color_override("selection_color", Color(Tema.KIRMIZI, 0.25))
	for h: String in ["normal", "focus"]:
		var kutu: StyleBoxFlat = Tema.duz(Tema.KAGIT.lightened(0.35), Tema.KIRMIZI if h == "focus" else Tema.MUREKKEP_SOLUK, 3, 6)
		kutu.content_margin_left = 10
		kutu.content_margin_right = 10
		a.add_theme_stylebox_override(h, kutu)
	a.text_changed.connect(func(t: String) -> void:
		_aranan = _sade(t.strip_edges())
		_listeyi_ciz())
	return a


static func _sade(t: String) -> String:
	return t.replace("İ", "i").replace("I", "i").to_lower().replace("ı", "i")


func _listeyi_ciz() -> void:
	Tema.temizle(_liste)
	if _kararlar.is_empty():
		_liste.add_child(Tema.etiket("Defter henüz boş. İlk mührünüz buraya düşecek.", 18, Tema.MUREKKEP_SOLUK, "italik", true))
		return
	var yil := -1
	for i: int in _kararlar.size():
		var k: Dictionary = _kararlar[i]
		var ia: String = iplik_adi(str(k["iplik"]))
		if _iplik == OTEKILER and not _kucukler.has(ia):
			continue
		if _iplik != "" and _iplik != OTEKILER and ia != _iplik:
			continue
		if _aranan != "" and not _sade("%s\n%s" % [k["iz"], k["baslik"]]).contains(_aranan):
			continue
		if int(k["y"]) != yil:
			yil = int(k["y"])
			_liste.add_child(Tema.baslik(str(yil), 20, Tema.KIRMIZI))
		var dogurdu: int = ((_bag["sonra"] as Dictionary)[i] as Array).size()
		var b: Button = Tema.dugme(str(k["iz"]) + ("   ▸ %d" % dogurdu if dogurdu > 0 else ""), "secenek", 16)
		b.set_meta("i", i)
		if bool(k["dunya"]):
			b.add_theme_color_override("font_color", Tema.MUREKKEP_SOLUK)
		if dogurdu > 0:
			b.tooltip_text = "%d kararı daha etkiledi" % dogurdu
		b.pressed.connect(_sec.bind(i))
		_liste.add_child(b)
	if yil < 0:
		_liste.add_child(Tema.etiket("Defterde böyle bir iz yok.", 17, Tema.MUREKKEP_SOLUK, "italik", true))
	_isaretle()


func _isaretle() -> void:
	for c: Node in _liste.get_children():
		if c is Button:
			(c as Button).modulate = Color(1, 0.86, 0.72) if int(c.get_meta("i", -1)) == _secili else Color.WHITE


func _sec(i: int) -> void:
	if _secili >= 0 and i != _secili:
		_yol.append(_secili)
		Ses.cal(self, "tik")
	_goster(i)


func _goster(i: int) -> void:
	_secili = i
	_isaretle()
	_doldur.call_deferred()


func _doldur() -> void:
	Tema.temizle(_sag)
	if _secili < 0 or _secili >= _kararlar.size():
		_sag.add_child(Tema.etiket("Henüz anlatacak bir zincir yok.", 18, Tema.MUREKKEP_SOLUK, "italik", true))
		return
	var k: Dictionary = _kararlar[_secili]
	if not _yol.is_empty():
		var g: Button = Tema.dugme("◂ Önceki karara dön", "kagit", 14)
		g.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		g.pressed.connect(func() -> void: _goster(_yol.pop_back()))
		_sag.add_child(g)
	_soy_seridi()
	_zincir_bolumu("Bunu ne doğurdu", (_bag["once"] as Dictionary)[_secili], "Bu karar kendi zamanının işiydi; ardında eski bir mührünüz yok.")

	var kart: PanelContainer = PanelContainer.new()
	var stil: StyleBoxFlat = Tema.duz(Tema.KAGIT.lightened(0.35), Tema.KIRMIZI, 3, 18, 2)
	stil.shadow_color = Color(Tema.GOLGE, 0.3)
	stil.shadow_size = 6
	kart.add_theme_stylebox_override("panel", stil)
	var v: VBoxContainer = Tema.dikey(6)
	kart.add_child(v)
	v.add_child(Tema.etiket("%s · %s" % [tarih(int(k["y"]), int(k["m"])), iplik_adi(str(k["iplik"]))], 15, Tema.KIRMIZI, "kalin"))
	if str(k["baslik"]) != "":
		v.add_child(Tema.baslik(str(k["baslik"]), 24, Tema.MUREKKEP, true))
	v.add_child(Tema.etiket(str(k["iz"]), 20, Tema.MUREKKEP, "govde", true))
	if str(k["sonuc"]) != "":
		v.add_child(Tema.zengin("[i]%s[/i]" % temiz(str(k["sonuc"])), 17, Tema.MUREKKEP_SOLUK))
	var akis_kap := HFlowContainer.new()
	akis_kap.add_theme_constant_override("h_separation", 8)
	akis_kap.add_theme_constant_override("v_separation", 6)
	for s: Dictionary in degisim_sozu(oyun, k["degisim"]).slice(0, 10):
		akis_kap.add_child(_pul(str(s["t"]), int(s["iyi"])))
	if akis_kap.get_child_count() > 0:
		v.add_child(akis_kap)
	if str(k["tarihte"]) != "":
		v.add_child(Tema.ayrac(true))
		v.add_child(Tema.zengin("[b]Tarihte:[/b] " + temiz(str(k["tarihte"])), 16, Tema.MUREKKEP))
	_sag.add_child(kart)
	Tema.belir(kart, 0.3)

	_zincir_bolumu("Bu neyi doğurdu", (_bag["sonra"] as Dictionary)[_secili], "Henüz bir şey doğurmadı. Bazı mühürler yıllar sonra açılır.")
	_sag_kaydir.scroll_vertical = 0


func _pul(metin: String, iyi: int) -> Control:
	var renk: Color = Tema.MUREKKEP_SOLUK
	if iyi > 0:
		renk = Tema.YESIL
	elif iyi < 0:
		renk = Tema.KIRMIZI
	var p := PanelContainer.new()
	var s: StyleBoxFlat = Tema.duz(Color(renk, 0.12), Color(renk, 0.6), 9, 4)
	s.content_margin_left = 10
	s.content_margin_right = 10
	p.add_theme_stylebox_override("panel", s)
	p.add_child(Tema.etiket(metin, 15, renk.darkened(0.25), "govde"))
	return p


func _zincir_bolumu(baslik_: String, baglar: Array, bos: String) -> void:
	_sag.add_child(Tema.baslik(baslik_, 19, Tema.MUREKKEP))
	if baglar.is_empty():
		_sag.add_child(Tema.etiket(bos, 16, Tema.MUREKKEP_SOLUK, "italik", true))
		return
	for b: Dictionary in baglar.slice(0, 14):
		var j: int = int(b["i"])
		var k: Dictionary = _kararlar[j]
		var satir: HBoxContainer = Tema.yatay(10)
		var y: Label = Tema.baslik(str(k["y"]), 18, Tema.KIRMIZI)
		y.custom_minimum_size.x = 48
		satir.add_child(y)
		var d: Button = Tema.dugme("%s\n◂ %s" % [str(k["iz"]), bag_sozu(oyun, str(b["yol"]))], "secenek", 16)
		d.pressed.connect(_sec.bind(j))
		satir.add_child(d)
		_sag.add_child(satir)


## Wiki bağlantılarını okunur metne çevirir: [[a|b]] → b, [[a]] → a, [[a#p. 1]] → a
static func temiz(t: String) -> String:
	var r := RegEx.create_from_string("\\[\\[(?:[^\\]|]*\\|)?([^\\]|#]*)[^\\]]*\\]\\]")
	return r.sub(t, "$1", true)


func _kapat() -> void:
	kapandi.emit()


func _unhandled_key_input(ev: InputEvent) -> void:
	if ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_kapat()
