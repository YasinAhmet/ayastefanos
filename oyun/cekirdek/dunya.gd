extends RefCounted
## Oyuncudan bağımsız dünya takvimi (tohumla en çok ±6 ay kayar) ve yılbaşı kuralları.

var oyun: RefCounted


func _init(o: RefCounted = null) -> void:
	oyun = o


func yeni(rng: RandomNumberGenerator) -> void:
	var takvim: Array = []
	for o: Variant in _olaylar():
		if not (o is Dictionary) or o.get("y") == null: continue
		var t: int = oyun.durum.ay_sirasi(int(o.y), int(o.get("m", 1) if o.get("m") != null else 1))
		var kay: Variant = o.get("kayma", 0)
		if (kay is int or kay is float) and int(kay) != 0:
			var n: int = mini(6, absi(int(kay)))
			t += rng.randi_range(-n, n)
		takvim.append({"id": str(o.get("id", "")), "t": maxi(0, t)})
	oyun.durum.d["takvim"] = takvim


func _olaylar() -> Array:
	var v: Variant = oyun.veri.get("dunya", [])
	if v is Dictionary: v = v.get("olaylar", [])
	return v if v is Array else []


func _bul(id: String) -> Dictionary:
	for o: Variant in _olaylar():
		if o is Dictionary and str(o.get("id", "")) == id: return o
	return {}


func ay() -> void:
	var durum: RefCounted = oyun.durum
	var t: int = int(durum.d.t)
	if t % 12 == 0: _yillik()
	var kalan: Array = []
	for g: Dictionary in durum.d.get("takvim", []):
		if int(g.t) > t:
			kalan.append(g)
			continue
		var o: Dictionary = _bul(g.id)
		if o.is_empty() or not durum.tutar(o.get("kosul", o.get("k"))): continue
		var ad: String = str(o.get("ad", g.id))
		durum.uygula(o.get("etki", []) if o.get("etki") is Array else [], {"olay": "dunya:" + g.id, "secenek": -1, "iz": ad,
			"baslik": ad, "y": durum.yil(), "m": durum.ay(), "kosul": o.get("kosul", o.get("k"))})
		oyun.haber_ekle("dunya:" + g.id, ad, str(o.get("metin", "")))
	durum.d["takvim"] = kalan


func _yillik() -> void:
	var v: Variant = oyun.veri.get("dunya", [])
	if not (v is Dictionary) or not (v.get("yillik", []) is Array): return
	var durum: RefCounted = oyun.durum
	for k: Variant in v.get("yillik", []):
		if not (k is Dictionary) or not (k.get("etki") is Array): continue
		if durum.tutar(k.get("kosul", k.get("k"))):
			durum.uygula(k.etki, {"olay": "yillik:" + str(k.get("id", "")), "secenek": -1, "iz": "", "baslik": str(k.get("ad", "")),
				"y": durum.yil(), "m": durum.ay(), "kosul": k.get("kosul", k.get("k"))})
