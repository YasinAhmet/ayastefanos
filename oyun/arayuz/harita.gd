extends Control
## Harita: masanın üstüne serili atlas. İller tutanın renginde; sahibi başkaysa taramalı (işgal), asayiş düştükçe
## çarpı dokusu koyulaşır; demiryolları yılına göre belirir; harpte cephe hattı ve ordu taşları görünür.
##
##   var h := preload("res://oyun/arayuz/harita.gd").new()
##   h.kur(oyun)                      # Oyun nesnesi (null olabilir); `degisti` ve `harp_turu` sinyallerine bağlanır
##   h.guncelle()                     # durumu yeniden okur; el değiştiren ilin rengi komşudan içeri akar
##   h.odaklan("kars", 0.8, 2.2)      # il id · yerler id · cephe id · Vector2(boylam, enlem); süre, yakınlık (1 = genel)
##   h.genel_gorunum()                # imparatorluğun tamamı
##   h.cepheyi_goster("kafkas", 0.6)  # cephenin bütün durakları kareye sığar (harp masasının küçük haritası)
##   h.sarsinti(10.0)                 # top sesi, bozgun
##   h.bosluklar(sol, ust, sag, alt)  # üstünü kapatan panellerin payı; kamera kalan alana ortalar
##   h.vurgula({"kars": Tema.KIRMIZI}) / h.vurguyu_kaldir()
##   h.onizle({"kars": "RU"}) / h.onizleme_kapat()          # barış masası: devredilecek iller
##   h.isaret_ekle(dugum, Vector2(28.9, 41.0), kayma, en_az_yakinlik) / h.isaretleri_temizle()

const Tema := preload("res://oyun/arayuz/tema.gd")
const YOL := "res://oyun/veri/harita.json"
const PX := 20.0                      ## derece başına dünya pikseli
const DOKU_OLCEK := 1.0 / 210.0       ## kâğıt/kabartma dokusunun dünya ölçeği
const AKIS_SURE := 1.8

signal il_secildi(id: String)         ## boş yere tıklanınca ""
signal il_ustunde(id: String)
signal cephe_secildi(id: String)
signal ordu_secildi(id: String)

var oyun = null
var iller: Dictionary = {}            ## id -> {cokgen, ucgen, serit, etiket, ll, alan, komsu, kutu}
var secili := ""
var ustunde := ""
var etiketler_acik := true
var etkilesim := true

var _komsuz: Array = []
var _sinir := Rect2()
var _k := 1.0
var _boy0 := 0.0
var _en1 := 0.0
var _zoom := 1.0
var _genel_zoom := 1.0
var _ofs := Vector2.ZERO
var _pay := [0.0, 0.0, 0.0, 0.0]      # sol üst sağ alt
var _tutan: Dictionary = {}
var _sahip: Dictionary = {}
var _asayis: Dictionary = {}
var _akis: Dictionary = {}            # il -> {eski, t, m, r}
var _vurgu: Dictionary = {}
var _onizle: Dictionary = {}
var _isaretler: Array = []
var _cepheler: Dictionary = {}        # id -> {veri, x (yumuşak hat konumu), hedef}
var _taslar: Array = []               # [{kutu, tur, id}]
var _surukle := false
var _tasindi := 0.0
var _oynadi := false                  # oyuncu kamerayı eline aldı
var _kamera: Tween
var _sars := 0.0
var _saat := 0.0
var _cizgi_zoom := 0.0
var _y := 1873
var _buyut := 1.0                     # küçük pencerede yazılar okunur kalsın

var _kara: Node2D
var _hatlar: Node2D
var _ust: Control
var _isaret_kat: Control

## Cephe duraklarının yerleri (boylam, enlem), Harpler.json'daki sırayla.
const DURAK := {
	"tuna": [[28.6, 41.05], [26.55, 41.67], [24.9, 42.1], [25.3, 42.77], [24.6, 43.4], [25.9, 43.95], [26.1, 44.45]],
	"kafkas93": [[39.8, 39.95], [41.3, 39.9], [43.1, 40.6], [43.6, 41.0], [43.85, 41.4], [44.8, 41.7]],
	"teselya": [[22.3, 40.35], [22.2, 39.9], [22.42, 39.64], [22.5, 39.3], [22.3, 39.1], [22.43, 38.9]],
	"trablus": [[15.0, 28.2], [14.6, 30.2], [14.0, 31.8], [13.6, 32.6], [13.2, 33.2]],
	"trakya": [[28.45, 41.15], [27.7, 41.1], [27.35, 41.45], [26.8, 41.72], [26.3, 41.95], [24.75, 42.15], [23.4, 42.65]],
	"makedonya": [[20.2, 41.2], [21.2, 40.95], [22.6, 41.0], [21.5, 42.0], [21.1, 42.7], [21.9, 43.3]],
	"arnavutluk": [[19.7, 40.5], [20.0, 40.0], [20.6, 39.55], [20.8, 39.0], [21.3, 38.6]],
	"kafkas": [[37.0, 39.7], [39.5, 39.8], [41.3, 39.85], [42.1, 39.98], [43.0, 40.5], [42.9, 41.2], [44.8, 41.7]],
	"canakkale": [[27.7, 40.6], [26.75, 40.42], [26.4, 40.2], [26.22, 40.08], [26.05, 39.92], [25.5, 39.7]],
	"irak": [[43.1, 36.2], [43.9, 34.2], [44.5, 33.2], [45.8, 32.5], [47.3, 31.3], [48.0, 30.4], [48.7, 31.2]],
	"filistin": [[36.6, 36.3], [36.4, 33.9], [35.3, 32.2], [34.55, 31.4], [33.8, 31.1], [32.5, 30.5], [31.5, 30.1]],
	"hicaz": [[36.2, 29.4], [37.9, 26.8], [39.6, 24.5], [39.1, 23.2], [39.8, 21.4]],
	"trakya15": [[28.45, 41.15], [27.7, 41.1], [26.55, 41.67], [26.2, 41.2], [25.4, 41.2], [24.75, 42.15], [23.4, 42.65]],
	"selanik16": [[22.95, 40.65], [22.9, 41.0], [22.0, 41.2], [21.5, 42.0], [21.9, 43.3]],
}

## Deniz adları: [ad, boylam, enlem, boy çarpanı]
const DENIZLER := [["KARADENİZ", 34.6, 43.35, 1.0], ["AKDENİZ", 27.2, 33.7, 1.0], ["HAZAR", 50.75, 42.0, 0.6], ["ADALAR DENİZİ", 24.75, 38.75, 0.42],
	["ADRİYATİK", 16.6, 42.6, 0.5], ["BAHR-İ AHMER", 37.6, 21.6, 0.62], ["BASRA KÖRFEZİ", 50.4, 27.9, 0.55]]
## Şehirler: [ad, boylam, enlem, görünme eşiği (genel görünümün katı)]
const SEHIRLER := [["İstanbul", 28.97, 41.01, 0.0], ["Selanik", 22.94, 40.64, 0.0], ["İzmir", 27.14, 38.42, 0.0], ["Şam", 36.29, 33.51, 0.0], ["Kahire", 31.24, 30.04, 0.0],
	["Bağdat", 44.36, 33.31, 1.3], ["Edirne", 26.56, 41.68, 1.3], ["Kudüs", 35.22, 31.78, 0.0], ["Kars", 43.09, 40.6, 1.3], ["Erzurum", 41.27, 39.9, 1.3], ["Plevne", 24.62, 43.42, 1.3],
	["Sofya", 23.32, 42.7, 1.3], ["Filibe", 24.75, 42.15, 1.6], ["Trabzon", 39.72, 41.0, 1.3], ["Atina", 23.73, 37.98, 1.3], ["Belgrad", 20.46, 44.82, 1.3], ["Bükreş", 26.1, 44.43, 1.3],
	["Halep", 37.16, 36.2, 1.3], ["Beyrut", 35.5, 33.9, 1.6], ["Musul", 43.13, 36.34, 1.6], ["Basra", 47.8, 30.5, 1.3], ["Medine", 39.6, 24.47, 0.0], ["Mekke", 39.83, 21.42, 0.0], ["Trablus", 13.19, 32.89, 0.0],
	["Van", 43.38, 38.5, 1.6], ["Batum", 41.64, 41.64, 1.6], ["Üsküp", 21.43, 42.0, 1.6], ["Manastır", 21.33, 41.03, 1.6], ["Yanya", 20.85, 39.66, 1.6], ["Ankara", 32.85, 39.93, 1.3],
	["Konya", 32.5, 37.87, 1.6], ["Bursa", 29.06, 40.18, 1.3], ["Tiflis", 44.8, 41.7, 1.3], ["Sarıkamış", 42.59, 40.33, 2.2], ["Çanakkale", 26.4, 40.15, 1.6]]

## Demiryolları: [açılış yılı, olgu ("" = koşulsuz), noktalar]. Harita süsüdür; kural okumaz.
const DEMIRYOLU := [
	[1866, "", [[27.9, 43.2], [26.6, 43.55], [25.95, 43.85]]],
	[1866, "", [[27.14, 38.42], [27.4, 37.95], [27.85, 37.85]]],
	[1866, "", [[27.14, 38.42], [27.7, 38.5], [28.5, 38.35]]],
	[1866, "", [[29.9, 31.2], [30.9, 30.75], [31.25, 30.05]]],
	[1873, "", [[28.97, 41.01], [27.8, 41.2], [26.55, 41.67], [25.5, 42.05], [24.75, 42.15], [24.0, 42.2]]],
	[1873, "", [[26.4, 41.55], [26.1, 41.0], [25.87, 40.85]]],
	[1873, "", [[29.02, 41.0], [29.9, 40.77]]],
	[1874, "", [[22.94, 40.64], [22.5, 41.15], [21.43, 42.0], [21.1, 42.6], [20.87, 42.88]]],
	[1888, "", [[24.0, 42.2], [23.32, 42.7], [22.6, 43.15], [21.9, 43.32], [20.9, 44.3], [20.46, 44.82]]],
	[1888, "", [[21.43, 42.0], [21.9, 42.55], [21.9, 43.32]]],
	[1886, "", [[34.63, 36.8], [35.32, 37.0]]],
	[1892, "", [[29.9, 40.77], [30.0, 40.15], [30.52, 39.78], [32.85, 39.93]]],
	[1892, "", [[34.76, 32.05], [35.2, 31.78]]],
	[1894, "", [[22.94, 40.64], [22.0, 40.8], [21.33, 41.03]]],
	[1895, "", [[35.5, 33.9], [36.3, 33.5]]],
	[1896, "", [[30.52, 39.78], [30.55, 38.75], [32.5, 37.87]]],
	[1896, "", [[22.94, 40.64], [23.55, 41.1], [24.9, 41.12], [25.87, 40.85]]],
	[1897, "", [[28.5, 38.35], [29.4, 38.65], [30.55, 38.75]]],
	[1904, "demiryolu:alman,ortak,ingiliz", [[32.5, 37.87], [34.0, 37.5]]],
	[1906, "", [[36.0, 33.85], [36.7, 34.75], [37.15, 36.2]]],
	[1913, "demiryolu:alman,ortak,ingiliz", [[34.6, 37.2], [35.32, 37.0], [36.3, 37.1], [37.15, 36.2], [38.0, 36.8], [40.05, 36.85]]],
	[1914, "demiryolu:alman,ortak,ingiliz", [[44.4, 33.33], [43.87, 34.2]]],
	[1918, "demiryolu:alman,ortak,ingiliz", [[34.0, 37.5], [34.6, 37.2]]],
	[1908, "demiryolu:anadolu", [[32.85, 39.93], [35.0, 39.8], [37.0, 39.75]]],
	[1914, "demiryolu:anadolu", [[37.0, 39.75], [39.5, 39.75], [41.27, 39.9]]],
	[1904, "hicaz_hatti:iane,yarim", [[36.3, 33.5], [36.1, 32.6], [35.95, 31.9], [35.75, 30.2]]],
	[1908, "hicaz_hatti:iane", [[35.75, 30.2], [36.6, 28.4], [37.95, 26.8], [39.6, 24.5]]],
]


# ---------------------------------------------------------------- kuruluş
func _init() -> void:
	_kara = Node2D.new()
	_hatlar = Node2D.new()
	_ust = Control.new()
	_isaret_kat = Control.new()


func _ready() -> void:
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	if iller.is_empty():
		_yukle()
	_kara.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
	add_child(_kara)
	add_child(_hatlar)
	for c: Control in [_ust, _isaret_kat]:
		c.set_anchors_preset(Control.PRESET_FULL_RECT)
		c.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(c)
	_kara.draw.connect(_kara_ciz)
	_hatlar.draw.connect(_hat_ciz)
	_ust.draw.connect(_ust_ciz)
	resized.connect(_boyut)
	mouse_exited.connect(func() -> void: _ustune(""))
	_boyut.call_deferred()


func kur(o, _harita: Control = null) -> void:
	oyun = o
	if iller.is_empty():
		_yukle()
	if oyun != null:
		if oyun.has_signal("degisti") and not oyun.is_connected("degisti", guncelle):
			oyun.connect("degisti", guncelle)
		if oyun.has_signal("harp_turu") and not oyun.is_connected("harp_turu", _harp_turu):
			oyun.connect("harp_turu", _harp_turu)
	guncelle(true)


func _harp_turu(_id: String) -> void:
	guncelle()


func _boyut() -> void:
	if size.x < 10.0:
		return
	if not _oynadi:
		_hedefe(_genel_hedef(), 0.0)
	_sinirla()
	_kamera_uygula()


func _yukle() -> void:
	var f := FileAccess.open(YOL, FileAccess.READ)
	if f == null:
		push_error("Harita verisi yok: " + YOL)
		return
	var d: Dictionary = JSON.parse_string(f.get_as_text())
	var b: Array = d["bounds"]
	_boy0 = float(b[0])
	_en1 = float(b[3])
	_k = cos(deg_to_rad(float(d.get("ref_lat", 38.0))))
	_sinir = Rect2(Vector2.ZERO, dunya(Vector2(float(b[2]), float(b[1]))))
	var ps: Dictionary = d["provinces"]
	for id: String in ps:
		var src: Dictionary = ps[id]
		var cok: Array[PackedVector2Array] = []
		var uc: Array[PackedInt32Array] = []
		var ser: Array = []
		var kutu := Rect2()
		for pl: Array in src["polys"]:
			var pts := _noktalar(pl)
			var t := Geometry2D.triangulate_polygon(pts)
			if t.is_empty():
				continue
			cok.append(pts)
			uc.append(t)
			ser.append(_serit(pts))
			var r := Rect2(pts[0], Vector2.ZERO)
			for q in pts:
				r = r.expand(q)
			kutu = r if kutu.size == Vector2.ZERO else kutu.merge(r)
		var lp: Array = src["label"]
		var ll := Vector2(float(lp[0]), float(lp[1]))
		iller[id] = {"cokgen": cok, "ucgen": uc, "serit": ser, "etiket": dunya(ll), "ll": ll, "kutu": kutu,
			"alan": float(src.get("area", 1.0)), "komsu": src.get("neighbors", [])}
	for pl: Array in d.get("neutral", []):
		var pts := _noktalar(pl)
		var t := Geometry2D.triangulate_polygon(pts)
		if not t.is_empty():
			_komsuz.append({"p": pts, "t": t})


func _noktalar(pl: Array) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for p: Array in pl:
		pts.append(dunya(Vector2(float(p[0]), float(p[1]))))
	return pts


## Kenardan içeri solan şerit: dış nokta koyu, iç nokta saydam. Kabartma hissini bu verir.
func _serit(pts: PackedVector2Array) -> Dictionary:
	var n := pts.size()
	var a := 0.0
	for i in n:
		a += pts[i].cross(pts[(i + 1) % n])
	var yon := 1.0 if a > 0.0 else -1.0
	var en := clampf(sqrt(absf(a) * 0.5) * 0.16, 0.25, 5.0)
	var v := PackedVector2Array()
	var isik := PackedFloat32Array()
	for i in n:
		var d1 := (pts[i] - pts[(i + n - 1) % n]).normalized()
		var d2 := (pts[(i + 1) % n] - pts[i]).normalized()
		var nn := (Vector2(-d1.y, d1.x) + Vector2(-d2.y, d2.x)) * yon
		nn = nn.normalized() if nn.length() > 0.01 else Vector2.ZERO
		v.append(pts[i])
		v.append(pts[i] + nn * en)
		# ışık kuzeybatıdan: içe bakan normal güneydoğuysa kenar aydınlık, kuzeybatıysa koyu
		isik.append(nn.dot(Vector2(0.6, 0.8)))
	var idx := PackedInt32Array()
	for i in n:
		var j := (i + 1) % n
		idx.append_array([i * 2, j * 2, i * 2 + 1, j * 2, j * 2 + 1, i * 2 + 1])
	return {"v": v, "i": idx, "l": isik}


# ---------------------------------------------------------------- dönüşümler
func dunya(ll: Vector2) -> Vector2:
	return Vector2((ll.x - _boy0) * _k, _en1 - ll.y) * PX


func ekran(ll: Vector2) -> Vector2:
	return _ofs + dunya(ll) * _zoom


func _ekrandan(p: Vector2) -> Vector2:
	return (p - _ofs) / _zoom


## İl id, yer id, cephe id ya da Vector2 → boylam/enlem; bulunamazsa Vector2.INF.
func konum(yer: Variant) -> Vector2:
	if yer is Vector2:
		return yer
	if yer is Array and (yer as Array).size() >= 2:
		return Vector2(float(yer[0]), float(yer[1]))
	var id := str(yer)
	if oyun != null and oyun.get("veri") is Dictionary:
		var ys: Variant = (oyun.veri as Dictionary).get("yerler", {})
		if ys is Dictionary and (ys as Dictionary).has(id):
			var ll: Variant = ys[id].get("lonlat")
			if ll is Array and (ll as Array).size() >= 2:
				return Vector2(float(ll[0]), float(ll[1]))
	if iller.has(id):
		return iller[id]["ll"]
	var c := id.split("@")[0]
	if DURAK.has(c):
		var ds: Array = DURAK[c]
		var o: Array = ds[int(ds.size() / 2.0)]
		return Vector2(float(o[0]), float(o[1]))
	return Vector2.INF


func il_adi(id: String) -> String:
	if oyun != null and oyun.get("veri") is Dictionary:
		for i: Variant in (oyun.veri as Dictionary).get("iller", []):
			if i is Dictionary and i.get("id") == id:
				return str(i.get("ad", id))
	return id.capitalize()


func tutan(id: String) -> String:
	return str(_tutan.get(id, ""))


func _il_bul(w: Vector2) -> String:
	for id: String in iller:
		var p: Dictionary = iller[id]
		if not (p["kutu"] as Rect2).has_point(w):
			continue
		for pl: PackedVector2Array in p["cokgen"]:
			if Geometry2D.is_point_in_polygon(w, pl):
				return id
	return ""


# ---------------------------------------------------------------- durum
func _oku(yol: String, yoksa: Variant) -> Variant:
	if oyun == null or oyun.get("durum") == null:
		return yoksa
	var v: Variant = oyun.durum.deger(yol)
	return yoksa if v == null else v


## Durumu yeniden okur. ani = true ise renkler akmadan değişir (yeni oyun, kayıt açma).
func guncelle(ani := false) -> void:
	if iller.is_empty():
		return
	_y = int(_oku("yil", _y))
	var bas: Dictionary = {}
	if oyun != null and oyun.get("veri") is Dictionary:
		for i: Variant in (oyun.veri as Dictionary).get("iller", []):
			if i is Dictionary:
				bas[str(i.get("id"))] = i
	var ilk := _tutan.is_empty()
	for id: String in iller:
		var b: Dictionary = bas.get(id, {})
		var t := str(_oku("tutan." + id, b.get("tutan", "")))
		var eski := str(_tutan.get(id, t))
		_sahip[id] = str(_oku("sahip." + id, b.get("sahip", t)))
		_asayis[id] = float(_oku("asayis." + id, b.get("asayis", 60)))
		_tutan[id] = t
		if t != eski and not ani and not ilk:
			_akit(id, eski, t)
	if ani:
		_akis.clear()
	_cephe_oku(ani or ilk)
	_kara.queue_redraw()
	_hatlar.queue_redraw()
	_ust.queue_redraw()


func yenile() -> void:
	guncelle()


func genel() -> void:
	genel_gorunum()


func _akit(id: String, eski: String, yeni: String) -> void:
	var p: Dictionary = iller[id]
	var m: Vector2 = p["etiket"]
	# renk, yeni sahibinin en yakın komşu ilinden içeri girer
	var en_yakin := INF
	for k: Variant in p["komsu"]:
		if iller.has(k) and str(_tutan.get(k, "")) == yeni:
			var q: Vector2 = iller[k]["etiket"]
			for pl: PackedVector2Array in p["cokgen"]:
				for v in pl:
					if v.distance_squared_to(q) < en_yakin:
						en_yakin = v.distance_squared_to(q)
						m = v
	var r := 1.0
	for pl: PackedVector2Array in p["cokgen"]:
		for v in pl:
			r = maxf(r, v.distance_to(m))
	_akis[id] = {"eski": eski, "t": 0.0, "m": m, "r": r * 1.12}


## {il: Color} — çerçeve ve hafif boya.
func vurgula(renkler: Dictionary) -> void:
	_vurgu = renkler.duplicate()
	_kara.queue_redraw()
	_hatlar.queue_redraw()


func vurguyu_kaldir() -> void:
	vurgula({})


## {il: devlet kodu} — imzalanırsa kime gideceğini taramayla gösterir.
func onizle(devir: Dictionary) -> void:
	_onizle = devir.duplicate()
	_kara.queue_redraw()
	_hatlar.queue_redraw()


func onizleme_kapat() -> void:
	onizle({})


func sec_il(id: String) -> void:
	secili = id
	_hatlar.queue_redraw()


# ---------------------------------------------------------------- cepheler
func _cephe_oku(ani: bool) -> void:
	var yeni: Dictionary = {}
	var h: Variant = oyun.get("harp") if oyun != null else null
	if h != null and (h as Object).has_method("suren") and (h as Object).has_method("bilgi"):
		# suren() yalnız sırası gelen harbi verir; harita turlar arasında da cepheyi göstermeli
		var hler: Array = h.suren()
		if oyun.get("veri") is Dictionary:
			for k: Variant in (oyun.veri as Dictionary).get("harpler", {}):
				if not hler.has(k) and str(_oku("harp." + str(k), "yok")) == "suruyor":
					hler.append(k)
		for hid: Variant in hler:
			var bi: Variant = h.bilgi(hid)
			if not (bi is Dictionary):
				continue
			for cid: Variant in (bi as Dictionary).get("cepheler", []):
				var c: Variant = h.cephe(cid)
				if not (c is Dictionary) or (c as Dictionary).is_empty() or (c as Dictionary).get("bitti", false):
					continue
				var hedef := _hat_konumu(c)
				var once: Dictionary = _cepheler.get(str(cid), {})
				yeni[str(cid)] = {"veri": c, "hedef": hedef, "x": hedef if (ani or once.is_empty()) else float(once["x"])}
	_cepheler = yeni


## Hattın duraklar üzerindeki yeri: 2.5 = 2. ve 3. durak arası; baskı bizden yanaysa ileri kayar.
func _hat_konumu(c: Dictionary) -> float:
	var ds: Array = c.get("duraklar", [])
	var x := float(c.get("hat", 0))
	for i in ds.size():
		if ds[i] is Dictionary and (ds[i] as Dictionary).has("bizde"):
			if not bool(ds[i]["bizde"]):
				x = float(i) - 1.0
				break
			x = float(i)
	return clampf(x + 0.5 + clampf(float(c.get("baski", 0)), -100.0, 100.0) * 0.0035, 0.0, maxf(0.0, ds.size() - 1.0))


func _duraklar(cid: String, c: Dictionary) -> PackedVector2Array:
	var out := PackedVector2Array()
	var kisa := cid.split("@")[0]
	var ds: Array = c.get("duraklar", [])
	var ll: Array = DURAK.get(kisa, [])
	var orta := Vector2.INF
	if c.get("konum") is Array and (c["konum"] as Array).size() >= 2:
		orta = Vector2(float(c["konum"][0]), float(c["konum"][1]))
	for i in ds.size():
		if i < ll.size():
			out.append(ekran(Vector2(float(ll[i][0]), float(ll[i][1]))))
		else:
			var q := orta
			if ds[i] is Dictionary:
				for il: Variant in (ds[i] as Dictionary).get("iller", []):
					if iller.has(il):
						q = iller[il]["ll"]
			if q == Vector2.INF:
				q = Vector2(30, 40)
			out.append(ekran(q) + Vector2(i * 6.0, 0))
	return out


# ---------------------------------------------------------------- kamera
func bosluklar(sol := 0.0, ust := 0.0, sag := 0.0, alt := 0.0) -> void:
	_pay = [sol, ust, sag, alt]
	if not _oynadi:
		genel_gorunum(0.5)


func _alan() -> Rect2:
	return Rect2(_pay[0], _pay[1], maxf(size.x - _pay[0] - _pay[2], 120.0), maxf(size.y - _pay[1] - _pay[3], 120.0))


func _en_az_zoom() -> float:
	return maxf(size.x / _sinir.size.x, size.y / _sinir.size.y) if _sinir.size.x > 0.0 else 1.0


func _genel_hedef() -> Array:
	var a := dunya(Vector2(16.5, 46.5))
	var c := dunya(Vector2(49.5, 28.5))
	var g := _alan()
	_genel_zoom = clampf(minf(g.size.x / (c.x - a.x), g.size.y / (c.y - a.y)), _en_az_zoom(), 9.0)
	return [_genel_zoom, g.get_center() - (a + c) / 2.0 * _genel_zoom]


func genel_gorunum(sure := 0.9) -> void:
	_oynadi = false
	if size.x > 10.0 and not iller.is_empty():
		_hedefe(_genel_hedef(), sure)


## yer: il/yer/cephe id'si ya da Vector2(boylam, enlem). yakinlik: genel görünümün katı.
func odaklan(yer: Variant, sure := 0.9, yakinlik := 2.0) -> void:
	var ll := konum(yer)
	if ll == Vector2.INF or size.x < 10.0:
		return
	_genel_hedef()
	_oynadi = true
	var z := clampf(_genel_zoom * yakinlik, _en_az_zoom(), 9.0)
	var orta := _alan().get_center()
	if _pay == [0.0, 0.0, 0.0, 0.0]:
		orta.x = size.x * 0.27   # pay verilmediyse sağ yarıda evrak var sayılır
	_hedefe([z, orta - dunya(ll) * z], sure)


## Cephenin bütün duraklarını kareye sığdırır.
func cepheyi_goster(cid: String, sure := 0.6) -> void:
	var ds: Array = DURAK.get(cid.split("@")[0], [])
	if ds.is_empty() or size.x < 10.0:
		odaklan(cid, sure)
		return
	var r := Rect2(dunya(Vector2(float(ds[0][0]), float(ds[0][1]))), Vector2.ZERO)
	for q: Array in ds:
		r = r.expand(dunya(Vector2(float(q[0]), float(q[1]))))
	_genel_hedef()
	_oynadi = true
	var g := _alan()
	var z := clampf(minf((g.size.x - 70.0) / maxf(r.size.x, 1.0), (g.size.y - 80.0) / maxf(r.size.y, 1.0)), _en_az_zoom(), 7.0)
	_hedefe([z, g.get_center() - r.get_center() * z], sure)


func _hedefe(h: Array, sure: float) -> void:
	if _kamera != null and _kamera.is_valid():
		_kamera.kill()
	var z1: float = h[0]
	var o1: Vector2 = h[1]
	if sure <= 0.0 or not is_inside_tree():
		_zoom = z1
		_ofs = o1
		_sinirla()
		_kamera_uygula()
		return
	# merkez noktayı ve yakınlığı ayrı ayrı yumuşat: kavis çizmeden süzülür
	var ort := size / 2.0
	var z0 := _zoom
	var m0 := _ekrandan(ort)
	var m1 := (ort - o1) / z1
	_kamera = create_tween()
	_kamera.tween_method(func(t: float) -> void:
		_zoom = z0 * pow(z1 / z0, t)
		_ofs = ort - m0.lerp(m1, t) * _zoom
		_sinirla()
		_kamera_uygula(), 0.0, 1.0, sure).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)


func sarsinti(guc := 10.0) -> void:
	_sars = maxf(_sars, guc)


func _sinirla() -> void:
	_zoom = clampf(_zoom, _en_az_zoom(), 9.0)
	var w := _sinir.size * _zoom
	_ofs.x = clampf(_ofs.x, size.x - w.x, 0.0)
	_ofs.y = clampf(_ofs.y, size.y - w.y, 0.0)


func _kamera_uygula() -> void:
	var o := _ofs
	if _sars > 0.05:
		o += Vector2(randf_range(-1, 1), randf_range(-1, 1)) * _sars
	for n: Node2D in [_kara, _hatlar]:
		n.position = o
		n.scale = Vector2(_zoom, _zoom)
	_ust.position = o - _ofs
	_isaret_kat.position = o - _ofs
	if absf(_zoom / maxf(_cizgi_zoom, 0.01) - 1.0) > 0.06:
		_cizgi_zoom = _zoom
		_hatlar.queue_redraw()
	queue_redraw()
	_ust.queue_redraw()
	_isaret_yerlestir()


func _process(dt: float) -> void:
	_saat += dt
	if _sars > 0.0:
		_sars = 0.0 if _sars < 0.15 else _sars * exp(-6.0 * dt)
		_kamera_uygula()
	if not _akis.is_empty():
		for id: String in _akis.keys():
			_akis[id]["t"] = float(_akis[id]["t"]) + minf(dt, 0.05) / AKIS_SURE  # takılan kare akışı yutmasın
			if float(_akis[id]["t"]) >= 1.0:
				_akis.erase(id)
		_kara.queue_redraw()
	if not _cepheler.is_empty():
		for cid: String in _cepheler:
			_cepheler[cid]["x"] = lerpf(float(_cepheler[cid]["x"]), float(_cepheler[cid]["hedef"]), 1.0 - exp(-2.2 * dt))
		_ust.queue_redraw()


func _gui_input(e: InputEvent) -> void:
	if not etkilesim:
		return
	if e is InputEventMouseButton:
		var mb := e as InputEventMouseButton
		if mb.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			if mb.pressed:
				_yakinlas(mb.position, 1.15 if mb.button_index == MOUSE_BUTTON_WHEEL_UP else 1.0 / 1.15)
			accept_event()
		elif mb.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT, MOUSE_BUTTON_MIDDLE]:
			if mb.pressed:
				_surukle = true
				_tasindi = 0.0
			else:
				if _surukle and mb.button_index == MOUSE_BUTTON_LEFT and _tasindi < 5.0:
					_tikla(mb.position)
				_surukle = false
			accept_event()
	elif e is InputEventMouseMotion:
		var mm := e as InputEventMouseMotion
		if _surukle:
			_tasindi += mm.relative.length()
			if _tasindi >= 5.0:
				_elle()
				_ofs += mm.relative
				_sinirla()
				_kamera_uygula()
			accept_event()
		else:
			_ustune(_il_bul(_ekrandan(mm.position)))
	elif e is InputEventPanGesture:
		_elle()
		_ofs -= (e as InputEventPanGesture).delta * 20.0
		_sinirla()
		_kamera_uygula()
	elif e is InputEventMagnifyGesture:
		_yakinlas(size / 2.0, (e as InputEventMagnifyGesture).factor)


func _elle() -> void:
	_oynadi = true
	if _kamera != null and _kamera.is_valid():
		_kamera.kill()


func _yakinlas(p: Vector2, f: float) -> void:
	_elle()
	var w := _ekrandan(p)
	_zoom *= f
	_sinirla()
	_ofs = p - w * _zoom
	_sinirla()
	_kamera_uygula()


func _tikla(p: Vector2) -> void:
	for i in range(_taslar.size() - 1, -1, -1):
		if (_taslar[i]["kutu"] as Rect2).has_point(p):
			if _taslar[i]["tur"] == "ordu":
				ordu_secildi.emit(_taslar[i]["id"])
			else:
				cephe_secildi.emit(_taslar[i]["id"])
			return
	secili = _il_bul(_ekrandan(p))
	_hatlar.queue_redraw()
	il_secildi.emit(secili)


func _ustune(id: String) -> void:
	if id == ustunde:
		return
	ustunde = id
	tooltip_text = _ipucu(id)
	_hatlar.queue_redraw()
	il_ustunde.emit(id)


func _ipucu(id: String) -> String:
	if id == "" or not _tutan.has(id):
		return ""
	var s := il_adi(id) + "\n" + Tema.devlet_adi(tutan(id))
	if _sahip.get(id, "") != tutan(id):
		s += " elinde, hukuken " + Tema.devlet_adi(str(_sahip[id]))
	if tutan(id) == "OS":
		s += "\nAsayiş %d" % int(float(_asayis[id]))
	return s


# ---------------------------------------------------------------- çizim: deniz
func _draw() -> void:
	var t := Tema.doku("deniz")
	if t == null:
		draw_rect(Rect2(Vector2.ZERO, size), Tema.DENIZ)
	else:
		# doku dünyaya yapışık; yakınlaşınca dalga çizgisi kabalaşmasın diye ölçek ikiye katlanır
		var o := _zoom * 200.0 / t.get_width()
		o /= pow(2.0, roundf(log(maxf(o, 0.01)) / log(2.0)))
		var bas := -_ofs / o
		draw_texture_rect_region(t, Rect2(Vector2.ZERO, size), Rect2(bas, size / o))


# ---------------------------------------------------------------- çizim: kara
func _boya(rid: RID, pts: PackedVector2Array, uc: PackedInt32Array, renk: Color, tex: Texture2D = null, olcek := 0.0) -> void:
	var cols := PackedColorArray([renk])
	var uv := PackedVector2Array()
	if tex != null:
		cols.resize(pts.size())
		cols.fill(renk)
		uv.resize(pts.size())
		for i in pts.size():
			uv[i] = pts[i] * olcek
	RenderingServer.canvas_item_add_triangle_array(rid, uc, pts, cols, uv, PackedInt32Array(), PackedFloat32Array(),
		tex.get_rid() if tex != null else RID())


func _serit_ciz(rid: RID, s: Dictionary, renk: Color) -> void:
	var v: PackedVector2Array = s["v"]
	var l: PackedFloat32Array = s["l"]
	var cols := PackedColorArray()
	cols.resize(v.size())
	var koyu := renk.darkened(0.55)
	var acik := renk.lightened(0.45)
	for i in l.size():
		var c := koyu.lerp(acik, clampf(l[i] * 0.5 + 0.3, 0.0, 1.0))
		cols[i * 2] = Color(c, 0.62)
		cols[i * 2 + 1] = Color(renk, 0.0)
	RenderingServer.canvas_item_add_triangle_array(rid, s["i"], v, cols)


func _il_rengi(kod: String) -> Color:
	return Tema.devlet_rengi(kod)


func _kara_ciz() -> void:
	var rid := _kara.get_canvas_item()
	# kıyı: sığ suyun halkaları, sonra karanın denize düşen gölgesi
	for h: Array in [[5.6, Color(Tema.DENIZ_DERIN, 0.16)], [3.4, Color(Tema.DENIZ_DERIN, 0.24)], [1.5, Color(Tema.DENIZ_DERIN.darkened(0.3), 0.4)]]:
		for n: Dictionary in _komsuz:
			_kara.draw_polyline(_kapali(n["p"]), h[1], h[0])
		for id: String in iller:
			for pl: PackedVector2Array in iller[id]["cokgen"]:
				_kara.draw_polyline(_kapali(pl), h[1], h[0])
	_kara.draw_set_transform(Vector2(0.7, 1.0))
	for id: String in iller:
		for i in iller[id]["cokgen"].size():
			_boya(rid, iller[id]["cokgen"][i], iller[id]["ucgen"][i], Color(0.12, 0.14, 0.13, 0.35))
	_kara.draw_set_transform(Vector2.ZERO)
	var kab := Tema.doku("kabartma")
	var tar := Tema.doku("tarama")
	var asa := Tema.doku("asayis")
	for n: Dictionary in _komsuz:
		_boya(rid, n["p"], n["t"], Tema.KARA.darkened(0.05))
		if kab != null:
			_boya(rid, n["p"], n["t"], Color.WHITE, kab, DOKU_OLCEK)
	# Devlet devlet boyanır: kalın dış çizgiyi aynı devletin dolguları örter, geriye yalnız devlet sınırı kalır.
	var sira: Array = iller.keys()
	sira.sort_custom(func(a: String, b: String) -> bool: return (("~" if tutan(a) == "OS" else tutan(a)) + a) < (("~" if tutan(b) == "OS" else tutan(b)) + b))
	var son := "?"
	for id: String in sira:
		var p: Dictionary = iller[id]
		var t := tutan(id)
		if t != son:
			son = t
			for i2: String in sira:
				if tutan(i2) == t:
					for pl: PackedVector2Array in iller[i2]["cokgen"]:
						_kara.draw_polyline(_kapali(pl), Color(0.17, 0.09, 0.05, 0.95), 1.25, true)
		# el boyaması atlas: her ilin tonu bir parmak farklı
		var r := _il_rengi(t)
		var ton := float(absi(id.hash()) % 7 - 3) * 0.018
		r = r.lightened(ton) if ton > 0.0 else r.darkened(-ton)
		if _vurgu.has(id):
			r = r.lerp(_vurgu[id], 0.35)
		var ak: Dictionary = _akis.get(id, {})
		for i in p["cokgen"].size():
			var pts: PackedVector2Array = p["cokgen"][i]
			var uc: PackedInt32Array = p["ucgen"][i]
			if ak.is_empty():
				_boya(rid, pts, uc, r)
				_serit_ciz(rid, p["serit"][i], r)
			else:
				var er := _il_rengi(ak["eski"])
				_boya(rid, pts, uc, er)
				_serit_ciz(rid, p["serit"][i], er)
				_akan(pts, ak, r)
			if kab != null:
				_boya(rid, pts, uc, Color.WHITE, kab, DOKU_OLCEK)
			if tar != null and _sahip.get(id, t) != t and _sahip[id] != "" and ak.is_empty():
				_boya(rid, pts, uc, Color(_il_rengi(_sahip[id]).darkened(0.12), 0.8), tar, 1.0 / 2.6)
			if tar != null and _onizle.has(id):
				_boya(rid, pts, uc, Color(_il_rengi(str(_onizle[id])).darkened(0.05), 0.95), tar, 1.0 / 3.2)
			# asayiş 50'nin altına indikçe koyulaşan çarpılar (yalnız bizim iller)
			var d := float(_asayis.get(id, 60.0))
			if asa != null and t == "OS" and d < 50.0:
				_boya(rid, pts, uc, Color(0.24, 0.07, 0.04, clampf((50.0 - d) / 50.0, 0.08, 1.0) * 0.6), asa, 1.0 / 11.0)


## Yeni renk, girdiği noktadan dalgalı bir kenarla yayılır.
func _akan(pts: PackedVector2Array, ak: Dictionary, renk: Color) -> void:
	var t := float(ak["t"])
	var r := float(ak["r"]) * (1.0 - pow(1.0 - t, 2.0)) + 0.05
	var daire := PackedVector2Array()
	for i in 40:
		var a := TAU * i / 40.0
		daire.append((ak["m"] as Vector2) + Vector2.from_angle(a) * r * (1.0 + 0.09 * sin(a * 5.0 + t * 4.0) + 0.05 * sin(a * 11.0)))
	for parca: PackedVector2Array in Geometry2D.intersect_polygons(pts, daire):
		if parca.size() < 3:
			continue
		var uc := Geometry2D.triangulate_polygon(parca)
		if uc.is_empty():
			continue
		_boya(_kara.get_canvas_item(), parca, uc, renk)
		_kara.draw_polyline(_kapali(parca), Color(renk.darkened(0.45), 0.8 * (1.0 - t)), 0.9)


func _kapali(pts: PackedVector2Array) -> PackedVector2Array:
	var o := pts.duplicate()
	o.append(pts[0])
	return o


# ---------------------------------------------------------------- çizim: sınırlar, demiryolu
func _hat_ciz() -> void:
	var w := 1.0 / maxf(_zoom, 0.01)
	var izgara := Color(Tema.SINIR, 0.10)
	for b in range(5, 65, 5):
		_hatlar.draw_line(dunya(Vector2(b, 54)), dunya(Vector2(b, 10)), izgara, w)
	for e in range(10, 55, 5):
		_hatlar.draw_line(dunya(Vector2(5, e)), dunya(Vector2(63, e)), izgara, w)
	for n: Dictionary in _komsuz:
		_hatlar.draw_polyline(_kapali(n["p"]), Color(Tema.SINIR, 0.45), w * 0.8, true)
	for id: String in iller:
		for pl: PackedVector2Array in iller[id]["cokgen"]:
			_hatlar.draw_polyline(_kapali(pl), Color(Tema.SINIR, 0.5), w * 0.9, true)
	_demiryolu_ciz(w)
	for id: Variant in _onizle:
		_cevrele(str(id), Tema.KIRMIZI, w * 2.4)
	for id: Variant in _vurgu:
		_cevrele(str(id), _vurgu[id], w * 2.6)
	_cevrele(ustunde, Color(Tema.PIRINC_ACIK, 0.75), w * 1.8)
	_cevrele(secili, Color("2a1a10"), w * 5.0)
	_cevrele(secili, Color("f8e8b4"), w * 2.6)


func _cevrele(id: String, renk: Color, en: float) -> void:
	if iller.has(id):
		for pl: PackedVector2Array in iller[id]["cokgen"]:
			_hatlar.draw_polyline(_kapali(pl), renk, en, true)


func _hat_acik(h: Array) -> bool:
	if int(h[0]) > _y:
		return false
	if str(h[1]) == "":
		return true
	var p := str(h[1]).split(":")
	return str(_oku(p[0], "yok")) in p[1].split(",")


func _demiryolu_ciz(w: float) -> void:
	for h: Array in DEMIRYOLU:
		if not _hat_acik(h):
			continue
		var pts := PackedVector2Array()
		for p: Array in h[2]:
			pts.append(dunya(Vector2(float(p[0]), float(p[1]))))
		_hatlar.draw_polyline(pts, Color(0.16, 0.11, 0.08, 0.85), w * 3.2, true)
		for i in pts.size() - 1:
			_hatlar.draw_dashed_line(pts[i], pts[i + 1], Color(0.95, 0.9, 0.78, 0.95), w * 1.5, w * 6.0, true, true)
		for q: Vector2 in [pts[0], pts[-1]]:
			_hatlar.draw_circle(q, w * 3.4, Color(0.16, 0.11, 0.08))
			_hatlar.draw_circle(q, w * 1.7, Color(0.95, 0.9, 0.78))


# ---------------------------------------------------------------- çizim: üst (ekran ölçeğinde)
func _ust_ciz() -> void:
	_buyut = clampf(1.0 / maxf(get_viewport().get_screen_transform().get_scale().x, 0.1), 1.0, 1.3)
	_taslar.clear()
	var dolu: Array[Rect2] = []
	for cid: String in _cepheler:
		_cephe_ciz(cid, _cepheler[cid], dolu)
	for m: Dictionary in _isaretler:
		var n: Control = m["dugum"]
		if is_instance_valid(n) and n.visible:
			dolu.append(Rect2(n.position, n.size))
	if etiketler_acik:
		_etiket_ciz(dolu)
	var kar := Tema.doku("kararma")
	if kar != null:
		_ust.draw_texture_rect(kar, Rect2(-_ust.position, size), false)


func _bos_mu(r: Rect2, dolu: Array[Rect2]) -> bool:
	for d in dolu:
		if d.intersects(r):
			return false
	return true


func _etiket_ciz(dolu: Array[Rect2]) -> void:
	var f := Tema.yazi("italik")
	var sehirler := _sehir_ciz(dolu)
	# denizler: seyrek harfli, suya batmış
	for dn: Array in DENIZLER:
		var o := ekran(Vector2(float(dn[1]), float(dn[2])))
		var fs := int(minf(_zoom * 9.0 * float(dn[3]), 44.0))
		if fs < 13:
			continue
		var ad := " ".join(str(dn[0]).split(""))
		var w := f.get_string_size(ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var r := Rect2(o.x - w / 2.0, o.y - fs * 0.7, w, fs * 1.2)
		if not Rect2(Vector2.ZERO, size).encloses(r) or not _bos_mu(r, dolu):
			continue
		_ust.draw_string(f, r.position + Vector2(0, fs), ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(Tema.DENIZ_DERIN.darkened(0.45), 0.62))
		dolu.append(r)
	var sira: Array = iller.keys()
	sira.sort_custom(func(a: String, b: String) -> bool: return iller[a]["alan"] > iller[b]["alan"])
	for id: String in sira:
		var p: Dictionary = iller[id]
		if float(p["alan"]) * _zoom * _zoom < 11.0:
			continue
		var o: Vector2 = _ofs + (p["etiket"] as Vector2) * _zoom
		if o.x < -80.0 or o.y < -20.0 or o.x > size.x + 80.0 or o.y > size.y + 20.0:
			continue
		var ad := il_adi(id).split(" (")[0]
		if sehirler.has(ad):
			continue   # şehrin adı ilin adını da söyler
		var bizim := tutan(id) == "OS" or str(_sahip.get(id, "")) == "OS"
		var fs := int(clampf(9.0 + sqrt(float(p["alan"])) * _zoom * 0.75, 12.0, 23.0))
		if not bizim and float(p["alan"]) > 12.0:
			ad = " ".join(ad.replace("i", "İ").replace("ı", "I").to_upper().split(""))
			fs = int(clampf(fs * 0.8, 12.0, 19.0))
		fs = int(fs * _buyut)
		var w := f.get_string_size(ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		# yer doluysa bir satır yukarı, aşağı, yana dene
		for ky: Vector2 in [Vector2.ZERO, Vector2(0, -0.9), Vector2(0, 0.9), Vector2(0, -1.6), Vector2(0, 1.6)]:
			var o2 := o + ky * fs
			var r := Rect2(o2.x - w / 2.0 - 4.0, o2.y - fs * 0.62, w + 8.0, fs * 1.1)
			if ky != Vector2.ZERO and _il_bul(_ekrandan(o2)) != id:
				continue
			if r.position.x < 0.0 or r.end.x > size.x or r.end.y > size.y or not _bos_mu(r, dolu):
				continue
			dolu.append(r)
			var yer := o2 + Vector2(-w / 2.0, fs * 0.3)
			_ust.draw_string_outline(f, yer, ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 5, Color(0.97, 0.91, 0.78, 0.6))
			_ust.draw_string(f, yer, ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(Tema.MUREKKEP.darkened(0.3), 0.95))
			break


## Şehirler: küçük halka ve ad; payitaht ay yıldızın yıldızıyla.
func _sehir_ciz(dolu: Array[Rect2]) -> Dictionary:
	var yazilan := {}
	var f := Tema.yazi("kalin")
	var kat := _zoom / maxf(minf(_genel_zoom, 3.6), 0.01)
	for s: Array in SEHIRLER:
		if kat < float(s[3]) - 0.001:
			continue
		var p := ekran(Vector2(float(s[1]), float(s[2])))
		if p.x < -20.0 or p.y < float(_pay[1]) - 10.0 or p.x > size.x + 20.0 or p.y > size.y + 20.0:
			continue
		if not _bos_mu(Rect2(p - Vector2(3, 3), Vector2(6, 6)), dolu):
			continue   # üstünde ordu taşı var
		var bas := str(s[0]) == "İstanbul"
		var fs := int((15 if bas else 12) * _buyut)
		var ad := str(s[0])
		var w := f.get_string_size(ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
		var ic := 13.0 if bas else 6.0
		for y: Vector2 in [Vector2(ic, fs * 0.35), Vector2(-ic - w, fs * 0.35), Vector2(-w / 2.0, -ic - 1.0), Vector2(-w / 2.0, ic + fs * 0.85)]:
			var r := Rect2(p + y - Vector2(2, fs * 0.85), Vector2(w + 4.0, fs * 1.05))
			if Rect2(Vector2.ZERO, size).encloses(r) and _bos_mu(r, dolu):
				dolu.append(r)
				yazilan[ad] = true
				_ust.draw_string_outline(f, p + y, ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 5, Color(0.97, 0.91, 0.78, 0.8))
				_ust.draw_string(f, p + y, ad, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Tema.KIRMIZI.darkened(0.25) if bas else Tema.MUREKKEP)
				break
		dolu.append(Rect2(p - Vector2(4, 4), Vector2(8, 8)))
		if bas:
			var yl := PackedVector2Array()
			for i in 10:
				yl.append(p + Vector2.from_angle(-PI / 2.0 + i * PI / 5.0) * (9.0 if i % 2 == 0 else 3.8))
			_ust.draw_circle(p, 10.5, Color(0.13, 0.07, 0.04, 0.85))
			_ust.draw_colored_polygon(yl, Tema.PIRINC_ACIK)
		else:
			_ust.draw_circle(p, 3.6, Color(0.13, 0.08, 0.05))
			_ust.draw_circle(p, 2.0, Tema.KAGIT)
	return yazilan


func _yolda(yol: PackedVector2Array, x: float) -> Vector2:
	var i := clampi(int(floorf(x)), 0, yol.size() - 1)
	return yol[i].lerp(yol[mini(i + 1, yol.size() - 1)], clampf(x - i, 0.0, 1.0))


func _cephe_ciz(cid: String, d: Dictionary, dolu: Array[Rect2]) -> void:
	var c: Dictionary = d["veri"]
	var yol := _duraklar(cid, c)
	if yol.size() < 2:
		return
	var x := float(d["x"])
	# hareket yolu ve duraklar
	for i in yol.size() - 1:
		_ust.draw_dashed_line(yol[i], yol[i + 1], Color(0.15, 0.08, 0.05, 0.6), 2.5, 7.0, true, true)
	for i in yol.size():
		var bizde := float(i) <= x
		_ust.draw_circle(yol[i], 5.0, Color(0.13, 0.08, 0.05))
		_ust.draw_circle(yol[i], 3.2, Tema.devlet_rengi("OS") if bizde else Tema.KAGIT)
	var dus: Dictionary = c.get("dusman", {})
	var dr := Tema.devlet_rengi(str(dus.get("kod", "")))
	var o := _yolda(yol, x)
	var yon := _yolda(yol, minf(x + 0.35, yol.size() - 1.0)) - _yolda(yol, maxf(x - 0.35, 0.0))
	yon = yon.normalized() if yon.length() > 0.5 else Vector2.UP
	var dik := Vector2(-yon.y, yon.x)
	var boy := clampf(_zoom * 15.0, 44.0, 110.0)
	# eğri siper hattı: bizim yanı kırmızı dişli, karşı yanı düşman renginde
	var hat := PackedVector2Array()
	for i in 25:
		var s := i / 24.0 * 2.0 - 1.0
		hat.append(o + dik * s * boy - yon * (s * s * 11.0 + 3.0 * sin(s * 7.0 + float(cid.hash() % 7))))
	var golge := PackedVector2Array()
	var karsi := PackedVector2Array()
	for q in hat:
		golge.append(q + Vector2(2, 3))
		karsi.append(q + yon * 5.0)
	_ust.draw_polyline(golge, Color(0, 0, 0, 0.3), 9.0, true)
	_ust.draw_polyline(karsi, dr.darkened(0.35), 4.5, true)
	_ust.draw_polyline(hat, Tema.KIRMIZI.darkened(0.12), 5.0, true)
	for i in range(1, 24, 2):
		var t := (hat[i + 1] - hat[i - 1]).normalized()
		var n := Vector2(t.y, -t.x)
		if n.dot(yon) > 0.0:
			n = -n
		_ust.draw_colored_polygon(PackedVector2Array([hat[i] - t * 3.5, hat[i] + t * 3.5, hat[i] + n * 8.0]), Tema.KIRMIZI.darkened(0.12))
	# baskı oku: hattı kim itiyor
	var baski := clampf(float(c.get("baski", 0)), -100.0, 100.0)
	if absf(baski) >= 12.0:
		var y := yon * signf(baski)
		var ob := o + y * (13.0 + 3.0 * sin(_saat * 3.0))
		var u := 12.0 + absf(baski) * 0.22
		var or_ := Tema.KIRMIZI if baski > 0.0 else dr.darkened(0.3)
		var ok := PackedVector2Array([ob - dik * 5.0, ob + y * u - dik * 5.0, ob + y * u - dik * 12.0, ob + y * (u + 14.0),
			ob + y * u + dik * 12.0, ob + y * u + dik * 5.0, ob + dik * 5.0])
		_ust.draw_colored_polygon(ok, Color(or_, 0.92))
		_ust.draw_polyline(_kapali(ok), Color(0.12, 0.06, 0.04, 0.8), 1.3, true)
	# taşlar: ordular hattın arkasında yan yana, düşman karşıda
	var ordular: Array = (c.get("bizim", {}) as Dictionary).get("ordular", [])
	var n_o := ordular.size()
	for i in n_o:
		if not (ordular[i] is Dictionary):
			continue
		var a: Dictionary = ordular[i]
		var y := o - yon * 40.0 + dik * (i - (n_o - 1) / 2.0) * 62.0
		var yolda := int(a.get("yol_ay", 0))
		if yolda > 0:
			y -= yon * 30.0
		var guc := float(a.get("guc", 0))
		var kutu := _tas(y, Tema.devlet_rengi("OS"), str(a.get("ad", "?")), guc, float(a.get("ust", 100)), float(a.get("moral", -1)),
			"%d ay" % yolda if yolda > 0 else "")
		_taslar.append({"kutu": kutu, "tur": "ordu", "id": str(a.get("id", ""))})
		dolu.append(kutu)
	var dk := _tas(o + yon * 44.0, dr, str(dus.get("ad", Tema.devlet_adi(str(dus.get("kod", ""))))), float(dus.get("guc", 0)), 100.0, -1.0,
		"▲" if str(dus.get("niyet", "")) == "T" else "")
	_taslar.append({"kutu": dk, "tur": "cephe", "id": cid})
	_taslar.append({"kutu": Rect2(o - Vector2(22, 22), Vector2(44, 44)), "tur": "cephe", "id": cid})
	dolu.append(dk.grow_individual(0, 14, 0, 4))
	dolu.append(Rect2(o - Vector2(boy, boy) * 0.4, Vector2(boy, boy) * 0.8))


## Boyalı tahta ordu taşı: yan yüz, üst yüz, ad, güç; altında güç ve moral çizgisi.
func _tas(o: Vector2, renk: Color, ad: String, guc: float, ust: float, moral: float, not_: String) -> Rect2:
	var b := Vector2(56, 32) if _buyut < 1.1 else Vector2(62, 36)
	var r := Rect2(o - b / 2.0, b)
	var g := Tema.doku("golge")
	if g != null:
		_ust.draw_texture_rect(g, Rect2(r.position + Vector2(-10, 0), b + Vector2(24, 24)), false)
	_ust.draw_rect(Rect2(r.position + Vector2(0, 5), b), renk.darkened(0.55))
	_ust.draw_rect(r, renk.darkened(0.12))
	_ust.draw_rect(Rect2(r.position, Vector2(b.x, 2)), renk.lightened(0.35))
	_ust.draw_rect(r, Color(0.1, 0.06, 0.04, 0.9), false, 1.2)
	var f := Tema.yazi("kalin")
	var kisa := ad if ad.length() <= 10 else ad.split(" ")[0].substr(0, 11)
	var afs := int(12 * _buyut)
	while afs > 8 and f.get_string_size(kisa, HORIZONTAL_ALIGNMENT_LEFT, -1, afs).x > b.x - 5.0:
		afs -= 1
	_ust.draw_string(f, r.position + Vector2(0, b.y * 0.38), kisa, HORIZONTAL_ALIGNMENT_CENTER, b.x, afs, Color(1, 0.96, 0.86))
	_ust.draw_string(f, r.position + Vector2(0, b.y * 0.88), str(int(round(guc))), HORIZONTAL_ALIGNMENT_CENTER, b.x, int(17 * minf(_buyut, 1.15)), Color(1, 0.96, 0.86))
	var oran := clampf(guc / maxf(ust, 1.0), 0.0, 1.0)
	_ust.draw_rect(Rect2(r.position + Vector2(2, b.y + 1), Vector2(b.x - 4, 3)), Color(0, 0, 0, 0.5))
	_ust.draw_rect(Rect2(r.position + Vector2(2, b.y + 1), Vector2((b.x - 4) * oran, 3)), Tema.PIRINC_ACIK)
	if moral >= 0.0:
		var mr := Tema.YESIL_ACIK if moral >= 50.0 else (Tema.PIRINC if moral >= 30.0 else Tema.KIRMIZI_ACIK)
		_ust.draw_circle(r.position + Vector2(b.x - 5, 5), 3.0, mr)
	if not_ != "":
		_ust.draw_string_outline(f, r.position + Vector2(0, -4), not_, HORIZONTAL_ALIGNMENT_CENTER, b.x, 12, 4, Tema.KAGIT)
		_ust.draw_string(f, r.position + Vector2(0, -4), not_, HORIZONTAL_ALIGNMENT_CENTER, b.x, 12, Tema.KIRMIZI)
	return r


# ---------------------------------------------------------------- işaretler
## Bir denetimi haritadaki noktaya iğneler. en_az: genel görünümün katı olarak görünme eşiği.
func isaret_ekle(dugum: Control, yer: Variant, kayma := Vector2.ZERO, en_az := 0.0) -> void:
	var ll := konum(yer)
	if ll == Vector2.INF:
		dugum.queue_free()
		return
	_isaret_kat.add_child(dugum)
	_isaretler.append({"dugum": dugum, "ll": ll, "kayma": kayma, "en_az": en_az})
	_isaret_yerlestir()


func isaretleri_temizle() -> void:
	for m: Dictionary in _isaretler:
		if is_instance_valid(m["dugum"]):
			(m["dugum"] as Control).queue_free()
	_isaretler.clear()
	_ust.queue_redraw()


func _isaret_yerlestir() -> void:
	for m: Dictionary in _isaretler:
		if not is_instance_valid(m["dugum"]):
			continue
		var n: Control = m["dugum"]
		n.size = n.size.max(n.get_combined_minimum_size())
		n.position = ekran(m["ll"]) + (m["kayma"] as Vector2) - n.size / 2.0
		n.visible = _zoom >= float(m["en_az"]) * _genel_zoom - 0.001
