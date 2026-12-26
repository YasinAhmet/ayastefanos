extends SceneTree
## Harita ve temanın ekran görüntüleri: EKRAN=1 plan/kosu/godot.sh --path . --resolution 1600x900 -s res://oyun/testler/harita_dene.gd -- <klasör>
const Harita := preload("res://oyun/arayuz/harita.gd")
const Tema := preload("res://oyun/arayuz/tema.gd")

class SahteDurum:
	var d: Dictionary = {"yil": 1912, "demiryolu": "alman", "hicaz_hatti": "iane"}
	func deger(y: String) -> Variant:
		return d.get(y)

class SahteHarp:
	func suren() -> Array: return ["balkan"]
	func bilgi(_h: String) -> Dictionary: return {"cepheler": ["trakya", "makedonya"]}
	func cephe(id: String) -> Dictionary:
		var ds: Array = []
		for i in 7 if id == "trakya" else 6:
			ds.append({"ad": "d", "iller": [], "bizde": i <= (3 if id == "trakya" else 2)})
		return {"id": id, "duraklar": ds, "hat": 3, "baski": -40 if id == "trakya" else 30,
			"bizim": {"ordular": [{"id": "o1", "ad": "Şark Ordusu", "guc": 62, "ust": 90, "moral": 40, "yol_ay": 0}, {"id": "o2", "ad": "Nizamiye", "guc": 30, "ust": 50, "moral": 70, "yol_ay": 2}]},
			"dusman": {"kod": "BU" if id == "trakya" else "SR", "ad": "Bulgar", "guc": 71, "niyet": "T"}}

class SahteOyun:
	var veri: Dictionary = {}
	var durum := SahteDurum.new()
	var harp := SahteHarp.new()

func _initialize() -> void:
	_kos()

func _kos() -> void:
	var a := OS.get_cmdline_user_args()
	var yol: String = a[0] if a.size() > 0 else "user://"
	var kok := Control.new()
	kok.theme = Tema.tema()
	root.add_child(kok)
	kok.set_anchors_preset(Control.PRESET_FULL_RECT)
	var o := SahteOyun.new()
	o.veri = JSON.parse_string(FileAccess.get_file_as_string("res://oyun/veri/ornek.json"))
	o.durum.d["asayis.manastir"] = 15
	o.durum.d["asayis.van"] = 25
	o.durum.d["tutan.misir"] = "IN"
	o.durum.d["sahip.misir"] = "OS"
	var h := Harita.new()
	kok.add_child(h)
	h.set_anchors_preset(Control.PRESET_FULL_RECT)
	h.kur(o)
	for i in 6: await process_frame
	await _cek(yol + "/h1.png")
	h.odaklan("trakya", 0.3, 2.6)
	o.durum.d["tutan.dogu_rumeli"] = "BU"
	o.durum.d["tutan.selanik"] = "YU"
	h.sarsinti(8.0)
	h.guncelle()
	print(h._akis.keys())
	h.onizle({"kosova": "SR"})
	while h._akis.is_empty() or float(h._akis["dogu_rumeli"]["t"]) < 0.3:
		await process_frame
	await _cek(yol + "/h2.png")
	# belge örneği
	var b := Tema.belge("irade")
	kok.add_child(b)
	b.position = Vector2(960, 90)
	b.size = Vector2(560, 640)
	var v := Tema.dikey(10)
	b.add_child(v)
	v.add_child(Tema.baslik("İskenderiye'nin topları", 30, Tema.MUREKKEP))
	v.add_child(Tema.ayrac(true))
	v.add_child(Tema.zengin("Şehzadebaşı'ndan gelen [b]telgraf[/b] kısa: [i]donanma limanda, ağır ağır.[/i] Iğdır, Üsküp, Çatalca, Gümülcine, kâğıt.\n[color=#9c2f27]◂ Çünkü 1882'de Urabi'ye asker göndermediniz.[/color]"))
	v.add_child(Tema.dugme("İskenderiye'ye asker gönderin. Bedeli hazineden ödenir ve Londra bunu unutmaz.", "secenek"))
	v.add_child(Tema.dugme("Bekleyin.", "secenek"))
	v.add_child(Tema.dugme("Mühürle", "muhur"))
	v.add_child(Tema.dugme("Vazgeç", "kagit"))
	v.add_child(Tema.muhur("OS", 110))
	var m := Tema.panel("mesin")
	kok.add_child(m)
	m.position = Vector2(60, 60)
	m.size = Vector2(420, 260)
	var mv := Tema.dikey(8)
	m.add_child(mv)
	mv.add_child(Tema.baslik("Hazine-i Hassa", 26))
	for k: String in Tema.KAYNAK:
		mv.add_child(Tema.cubuk(20 + absi(k.hash() % 70), 100, Tema.kaynak_rengi(k)))
	mv.add_child(Tema.dugme("Pirinç düğme"))
	await _cek(yol + "/h3.png")
	quit()

func _cek(p: String) -> void:
	await process_frame
	await process_frame
	root.get_texture().get_image().save_png(p)
