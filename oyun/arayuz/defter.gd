extends Control
## Hafıza defteri: hikâye iplikleri, kararlar ve tıklanabilir neden-sonuç zinciri.
## Statik yardımcıları (kararlar, graf, degisim_sozu) gazete.gd ve son.gd de kullanır.

const Tema := preload("res://oyun/arayuz/tema.gd")

signal kapandi

const AYLAR: Array[String] = ["", "Ocak", "Şubat", "Mart", "Nisan", "Mayıs", "Haziran", "Temmuz", "Ağustos", "Eylül", "Ekim", "Kasım", "Aralık"]
const IPLIK_AD := {
	"dogu": "Doğu vilayetleri", "subay": "Subaylar", "yildiz": "Yıldız", "ray": "Raylar", "misir": "Mısır",
	"kasa": "Kasa ve borç", "borc": "Kasa ve borç", "girit": "Girit ve Yunan", "rumeli": "Rumeli", "makedonya": "Makedonya",
	"meclis": "Meclis", "mesrutiyet": "Meclis", "arap": "Arap vilayetleri", "hicaz": "Hicaz", "harp": "Harp",
	"donanma": "Donanma", "muhacir": "Muhacirler", "ekmek": "Ekmek", "basin": "Basın", "taht": "Taht", "balkan": "Balkanlar",
	"trablus": "Trablus", "cemiyet": "Cemiyet", "ermeni": "Doğu vilayetleri", "ittifak": "İttifaklar", "anadolu": "Anadolu",
	"payitaht": "Payitaht", "saray": "Saray", "arnavut": "Arnavutluk", "bogaz": "Boğazlar", "kibris": "Kıbrıs", "ordu": "Ordu",
}
const ALAN_AD := {"guven": "güveni", "asayis": "asayişi"}

var oyun: Object
var _kararlar: Array = []
var _bag: Dictionary = {}
var _secili := -1
var _iplik := ""
var _yalniz_bagli := false
var _iplik_kap: HFlowContainer
var _liste: VBoxContainer
var _sag: VBoxContainer
var _sag_kaydir: ScrollContainer
var _yol: Array[int] = []


# ------------------------------------------------------------------ statik: karar listesi ve graf

## Çekirdeğin hafızasını tek biçime indirir: [{olay, secenek:int, iz, y, m, baslik, iplik, yer, etki:Array, k_yollar:{yol:true}}]
static func kararlar(o: Object) -> Array:
	var cikti: Array = []
	if o == null:
		return cikti
	var ham: Array = _ham_kararlar(o)
	var dizin: Dictionary = olay_dizini(o)
	for h: Variant in ham:
		if not (h is Dictionary):
			continue
		var d: Dictionary = h
		var oid: String = str(d.get("olay", d.get("id", "")))
		var si: int = -1
		var sv: Variant = d.get("secenek", d.get("i", -1))
		if sv is int or sv is float:
			si = int(sv)
		var ol: Dictionary = dizin.get(oid, {})
		var sec: Dictionary = {}
		var secler: Array = _dizi(ol.get("secenek"))
		if si >= 0 and si < secler.size() and secler[si] is Dictionary:
			sec = secler[si]
		var iz: String = str(d.get("iz", ""))
		if iz == "":
			iz = str(sec.get("iz", ""))
		if iz == "":
			continue
		var yollar: Dictionary = {}
		_kosul_yollari(ol.get("kosul"), yollar)
		_kosul_yollari(sec.get("k"), yollar)
		for b: Variant in _dizi(ol.get("metin")):
			if b is Dictionary:
				_kosul_yollari((b as Dictionary).get("k"), yollar)
		cikti.append({"olay": oid, "secenek": si, "iz": iz, "y": int(d.get("y", 0)), "m": int(d.get("m", 0)),
			"baslik": str(ol.get("baslik", "")), "iplik": str(ol.get("iplik", "")) if ol.get("iplik") != null else "",
			"yer": ol.get("yer"), "etki": _dizi(sec.get("etki")), "ad": str(sec.get("ad", "")),
			"sonuc": str(sec.get("sonuc", "")) if sec.get("sonuc") != null else "",
			"tarihi": bool(sec.get("tarihi", false)), "alternatif": bool(ol.get("alternatif", false)),
			"tarihte": str(ol.get("tarihte", "")) if ol.get("tarihte") != null else "", "yollar": yollar})
	return cikti


static func _ham_kararlar(o: Object) -> Array:
	var du: Object = o.get("durum") as Object
	var ak: Object = o.get("akis") as Object
	for kay: Object in [du, ak]:
		if kay == null:
			continue
		for ad: String in ["kararlar", "gunluk", "gecmis", "izler"]:
			var v: Variant = kay.get(ad)
			if v is Array and not (v as Array).is_empty():
				return v
		var s: Variant = kay.get("s")
		if s is Dictionary:
			for ad: String in ["kararlar", "gunluk", "gecmis", "izler"]:
				var v2: Variant = (s as Dictionary).get(ad)
				if v2 is Array and not (v2 as Array).is_empty():
					return v2
	return []


static func olay_dizini(o: Object) -> Dictionary:
	var c: Dictionary = {}
	var v: Dictionary = _sozluk(o.get("veri"))
	for e: Variant in _dizi(v.get("olaylar")):
		if e is Dictionary:
			c[str((e as Dictionary).get("id", ""))] = e
	return c


static func _dizi(v: Variant) -> Array:
	return v if v is Array else []


static func _sozluk(v: Variant) -> Dictionary:
	return v if v is Dictionary else {}


static func _kosul_yollari(k: Variant, c: Dictionary) -> void:
	if not (k is Dictionary):
		return
	var d: Dictionary = k
	match str(d.get("op", "")):
		"cmp":
			c[str(d.get("sol", ""))] = true
		"not":
			_kosul_yollari(d.get("a"), c)
		"and", "or":
			for a: Variant in _dizi(d.get("a")):
				_kosul_yollari(a, c)


## Etkinin yazdığı yollar. Birikerek değişen sayılar (hazine, ilişki, güven) nedensel bağ sayılmaz; gürültü olur.
static func _yazdiklari(etki: Array, c: Dictionary) -> void:
	for e: Variant in etki:
		if not (e is Dictionary):
			continue
		var d: Dictionary = e
		var id: String = str(d.get("id", ""))
		match str(d.get("t", "")):
			"olgu":
				c[id] = true
			"il":
				c["tutan." + id] = true
				c["sahip." + id] = true
			"kisi":
				if str(d.get("alan", "")) == "durum":
					c["kisi." + id] = true
			"harp":
				c["harp." + id] = true
			"koltuk":
				c["koltuk"] = true
			"sira":
				c["sira:" + id] = true
			"eger":
				_yazdiklari(_dizi(d.get("etki")), c)


## {once: {i: [{i, yol}]}, sonra: {i: [{i, yol}]}}: hangi karar hangisini doğurdu.
static func graf(liste: Array) -> Dictionary:
	var once: Dictionary = {}
	var sonra: Dictionary = {}
	var son_yazan: Dictionary = {}
	for i: int in liste.size():
		once[i] = []
		sonra[i] = []
	for i: int in liste.size():
		var k: Dictionary = liste[i]
		var gorulen: Dictionary = {}
		var okunan: Array = (k["yollar"] as Dictionary).keys()
		okunan.push_front("sira:" + str(k["olay"]))
		okunan.append("sec." + str(k["olay"]))
		for y: Variant in okunan:
			var yol: String = str(y)
			if not son_yazan.has(yol):
				continue
			var j: int = son_yazan[yol]
			if j == i or gorulen.has(j):
				continue
			gorulen[j] = true
			(once[i] as Array).append({"i": j, "yol": yol})
			(sonra[j] as Array).append({"i": i, "yol": yol})
		var yazilan: Dictionary = {}
		_yazdiklari(k["etki"], yazilan)
		yazilan["sec." + str(k["olay"])] = true
		for y2: Variant in yazilan.keys():
			son_yazan[str(y2)] = i
	return {"once": once, "sonra": sonra}


static func iplik_adi(id: String) -> String:
	if id == "":
		return "Öteki işler"
	return str(IPLIK_AD.get(id, id.replace("_", " ").capitalize()))


static func tarih(y: int, m: int) -> String:
	return ("%s %d" % [AYLAR[clampi(m, 0, 12)], y]).strip_edges()


static func il_adi(o: Object, id: String) -> String:
	for p: Variant in _dizi(_sozluk(o.get("veri")).get("iller")):
		if p is Dictionary and str((p as Dictionary).get("id", "")) == id:
			return str((p as Dictionary).get("ad", id))
	return id.replace("_", " ").capitalize()


static func kisi_adi(o: Object, id: String) -> String:
	var k: Dictionary = _sozluk(_sozluk(_sozluk(o.get("veri")).get("kisiler")).get(id))
	return str(k.get("ad", id.replace("_", " ").capitalize()))


static func _olgu_sozu(o: Object, id: String, deg: String) -> String:
	var f: Dictionary = _sozluk(_sozluk(_sozluk(o.get("veri")).get("olgular")).get(id))
	if f.is_empty():
		return ""
	return "%s: %s" % [str(f.get("ad", id)), str(_sozluk(f.get("degerler")).get(deg, deg))]


## Bir kararın etkilerini insan diliyle anlatır: [{t: metin, iyi: -1|0|1}]
static func degisim_sozu(o: Object, etki: Array) -> Array:
	var c: Array = []
	for e: Variant in etki:
		if not (e is Dictionary):
			continue
		var d: Dictionary = e
		var id: String = str(d.get("id", ""))
		var fark: float = float(d.get("d", 0)) if (d.get("d") is int or d.get("d") is float) else 0.0
		var yon: String = "arttı" if fark > 0 else "azaldı"
		match str(d.get("t", "")):
			"olgu":
				var s: String = _olgu_sozu(o, id, str(d.get("v", "")))
				if s != "":
					c.append({"t": s, "iyi": 0})
			"il":
				var dev: String = Tema.devlet_adi(str(d.get("v", "")))
				c.append({"t": "%s: %s%s" % [il_adi(o, id), dev, " işgalinde" if bool(d.get("isgal", false)) else " idaresinde"], "iyi": 1 if str(d.get("v", "")) == "OS" else -1})
			"kisi":
				if str(d.get("alan", "")) == "durum":
					var so: Dictionary = {"gorevde": "göreve geldi", "bosta": "görevden alındı", "surgun": "sürgüne gitti", "oldu": "öldü"}
					c.append({"t": "%s %s" % [kisi_adi(o, id), str(so.get(str(d.get("v", "")), str(d.get("v", ""))))], "iyi": 0})
				elif absf(fark) >= 8:
					c.append({"t": "%s %s" % [kisi_adi(o, id), "size yaklaştı" if fark > 0 else "sizden uzaklaştı"], "iyi": 1 if fark > 0 else -1})
			"kaynak":
				var ad: String = id
				for r: Variant in _dizi(_sozluk(o.get("veri")).get("kaynaklar")):
					if r is Dictionary and str((r as Dictionary).get("id", "")) == id:
						ad = str((r as Dictionary).get("ad", id))
				if absf(fark) >= 8:
					c.append({"t": "%s %s" % [ad, yon], "iyi": 1 if (fark > 0) != (id in ["borc", "subay"]) else -1})
			"iliski":
				if absf(fark) >= 8:
					c.append({"t": "%s ile ara %s" % [Tema.devlet_adi(id), "düzeldi" if fark > 0 else "bozuldu"], "iyi": 1 if fark > 0 else -1})
			"nufus":
				if str(d.get("tur", "")) == "olum":
					c.append({"t": "Ölenler oldu", "iyi": -1})
				else:
					c.append({"t": "İnsanlar yer değiştirdi", "iyi": 0})
			"harp":
				c.append({"t": "Harp başladı" if str(d.get("v", "")) == "basla" else "Harp durdu", "iyi": 0})
	return c


static func bag_sozu(o: Object, yol: String) -> String:
	if yol.begins_with("sira:"):
		return "doğrudan karşılığı"
	if yol.begins_with("sec."):
		return "aynı masa"
	var p: PackedStringArray = yol.split(".")
	if p.size() >= 2:
		match p[0]:
			"tutan", "sahip": return il_adi(o, p[1])
			"kisi": return kisi_adi(o, p[1])
			"harp": return "Harp"
	if yol == "koltuk":
		return "Masadaki el"
	var f: Dictionary = _sozluk(_sozluk(_sozluk(o.get("veri")).get("olgular")).get(yol))
	return str(f.get("ad", yol.replace("_", " ")))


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
	_bag = graf(_kararlar)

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


## Açılışta en çok sonuç doğurmuş son karar seçilir: ekran boş değil, bir hikâyeyle açılır.
func _en_bagli() -> int:
	var en := -1
	var puan := -1.0
	for i: int in _kararlar.size():
		var p: float = 2.0 * ((_bag["sonra"] as Dictionary)[i] as Array).size() + ((_bag["once"] as Dictionary)[i] as Array).size() + i * 0.01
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
	adlar.push_front("")
	for a: Variant in adlar:
		var ad2: String = str(a)
		var b: Button = Tema.dugme("Hepsi  %d" % _kararlar.size() if ad2 == "" else "%s  %d" % [ad2, int(say[a])], "muhur" if ad2 == _iplik else "kagit", 14)
		b.pressed.connect(func() -> void:
			_iplik = ad2
			_iplikleri_ciz.call_deferred()
			_listeyi_ciz.call_deferred())
		_iplik_kap.add_child(b)


func _listeyi_ciz() -> void:
	Tema.temizle(_liste)
	if _kararlar.is_empty():
		_liste.add_child(Tema.etiket("Defter henüz boş. İlk mührünüz buraya düşecek.", 18, Tema.MUREKKEP_SOLUK, "italik", true))
		return
	var yil := -1
	for i: int in _kararlar.size():
		var k: Dictionary = _kararlar[i]
		if _iplik != "" and iplik_adi(str(k["iplik"])) != _iplik:
			continue
		if int(k["y"]) != yil:
			yil = int(k["y"])
			_liste.add_child(Tema.baslik(str(yil), 20, Tema.KIRMIZI))
		var dogurdu: int = ((_bag["sonra"] as Dictionary)[i] as Array).size()
		var b: Button = Tema.dugme(str(k["iz"]) + ("   ▸ %d" % dogurdu if dogurdu > 0 else ""), "secenek", 16)
		b.set_meta("i", i)
		if dogurdu > 0:
			b.tooltip_text = "%d kararı daha etkiledi" % dogurdu
		b.pressed.connect(_sec.bind(i))
		_liste.add_child(b)
	_isaretle()


func _isaretle() -> void:
	for c: Node in _liste.get_children():
		if c is Button:
			(c as Button).modulate = Color(1, 0.86, 0.72) if int(c.get_meta("i", -1)) == _secili else Color.WHITE


func _sec(i: int) -> void:
	if _secili >= 0 and i != _secili:
		_yol.append(_secili)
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
	for s: Dictionary in degisim_sozu(oyun, k["etki"]):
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
	for b: Dictionary in baglar:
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


func _unhandled_input(ev: InputEvent) -> void:
	if ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_kapat()
