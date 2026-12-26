extends SceneTree
## Harp sistemini tek başına sınar: plan/kosu/godot.sh --headless --path . -s res://oyun/testler/harp_deneme.gd [-- iz]
## Tarihî hazırlık tarihî sonuca, iyi hazırlık daha iyi sonuca varmalı.
const Harp := preload("res://oyun/cekirdek/harp.gd")

class SahteDurum extends RefCounted:
	var s: Dictionary = {}
	var d: Dictionary = {"ordu": {}, "tohum": 1}
	func deger(y: String) -> Variant: return s.get(y)
	func uygula(e: Array, _n: Dictionary) -> Array:
		for x: Dictionary in e:
			match x["t"]:
				"il": s["tutan." + str(x["id"])] = x["v"]
				"olgu": s[x["id"]] = x["v"]
				"kaynak": s[x["id"]] = float(s.get(x["id"], 0)) + float(x["d"])
		return []
	func tutar(_k: Variant) -> bool: return true

class SahteOyun extends RefCounted:
	var veri: Dictionary = {}
	var durum: SahteDurum = SahteDurum.new()
	var masa: String = ""
	func masa_ac(id: String) -> void: masa = id

var veri: Dictionary = {}
var hata: int = 0

func _oku(yol: String) -> Dictionary:
	var v: Variant = JSON.parse_string(FileAccess.get_file_as_string(yol))
	return v if v is Dictionary else {}

func _initialize() -> void:
	var iz: bool = "iz" in OS.get_cmdline_user_args()
	var H: Dictionary = _oku("res://Lore/Oyun/Harpler.json")
	veri = {"harpler": H["harpler"], "cepheler": H["cepheler"], "ordular": _oku("res://Lore/Oyun/Ordular.json"), "olgular": {}, "kisiler": {}, "olaylar": []}
	var k: Dictionary = _oku("res://Lore/Oyun/Kayit.json")
	for a: String in k:
		if k[a] is Dictionary: veri["olgular"][a] = k[a]
	var tar: Dictionary = {"ordu_reformu": "kagitta", "silah": "depoda", "demiryolu": "alman", "hicaz_hatti": "iane", "hicaz": "isyan", "donanma": 25, "donanma_hal": "halic"}
	var iyi: Dictionary = {"ordu_reformu": "tam", "silah": "dagitildi", "demiryolu": "anadolu", "hicaz_hatti": "iane", "hicaz": "sadik", "donanma": 50, "donanma_hal": "kucuk"}
	print("harp / hazırlık       skor  kayıp biz-düşman (bin)  son hatlar (%)")
	var t1: int = _dizi("rus93 tarihî", "rus93", 1877, 4, {"ordu": 45, "ordu_reformu": "yok"}, iz, "", "bot93")
	var t2: int = _dizi("rus93 hazırlıklı", "rus93", 1877, 4, {"ordu": 62, "ordu_reformu": "mektep", "rumeli_ikmal": 60, "dogu_ikmal": 35}, iz, "tuna")
	_bekle(t1 < -50 and t2 > t1 + 25, "93: tarihî ağır, hazırlıklı belirgin iyi")
	t1 = _dizi("yunan97 tarihî", "yunan97", 1897, 4, _k(tar, {"ordu": 45}), iz, "", "taarruz")
	_bekle(t1 > 30, "1897 kazanılır")
	t1 = _dizi("trablus tarihî", "trablus", 1911, 9, _k(tar, {"ordu": 45}), iz, "", "tut")
	t2 = _dizi("trablus hazırlıklı", "trablus", 1911, 9, _k(iyi, {"ordu": 55}), iz, "trablus")
	_bekle(t2 > t1, "Trablus hazırlıkla daha iyi")
	t1 = _dizi("balkan tarihî", "balkan", 1912, 10, _k(tar, {"ordu": 38, "rumeli_ordusu": "terhis", "balkan_ittifak": "tam", "arnavutluk": "isyan"}), iz, "", "acemi")
	t2 = _dizi("balkan orta", "balkan", 1912, 10, _k(tar, {"ordu": 45, "rumeli_ordusu": "tam", "balkan_ittifak": "tam"}), iz, "trakya")
	var t3: int = _dizi("balkan en iyi", "balkan", 1912, 10, _k(iyi, {"ordu": 60, "rumeli_ordusu": "tam", "balkan_ittifak": "catlak", "arnavutluk": "sadik", "rumeli_ikmal": 65}), iz, "trakya")
	_bekle(t1 < -50 and t2 > t1 and t3 > 0, "Balkan: bozgun < orta < zafer")
	t1 = _dizi("büyük tarihî", "buyuk", 1914, 11, _k(tar, {"ordu": 45, "rumeli_ordusu": "dagildi", "balkan_sonuc": "edirne", "sarikamis": "felaket"}), iz, "canakkale", "tarihi")
	t2 = _dizi("büyük hazırlıklı", "buyuk", 1914, 11, _k(iyi, {"ordu": 60, "rumeli_ordusu": "saglam", "balkan_sonuc": "zafer", "sarikamis": "ertelendi", "guney_ikmal": 45}), iz, "canakkale")
	_bekle(t2 > t1 + 15, "Büyük Harp: kazanılan Balkan daha güçlü sokar")
	_dizi("itilaf orta", "itilaf", 1915, 11, _k(tar, {"ordu": 45, "rumeli_ordusu": "dagildi", "tutan.gumulcine": "BU", "sahip.gumulcine": "BU"}), iz, "trakya15")
	_dizi("itilaf erken giriş", "itilaf", 1914, 11, _k(tar, {"ordu": 45}), iz, "trakya15")
	_dizi("tarafsiz orta", "tarafsiz", 1916, 3, _k(tar, {"ordu": 50}), iz, "kafkas")
	_gercek()
	print("SONUÇ: %s" % ("yeşil" if hata == 0 else "%d HATA" % hata))
	quit(1 if hata > 0 else 0)

## Gerçek oyun nesnesiyle: harp başlar, duraklar gelir, masa açılır, kayıt gidip döner.
func _gercek() -> void:
	if not ResourceLoader.exists("res://oyun/cekirdek/oyun.gd"): return
	var S: GDScript = load("res://oyun/cekirdek/oyun.gd")
	if S == null or not S.can_instantiate(): print("  atlandı: oyun.gd derlenmiyor"); return
	for id: String in veri["harpler"]:
		var o: Object = S.new()
		o.call("yukle")
		var v: Dictionary = o.get("veri"); v["harpler"] = veri["harpler"]; v["cepheler"] = veri["cepheler"]; v["ordular"] = veri["ordular"]; v["olaylar"] = []
		o.get("akis").call("dizinle"); o.call("yeni", 5)
		var d: Object = o.get("durum"); var h: Object = o.get("harp")
		var bas: Array = {"rus93": [1877, 4], "yunan97": [1897, 4], "trablus": [1911, 9], "balkan": [1912, 10], "buyuk": [1914, 8], "itilaf": [1914, 11], "tarafsiz": [1916, 6]}[id]
		d.get("d")["t"] = (int(bas[0]) - 1873) * 12 + int(bas[1]) - 1
		d.call("uygula", [{"t": "harp", "id": id, "v": "basla"}, {"t": "cephe", "id": veri["harpler"][id]["cepheler"][0], "d": 10}], {"iz": "deneme"})
		var tur := 0; var guv := 0
		while str(d.call("deger", "harp." + id)) == "suruyor" and guv < 400:
			guv += 1
			var r: String = o.call("ilerle")
			if r == "harp":
				for cid: String in h.call("bilgi", id)["cepheler"]: h.call("emir", cid, h.call("akilli_durus", cid))
				h.call("tur"); tur += 1
				if tur == 2:
					o.call("kaydet", "user://harp_deneme.sav"); _bekle(o.call("ac", "user://harp_deneme.sav"), id + ": kayıt gidip döner")
			elif r == "son": break
		print("  gerçek %s: %d tur, bitiş %d.%d, hat.%s = %s, skor %s, masa '%s'" % [id, tur, d.call("yil"), d.call("ay"), veri["harpler"][id]["cepheler"][0], str(d.call("deger", "hat." + str(veri["harpler"][id]["cepheler"][0]))), str(d.call("deger", "skor." + id)), str(o.get("acik_masa"))])
		_bekle(str(d.call("deger", "harp." + id)) == "bitti", id + ": gerçek oyunda biter"); _bekle(tur >= 3, id + ": en az üç tur oynanır")

func _k(a: Dictionary, b: Dictionary) -> Dictionary:
	var r: Dictionary = a.duplicate(); r.merge(b, true); return r

func _bekle(ok: bool, ad: String) -> void:
	print(("  tamam: " if ok else "  HATA: ") + ad)
	if not ok: hata += 1

func _dizi(ad: String, id: String, y: int, m: int, s: Dictionary, iz: bool, onc := "", bot := "akilli") -> int:
	var N: int = 40; var sk := 0.0; var kb := 0.0; var kd := 0.0; var son: Dictionary = {}
	for i: int in N:
		var o := SahteOyun.new(); o.veri = veri; o.durum.d["tohum"] = i + 1
		for oid: String in veri["ordular"]: o.durum.d["ordu"][oid] = (veri["ordular"][oid] as Dictionary).duplicate(true)
		o.durum.s = {"yil": y, "ay": m, "sahip.kafkasya": "RU", "tutan.kafkasya": "RU", "tutan.nis": "SR", "sahip.nis": "SR", "tutan.tuna": "OS" if y < 1878 else "BU", "sahip.tuna": "OS" if y < 1878 else "BU"}
		if y > 1878:
			for q: String in ["kars", "batum"]: o.durum.s["tutan." + q] = "RU"; o.durum.s["sahip." + q] = "RU"
			for q: String in ["misir", "dobruca", "dogu_rumeli"]: o.durum.s["tutan." + q] = "IN" if q == "misir" else "BU"; o.durum.s["sahip." + q] = o.durum.s["tutan." + q]
			o.durum.s["tutan.teselya"] = "YU"; o.durum.s["sahip.teselya"] = "YU"
		o.durum.s.merge(s, true)
		var h: Object = Harp.new(o)
		if not h.call("basla", id): _bekle(false, "basla " + id); return 0
		if onc != "": h.call("ikmal_onceligi", onc)
		var adim := 0
		while h.call("hali", id) == "suruyor" and adim < 200:
			adim += 1
			while not (h.call("hazir") as Array).is_empty() and h.call("hali", id) == "suruyor":
				var t: int = int(h.get("hal")[id]["t"])
				for cid: String in h.call("bilgi", id)["cepheler"]:
					var d: String = bot
					match bot:
						"akilli": d = h.call("akilli_durus", cid)
						"acemi": d = "taarruz" if t == 0 and cid != "arnavutluk" else "tut"
						"bot93": d = "taarruz" if (cid == "tuna" and t == 4) or (cid == "kafkas93" and t in [3, 4]) else "tut"
						"tarihi": d = "taarruz" if cid == "kafkas" and (t == 0 or t >= 9) else "tut"
					h.call("emir", cid, d)
					var c: Dictionary = h.call("cephe", cid)
					if i == 0 and iz: print("   %s %d.%d %s | %s | biz %d düşman %d%s | %s" % [cid, o.durum.s["yil"], o.durum.s["ay"], c["duraklar"][c["hat"]]["ad"], d, c["bizim"]["guc"], c["dusman"]["guc"], c["dusman"]["niyet"], c["tahmin"]["metin"]])
				for x: Dictionary in h.call("tur"):
					if i == 0 and iz: print("      → %s: %s [%s] kayıp %d/%d" % [x["ad"], x["metin"], " ".join(PackedStringArray(x["olaylar"])), x["kayip_biz"], x["kayip_dusman"]])
			o.durum.s["ay"] = int(o.durum.s["ay"]) + 1
			if int(o.durum.s["ay"]) > 12: o.durum.s["ay"] = 1; o.durum.s["yil"] = int(o.durum.s["yil"]) + 1
		if adim >= 200: _bekle(false, "harp bitmedi " + id)
		if o.masa != veri["harpler"][id]["baris"]: _bekle(false, "masa açılmadı " + id)
		var b: Dictionary = h.call("bilgi", id); JSON.stringify(h.get("hal"))
		sk += float(b["skor"]); kb += float(b["kayip_biz"]) / 1000.0; kd += float(b["kayip_dusman"]) / 1000.0
		for cid: String in b["cepheler"]:
			if not son.has(cid): son[cid] = {}
			var ht: int = int(h.call("hat", cid)); son[cid][ht] = int(son[cid].get(ht, 0)) + 1
	for c: String in son:
		for ht: int in son[c]: son[c][ht] = roundi(100.0 * float(son[c][ht]) / N)
	print("%-20s %5d   %d-%d   %s" % [ad, roundi(sk / N), roundi(kb / N), roundi(kd / N), str(son)])
	return roundi(sk / N)
