extends Control
## Barış masası. Solda karşı murahhas ve koz kesesi, ortada antlaşma metni (madde madde), sağda haritada önizleme.
## Kural içermez; `oyun.baris.masa/karar/imzala/kalk` sorgularını kullanır.
## Protokol: signal kapandi · func kur(oyun, harita)

signal kapandi

const Tema := preload("res://oyun/arayuz/tema.gd")
const Ses := preload("res://oyun/arayuz/ses.gd")
const AYAR := "user://ipucu.cfg"
const HARITA := "res://oyun/veri/harita.json"
## Masada karşımızda oturanlar: [ad, sıfat, olası kişi kimlikleri]
const MURAHHAS := {
	"ayastefanos": ["Kont İgnatiyev", "Çar'ın murahhası", ["ignatiyev", "ignatyev", "ignatiev"]],
	"berlin": ["Prens Bismarck", "Kongre reisi", ["bismarck", "salisbury"]],
	"yunan97": ["Büyük devletlerin sefirleri", "Atina adına konuşuyorlar", []],
	"usi": ["İtalyan murahhasları", "Uşi, Leman gölü kıyısı", ["giolitti"]],
	"londra": ["Sir Edward Grey", "Sefirler konferansının reisi", ["grey"]],
	"bukres": ["Balkan murahhasları", "Birbirlerine de güvenmiyorlar", []],
	"hesap_maglup": ["Amiral Calthorpe", "İtilaf devletleri adına", ["calthorpe"]],
	"hesap_galip": ["İtilaf murahhasları", "Bu defa onlar bekliyor", []],
	"hesap_tarafsiz": ["Büyük devletlerin murahhasları", "Harbe girmeyenin hesabı", []],
}
const KAYNAK_AD := {"hazine": "Hazine", "borc": "Borç", "ordu": "Ordu", "donanma": "Donanma", "mesruiyet": "Meşruiyet", "itibar": "İtibar"}
const IPUCU := [
	["Masada ne var?", "Karşı taraf maddelerini koydu. Dokunmadığınız madde kabul edilmiş sayılır; bedeli, sağdaki haritada görünür."],
	["Kozunuzu harcayın", "Soldaki kese kozunuzdur: cephedeki hattan, itibardan ve dost devletlerden gelir. Bir maddeyi yumuşatmak az, reddetmek çok koz ister."],
	["İmza ya da kapı", "Koz her şeye yetmez; neyi kurtaracağınızı seçin, sonra mührü basın. Masadan kalkarsanız harp ya da müdahale geri gelir."],
]

var oyun: Object
var harita: Control
var id := ""
var _m: Dictionary = {}
var _koz_sayi: Label
var _koz_cubuk: ProgressBar
var _not: Label
var _maddeler: VBoxContainer
var _kaydirma: ScrollContainer
var _onizleme: Onizleme
var _imza: Button
var _ozet: Label
var _bedel: RichTextLabel
var _bitti := false


# ------------------------------------------------------------------ harita önizlemesi
class Onizleme extends Control:
	var komsu: Array = []           # tarafsız komşu topraklar
	var iller: Dictionary = {}      # id -> [PackedVector2Array]
	var etiketler: Dictionary = {}
	var sahip: Dictionary = {}      # id -> bugünkü devlet
	var yeni: Dictionary = {}       # id -> imzadan sonraki devlet
	var vurgu: Array = []
	var kutu := Rect2(15, 30, 32, 17)
	var _z := 0.0

	func _init(yol: String) -> void:
		clip_contents = true
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		custom_minimum_size = Vector2(400, 440)
		var v: Variant = JSON.parse_string(FileAccess.get_file_as_string(yol)) if FileAccess.file_exists(yol) else null
		if not v is Dictionary:
			return
		for poli: Array in (v as Dictionary).get("neutral", []):
			var k := PackedVector2Array()
			for n: Array in poli:
				k.append(Vector2(float(n[0]), _merk(float(n[1]))))
			komsu.append(k)
		var iller_v: Dictionary = (v as Dictionary).get("provinces", {})
		for pid: Variant in iller_v:
			var p: Dictionary = iller_v[pid]
			var hepsi: Array = []
			for poli: Array in p.get("polys", []):
				var a := PackedVector2Array()
				for n: Array in poli:
					a.append(Vector2(float(n[0]), _merk(float(n[1]))))
				hepsi.append(a)
			iller[str(pid)] = hepsi
			var l: Array = p.get("label", [0, 0])
			etiketler[str(pid)] = Vector2(float(l[0]), _merk(float(l[1])))

	static func _merk(enlem: float) -> float:
		return -rad_to_deg(log(tan(PI / 4.0 + deg_to_rad(enlem) / 2.0)))

	## Verilen illeri çerçeveye alır.
	func cerceve(liste: Array) -> void:
		var r := Rect2()
		var ilk := true
		for pid: Variant in liste:
			for a: PackedVector2Array in iller.get(str(pid), []):
				for n in a:
					if ilk:
						r = Rect2(n, Vector2.ZERO)
						ilk = false
					else:
						r = r.expand(n)
		if ilk:
			r = Rect2(Vector2(19, _merk(43.0)), Vector2(26, _merk(33.0) - _merk(43.0)))
		kutu = r.grow(clampf(maxf(r.size.x, r.size.y) * 0.16, 1.2, 3.0))

	func _process(d: float) -> void:
		_z += d
		queue_redraw()

	func _draw() -> void:
		draw_rect(Rect2(Vector2.ZERO, size), Tema.DENIZ)
		if kutu.size.x <= 0.0 or size.x < 10.0:
			return
		var o := minf(size.x / kutu.size.x, size.y / kutu.size.y)
		var kay := size / 2.0 - kutu.get_center() * o
		# çerçeve haritanın kuzey ve güney kenarından taşmasın
		kay.y = clampf(kay.y, size.y - _merk(11.5) * o, -_merk(53.3) * o) if size.y < (_merk(11.5) - _merk(53.3)) * o else kay.y
		draw_set_transform(kay, 0.0, Vector2(o, o))
		var nab := 0.5 + 0.5 * sin(_z * 4.0)
		var gorunen := Rect2(-kay / o, size / o)
		for a: PackedVector2Array in komsu:
			if a.size() > 2 and gorunen.intersects(_kutu(a)):
				draw_colored_polygon(a, Tema.KARA)
		for pid: String in iller:
			var es: String = str(sahip.get(pid, "OS"))
			var ye: String = str(yeni.get(pid, es))
			var renk: Color = Tema.devlet_rengi(ye)
			if ye != es:
				renk = renk.lerp(Tema.devlet_rengi(es), 0.35 * nab)
			var vur: bool = vurgu.has(pid)
			if vur:
				renk = renk.lightened(0.18 + 0.22 * nab)
			for a: PackedVector2Array in iller[pid]:
				if a.size() < 3 or not gorunen.has_point(a[0]) and not gorunen.intersects(_kutu(a)):
					continue
				draw_colored_polygon(a, renk)
				var c := a.duplicate()
				c.append(a[0])
				draw_polyline(c, Tema.KIRMIZI if vur or ye != es else Color(Tema.SINIR, 0.6), (2.6 if vur else (1.8 if ye != es else 0.9)) / o)
		draw_set_transform(Vector2.ZERO)
		var f: Font = Tema.yazi("kalin")
		var dolu: Array = []
		# payitaht: göz haritada önce İstanbul'u arar
		var ist := Vector2(28.97, _merk(41.01)) * o + kay
		draw_circle(ist, 6.0, Color(0.13, 0.07, 0.04))
		draw_circle(ist, 3.6, Tema.PIRINC_ACIK)
		dolu.append(Rect2(ist - Vector2(7, 7), Vector2(14, 14)))
		var yazilar: Array = []
		var sirali: Array = etiketler.keys()
		sirali.sort_custom(func(a: String, b: String) -> bool: return (etiketler[a] as Vector2).y < (etiketler[b] as Vector2).y)
		for pid: String in sirali:
			if vurgu.has(pid) or (yeni.has(pid) and str(yeni[pid]) != str(sahip.get(pid, "OS"))):
				var p: Vector2 = (etiketler[pid] as Vector2) * o + kay
				var ad: String = str((get_meta("adlar", {}) as Dictionary).get(pid, pid)).get_slice(" (", 0)
				var en := f.get_string_size(ad, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
				var tam := Rect2(Vector2.ZERO, size)
				var yer := Rect2()
				# yeri boşsa üstünde; değilse yanına çekilir ve ince bir çizgiyle bağlanır
				for ky: Vector2 in [Vector2.ZERO, Vector2(0, -14), Vector2(0, 14), Vector2(en / 2.0 + 34, 0), Vector2(-en / 2.0 - 40, 18), Vector2(-en / 2.0 - 34, 0), Vector2(-en / 2.0 - 60, 16),
						Vector2(-en / 2.0 - 60, -16), Vector2(en / 2.0 + 60, 18), Vector2(-en / 2.0 - 80, 34), Vector2(0, 40), Vector2(-en / 2.0 - 90, 52), Vector2(0, 60), Vector2(0, -40)]:
					yer = Rect2(p + ky - Vector2(en / 2.0 + 2.0, 9), Vector2(en + 4.0, 17))
					var bos := tam.encloses(yer)
					for d: Rect2 in dolu:
						bos = bos and not d.intersects(yer)
					if bos:
						break
				yer.position.x = clampf(yer.position.x, 2.0, size.x - yer.size.x - 2.0)
				dolu.append(yer)
				var or_ := yer.get_center()
				if or_.distance_to(p) > 20.0:
					var uc := Vector2(clampf(p.x, yer.position.x, yer.end.x), clampf(p.y, yer.position.y, yer.end.y))
					draw_line(uc, p, Color(Tema.MUREKKEP, 0.8), 1.2, true)
					draw_circle(p, 2.5, Tema.MUREKKEP)
				yazilar.append([Vector2(yer.position.x + 2.0, or_.y + 5.0), ad])
		for yz: Array in yazilar:   # adlar bağ çizgilerinin üstünde kalsın
			draw_string_outline(f, yz[0], yz[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, 6, Tema.KAGIT)
			draw_string(f, yz[0], yz[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Tema.MUREKKEP)
		draw_rect(Rect2(Vector2.ZERO, size), Tema.PIRINC_KOYU, false, 3.0)

	static func _kutu(a: PackedVector2Array) -> Rect2:
		var r := Rect2(a[0], Vector2.ZERO)
		for n in a:
			r = r.expand(n)
		return r


# ------------------------------------------------------------------ kuruluş
func kur(p_oyun: Object, p_harita: Control = null) -> void:
	oyun = p_oyun
	harita = p_harita
	theme = Tema.tema()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var acik: Variant = oyun.get("acik_masa")
	id = str(acik) if acik != null else ""
	_m = _masa()
	if _m.is_empty():
		_kapat.call_deferred()
		return
	var perde := ColorRect.new()
	perde.color = Tema.PERDE
	perde.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(perde)
	var cer := Tema.panel("mesin", 26)
	cer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 26)
	add_child(cer)
	var ana := Tema.yatay(20)
	cer.add_child(ana)
	ana.add_child(_sol_kur())
	ana.add_child(_belge_kur())
	ana.add_child(_sag_kur())
	_maddeleri_ciz()
	Tema.belir(self, 0.35)
	Ses.cal(self, "kagit")
	var cf := ConfigFile.new()
	if cf.load(AYAR) != OK or not bool(cf.get_value("ipucu", "baris", false)):
		_ipucu.call_deferred(0)


func _kapat() -> void:
	kapandi.emit()


func _masa() -> Dictionary:
	var v: Variant = oyun.baris.masa(id)
	return v if v is Dictionary else {}


func _sol_kur() -> Control:
	var v := Tema.dikey(12)
	v.custom_minimum_size.x = 290
	var mu: Array = MURAHHAS.get(id, [str(_m.get("karsi_ad", "Karşı murahhas")), "Karşı murahhas", []])
	var t: Dictionary = (oyun.veri as Dictionary).get("kisiler", {})
	var gorsel := ""
	for a: Variant in ([_m.get("murahhas", "")] as Array) + (mu[2] as Array):
		if t.get(str(a)) is Dictionary and (t[str(a)] as Dictionary).get("gorsel") != null:
			gorsel = str((t[str(a)] as Dictionary)["gorsel"])
			break
	if gorsel != "" and not gorsel.begins_with("res://"):
		for kok: String in ["res://oyun/gorsel/portre/", "res://oyun/gorsel/", "res://oyun/gorsel/olay/"]:
			if ResourceLoader.exists(kok + gorsel) or FileAccess.file_exists(kok + gorsel):
				gorsel = kok + gorsel
				break
	var ph := Tema.yatay(14)
	ph.add_child(Tema.portre(gorsel, str(mu[0]), Vector2(116, 146)))
	var pv := Tema.dikey(3)
	pv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	pv.add_child(Tema.etiket("KARŞINIZDA", 14, Tema.SOLUK, "kalin"))
	pv.add_child(Tema.etiket(str(mu[0]), 21, Tema.PIRINC_ACIK, "kalin", true))
	pv.add_child(Tema.etiket(str(mu[1]), 16, Tema.SOLUK, "italik", true))
	ph.add_child(pv)
	v.add_child(ph)
	v.add_child(Tema.ayrac())
	v.add_child(Tema.etiket("KOZUNUZ", 14, Tema.SOLUK, "kalin"))
	var kh := Tema.yatay(8)
	_koz_sayi = Tema.etiket(str(_kalan()), 50, Tema.PIRINC_ACIK, "baslik")
	kh.add_child(_koz_sayi)
	var kt := Tema.etiket("/ %d" % int(_m.get("koz", 0)), 22, Tema.SOLUK)
	kt.size_flags_vertical = Control.SIZE_SHRINK_END
	kh.add_child(kt)
	v.add_child(kh)
	_koz_cubuk = Tema.cubuk(_kalan(), maxf(1.0, float(_m.get("koz", 1))), Tema.PIRINC, 14)
	v.add_child(_koz_cubuk)
	# uzun döküm sütunu taşırmasın: kendi içinde kayar
	var dokum := Tema.dikey(2)
	v.add_child(Tema.kaydirma(dokum))
	var kir: Array = _m.get("koz_kirilimi", []) if _m.get("koz_kirilimi") is Array else []
	for x: Variant in kir:
		if x is Dictionary:
			var kr := Tema.yatay(6)
			kr.add_child(Tema.etiket(str((x as Dictionary).get("ad", "")), 16, Tema.SOLUK, "govde", true))
			var pu := int((x as Dictionary).get("puan", 0))
			kr.add_child(Tema.etiket("%+d" % pu, 16, Tema.fark_rengi(pu), "kalin"))
			dokum.add_child(kr)
	dokum.add_child(Tema.etiket("Harcanmayan koz bir işe yaramaz." if not kir.is_empty() else "Cephenin durduğu yer, itibarınız ve dost devletler bu keseyi doldurdu. Harcanmayan koz bir işe yaramaz.", 16, Tema.SOLUK, "italik", true))
	if str(_m.get("devrilme", "")) != "" and not _m.get("devrilme") is bool:
		v.add_child(Tema.etiket(str(_m["devrilme"]), 16, Tema.KIRMIZI_ACIK, "govde", true))
	_not = Tema.etiket("", 17, Tema.KIRMIZI_ACIK, "italik", true)
	v.add_child(_not)
	var y := Tema.dugme("Üç adımda barış masası", "sade", 15)
	y.pressed.connect(_ipucu.bind(0))
	v.add_child(y)
	var k := Tema.dugme("Masadan kalk", "pirinc", 18)
	k.tooltip_text = "İmza yok: harp sürer ya da büyük devletler araya girer."
	k.pressed.connect(_kalk_sor)
	v.add_child(k)
	return v


func _belge_kur() -> Control:
	var b := Tema.belge("nota", 34)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.size_flags_stretch_ratio = 1.5
	var v := Tema.dikey(8)
	b.add_child(v)
	var ba := Tema.baslik(str(_m.get("ad", "Barış")), 30, Tema.MUREKKEP, true)
	ba.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(ba)
	if str(_m.get("giris", "")) != "":
		v.add_child(Tema.zengin("[i]%s[/i]" % str(_m["giris"]), 17, Tema.MUREKKEP_SOLUK))
	v.add_child(Tema.ayrac(true))
	_maddeler = Tema.dikey(12)
	_kaydirma = Tema.kaydirma(_maddeler)
	v.add_child(_kaydirma)
	v.add_child(Tema.ayrac(true))
	var alt := Tema.yatay(12)
	_ozet = Tema.etiket("", 17, Tema.MUREKKEP_SOLUK, "italik", true)
	alt.add_child(_ozet)
	var on := Tema.dugme("Önerilen dağılım", "kagit", 18)
	on.custom_minimum_size = Vector2(180, 56)
	on.tooltip_text = "Kozu önce en çok il kurtaran maddelere harcar. Sonra dilediğinizi değiştirebilirsiniz."
	on.pressed.connect(_oner)
	alt.add_child(on)
	_imza = Tema.dugme("Mührü basın", "muhur", 23)
	_imza.custom_minimum_size = Vector2(200, 56)
	_imza.pressed.connect(_imzala)
	alt.add_child(_imza)
	v.add_child(alt)
	return b


func _sag_kur() -> Control:
	var v := Tema.dikey(10)
	v.custom_minimum_size.x = 420
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_child(Tema.etiket("İMZADAN SONRA HARİTA", 14, Tema.SOLUK, "kalin"))
	_onizleme = Onizleme.new(HARITA)
	var adlar := {}
	for i: Variant in (oyun.veri as Dictionary).get("iller", []):
		if i is Dictionary:
			adlar[str((i as Dictionary).get("id", ""))] = str((i as Dictionary).get("ad", ""))
	_onizleme.set_meta("adlar", adlar)
	var hepsi: Array = []
	for m: Variant in _m.get("maddeler", []):
		for i: Variant in _illeri(m):
			if not hepsi.has(i):
				hepsi.append(i)
	_onizleme.cerceve(hepsi)
	for pid: String in _onizleme.iller:
		var d: Variant = oyun.durum.deger("tutan." + pid)
		_onizleme.sahip[pid] = str(d) if d != null else "OS"
	v.add_child(_onizleme)
	var g := HFlowContainer.new()
	g.add_theme_constant_override("h_separation", 14)
	var kodlar: Array = ["OS"]
	for m: Variant in _m.get("maddeler", []):
		for e: Variant in _etkiler(str((m as Dictionary).get("id", "")), "etki"):
			if e is Dictionary and (e as Dictionary).get("t") == "il" and not kodlar.has(str((e as Dictionary).get("v", ""))):
				kodlar.append(str((e as Dictionary).get("v", "")))
	for kod: Variant in kodlar:
		var h := Tema.yatay(5)
		var c := ColorRect.new()
		c.color = Tema.devlet_rengi(str(kod))
		c.custom_minimum_size = Vector2(14, 14)
		c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		h.add_child(c)
		h.add_child(Tema.etiket(Tema.devlet_adi(str(kod)), 15, Tema.SOLUK))
		g.add_child(h)
	v.add_child(g)
	v.add_child(Tema.etiket("Bir maddenin üstüne gelin, yeri haritada parlasın.", 15, Tema.SOLUK, "italik", true))
	v.add_child(Tema.ayrac())
	v.add_child(Tema.etiket("BU HALİYLE İMZALARSANIZ", 14, Tema.SOLUK, "kalin"))
	_bedel = Tema.zengin("", 17, Tema.ACIK)
	v.add_child(Tema.kaydirma(_bedel))
	return v


# ------------------------------------------------------------------ veri yardımcıları
func _kalan() -> int:
	return int(_m.get("kalan", _m.get("koz", 0)))


## Derlenmiş veride maddenin etki listesi ("etki" | "yumusak_etki"); yalnız önizleme içindir.
func _etkiler(madde: String, alan: String) -> Array:
	var b: Variant = ((oyun.veri as Dictionary).get("barislar", {}) as Dictionary).get(id, {})
	if b is Dictionary:
		for m: Variant in (b as Dictionary).get("maddeler", []):
			if m is Dictionary and str((m as Dictionary).get("id", "")) == madde:
				var v: Variant = (m as Dictionary).get(alan, (m as Dictionary).get("yumusak", []) if alan == "yumusak_etki" else [])
				return _duzle(v if v is Array else [])
	return []


func _duzle(l: Array) -> Array:
	var out: Array = []
	for e: Variant in l:
		if not e is Dictionary:
			continue
		var s: Dictionary = e
		if str(s.get("t", "")) == "eger":
			if oyun.durum.tutar(s.get("k")):
				out.append_array(_duzle(s.get("etki", [])))
		else:
			out.append(s)
	return out


func _illeri(m: Dictionary) -> Array:
	var out: Array = []
	for i: Variant in m.get("iller", []):
		out.append(str(i))
	for e: Variant in _etkiler(str(m.get("id", "")), "etki"):
		if str((e as Dictionary).get("t", "")) == "il" and not out.has(str((e as Dictionary).get("id", ""))):
			out.append(str((e as Dictionary).get("id", "")))
	return out


static func _durum(m: Dictionary) -> String:
	var d := str(m.get("durum", "bekliyor"))
	return "bekliyor" if d == "" else d


# ------------------------------------------------------------------ maddeler
func _maddeleri_ciz() -> void:
	var kay := _kaydirma.scroll_vertical
	Tema.temizle(_maddeler)
	var ret := 0
	var yum := 0
	var no := 0
	var yeni := {}
	for v: Variant in _m.get("maddeler", []):
		var m: Dictionary = v
		no += 1
		var d := _durum(m)
		ret += 1 if d == "ret" else 0
		yum += 1 if d == "yumusak" else 0
		if d != "ret":
			for e: Variant in _etkiler(str(m.get("id", "")), "yumusak_etki" if d == "yumusak" else "etki"):
				if str((e as Dictionary).get("t", "")) == "il":
					yeni[str((e as Dictionary).get("id", ""))] = str((e as Dictionary).get("v", ""))
		_maddeler.add_child(_madde(no, m, d))
	_onizleme.yeni = yeni
	_bedel_yaz(yeni)
	_ozet.text = "%d madde: %d kabul, %d yumuşak, %d ret." % [no, no - ret - yum, yum, ret]
	_imza.disabled = not bool(_m.get("imzalanir", true))
	_imza.tooltip_text = "Karşı taraf bu haliyle imzalamıyor." if _imza.disabled else "İmzadan sonra dönüş yoktur."
	_kaydirma.set_deferred("scroll_vertical", kay)


## İmzanın sayılarla özeti: giden iller ve kaynaklardaki değişim.
func _bedel_yaz(yeni: Dictionary) -> void:
	var t := {}
	for v: Variant in _m.get("maddeler", []):
		var d := _durum(v)
		for e: Variant in _etkiler(str((v as Dictionary).get("id", "")), "ret_etki" if d == "ret" else ("yumusak_etki" if d == "yumusak" else "etki")):
			var s: Dictionary = e
			var tur := str(s.get("t", ""))
			if tur in ["kaynak", "iliski"] and s.has("d"):
				var k := tur + "." + str(s.get("id", ""))
				t[k] = float(t.get(k, 0.0)) + float(s["d"])
	var adlar: Dictionary = _onizleme.get_meta("adlar", {})
	var alan := {}
	for pid: String in yeni:
		if str(yeni[pid]) != str(_onizleme.sahip.get(pid, "OS")):
			var kod := str(yeni[pid])
			if not alan.has(kod):
				alan[kod] = []
			(alan[kod] as Array).append(str(adlar.get(pid, pid)).get_slice(" (", 0))
	var sat := PackedStringArray()
	for kod: String in alan:
		sat.append("[color=#%s]■[/color] %s: [b]%s[/b]" % [Tema.devlet_rengi(kod).to_html(false), "Bizde kalan" if kod == "OS" else Tema.devlet_adi(kod), ", ".join(PackedStringArray(alan[kod] as Array))])
	var say := PackedStringArray()
	for k: String in t:
		var id2 := k.get_slice(".", 1)
		var gizli: bool = k.begins_with("kaynak.") and not KAYNAK_AD.has(id2)
		if absf(float(t[k])) < 0.5 or gizli:
			continue
		var ad := str(KAYNAK_AD[id2]) if k.begins_with("kaynak.") else Tema.devlet_adi(id2) + " ile ilişki"
		say.append("%s [color=#%s][b]%+d[/b][/color]" % [ad, Tema.fark_rengi(float(t[k]), id2 == "borc").to_html(false), int(t[k])])
	if not say.is_empty():
		sat.append(" · ".join(say))
	_bedel.text = "\n".join(sat) if not sat.is_empty() else "Hiçbir il el değiştirmez."


func _madde(no: int, m: Dictionary, d: String) -> Control:
	var p := PanelContainer.new()
	var renk: Color = Tema.YESIL if d == "ret" else (Tema.PIRINC_KOYU if d == "yumusak" else Color(Tema.KIRMIZI, 0.75))
	var st := Tema.duz(Color(1, 0.98, 0.9, 0.35), renk, 2, 10)
	st.set_border_width_all(0)
	st.border_width_left = 5
	p.add_theme_stylebox_override("panel", st)
	p.mouse_entered.connect(func() -> void: _onizleme.vurgu = _illeri(m))
	p.mouse_exited.connect(func() -> void: _onizleme.vurgu = [])
	var v := Tema.dikey(5)
	v.mouse_filter = Control.MOUSE_FILTER_PASS
	p.add_child(v)
	var u := Tema.yatay(10)
	u.mouse_filter = Control.MOUSE_FILTER_PASS
	var ad := str(m.get("ad", ""))
	if d == "yumusak" and str(m.get("yumusak_ad", "")) != "":
		ad = str(m["yumusak_ad"])
	u.add_child(Tema.etiket("Madde %d.  %s" % [no, ad], 20, Tema.MUREKKEP if d != "ret" else Tema.MUREKKEP_SOLUK, "kalin", true))
	var isr := float(m.get("israr", 0))
	var il := Tema.etiket("ısrar: " + ("çok sert" if isr >= 30 else ("sert" if isr >= 18 else "gevşek")), 15, Tema.KIRMIZI if isr >= 30 else Tema.MUREKKEP_SOLUK, "italik")
	il.tooltip_text = "Karşı tarafın bu maddedeki ısrarı: %d" % int(isr)
	il.mouse_filter = Control.MOUSE_FILTER_PASS
	u.add_child(il)
	v.add_child(u)
	if d == "ret":
		v.add_child(Tema.etiket("Çizildi: bu madde metinden çıktı.", 16, Tema.YESIL.darkened(0.15), "italik", true))
	elif str(m.get("metin", "")) != "":
		v.add_child(Tema.zengin(str(m["metin"]), 17, Tema.MUREKKEP_SOLUK))
	var h := Tema.yatay(8)
	h.mouse_filter = Control.MOUSE_FILTER_PASS
	var mid := str(m.get("id", ""))
	h.add_child(_karar_dugmesi("Kabul", mid, "kabul", d in ["kabul", "bekliyor"], 0, d))
	if m.get("bedel_yumusat") != null and float(m.get("bedel_yumusat", 0)) >= 0 and (str(m.get("yumusak_ad", "")) != "" or float(m.get("bedel_yumusat", 0)) > 0):
		var y := _karar_dugmesi("Yumuşat", mid, "yumusat", d == "yumusak", int(m.get("bedel_yumusat", 0)), d)
		y.tooltip_text = "Yerine: %s" % str(m.get("yumusak_ad", "daha hafif bir metin"))
		h.add_child(y)
	h.add_child(_karar_dugmesi("Reddet", mid, "reddet", d == "ret", int(m.get("bedel_ret", m.get("bedel_reddet", 0))), d))
	v.add_child(h)
	return p


func _karar_dugmesi(ad: String, mid: String, karar: String, secili: bool, bedel: int, durum: String) -> Button:
	var b := Tema.dugme(("● " if secili else "") + ad + ("  −%d koz" % bedel if bedel > 0 else ""), "muhur" if secili else "kagit", 16)
	var iade := 0
	for v: Variant in _m.get("maddeler", []):
		if str((v as Dictionary).get("id", "")) == mid:
			iade = int((v as Dictionary).get("bedel_yumusat", 0)) if durum == "yumusak" else (int((v as Dictionary).get("bedel_ret", 0)) if durum == "ret" else 0)
	if not secili and bedel > _kalan() + iade:
		b.modulate.a = 0.55
		b.tooltip_text = "Koz yetmiyor: %d gerekir, %d var." % [bedel, _kalan() + iade]
	b.pressed.connect(_karar.bind(mid, karar))
	return b


func _karar(mid: String, karar: String) -> void:
	if _bitti:
		return
	var eski := _kalan()
	_not.add_theme_color_override("font_color", Tema.KIRMIZI_ACIK)
	var oldu: bool = bool(oyun.baris.karar(mid, karar))
	_m = _masa()
	if not oldu:
		_not.text = "Kozunuz buna yetmiyor. Başka bir maddeden vazgeçin."
		Tema.titre(_koz_sayi)
		Ses.cal(self, "ret")
		return
	var acik := _kalan()
	_not.text = "" if acik >= 0 else "%d koz eksik. Bir maddeden vazgeçin; bu haliyle imzalamazlar." % -acik
	_koz_sayi.add_theme_color_override("font_color", Tema.PIRINC_ACIK if acik >= 0 else Tema.KIRMIZI_ACIK)
	if acik < 0:
		Tema.titre(_not)
	Ses.cal(self, "kalem")
	Tema.say(_koz_sayi, eski, _kalan())
	Tema.cubuk_ayarla(_koz_cubuk, _kalan())
	_maddeleri_ciz.call_deferred()


# ------------------------------------------------------------------ önerilen dağılım
## Karardan sonra bu maddenin illerinden kaçı bizde kalır.
func _bizde(m: Dictionary, alan: String) -> int:
	var son := {}
	for i: Variant in _illeri(m):
		son[str(i)] = str(_onizleme.sahip.get(str(i), "OS"))
	for e: Variant in _etkiler(str(m.get("id", "")), alan):
		if str((e as Dictionary).get("t", "")) == "il":
			son[str((e as Dictionary).get("id", ""))] = str((e as Dictionary).get("v", ""))
	return son.values().count("OS")


## Kararın kaynak ve güven toplamı; toprağı olmayan maddede reddin kârlı olup olmadığını söyler.
func _deger(mid: String, alan: String) -> float:
	var t := 0.0
	for e: Variant in _etkiler(mid, alan):
		var s: Dictionary = e
		if s.get("d") is float or s.get("d") is int:
			if str(s.get("t", "")) == "guven":
				t += float(s["d"])
			elif str(s.get("t", "")) == "kaynak":
				t += -float(s["d"]) if str(s.get("id", "")) == "borc" else float(s["d"])
	return t


## Kozu ısrar/koz oranına göre dağıtır: önce il kurtaran maddeler, artanı reddi kârlı ötekiler.
func _oner() -> void:
	if _bitti:
		return
	var eski := _kalan()
	var israr := {}
	var b: Variant = ((oyun.veri as Dictionary).get("barislar", {}) as Dictionary).get(id, {})
	if b is Dictionary:
		for h: Variant in (b as Dictionary).get("maddeler", []):
			if h is Dictionary and ((h as Dictionary).get("israr") is float or (h as Dictionary).get("israr") is int):
				israr[str((h as Dictionary).get("id", ""))] = float((h as Dictionary)["israr"])
	var adaylar: Array = []
	for v: Variant in _m.get("maddeler", []):
		var m: Dictionary = v
		var mid := str(m.get("id", ""))
		oyun.baris.karar(mid, "kabul")
		var kabul := _bizde(m, "etki")
		var ret_il := _bizde(m, "ret_etki") - kabul
		var yum_il := _bizde(m, "yumusak_etki") - kabul
		if ret_il <= 0 and _deger(mid, "ret_etki") <= _deger(mid, "etki"):
			continue
		var bedel := int(m.get("bedel_ret", 0))
		var oran := float(israr.get(mid, bedel)) / maxf(1.0, float(bedel)) * (1.0 + maxi(ret_il, 0))
		var sira := 2 if ret_il > 0 else (1 if not (m.get("iller", []) as Array).is_empty() else 0)
		adaylar.append({"id": mid, "sira": sira, "il": ret_il, "yum_il": yum_il, "oran": oran, "ret": bedel, "yum": int(m.get("bedel_yumusat", -1))})
	adaylar.sort_custom(func(x: Dictionary, y: Dictionary) -> bool:
		if int(x["sira"]) != int(y["sira"]):
			return int(x["sira"]) > int(y["sira"])
		return float(x["oran"]) > float(y["oran"]))
	var kalan := int(_m.get("koz", 0))
	for a: Dictionary in adaylar:
		if int(a["ret"]) <= kalan and oyun.baris.karar(str(a["id"]), "reddet"):
			kalan -= int(a["ret"])
		elif int(a["yum"]) >= 0 and int(a["yum"]) <= kalan and (int(a["il"]) <= 0 or int(a["yum_il"]) > 0) and oyun.baris.karar(str(a["id"]), "yumusat"):
			kalan -= int(a["yum"])
	_m = _masa()
	_not.add_theme_color_override("font_color", Tema.PIRINC_ACIK)
	_not.text = "Öneri yazıldı. İstediğiniz maddeyi değiştirebilirsiniz."
	_koz_sayi.add_theme_color_override("font_color", Tema.PIRINC_ACIK)
	Ses.cal(self, "kalem")
	Tema.say(_koz_sayi, eski, _kalan())
	Tema.cubuk_ayarla(_koz_cubuk, _kalan())
	_maddeleri_ciz.call_deferred()


# ------------------------------------------------------------------ imza ve kalkış
func _imzala() -> void:
	if _bitti:
		return
	_bitti = true
	_imza.disabled = true
	var ad := str(_m.get("ad", "Barış"))
	var r: Variant = oyun.baris.imzala()
	var s: Dictionary = r if r is Dictionary else {}
	if s.has("ok") and not bool(s["ok"]):
		_bitti = false
		_imza.disabled = false
		_not.text = str(s.get("neden", "İmza atılamadı."))
		return
	Ses.cal(self, "muhur")
	var mh := Tema.muhur("☪", 190)
	add_child(mh)
	mh.position = _imza.global_position - global_position + Vector2(10, -150)
	Tema.muhur_bas(mh)
	var tw := create_tween()
	tw.tween_interval(1.1)
	tw.tween_callback(_sonuc.bind(ad + " imzalandı", s))


func _kalk_sor() -> void:
	if _bitti:
		return
	var v := _pencere(620)
	v.add_child(Tema.baslik("Masadan kalkıyor musunuz?", 27, Tema.MUREKKEP))
	v.add_child(Tema.zengin("Kalemi bırakıp çıkarsanız bu maddelerin hiçbiri imzalanmaz. Ama ordu yeniden yürür ya da büyük devletler kendi metinlerini getirir. Bir sonraki masa daha ağır olabilir.", 19))
	var h := Tema.yatay(10)
	var a := Tema.dugme("Otur, konuş", "kagit", 18)
	a.pressed.connect(_pencere_kapat.bind(v))
	h.add_child(a)
	h.add_child(Tema.esnek())
	var b := Tema.dugme("Kalk ve çık", "muhur", 18)
	b.pressed.connect(func() -> void:
		_bitti = true
		_pencere_kapat(v)
		var r: Variant = oyun.baris.kalk()
		_sonuc("Masa devrildi", r if r is Dictionary else {}))
	h.add_child(b)
	v.add_child(h)


func _sonuc(bas: String, s: Dictionary) -> void:
	var v := _pencere(720)
	v.add_child(Tema.baslik(bas, 29, Tema.MUREKKEP, true))
	var metin := ""
	for k: String in ["metin", "sonuc", "ad"]:
		if metin == "" and s.get(k) is String:
			metin = str(s[k])
	if metin != "":
		v.add_child(Tema.zengin(metin, 20))
	var dok := Tema.dikey(4)
	var liste: Array = s.get("maddeler") if s.get("maddeler") is Array else _m.get("maddeler", [])
	for m: Variant in liste:
		var d := _durum(m)
		var ad := str((m as Dictionary).get("ad", ""))
		if d == "yumusak" and str((m as Dictionary).get("yumusak_ad", "")) != "":
			ad = str((m as Dictionary)["yumusak_ad"])
		dok.add_child(Tema.etiket(("✕ geri çevrildi: " if d == "ret" else ("◐ yumuşatıldı: " if d == "yumusak" else "● kabul edildi: ")) + ad, 17, Tema.YESIL.darkened(0.15) if d == "ret" else (Tema.MUREKKEP if d == "yumusak" else Tema.KIRMIZI), "govde", true))
	v.add_child(dok)
	var b := Tema.dugme("Devam ▸", "muhur", 21)
	b.pressed.connect(_kapat)
	v.add_child(b)
	b.grab_focus()


func _pencere(gen: float) -> VBoxContainer:
	var p := ColorRect.new()
	p.color = Tema.PERDE
	p.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(p)
	var o := CenterContainer.new()
	o.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	p.add_child(o)
	var b := Tema.belge("mektup", 36)
	b.custom_minimum_size.x = gen
	o.add_child(b)
	var v := Tema.dikey(12)
	b.add_child(v)
	v.set_meta("perde", p)
	Tema.belir(p, 0.22)
	return v


func _pencere_kapat(v: Node) -> void:
	Tema.kaybol(v.get_meta("perde"), 0.18, true)


func _ipucu(i: int) -> void:
	var cf := ConfigFile.new()
	cf.load(AYAR)
	cf.set_value("ipucu", "baris", true)
	cf.save(AYAR)
	if i >= IPUCU.size():
		return
	var v := _pencere(620)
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
