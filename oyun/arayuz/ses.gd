extends Node
## Sesler: kağıt, mühür, telgraf, top… Hepsi oyun/araclar/ses.py ile sentezlenir.
## Kullanım: const Ses := preload("res://oyun/arayuz/ses.gd"); Ses.cal(self, "muhur")

const YOL := "res://oyun/ses/%s.wav"
static var acik := true
static var ses_db := -4.0
static var _onbellek: Dictionary = {}


static func _yukle(ad: String) -> AudioStream:
	if _onbellek.has(ad):
		return _onbellek[ad]
	var yol: String = YOL % ad
	var s: AudioStream = null
	if ResourceLoader.exists(yol):
		s = load(yol) as AudioStream
	elif FileAccess.file_exists(yol):
		s = AudioStreamWAV.load_from_file(yol)
	_onbellek[ad] = s
	return s


## Bir sesi bir kez çalar; düğüm ağaçta değilse ya da ses kapalıysa sessizce geçer.
static func cal(dugum: Node, ad: String, db := 0.0, perde := 1.0) -> void:
	if not acik or dugum == null or not dugum.is_inside_tree() or DisplayServer.get_name() == "headless":
		return
	var s: AudioStream = _yukle(ad)
	if s == null:
		return
	var p := AudioStreamPlayer.new()
	p.stream = s
	p.volume_db = ses_db + db
	p.pitch_scale = perde * randf_range(0.96, 1.04)
	dugum.get_tree().root.add_child(p)
	p.finished.connect(p.queue_free)
	p.play()


## Odanın sesi: rüzgâr ve masa saati, döngüde. Kökte bir kez başlatılır.
static func oda(dugum: Node) -> void:
	if not acik or not dugum.is_inside_tree() or dugum.get_tree().root.has_node("OdaSesi") or DisplayServer.get_name() == "headless":
		return
	var s: AudioStream = _yukle("oda")
	if s == null:
		return
	if s is AudioStreamWAV:
		var w := s as AudioStreamWAV
		w.loop_mode = AudioStreamWAV.LOOP_FORWARD
		w.loop_end = int(w.get_length() * w.mix_rate)
	var p := AudioStreamPlayer.new()
	p.name = "OdaSesi"
	p.stream = s
	p.volume_db = -20.0
	dugum.get_tree().root.add_child(p)
	p.play()


static func ayarla(durum: bool, kok: Node = null) -> void:
	acik = durum
	if kok != null and not durum:
		var p := kok.get_tree().root.get_node_or_null("OdaSesi")
		if p != null:
			p.queue_free()
