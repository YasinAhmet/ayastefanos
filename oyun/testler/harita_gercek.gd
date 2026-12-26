extends SceneTree
## Haritanın gerçek çekirdekle bağlandığını dener (başsız).
func _initialize() -> void:
	var o: RefCounted = (load("res://oyun/cekirdek/oyun.gd") as GDScript).new()
	print("yukle ", o.call("yukle", OS.get_cmdline_user_args()[0]) if OS.get_cmdline_user_args().size() > 0 else o.call("yukle"))
	o.call("yeni", 1, 1873)
	var h: Control = (load("res://oyun/arayuz/harita.gd") as GDScript).new()
	root.add_child(h)
	h.size = Vector2(1600, 900)
	h.call("kur", o)
	await process_frame
	print("os illeri ", (h.get("_tutan") as Dictionary).values().count("OS"), " konum ", h.call("konum", "plevne"))
	o.get("durum").call("uygula", [{"t": "harp", "id": "rus93", "v": "basla"}, {"t": "il", "id": "kars", "v": "RU", "isgal": true}], {})
	print("suren ", o.get("harp").call("suren"), " ", (o.get("veri") as Dictionary).get("harpler", {}).keys())
	for hid: String in o.get("harp").call("suren"):
		print(str(o.get("harp").call("bilgi", hid)).left(500))
	h.call("yenile")
	await process_frame
	print("cepheler ", (h.get("_cepheler") as Dictionary).keys(), " akis ", (h.get("_akis") as Dictionary).keys())
	if DisplayServer.get_name() != "headless":
		for i in 5: await process_frame
		h.call("odaklan", "tuna", 0.0, 2.4)
		for i in 3: await process_frame
		root.get_texture().get_image().save_png(OS.get_cmdline_user_args()[1])
	quit()
