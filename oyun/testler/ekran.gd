extends SceneTree
## Her ekranı açıp PNG yazar.
##   EKRAN=1 plan/kosu/godot.sh --path . --resolution 1600x900 -s res://oyun/testler/ekran.gd -- <klasör> [ad,ad…] [veri.json]
## Adlar: menu yeni masa il evrak ipucu sonuc tarihte sozluk harp baris gazete defter payitaht son uzun. Boşsa hepsi. Tek başına `canli` ya da `canli1908`: arayüzden sona kadar oynar.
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
	RenderingServer.render_loop_enabled = true
	await _bekle(sn)
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(out.path_join(ad + ".png"))
	print("ekran: ", ad)


func _tus(k: Key) -> void:
	var e := InputEventKey.new()
	e.keycode = k
	e.physical_keycode = k
	e.pressed = true
	root.push_input(e)
	await process_frame


func _kapat() -> void:
	if ana.get("ekran") != null:
		ana.call("_ekran_kapandi")
	await _bekle(0.1)


func _dugme(n: Node, basi: String) -> Button:
	var b := n as Button
	if b != null and b.text.contains(basi) and b.is_visible_in_tree() and not b.disabled:
		return b
	for c: Node in n.get_children():
		var r := _dugme(c, basi)
		if r != null:
			return r
	return null


## Arayüzü bir oyuncu gibi oynar (evrak klavyeyle, harp ve masa ekrandaki düğmelerle): `canli[yıl]`, ör. canli1908.
## Zaman 10 kat hızlı akar; nereye vardığını ve takılıp takılmadığını yazar.
func _canli(yil: int) -> void:
	ana.set("elle", false)
	(load("res://oyun/arayuz/menu.gd") as GDScript).set("hiz", 12.0)
	Engine.time_scale = 10.0
	Engine.max_fps = 60
	RenderingServer.render_loop_enabled = false   # kimsenin bakmadığı kareler çizilmesin; _cek açar
	ana.call("yeni", yil, 11)
	var oyun: RefCounted = ana.get("oyun")
	var durum: RefCounted = oyun.get("durum")
	var son := ""
	var ayni := 0
	var say := {}
	var sinir: int = int(OS.get_environment("CANLI_SN")) if OS.has_environment("CANLI_SN") else 140
	var bas := Time.get_ticks_msec()
	var i := 0
	var kayitli := false
	while Time.get_ticks_msec() - bas < sinir * 1000:
		i += 1
		await _bekle(0.5)
		var ad := str(ana.get("ekran_adi"))
		var e: Node = ana.get("ekran")
		if e == null:
			continue
		var ks: int = ((durum.get("d") as Dictionary)["kayit"] as Array).size()
		if ad == "evrak":
			await _tus(KEY_1 + (i % 3) as Key)
			await _tus(KEY_SPACE)
		elif ad == "harp" or ad == "masa":
			for t: String in (["Atla", "Devam", "Silahlar", "Emirleri mühürle", "Silahlar", "Haritaya", "Atla"] if ad == "harp" else ["Atla", "Mührü", "Devam", "Kabul"]):
				var b := _dugme(e, t)
				if b != null:
					b.pressed.emit()
					break
			if ayni == 12:
				await _tus(KEY_SPACE)
				await _tus(KEY_ENTER)
		elif ad == "gazete":
			await _tus(KEY_SPACE)
		elif ad == "son":
			await _bekle(5.0)
			for t: String in ["Harita", "Nasıl geldik", "Geride kalanlar", "Kayıplar"]:
				var b := _dugme(e, t)
				if b != null:
					b.pressed.emit()
				await _bekle(12.0)
				await _cek("son_%s_%d" % [t.left(5).strip_edges(), yil], 1.0)
			var mb := _dugme(e, "Menüye")
			if mb != null:
				mb.pressed.emit()
			await _bekle(2.0)
			print("canlı: SONA vardı; menü açıldı: ", ana.get("menu") != null)
			break
		say[ad] = int(say.get(ad, 0)) + 1
		if int(say[ad]) == 30 and not kayitli:   # kaydet, menüye dön, kaldığı yerden devam et
			kayitli = true
			var once: int = ((durum.get("d") as Dictionary)["kayit"] as Array).size()
			ana.call("kaydet")
			ana.call("devam")
			print("canlı: kaydet/devam ", once, " → ", ((durum.get("d") as Dictionary)["kayit"] as Array).size())
		var iz := "%s/%s %s %d" % [durum.call("deger", "yil"), durum.call("deger", "ay"), ad, ks]
		ayni = ayni + 1 if iz == son else 0
		if ayni == 40:
			print("canlı: TAKILDI ", iz)
			RenderingServer.render_loop_enabled = true
			await _bekle(3.0)
			var g := root.get_texture().get_image()
			g.save_png(out.path_join("takildi_%d.png" % yil))
			break
		son = iz
	print("canlı: ", son, " · ekranlar ", say, " · sn ", (Time.get_ticks_msec() - bas) / 1000)
	quit()


func _kos() -> void:
	await _bekle(0.3)
	if OS.get_cmdline_user_args().size() > 2:
		(ana.get("oyun") as RefCounted).call("yukle", OS.get_cmdline_user_args()[2])
	for ad: String in istenen:
		if ad.begins_with("canli"):
			var yl := ad.trim_prefix("canli")
			istenen = []
			await _canli(int(yl) if yl != "" else 1873)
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
