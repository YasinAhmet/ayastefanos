extends SceneTree
## plan/kosu/godot.sh --headless --path . -s res://oyun/testler/birim.gd

const Oyun := preload("res://oyun/cekirdek/oyun.gd")
var hata: int = 0
var sayi: int = 0
var acilan: Array[Oyun] = []


func esit(ad: String, a: Variant, b: Variant) -> void:
	sayi += 1
	if str(a) != str(b):
		hata += 1
		printerr("HATA ", ad, ": ", a, " beklenen ", b)


func cmp(sol: String, c: String, sag: Variant) -> Dictionary:
	return {"op": "cmp", "c": c, "sol": sol, "sag": sag}


func ol(id: String, y: Variant, m: Variant, tur: String, secenek: Array, ek: Dictionary = {}) -> Dictionary:
	var o: Dictionary = {"id": id, "y": y, "m": m, "tur": tur, "baslik": id, "metin": [], "gorus": [], "secenek": secenek, "kosul": null, "yuva": null, "bitis": null, "ihmal": null, "tarihte": "x"}
	o.merge(ek, true)
	return o


func se(ad: String, etki: Array, k: Variant = null, tarihi: bool = false) -> Dictionary:
	return {"ad": ad, "k": k, "etki": etki, "sonuc": "s", "iz": "iz " + ad, "tarihi": tarihi}


func _initialize() -> void:
	_kosul_ve_iz()
	_akis()
	_ornek()
	for o: Oyun in acilan: o.kapat()
	print("birim: %d denetim, %d hata" % [sayi, hata])
	quit(1 if hata > 0 else 0)


func _kur(olaylar: Array) -> Oyun:
	var o: Oyun = Oyun.new()
	acilan.append(o)
	o.yukle("res://oyun/veri/ornek.json")
	o.veri.olaylar = olaylar
	o.veri.dunya = {"olaylar": [], "yillik": []}
	o.veri.gazete = {"adlar": [], "mansetler": []}
	o.akis.dizinle()
	o.yeni(1)
	return o


func _kosul_ve_iz() -> void:
	var o: Oyun = _kur([])
	var d: RefCounted = o.durum
	esit("baslangic", d.deger("hazine"), 30)
	esit("null kosul", d.tutar(null), true)
	esit("ve/veya/degil", d.tutar({"op": "and", "a": [cmp("hazine", ">=", 30), {"op": "not", "a": cmp("misir", "=", "ingiliz")}, {"op": "or", "a": [cmp("yil", ">", 1900), cmp("ay", "=", 1)]}]}), true)
	# Etkiler
	d.uygula([{"t": "olgu", "id": "misir", "v": "ingiliz"}, {"t": "kaynak", "id": "hazine", "d": -50}, {"t": "iliski", "id": "IN", "d": -15},
		{"t": "il", "id": "kars", "v": "RU", "isgal": true}], {"olay": "a", "secenek": 0, "iz": "Asker göndermediniz.", "y": 1882, "m": 7})
	esit("hazine taban", d.deger("hazine"), 0)
	esit("eksik borca", d.deger("borc"), 75)
	esit("isgal", d.deger("tutan.kars") + d.deger("sahip.kars"), "RUOS")
	# Neden: tutan koşul
	var n: Array = d.nedenler(cmp("misir", "=", "ingiliz"))
	esit("neden", n[0].iz if n.size() == 1 else n, "Asker göndermediniz.")
	esit("neden yil", n[0].y, 1882)
	# or: yalnız tutan dal sorumlu
	d.uygula([{"t": "olgu", "id": "girit", "v": "ozerk"}], {"olay": "b", "secenek": 0, "iz": "Girit"})
	n = d.nedenler({"op": "or", "a": [cmp("misir", "=", "osmanli"), cmp("girit", "=", "ozerk")]})
	esit("or sorumlusu", n.map(func(x: Dictionary) -> String: return x.iz), ["Girit"])
	# Sayı: artış, "az olmalı" kilidinin sebebi değildir
	d.uygula([{"t": "kaynak", "id": "hazine", "d": 5}], {"olay": "c", "secenek": 0, "iz": "Vergi"})
	n = d.nedenler(cmp("hazine", ">=", 15))
	esit("kilit sebebi dusuren", n[0].iz, "Asker göndermediniz.")
	n = d.nedenler(cmp("hazine", "<", 15))
	esit("dusuk olmasinin sebebi", n[0].iz, "Asker göndermediniz.")
	n = d.nedenler(cmp("hazine", ">=", 5))
	esit("yuksek olmasinin sebebi", n[0].iz, "Vergi")
	# Değişmemiş olgunun nedeni yok
	esit("neden yok", d.nedenler(cmp("tutun", "=", "devlet")).size(), 0)
	d.uygula([{"t": "olgu", "id": "tutun", "v": "devlet"}], {"olay": "t", "secenek": 0, "iz": "Tekeli korudunuz"})
	esit("koruyan karar neden", d.nedenler(cmp("tutun", "=", "devlet"))[0].iz, "Tekeli korudunuz")
	# İzsiz kural arkasındaki karara iner; eger zinciri bağlar
	d.uygula([{"t": "eger", "k": cmp("misir", "=", "ingiliz"), "etki": [{"t": "guven", "id": "arap", "d": -20}]}], {"olay": "yillik:x", "secenek": -1, "iz": ""})
	n = d.nedenler(cmp("guven.arap", "<", 35))
	esit("izsiz tasiyici", n[0].iz, "Asker göndermediniz.")
	d.uygula([{"t": "olgu", "id": "hicaz", "v": "isyan"}], {"olay": "h", "secenek": 0, "iz": "Şerif isyan etti", "kosul": cmp("guven.arap", "<", 35)})
	var son_no: int = d.d.kayit.size() - 1
	esit("oncu", d.onculer(son_no)[0].iz, "Asker göndermediniz.")
	esit("sonuclar", d.sonuclar(0).map(func(x: Dictionary) -> String: return x.iz), ["Şerif isyan etti"])
	esit("zincir", d.zincir(son_no).size(), 2)
	# Nüfus
	var once: float = d.deger("nufus.ermeni")
	d.uygula([{"t": "nufus", "g": "ermeni", "d": -20, "yuzde": true, "hedef": ["dogu"], "tur": "olum"}], {"olay": "n", "secenek": 0, "iz": "x"})
	esit("nufus sayilir", is_equal_approx(once - d.deger("nufus.ermeni"), d.deger("olu.ermeni")) and d.deger("olu.ermeni") > 0.0, true)
	esit("anlat", d.anlat(cmp("hazine", ">=", 15)), "Hazine en az 15 olmalı (şimdi 5)")
	print("  ", d.anlat(cmp("misir", "=", "osmanli")))


func _akis() -> void:
	var o: Oyun = _kur([
		ol("ilk", 1873, 3, "zorunlu", [se("A", [{"t": "olgu", "id": "misir", "v": "ingiliz"}, {"t": "sira", "id": "tepki", "ay": 4}], null, true), se("B", [])]),
		ol("ayni_ay", 1873, 3, "zorunlu", [se("X", [])], {"kosul": cmp("misir", "=", "hidiv")}),
		ol("tepki", null, null, "tepki", [se("T", [], cmp("hazine", ">=", 99)), se("U", [], cmp("girit", "=", "yunan"))]),
		ol("evrak", 1873, 9, "evrak", [se("E1", []), se("E2", [{"t": "olgu", "id": "girit", "v": "yunan"}])], {"bitis": [1873.0, 11.0], "ihmal": 2.0}),
		ol("y1", 1874, 2, "zorunlu", [se("Y1", [])], {"yuva": "y", "kosul": cmp("misir", "=", "osmanli")}),
		ol("y2", 1874, 2, "zorunlu", [se("Y2", [])], {"yuva": "y"}),
		ol("bitir", 1874, 6, "zorunlu", [se("S", [{"t": "son", "id": "son", "v": "x"}])]),
	])
	esit("ilk durak", o.ilerle(), "olay")
	esit("durak tekrar", o.ilerle(), "olay")
	esit("acik", o.akis.acik_olaylar(), ["ilk"])
	var r: Dictionary = o.akis.sec("ilk", 0)
	esit("degisim", r.degisimler[0].yeni, "ingiliz")
	esit("tepki duragi", o.ilerle(), "olay")
	esit("tepki geldi (ayni_ay elendi)", o.akis.acik_olaylar(), ["tepki"])
	esit("tepki ayi", o.durum.ay(), 7)
	esit("tepkinin sebebi", o.akis.olay_nedenleri("tepki")[0].iz, "iz A")
	var s: Array = o.akis.secenekler("tepki")
	esit("takilmaz", [s[0].acik, s[1].acik], [true, false])
	esit("kilit nedeni dolu", str(s[1].kilit_nedeni) != "", true)
	o.akis.sec("tepki", 1)   # kilitli: açık olana düşer
	esit("kilitli secilemez", o.durum.deger("sec.tepki"), 1)
	esit("evrak bir kez durdurur", o.ilerle(), "olay")
	esit("evrak son uyari", o.ilerle(), "olay")
	esit("kayit", _kayit_dongusu(o), true)
	esit("gazete", o.ilerle(), "gazete")
	esit("ihmal", o.durum.deger("girit"), "yunan")
	esit("yuva duragi", o.ilerle(), "olay")
	esit("yuva sonuncusu", o.akis.acik_olaylar(), ["y2"])
	o.akis.sec("y2", 0)
	o.ilerle()
	o.akis.sec("bitir", 0)
	esit("son", o.ilerle(), "son")
	esit("son sabit", o.ilerle(), "son")


func _kayit_dongusu(o: Oyun) -> bool:
	var yol: String = "user://birim_kayit.sav"
	var once: String = var_to_str(o.durum.d)
	o.kaydet(yol)
	once = var_to_str(o.durum.d)
	o.durum.d = {}
	return o.ac(yol) and var_to_str(o.durum.d) == once


## Eldeki en gerçek veriyle, rastgele seçimlerle baştan sona birkaç oyun: takılmamalı.
func _ornek() -> void:
	var o: Oyun = Oyun.new()
	acilan.append(o)
	var bas_t: int = Time.get_ticks_msec()
	var arg: PackedStringArray = OS.get_cmdline_user_args()
	if arg.size() > 0: o.yukle(arg[0])
	else: o.yukle()
	var yukleme: int = Time.get_ticks_msec() - bas_t
	o.yeni(9, 1908)
	esit("gec baslangic", o.son.is_empty() == false or o.durum.yil() == 1908, true)
	for tohum: int in 5:
		bas_t = Time.get_ticks_msec()
		o.yeni(tohum)
		var r: RandomNumberGenerator = RandomNumberGenerator.new()
		r.seed = tohum
		var duraklar: Dictionary = {}
		var n: int = 0
		var bitti: bool = false
		while n < 5000:
			n += 1
			var x: String = o.ilerle()
			duraklar[x] = int(duraklar.get(x, 0)) + 1
			if x == "son":
				bitti = true
				break
			elif x == "olay":
				for id: String in o.akis.acik_olaylar():
					var acik: Array = o.akis.secenekler(id).filter(func(q: Dictionary) -> bool: return q.acik)
					o.akis.sec(id, acik[r.randi() % acik.size()].i)
			elif x == "harp": o.harp.call("tur")
			elif x == "masa":
				o.baris.call("masa", o.acik_masa)
				o.baris.call("imzala")
			if n % 60 == 0: esit("kayit/ac oyun ortasında", _kayit_dongusu(o), true)
		esit("oyun biter %d" % tohum, bitti, true)
		_defter_denetle(o)
		print("  tohum %d: %s, %d-%d, %d kayıt, %d ms (yükleme %d ms) son: %s" % [tohum, duraklar, o.durum.yil(), o.durum.ay(), o.durum.d.kayit.size(), Time.get_ticks_msec() - bas_t, yukleme, o.son.get("ad", "")])


## Hafıza değişmezleri: her sebep kendinden önceki bir kayıttır; her yolun son izi bugünkü değeri verir.
func _defter_denetle(o: Oyun) -> void:
	var d: Dictionary = o.durum.d
	var bozuk: int = 0
	for k: Dictionary in d.kayit:
		if d.kayit[k.no] != k: bozuk += 1
		for c: int in k.cunku:
			if c >= k.no: bozuk += 1
	esit("sebep sonuçtan önce", bozuk, 0)
	var sapan: Array = []
	for yol: String in d.iz:
		if yol.get_slice(".", 0) in ["ordu", "hat", "skor", "harp", "sira", "baski"]: continue
		if str(o.durum.deger(yol)) != str(d.iz[yol][-1][2]): sapan.append([yol, o.durum.deger(yol), d.iz[yol].slice(-3)])
	esit("son iz = bugünkü değer", sapan, [])
	if OS.get_cmdline_user_args().has("--zincir"):
		var en: Array = []
		for k: Dictionary in d.kayit:
			var z: Array = o.durum.zincir(k.no)
			if z.size() > en.size(): en = z
		for k: Dictionary in en: print("      %d %s" % [k.y, k.iz])
