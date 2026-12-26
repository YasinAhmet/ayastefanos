extends SceneTree
## Her ekranı açıp PNG yazar.
##   EKRAN=1 plan/kosu/godot.sh --path . --resolution 1600x900 -s res://oyun/testler/ekran.gd -- <klasör> [ad,ad…] [veri.json]
## Adlar: menu yeni masa il evrak ipucu sonuc tarihte sozluk harp baris gazete defter payitaht son uzun. Boşsa hepsi. Tek başına `canli`: klavyeyle uçtan uca oynar.
## Oyunu gerçek arayüzle değil çekirdekle ileri sarar; ekranı ana.gd açar.

var ana: Control
var out := ""
var istenen: PackedStringArray = []
var cekilen := {}


func _initialize() -> void:
	var a := OS.get_cmdline_user_args()
	out = a[0] if a.size() > 0 else ProjectSettings.globalize_path("user://ekran")
	if a.size() > 1:
		istenen = a[1].split(",")
	DirAccess.make_dir_recursive_absolute(out)
	var s: PackedScene = load("res://oyun/sahneler/ana.tscn")
	ana = s.instantiate()
	ana.set("elle", true)
	root.add_child(ana)
	_kos.call_deferred()


func _ister(ad: String) -> bool:
	return not cekilen.has(ad) and (istenen.is_empty() or ad in istenen)


func _bekle(sn: float) -> void:
	await create_timer(sn).timeout


func _cek(ad: String, sn := 1.0) -> void:
	if not _ister(ad):
		return
	cekilen[ad] = true
	await _bekle(sn)
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(out.path_join(ad + ".png"))
	print("ekran: ", ad)


func _tus(k: Key) -> void:
	var e := InputEventKey.new()
	e.keycode = k
	e.pressed = true
	root.push_input(e)
	await process_frame


func _kapat() -> void:
	if ana.get("ekran") != null:
		ana.call("_ekran_kapandi")
	await _bekle(0.1)


## Arayüzü bir oyuncu gibi klavyeyle oynar; 60 sn'de nereye vardığını ve takılıp takılmadığını yazar.
func _canli() -> void:
	ana.set("elle", false)
	(load("res://oyun/arayuz/menu.gd") as GDScript).set("hiz", 12.0)
	ana.call("yeni", 1873, 11)
	var oyun: RefCounted = ana.get("oyun")
	var durum: RefCounted = oyun.get("durum")
	var son := ""
	var ayni := 0
	var bas := Time.get_ticks_msec()
	for i in 400:
		if Time.get_ticks_msec() - bas > 55000:
			break
		await _bekle(0.3)
		var ad := str(ana.get("ekran_adi"))
		if ad == "evrak":
			await _tus(KEY_1 + (i % 3) as Key)
			await _tus(KEY_SPACE)
		elif ad == "harp":
			(oyun.get("harp") as RefCounted).call("tur")
			ana.call("_ekran_kapandi")
		elif ad == "masa":
			(oyun.get("baris") as RefCounted).call("imzala")
			ana.call("_ekran_kapandi")
		elif ad != "":
			if ad == "son":
				await _bekle(1.0)
				print("canlı: SONA vardı")
				break
			ana.call("_ekran_kapandi")
		var iz := "%s/%s %s" % [durum.call("deger", "yil"), durum.call("deger", "ay"), ad]
		ayni = ayni + 1 if iz == son else 0
		if ayni == 25:
			print("canlı: TAKILDI ", iz)
			break
		if iz != son:
			print("canlı: ", iz)
		son = iz
	print("canlı: ", son, " · karar ", ((durum.get("d") as Dictionary)["kayit"] as Array).size())
	quit()


func _kos() -> void:
	await _bekle(0.3)
	if OS.get_cmdline_user_args().size() > 2:
		(ana.get("oyun") as RefCounted).call("yukle", OS.get_cmdline_user_args()[2])
	if "canli" in istenen:
		await _canli()
		return
	await _cek("menu")
	if _ister("yeni"):
		(ana.get("menu") as Control).call("_yeni")
		await _cek("yeni", 0.5)
	ana.call("yeni", 1873, 7)
	await _bekle(0.3)
	var oyun: RefCounted = ana.get("oyun")
	var akis: RefCounted = oyun.get("akis")
	var olay_no := 0
	var en_uzun := 0
	for tur in 6000:
		var durak := str(oyun.call("ilerle"))
		var ekran: Control = null
		if durak == "olay":
			var id := str((akis.call("acik_olaylar") as Array)[0])
			olay_no += 1
			var e: Dictionary = akis.call("olay_al", id)
			var uz: int = str(e.get("metin", "")).length() + str(e.get("gorus", "")).length() + 300 * (e.get("secenek", []) as Array).size()
			var ilk: bool = olay_no == 2 or (olay_no == 1 and (oyun.get("veri") as Dictionary).get("olaylar", []).size() < 20)
			if ilk and (_ister("evrak") or _ister("sonuc") or _ister("ipucu") or _ister("tarihte") or _ister("masa") or _ister("il")):
				ana.call("_harita_yenile")
				(ana.get("masa") as Control).call("yenile", true)
				(ana.get("masa") as Control).call("haber", "[b]Dersaadet.[/b] Zırhlılar Haliç'te demirli; Galata faiz gününü bekliyor.")
				await _cek("masa", 1.5)
				if _ister("il"):
					(ana.get("masa") as Control).call("il_karti", "selanik")
					await _cek("il", 0.5)
					(ana.get("masa") as Control).call("il_kapat")
				ana.call("evrak_ac", id)
				await _cek("evrak", 1.3)
				ekran = ana.get("ekran")
				if ekran != null:
					var dg: Array = ekran.get("_dugmeler")
					if dg.size() > 0:
						(dg[0] as Button).mouse_entered.emit()
					await _cek("ipucu", 0.3)
					var sz: Dictionary = (oyun.get("veri") as Dictionary).get("sozluk", {})
					if _ister("sozluk") and not sz.is_empty():
						ana.call("sozluk_ac", str(sz.keys()[0]))
						await _cek("sozluk", 0.5)
						ana.call("sozluk_kapat")
					await _tus(KEY_1)
					await _bekle(2.4)
					await _cek("sonuc", 0.8)
					await _tus(KEY_T)
					await _cek("tarihte", 0.8)
					await _kapat()
				if (akis.call("acik_olaylar") as Array).has(id):
					akis.call("sec", id, 0)
				continue
			if not ilk and uz > en_uzun + 400 and olay_no > 4 and (istenen.is_empty() or "uzun" in istenen):
				en_uzun = uz
				cekilen.erase("uzun")
				ana.call("evrak_ac", id)
				await _cek("uzun", 1.0)
				await _kapat()
			var l: Array = akis.call("secenekler", id)
			var sec := 0
			for s: Dictionary in l:
				if bool(s.get("tarihi", false)) and bool(s.get("acik", true)):
					sec = int(s["i"])
			akis.call("sec", id, sec)
		elif durak == "harp":
			var h: RefCounted = oyun.get("harp")
			if _ister("harp"):
				ana.call("_harita_yenile")
				ana.call("ekran_ac", "harp")
				await _cek("harp", 1.6)
				await _kapat()
			h.call("tur")
		elif durak == "masa":
			if _ister("baris"):
				ana.call("ekran_ac", "masa")
				await _cek("baris", 1.6)
				await _kapat()
			(oyun.get("baris") as RefCounted).call("imzala")
			oyun.call("masa_kapat")
		elif durak == "gazete":
			if _ister("gazete") and olay_no >= 2:
				ana.call("ekran_ac", "gazete")
				await _cek("gazete", 2.0)
				await _kapat()
		elif durak == "son":
			break
		if istenen.size() > 0 and cekilen.size() >= istenen.size():
			break
	for ad: String in ["defter", "payitaht"]:
		if _ister(ad):
			ana.call("ekran_ac", ad)
			await _cek(ad, 1.2)
			await _kapat()
	if _ister("son"):
		if (oyun.get("son") as Dictionary).is_empty():
			oyun.call("_bitir")
		ana.call("ekran_ac", "son")
		await _cek("son", 4.0)
	print("bitti: ", cekilen.keys())
	quit()
