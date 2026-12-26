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
## Derleyicinin `ozel` listesinde olmayan, cümle içinde de büyük kalacak adlar.
const EK_OZEL := ["Trablus", "Balkan", "Boğaz", "Makedonya", "Derne", "Harbiye", "Galiçya", "Çatalca", "Taba", "Şark", "Köprüköy", "Hamidiye",
	"Zeytun", "Filistin", "Boğazlıyan", "Samsun–Sivas", "Deveboynu", "Muharrem", "Kızıldeniz", "Tıbbiye", "Sanasaryan", "Yenişehir", "Vardar",
	"Karadeniz", "Adalar", "Mabeyn", "Kırım", "İğneada", "İngiliz–Rus", "Midye–Enez", "Dedeağaç", "Havran", "Yıldırım", "Port"]
const CUNKU_AZAMI := 2      ## bir evrakta en çok bu kadar "◂ Çünkü" satırı
static var yazi_ek := 0     ## ayarlar: 0 olağan, 2 büyük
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
var _izinli: Dictionary = {}  # iz → true: bu evrakta gösterilecek nedenler (en yeniler)
var _dugmeler: Array[Button] = []
var _satirlar: Array[Control] = []
var _tarih_kutu: Control
var _tarih_dugme: Button
var _kilit := false
var _kapaniyor := false
var _boy := 18
var _asagi: Button          # "▾ devamı var": metin kâğıda sığmadıysa
var _sonra: Button
var _boy_t: Tween
var _tur := "mektup"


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
	_kaydir.get_v_scroll_bar().value_changed.connect(func(_v: float) -> void: _asagi_bak())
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
	# başlık söylemiyorsa metnin kendisi söyler: tel mi okunuyor, sefir mi konuşuyor, hesap mı görülüyor
	var met := " " + b
	for q: Variant in (e.get("metin", []) as Array).slice(0, 4):
		met += " " + str((q as Dictionary).get("t", "")).to_lower()
	for s: String in [" telgraf", " teli", " telin", " tel ", " teller", " şifre"]:
		if s in met:
			return "telgraf"
	for s: String in [" sefir", " elçi", " konferans", " kongre", " muahede", " antlaşma", " nota"]:
		if s in met:
			return "nota"
	if e.get("cipa") != null:
		return "irade"
	for s: String in [" faiz", " tahvil", " bütçe", " kupon", " banka", " borç", " maaş", " rapor", " lira", " layiha", " cetvel"]:
		if s in met:
			return "rapor"
	return "rapor" if str(e.get("tur", "")) == "evrak" else "mektup"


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
	for k: String in ["res://oyun/gorsel/olay/", "res://oyun/gorsel/", "res://oyun/gorsel/olay/"]:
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


## Daktilo tırnağı → matbaa tırnağı.
static func tirnak(t: String) -> String:
	if not t.contains("\"") and not t.contains("'"):
		return t
	var out := ""
	var ac := true
	for i in t.length():
		var c := t[i]
		if c == "\"":
			out += "“" if ac else "”"
			ac = not ac
		elif c == "'":
			var once := t[i - 1] if i > 0 else " "
			var acilis: bool = once in [" ", "\n", "“", "("] or (once == "]" and t.substr(t.rfind("[", i), 2) != "[/")
			out += "‘" if acilis else "’"
		else:
			out += c
	return out


## "Gürün, The Armenian File, p. 201" + "… p. 202" → tek satır: "… p. 201, 202"
static func kaynak_topla(l: Array) -> String:
	var sira: PackedStringArray = []
	var say := {}
	var re := RegEx.create_from_string("^(.*,\\s*(?:p|pp|loc|s)\\.)\\s*([0-9–\\-, ]+)$")
	for q: Variant in l:
		var t := str(q).strip_edges()
		var m := re.search(t)
		var kok := m.get_string(1) if m != null else t
		if not say.has(kok):
			say[kok] = PackedStringArray()
			sira.append(kok)
		if m != null:
			var a: PackedStringArray = say[kok]
			if not a.has(m.get_string(2)):
				a.append(m.get_string(2))
			say[kok] = a
	var out: PackedStringArray = []
	for k: String in sira:
		var a: PackedStringArray = say[k]
		out.append(k + (" " + ", ".join(a) if not a.is_empty() else ""))
	return " · ".join(out)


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


## Etkilerden kaba yön, parça parça: "Hazine ▲▲", "İtibar ▼". Kesin sayı verilmez.
static func ipucu_yaz(o: RefCounted, etkiler: Array) -> PackedStringArray:
	var par: PackedStringArray = []
	var veri: Dictionary = o.get("veri")
	var derin := false
	var devam := false
	var fark := {}   # ad → [toplam, ters, kaynak mı]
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
				ad = str((o.get("durum") as RefCounted).call("cephe_adi", id)).get_slice(" (", 0) + " cephesi"
			"ordu":
				ad = str(((veri.get("ordular", {}) as Dictionary).get(id, {}) as Dictionary).get("ad", "Ordu"))
			"kisi":
				ad = kisi_adi(o, id)
			"nufus":
				par.append("[color=#%s]Ahali etkilenir[/color]" % Tema.KIRMIZI.to_html(false))
			"il":
				par.append("%s el değiştirir" % il_adi(o, id))
			"harp":
				par.append("[color=#%s]Harp[/color]" % Tema.KIRMIZI.to_html(false) if str(e.get("v", "")) == "basla" else "Ateşkes")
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
			var top: Array = fark.get(ad, [0.0, ters, t == "kaynak"])   # aynı ad bir kez yazılır
			top[0] = float(top[0]) + d
			fark[ad] = top
	var once: PackedStringArray = []   # kaynaklar başa: satır kısalırsa en önemlisi kalsın
	var sonra: PackedStringArray = []
	for ad: String in fark:
		var d := float(fark[ad][0])
		if absf(d) < 0.5:
			continue
		var ok := ("▲" if d > 0.0 else "▼").repeat(1 if absf(d) <= 5.0 else (2 if absf(d) <= 12.0 else 3))
		var q := "[color=#%s]%s\u00a0%s[/color]" % [Tema.fark_rengi(d, bool(fark[ad][1]), false).to_html(false), ad.replace(" ", "\u00a0") if ad.length() < 26 else ad, ok]
		if bool(fark[ad][2]):
			once.append(q)
		else:
			sonra.append(q)
	par = once + par + sonra
	var tek: PackedStringArray = []
	for t: String in par:
		if not tek.has(t):
			tek.append(t)
	if devam:
		tek.append("[i]arkası gelir[/i]")
	elif derin:
		tek.append("[i]izi kalır[/i]")
	return tek


## Bir koşulun okuduğu yolları değiştiren izler → "◂ Çünkü…" satırları (yinelenmeden).
func _cunku(k: Variant, gorulen: Dictionary) -> Array[String]:
	var out: Array[String] = []
	if ozel.is_empty():
		for w: Variant in (oyun.get("veri") as Dictionary).get("ozel", []):
			ozel[str(w)] = true
		for w: String in EK_OZEL:
			ozel[w] = true
	if k == null:
		return out
	var durum: RefCounted = oyun.get("durum")
	for n: Dictionary in durum.call("nedenler", k):
		var iz := str(n.get("iz", "")).strip_edges()
		if iz == "" or gorulen.has(iz) or not _izinli.has(iz):
			continue
		gorulen[iz] = true
		out.append(cunku_yaz(n))
	return out


## Bu evrakın bütün nedenlerinden en yeni CUNKU_AZAMI tanesini seçer.
func _cunku_sec(akis: RefCounted, durum: RefCounted) -> void:
	var aday: Array = (akis.call("olay_nedenleri", olay_id) as Array).duplicate()
	for alan: String in ["metin", "gorus", "secenek"]:
		for p: Dictionary in olay.get(alan, []):
			if p.get("k") != null and (alan == "secenek" or str(durum.call("metin", p)).strip_edges() != ""):
				aday.append_array(durum.call("nedenler", p["k"]))
	var tek := {}
	for n: Dictionary in aday:
		var iz := str(n.get("iz", "")).strip_edges()
		if iz != "":
			tek[iz] = maxi(int(tek.get(iz, 0)), int(n.get("no", 0)))
	var sira: Array = tek.keys()
	sira.sort_custom(func(a: String, b: String) -> bool: return int(tek[a]) > int(tek[b]))
	_izinli.clear()
	for iz: String in sira.slice(0, CUNKU_AZAMI):
		_izinli[iz] = true


## 1876 → "1876'da"
static func yilda(y: int) -> String:
	var b := y % 10
	var ek: String = ["", "de", "de", "te", "te", "te", "da", "de", "de", "da"][b]
	if b == 0:
		ek = ["de", "da", "de", "da", "ta", "de", "ta", "te", "de", "da"][int(y / 10.0) % 10]
	return "%d’%s" % [y, ek]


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
	return "[color=#%s]◂ [i]Çünkü %s%s.[/i][/color]" % [Tema.KIRMIZI.to_html(false), bas, tirnak(iz)]


# ---------------------------------------------------------------- belge
func _yap() -> void:
	var durum: RefCounted = oyun.get("durum")
	var tur := belge_turu(olay)
	var koltuk := str(durum.call("deger", "koltuk"))
	belge = Tema.belge(tur, 30)
	belge.modulate.a = 0.0
	add_child(belge)
	var v := Tema.dikey(6)
	belge.add_child(v)

	_tur = tur
	_boy = _punto(durum) + yazi_ek
	_antet(v, tur, koltuk, durum)
	var bas := Tema.baslik(tirnak(str(olay.get("baslik", ""))), 31, Tema.MUREKKEP, true)
	if tur in ["nota", "irade"]:
		bas.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(bas)
	if bool(olay.get("alternatif", false)):
		var al := Tema.etiket("Tarihte yaşanmadı; sizin tarihinizde yaşanıyor.", 15, Tema.MOR, "italik")
		al.horizontal_alignment = bas.horizontal_alignment
		v.add_child(al)

	_govde = Tema.dikey(6)
	_govde.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var pay := MarginContainer.new()
	pay.add_theme_constant_override("margin_right", 16)
	pay.add_theme_constant_override("margin_top", 2)
	pay.add_theme_constant_override("margin_bottom", 2)
	pay.add_child(_govde)
	_kaydir = Tema.kaydirma(pay)
	v.add_child(_kaydir)

	var gorulen := {}
	var akis: RefCounted = oyun.get("akis")
	_cunku_sec(akis, durum)
	for n: Dictionary in (akis.call("olay_nedenleri", olay_id) as Array):
		var iz := str(n.get("iz", "")).strip_edges()
		if _izinli.has(iz) and not gorulen.has(iz):
			gorulen[iz] = true
			_govde.add_child(Tema.zengin(cunku_yaz(n), 16))
	_fotograf()
	var boy := _boy if tur != "telgraf" else _boy - 2
	var metinler: Array = olay.get("metin", [])
	for p: Dictionary in metinler:
		var t := str(durum.call("metin", p))
		if t.strip_edges() == "":
			continue
		_govde.add_child(_baglantili(bb(oyun, t), boy, "daktilo" if tur == "telgraf" else "govde"))
		for s: String in _cunku(p.get("k"), gorulen):
			_govde.add_child(Tema.zengin(s, 16))
	var gor: Array = olay.get("gorus", [])
	if not gor.is_empty():
		_govde.add_child(Tema.ayrac(true))
	for g: Dictionary in gor:
		var t := str(durum.call("metin", g))
		if t.strip_edges() == "":
			continue
		_govde.add_child(_danisman(g, t, gorulen))

	v.add_child(_asagi_yap())
	_alt = Tema.dikey(5)
	v.add_child(_alt)
	_secenekleri_yaz(gorulen)


## Kısa evrak iri, uzun evrak sık yazılır.
func _punto(durum: RefCounted) -> int:
	var n := 0
	for k: String in ["metin", "gorus"]:
		for p: Dictionary in olay.get(k, []):
			n += str(durum.call("metin", p)).length() + (70 if k == "gorus" else 0)
	return 20 if n < 600 else (19 if n < 850 else (18 if n < 1100 else 17))


## Her belge türünün kendi anteti vardır.
func _antet(v: VBoxContainer, tur: String, koltuk: String, durum: RefCounted) -> void:
	var y := int(durum.call("deger", "yil"))
	var m := int(durum.call("deger", "ay"))
	var tarih := "%s %d" % [AYLAR[clampi(m, 0, 12)], y]
	var ad := belge_basligi(tur, koltuk, y * 12 + m - 1)
	var yazi_t := "daktilo" if tur == "telgraf" else "italik"
	var ust := Tema.yatay(10)
	v.add_child(ust)
	var sag := Tema.etiket(tarih, 17, Tema.MUREKKEP_SOLUK, yazi_t)
	var sol := Tema.etiket("Dersaadet", 15, Tema.MUREKKEP_SOLUK, yazi_t)
	var orta := Tema.etiket(ad, 17, Tema.KIRMIZI, "daktilo_kalin" if tur == "telgraf" else "kalin")
	if tur in ["nota", "irade"]:
		# resmî kâğıt: antet ortada
		sol.custom_minimum_size.x = 120
		sag.custom_minimum_size.x = 120
		sag.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		orta.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		orta.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		for c: Control in [sol, orta, sag]:
			ust.add_child(c)
	else:
		for c: Control in [orta, Tema.esnek(), sag]:
			ust.add_child(c)
	if ertelenebilir:
		_sonra = Tema.dugme("Sonra", "kagit", 14)
		_sonra.tooltip_text = "Dosyayı yığına geri koy (Esc)"
		_sonra.pressed.connect(kapat)
		ust.add_child(_sonra)
	v.add_child(Tema.ayrac(true))
	if tur in ["nota", "irade"]:
		var ci := Tema.bosluk(1)   # çift çizgi
		ci.add_child(_cizgi())
		v.add_child(ci)
	elif tur == "telgraf":
		var kel := 0
		for p: Dictionary in olay.get("metin", []):
			kel += _sade(str(durum.call("metin", p))).split(" ", false).size()
		var yer := str(olay["yer"]) if olay.get("yer") != null else ""
		var al := Tema.etiket("%sVARIŞ: DERSAADET   KELİME: %d" % [("MAHREÇ: %s   " % _buyuk(il_adi(oyun, yer))) if yer != "" and yer != "istanbul" else "", kel], 14, Tema.MUREKKEP_SOLUK, "daktilo")
		al.clip_text = true
		v.add_child(al)
	else:
		sol.queue_free()


func _cizgi() -> Control:
	var c := Tema.ayrac(true)
	c.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	c.offset_top = -5
	c.offset_bottom = -4
	return c


static func _buyuk(t: String) -> String:
	return t.replace("i", "İ").replace("ı", "I").to_upper()


## Fotoğraf kâğıda basılmaz; belgenin altından haritaya taşan ayrı bir karttır.
func _fotograf() -> void:
	var yol := gorsel_yolu(olay.get("gorsel"))
	var ham := Tema.resim(yol)
	if ham == null:
		return
	var b := Vector2(200, 256) if ham.get_height() > ham.get_width() else Vector2(270, 188)
	var resim := Tema.belge_resmi(yol, b)
	var dug := Node2D.new()   # kap onu yerleştirmez, ama belgeyle birlikte kayar
	dug.show_behind_parent = true
	dug.position = Vector2(-b.x + 6.0, 64.0)
	dug.rotation = -0.045
	belge.add_child(dug)
	var k := PanelContainer.new()
	var st := Tema.duz(Tema.KAGIT.lightened(0.35), Tema.KAGIT_KOYU, 2, 9)
	st.shadow_color = Tema.GOLGE
	st.shadow_size = 12
	st.shadow_offset = Vector2(3, 6)
	k.add_theme_stylebox_override("panel", st)
	k.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tr := TextureRect.new()
	tr.texture = resim
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.custom_minimum_size = b
	tr.modulate = Color(1.0, 0.94, 0.83)
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tr.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	k.add_child(tr)
	dug.add_child(k)


func _asagi_yap() -> Control:
	var h := Tema.yatay(10)
	for i in 2:
		var c := Tema.ayrac(true)
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		h.add_child(c)
	_asagi = Tema.dugme("▾ devamı var", "sade", 15)
	_asagi.focus_mode = Control.FOCUS_NONE
	for d: String in ["font_color", "font_hover_color", "font_pressed_color"]:
		_asagi.add_theme_color_override(d, Tema.KIRMIZI)
	for d: String in ["normal", "hover", "pressed"]:
		_asagi.add_theme_stylebox_override(d, Tema.bos_stil(0))
	_asagi.pressed.connect(asagi)
	h.add_child(_asagi)
	h.move_child(_asagi, 1)
	return h


## Metni bir sayfa aşağı kaydırır.
func asagi() -> void:
	var t := create_tween()
	t.tween_property(_kaydir, "scroll_vertical", _kaydir.scroll_vertical + int(_kaydir.size.y * 0.8), 0.3).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


func _asagi_bak() -> void:
	if _asagi == null:
		return
	var c := _kaydir.get_v_scroll_bar()
	_asagi.visible = c.max_value - c.page - c.value > 24.0
	(_asagi.get_parent().get_child(2) as Control).visible = _asagi.visible


func _baglantili(t: String, boy: int, tur := "govde") -> RichTextLabel:
	var r := Tema.zengin(t if tur == "daktilo" else tirnak(t), boy, Tema.MUREKKEP, tur)
	r.meta_underlined = false
	r.clip_contents = false   # ilk satırın başındaki Ü, İ noktaları kesilmesin
	r.meta_clicked.connect(func(m: Variant) -> void:
		sozluk_istendi.emit(str(m).trim_prefix("codex:")))
	return r


func _danisman(g: Dictionary, t: String, gorulen: Dictionary) -> Control:
	var id := str(g.get("kisi", ""))
	var h := Tema.yatay(10)
	var po := Tema.portre(kisi_gorseli(oyun, id), kisi_adi(oyun, id), Vector2(48, 58))
	po.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	h.add_child(po)
	var v := Tema.dikey(0)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(v)
	var bas := "[b]%s[/b]" % kisi_adi(oyun, id)
	var durum: RefCounted = oyun.get("durum")
	var tt: Variant = durum.call("deger", "kisi.%s.tutum" % id)
	if (tt is int or tt is float) and float(tt) > 0.0:
		var tf := float(tt)
		var soz := "size bağlı" if tf >= 70.0 else ("güveniyor" if tf >= 55.0 else ("mesafeli" if tf >= 35.0 else "size küskün"))
		var renk := Tema.YESIL if tf >= 55.0 else (Tema.MUREKKEP_SOLUK if tf >= 35.0 else Tema.KIRMIZI)
		bas += "  [font_size=14][color=#%s]%s[/color][/font_size]" % [renk.to_html(false), soz]
	v.add_child(_baglantili("%s  “%s”" % [bas, bb(oyun, t).trim_prefix("“").trim_suffix("”").trim_prefix("\"").trim_suffix("\"")], maxi(17, _boy - 1), "italik"))
	for s: String in _cunku(g.get("k"), gorulen):
		v.add_child(Tema.zengin(s, 15))
	return h


func _secenekleri_yaz(gorulen: Dictionary) -> void:
	var akis: RefCounted = oyun.get("akis")
	var ham: Array = olay.get("secenek", [])
	var liste: Array = akis.call("secenekler", olay_id)
	var no := 0
	for s: Dictionary in liste:
		var i := int(s.get("i", no))
		no += 1
		var sat := Tema.dikey(0)
		var acik := bool(s.get("acik", true))
		var b := Tema.dugme("%d.  %s" % [no, tirnak(_sade(str(s.get("ad", ""))))], "secenek", 18 + yazi_ek)
		b.disabled = not acik
		b.focus_mode = Control.FOCUS_ALL
		for hal: String in ["normal", "hover", "pressed", "disabled"]:
			var st: StyleBox = b.get_theme_stylebox(hal)
			st.content_margin_top = 5
			st.content_margin_bottom = 5
		sat.add_child(b)
		var hs: Dictionary = ham[i] if i < ham.size() else {}
		if acik:
			sat.add_child(_yon_satiri(s, hs.get("etki", []), b))
			b.pressed.connect(_sec.bind(i, b))
			for c: String in _cunku(hs.get("k"), gorulen):
				sat.add_child(Tema.zengin("     " + c, 15))
		else:
			_kilit_yaz(b, sat, str(s.get("kilit_nedeni", "")).strip_edges())
		_dugmeler.append(b)
		_satirlar.append(sat)
		_alt.add_child(sat)
	if liste.is_empty():
		bitti = true
		_alt.add_child(_devam_dugmesi())


## Seçeneğin altındaki tek satır: "Hazine ▼▼ · Meşruiyet ▲" (borçta renkler ters). Sığmayanı düğmenin balonunda yazar.
func _yon_satiri(s: Dictionary, etki: Array, b: Button) -> Control:
	var par := ipucu_yaz(oyun, etki)
	if bool(s.get("borca", false)):
		var caresiz := str(s.get("ipucu", "")).begins_with("Başka çare yok")
		par.insert(0, "[color=#%s]%s[/color]" % [Tema.KIRMIZI.to_html(false), "başka çare yok, bedeli borca" if caresiz else "bedeli borca yazılır"])
	var out: PackedStringArray = []
	var uzunluk := 0
	for q: String in par:
		uzunluk += _sade(q).length() + 3
		if uzunluk > 98:
			out.append("…")
			b.tooltip_text = _sade(" · ".join(par))
			break
		out.append(q)
	var r := Tema.zengin(" · ".join(out) if not out.is_empty() else "[i]sonucu kestirilemiyor[/i]", 15, Tema.MUREKKEP_SOLUK)
	var m := MarginContainer.new()
	m.add_theme_constant_override("margin_left", 36)
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(r)
	return m


## Kapalı yol: nedeninin en açık parçası ve onu doğuran karar tek satırda; tamamı imlecin altında.
func _kilit_yaz(b: Button, sat: Control, ham: String) -> void:
	b.tooltip_text = ham
	var par := ham.split("\n")
	var neden := ""
	var kume: PackedStringArray = []
	for q: String in par[0].split("; ", false):
		if q.begins_with("ya da ") and not kume.is_empty():
			kume[kume.size() - 1] += "; " + q
		else:
			kume.append(q)
	for q: String in kume:
		if neden == "" or q.length() < neden.length():
			neden = q
	if neden.length() > 88:
		neden = neden.substr(0, neden.rfind(" ", 88)).trim_suffix(";") + "…"
	var t := "Kapalı: " + tirnak(neden.replace("-", "−") if neden.contains("(şimdi -") else neden) if neden != "" else "Bu yol bugün kapalı"
	if par.size() > 1 and neden.length() < 50:
		t += "   ◂ Çünkü " + tirnak(kucult(par[1].trim_prefix("◂ Çünkü ").trim_suffix("."))) + "."
	sat.add_child(Tema.zengin("     [color=#%s][i]%s[/i][/color]" % [Tema.KIRMIZI.to_html(false), t], 15))


static func _sade(t: String) -> String:
	t = t.replace("**", "")
	var re := RegEx.create_from_string("\\[/?[a-zA-Z][^\\]]*\\]")
	return re.sub(t.replace("[[", "").replace("]]", ""), "", true)


static func eni(ekran_eni: float) -> float:
	return clampf(ekran_eni * 0.505, 620.0, 840.0) + yazi_ek * 15.0


## Kısa evrak kısa kâğıda yazılır; sonuç yazılınca kâğıt yumuşakça boyunu değiştirir.
func _yerles(akarak := false) -> void:
	if belge == null:
		return
	var en := eni(size.x)
	var ust := 86.0
	var azami := size.y - ust - 10.0
	if not akarak:
		belge.size = Vector2(en, azami)
	if not _kapaniyor and belge.rotation == 0.0:
		belge.position = Vector2(size.x - en - 30.0, ust)
	await get_tree().process_frame
	if not is_instance_valid(belge) or _kapaniyor:
		return
	var ic: Control = _kaydir.get_child(0)
	var hedef := clampf(belge.size.y - _kaydir.size.y + ic.get_combined_minimum_size().y + 4.0, minf(430.0, azami), azami)
	if _boy_t != null:
		_boy_t.kill()
	if akarak:
		_boy_t = belge.create_tween()
		_boy_t.tween_property(belge, "size:y", hedef, 0.28).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		await _boy_t.finished
	else:
		belge.size.y = hedef
	await get_tree().process_frame
	if is_instance_valid(_kaydir):
		_asagi_bak()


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
		if d != b:
			d.disabled = true
	b.release_focus()
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_theme_stylebox_override("normal", Tema.duz(Color(1.0, 0.98, 0.9, 0.85), Tema.KIRMIZI, 3, 8, 2))
	b.add_theme_stylebox_override("hover", b.get_theme_stylebox("normal"))
	(b.get_theme_stylebox("normal") as StyleBoxFlat).content_margin_left = 14
	for s: Control in _satirlar:
		if s != b.get_parent():
			s.create_tween().tween_property(s, "modulate:a", 0.25, 0.2)
	var m := Tema.muhur("☪", 92)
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
	Tema.kaybol(m, 0.3, true)
	for c: Control in [_kaydir, _alt]:
		c.create_tween().tween_property(c, "modulate:a", 0.0, 0.16)
	await get_tree().create_timer(0.17).timeout
	bitti = true
	var deg: Array = r.get("degisimler", [])
	_sonucu_yaz(i, r, deg)
	for c: Control in [_kaydir, _alt]:
		c.create_tween().tween_property(c, "modulate:a", 1.0, 0.25)
	_yerles(true)
	secildi.emit(deg)
	_kilit = false


func _sonucu_yaz(i: int, r: Dictionary, deg: Array) -> void:
	Tema.temizle(_govde)
	Tema.temizle(_alt)
	_kaydir.scroll_vertical = 0
	var ham: Array = olay.get("secenek", [])
	var hs: Dictionary = ham[i] if i < ham.size() else {}
	if _sonra != null:
		_sonra.visible = false
	var ks_ := Tema.yatay(14)
	var karar := Tema.zengin("[b]Kararınız[/b]\n[i]%s[/i]" % tirnak(_sade(str(hs.get("ad", "")))), 18, Tema.MUREKKEP_SOLUK)
	karar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	ks_.add_child(karar)
	var mh := Tema.muhur("☪", 68)
	mh.rotation = -0.12
	ks_.add_child(mh)
	_govde.add_child(ks_)
	var sonuc := str(r.get("sonuc", hs.get("sonuc", "")))
	if sonuc != "":
		var s := _baglantili(bb(oyun, sonuc), 21 + yazi_ek)
		_govde.add_child(s)
		Tema.belir(s, 0.4)
	var iz := str(hs.get("iz", ""))
	if iz != "":
		var hz := Tema.zengin("[color=#%s]✒ [i]Deftere geçti: %s[/i][/color]" % [Tema.KIRMIZI.to_html(false), tirnak(iz)], 17)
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
			kv.add_child(Tema.zengin("[b]Siz de tarihteki yolu tuttunuz.[/b]", 17, Tema.KIRMIZI))
		elif tutulan != "":
			kv.add_child(Tema.zengin("[b]Tarihte tutulan yol:[/b] %s" % tirnak(tutulan), 17))
		if tarihte != "":
			kv.add_child(_baglantili(bb(oyun, tarihte), 18))
		var kay: Array = olay.get("kaynak", [])
		if not kay.is_empty():
			kv.add_child(Tema.zengin("[i]%s[/i]" % tirnak(bb(oyun, kaynak_topla(kay))), 14, Tema.MUREKKEP_SOLUK))
		kutu.visible = false
		_govde.add_child(kutu)
		_tarih_kutu = kutu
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
	await _yerles(true)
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
			var sayi := Tema.etiket(str(int(float(r["eski"]))).replace("-", "−"), 17, renk)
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
					sayi.create_tween().tween_method(func(q: float) -> void: sayi.text = str(int(round(q))).replace("-", "−"), eski, yeni, 0.6)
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
			var z := Tema.zengin(tirnak(t), 17, renk)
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
	elif not bitti and k.keycode in [KEY_SPACE, KEY_PAGEDOWN]:
		asagi()
	elif bitti and k.keycode == KEY_T:
		tarihi_ac()
	elif k.keycode == KEY_ESCAPE and ertelenebilir and not bitti:
		kapat()
	else:
		return
	get_viewport().set_input_as_handled()
