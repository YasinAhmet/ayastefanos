extends SceneTree
## Başsız koşu: --tohum a..b --bot ad|hepsi [--veri res://…] [--cikti yol.json] [--sure sn] [--bas 1873]

const OyunS: GDScript = preload("res://oyun/cekirdek/oyun.gd")
const OtoS: GDScript = preload("res://oyun/cekirdek/oto.gd")
const KAYNAK: Array[String] = ["hazine", "borc", "ordu", "donanma", "mesruiyet", "itibar"]
const ADIM_SINIRI: int = 6000

var gelen: Dictionary = {}


func _initialize() -> void:
	var a: Dictionary = {"tohum": "1..6", "bot": "hepsi", "veri": "", "cikti": "", "sure": "150", "bas": "1873"}
	var args: PackedStringArray = OS.get_cmdline_user_args()
	for i: int in range(0, args.size() - 1):
		if args[i].begins_with("--"):
			a[args[i].substr(2)] = args[i + 1]
	var uc: PackedStringArray = str(a["tohum"]).split("..")
	var t0: int = int(uc[0])
	var t1: int = int(uc[uc.size() - 1])
	var oyun: Variant = OyunS.new()
	var yuklendi: bool = bool(oyun.yukle()) if str(a["veri"]) == "" else bool(oyun.yukle(str(a["veri"])))
	if not yuklendi:
		printerr("sim: veri yüklenemedi")
		quit(2)
		return
	oyun.olay_geldi.connect(_geldi)
	var oto: Variant = OtoS.new(oyun)
	var cipa_ad: Dictionary = {}
	for o: Dictionary in oyun.veri.get("olaylar", []):
		if o.get("cipa") != null and str(o["cipa"]) != "":
			cipa_ad[str(o["id"])] = str(o["cipa"])
	var basla: int = Time.get_ticks_msec()
	var oyunlar: Array = []
	for t: int in range(t0, t1 + 1):
		if Time.get_ticks_msec() - basla > int(a["sure"]) * 1000:
			break
		var bot: String = str(a["bot"])
		if bot == "hepsi":
			bot = OtoS.BOTLAR[t % OtoS.BOTLAR.size()]
		oyunlar.append(_oyna(oyun, oto, t, bot, int(a["bas"]), cipa_ad))
	var ms: int = Time.get_ticks_msec() - basla
	var idler: Array = []
	for o: Dictionary in oyun.veri.get("olaylar", []):
		idler.append([str(o["id"]), str(o.get("tur", ""))])
	var cikti: String = JSON.stringify({"ms": ms, "istenen": t1 - t0 + 1, "olaylar": idler, "oyunlar": oyunlar})
	if str(a["cikti"]) == "":
		print(cikti)
	else:
		var f: FileAccess = FileAccess.open(str(a["cikti"]), FileAccess.WRITE)
		f.store_string(cikti)
		f.close()
		print("sim: %d oyun, %d ms, %.0f ms/oyun" % [oyunlar.size(), ms, float(ms) / maxf(1.0, oyunlar.size())])
	quit(0)


func _geldi(id: String) -> void:
	gelen[id] = int(gelen.get(id, 0)) + 1


func _oyna(oyun: Variant, oto: Variant, tohum: int, bot: String, bas: int, cipa_ad: Dictionary) -> Dictionary:
	gelen = {}
	oyun.yeni(tohum, bas)
	oto.kur(bot, tohum)
	var egri: Dictionary = {}
	var ay_cipa: Dictionary = {}
	var takilma: String = ""
	var onceki: String = ""
	var ayni: int = 0
	var adim: int = 0
	var durak: String = ""
	var duraklar: Dictionary = {}
	while adim < ADIM_SINIRI:
		adim += 1
		durak = str(oyun.ilerle())
		duraklar[durak] = int(duraklar.get(durak, 0)) + 1
		var y: int = int(oyun.durum.deger("yil"))
		if not egri.has(y):
			var s: Array = []
			for k: String in KAYNAK:
				s.append(int(oyun.durum.deger(k)))
			egri[y] = s
		if durak == "son":
			break
		var ayrinti: String = ""
		if durak == "olay":
			for v: Variant in oyun.akis.acik_olaylar():
				var id: String = str(v["id"]) if v is Dictionary else str(v)
				ayrinti += id + ","
				if not gelen.has(id):
					gelen[id] = 1
				if cipa_ad.has(id) and not ay_cipa.has(id):
					ay_cipa[id] = "%d-%02d" % [y, int(oyun.durum.deger("ay"))]
		elif durak == "masa":
			ayrinti = str(oyun.acik_masa)
		var imza: String = "%s %d-%d %s" % [durak, y, int(oyun.durum.deger("ay")), ayrinti]
		ayni = ayni + 1 if imza == onceki and durak != "harp" else 0
		onceki = imza
		var oldu: bool = bool(oto.adim(durak))
		if ayni >= 4 or (not oldu and ayni >= 2) or durak == "":
			takilma = imza
			break
	if durak != "son" and takilma == "":
		takilma = "adım sınırı: " + onceki
	for id: Variant in oyun.durum.d.get("gorulen", {}): # haberler sinyal vermez
		gelen[str(id)] = 1
	var harpler: Dictionary = {}
	for h: Variant in oyun.veri.get("harpler", {}):
		var hd: String = str(oyun.durum.deger("harp." + str(h)))
		if hd != "yok":
			harpler[str(h)] = [hd, int(oyun.harp.skor(str(h)))]
	var son: Dictionary = oyun.son if oyun.son is Dictionary else {}
	var eks: Dictionary = {}
	var ed: Variant = son.get("eksenler", {})
	if ed is Dictionary:
		for e: Variant in ed:
			eks[e] = str(ed[e].get("id", "")) if ed[e] is Dictionary else str(ed[e])
	return {"tohum": tohum, "bot": bot, "takilma": takilma, "adim": adim, "duraklar": duraklar,
		"y": int(oyun.durum.deger("yil")), "son": str(son.get("ad", "")), "eksenler": eks,
		"zincir": (son.get("zincir", []) as Array).size(), "kartlar": (son.get("kartlar", []) as Array).size(),
		"olaylar": gelen.keys(), "cipalar": ay_cipa, "harpler": harpler, "masalar": oto.masalar.duplicate(),
		"egri": egri, "koltuk": str(oyun.durum.deger("koltuk"))}
