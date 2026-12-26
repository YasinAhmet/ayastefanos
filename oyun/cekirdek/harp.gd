extends RefCounted
## Harp sistemi: cephe hattı duraklar boyunca kayar, oyuncu her harp turunda emir verir.
## Formüller plan/harp/motor.py ile birebirdir; tablolar Harpler.json ve Ordular.json'dan gelir.
## Bütün harp hali `hal` sözlüğündedir (durum ile birlikte serileşir).

const K := 300.0
const ARZ := {"ova": 0.0, "nehir": 0.15, "tepe": 0.20, "dag": 0.35, "col": 0.15, "siper": 0.45, "kale": 0.40, "deniz": 0.60}
const KIS := {"dag": 0.35, "kale": 0.25, "tepe": 0.15, "ova": 0.12, "nehir": 0.12, "siper": 0.10, "col": 0.0, "deniz": 0.10}
const TEMAS := {"tutT": 1.0, "taarruzS": 1.0, "taarruzT": 1.2, "tutS": 0.12, "oyalaT": 0.7, "oyalaS": 0.0}
const YOG := {"tutT": 1.0, "taarruzS": 1.0, "taarruzT": 1.2, "tutS": 0.15, "oyalaT": 0.5, "oyalaS": 0.08}
const DUR := {"tut": 1.0, "taarruz": 1.1, "oyala": 0.8}
const BIN := 2000.0  # bir güç birimi yaklaşık iki bin nefer
const DEVLET := {"RU": "Ruslar", "IN": "İngilizler", "IT": "İtalyanlar", "YU": "Yunanlılar", "BU": "Bulgarlar", "SR": "Sırplar ve Karadağlılar", "AR": "Şerif'in kuvvetleri", "FR": "Fransızlar"}
## Kumandanlar: [taarruz %, savunma %, ikmal]
const KUMANDAN := {
	"osman_pasa": [0, 20, 0], "ahmed_muhtar": [10, 15, 0], "edhem_pasa": [5, 8, 4], "enver": [14, -4, -8], "mustafa_kemal": [12, 20, 4],
	"liman": [0, 14, 2], "cemal": [0, 5, 5], "fahreddin": [0, 16, 2], "halil_pasa": [4, 5, 0], "goltz": [5, 8, 8], "ahmed_izzet": [3, 12, 8],
	"mahmud_sevket": [5, 6, 6], "nazim_pasa": [-4, -5, -6], "ali_riza_pasa": [-5, 0, -5], "mahmud_muhtar": [2, 4, 0], "abdullah_pasa": [-5, -5, -5],
	"huseyin_avni": [6, 6, 4], "riza_pasa": [0, 4, 2], "falkenhayn": [6, -4, 0], "hafiz_hakki": [8, 2, -4], "hasan_izzet": [2, 8, 3], "recep_pasa": [2, 10, 4],
	"karabekir": [10, 10, 4], "suleyman_pasa": [10, 0, 0], "abdulkerim_nadir": [-10, -8, 0], "sukru_pasa": [0, 14, 0], "kress": [4, 8, 4],
	"nuri_pasa": [8, 4, 0], "dervis_pasa": [0, 8, 0], "suleyman_askeri": [4, -6, -4], "semsi_pasa": [6, 2, 0]}

var oyun: Object
var durum: Object
var hal: Dictionary:
	get: return _ortak("harp_ic")

func _init(o: Object = null) -> void:
	if o != null: bagla(o)

func bagla(o: Object) -> void:
	oyun = o
	durum = o.get("durum")

func yeni() -> void: pass
func acildi() -> void: pass

# ───────────── durum köprüsü ─────────────
func _veri(ad: String) -> Dictionary:
	var v: Variant = oyun.get("veri")
	if v is Dictionary:
		var t: Variant = (v as Dictionary).get(ad, {})
		if t is Dictionary: return t
	return {}

## Durum sözlüğünün bir bölümü (durum.d.ordu, .harp, .hat, .skor, .baski, .harp_ic).
func _ortak(ad: String) -> Dictionary:
	var d: Dictionary = durum.get("d")
	if not d.get(ad) is Dictionary: d[ad] = {}
	return d[ad]

func _ordular() -> Dictionary: return _ortak("ordu")

func _oku(yol: String, yoksa: Variant = null) -> Variant:
	if durum == null or not durum.has_method("deger"): return yoksa
	var v: Variant = durum.call("deger", yol)
	return yoksa if v == null else v

func _say(yol: String, yoksa: float) -> float:
	var v: Variant = _oku(yol, yoksa)
	return float(v) if (v is int or v is float) else yoksa

func _olgu(ad: String) -> String:
	return str(_oku(ad, ""))

func _uygula(etki: Array, iz: String, kaynak: String) -> void:
	if not etki.is_empty(): durum.call("uygula", etki, _neden(iz, kaynak))

## Harbin yazdığı her iz, harbe girilen hazırlığı kuran kararlara bağlanır.
func _neden(iz: String, hid: String) -> Dictionary:
	return {"olay": hid, "secenek": -1, "iz": iz, "baslik": str(_tanim(hid).get("ad", "")), "cunku": _h(hid).get("cunku", [])}

func _kararlar(haz: Dictionary) -> Array:
	var r: Array = []
	if not durum.has_method("nedenler"): return r
	for n: Array in haz["nedenler"]:
		for k: Variant in durum.call("nedenler", {"op": "cmp", "c": "=", "sol": n[0], "sag": _oku(n[0], "")}):
			if k is Dictionary and (k as Dictionary).has("no") and not r.has(k["no"]): r.append(k["no"])
	return r

func _simdi() -> int:
	return int(_say("yil", 1873)) * 12 + int(_say("ay", 1)) - 1

func _olgu_koy(ad: String, deger: String, iz: String, kaynak: String) -> void:
	var t: Dictionary = _veri("olgular")
	if t.has(ad) and (t[ad] as Dictionary).get("degerler", {}).has(deger) and _olgu(ad) == str(t[ad].get("baslangic", "")):
		_uygula([{"t": "olgu", "id": ad, "v": deger}], iz, kaynak)


# ───────────── sorgular ─────────────
func _h(id: String) -> Dictionary: return hal.get(id, {})
func _tanim(id: String) -> Dictionary: return _veri("harpler").get(id, {})

func _ctanim(cid: String, hid: String) -> Dictionary:
	var c: Dictionary = _veri("cepheler")
	return c.get(cid + "@" + hid, c.get(cid, {}))

func suren() -> Array:
	var r: Array = []
	for id: String in hal:
		if hal[id].get("durum", "") == "suruyor": r.append(id)
	return r

func hali(id: String) -> String: return str(_h(id).get("durum", "yok"))

func skor(harp_id: String) -> int: return roundi(float(_h(harp_id).get("skor", 0.0)))

func hat(cephe_id: String) -> int:
	var hid: String = _harbi(cephe_id)
	return int(hal[hid]["cephe"][cephe_id]["hat"]) if hid != "" else -1

## Cephenin süren (yoksa en son) harbi.
func _harbi(cid: String) -> String:
	var son: String = ""
	for id: String in hal:
		if (hal[id]["cephe"] as Dictionary).has(cid):
			if hal[id]["durum"] == "suruyor": return id
			son = id
	return son

## Bu ay emir bekleyen harpler. Son turu bitmiş harp, adımının sonu gelince burada kapanır ve masasını açtırır.
func hazir() -> Array:
	var r: Array = []
	for id: String in suren():
		if int(floor(float(hal[id]["sonraki"]) + 0.001)) > _simdi(): continue
		if hal[id]["son"]: bitir(id)
		else: r.append(id)
	return r

# ───────────── harbin başı ─────────────
func basla(id: String) -> bool:
	var W: Dictionary = _tanim(id)
	if W.is_empty() or not W.has("agirlik") or hali(id) == "suruyor": return false
	var simdi: int = _simdi()
	var haz: Dictionary = _hazirlik(id, W)
	var h: Dictionary = {"durum": "suruyor", "t": 0, "t0": 0, "bas": simdi, "sonraki": float(simdi), "havuz_ref": float(W.get("ordu_ref", 45)),
		"cunku": _kararlar(haz), "kayip_biz": 0.0, "kayip_dusman": 0.0, "skor": 0.0, "oncelik": "", "cephe": {}, "borc_ordu": 0.0, "defter": [], "haz": haz, "son": false}
	if W.has("epok"):
		var e: int = int(W["epok"][0]) * 12 + int(W["epok"][1]) - 1
		if simdi < e: h["sonraki"] = float(e)
		else: h["t0"] = clampi(int(float(simdi - e) / float(W["ay"])), 0, int(W["azami_tur"]) - 3)
	h["t"] = h["t0"]
	hal[id] = h
	for cid: String in W["cepheler"]:
		var f: Dictionary = _ctanim(cid, id)
		var b: int = _bas_hat(f)
		h["cephe"][cid] = {"hat": b, "bas": b, "baski": clampf(float(_ortak("baski").get(cid, 0.0)), -80, 80), "hasar": 0.0, "kusatma": [], "dc": float(haz["dus"].get(cid, 1.0)), "ik": float(haz["ik"].get(cid, 0.0)),
			"siper": 0.0, "durus": "tut", "tarih": [], "kapali": false, "acildi": false, "sonhat": false, "cokus": false}
	var O: Dictionary = _ordular()
	var T: Dictionary = _veri("ordular")
	for oid: String in T:
		var q: Dictionary = (T[oid] as Dictionary).get("harpler", {}).get(id, {})
		if q.is_empty() or q.has("tur") and int(q["tur"]) > int(h["t"]): continue
		_seferber(id, oid, q, haz, O)
	_yaz_durum(id)
	return true

func _seferber(hid: String, oid: String, q: Dictionary, haz: Dictionary, O: Dictionary) -> void:
	if not O.has(oid): O[oid] = {"guc": 30.0, "moral": 50.0, "ikmal": 40.0, "yer": "", "kumandan": ""}
	var a: Dictionary = O[oid]
	if str(a.get("harp", "")) != "" and hali(str(a["harp"])) == "suruyor": return  # başka harpte
	var b: Dictionary = _veri("ordular").get(oid, {})
	# Yılların getirdiği fark: olaylarla kazanılan ya da yitirilen güç harbe taşınır.
	var ek: Array = haz["ek"].get(oid, [0.0, 0.0, 0.0])
	var hep: Array = haz["hep"]
	var fark: Callable = func(ad: String, sinir: float) -> float: return clampf((float(a.get(ad, 0)) - float(a.get("taban_" + ad, b.get(ad, 0)))) * 0.6, -sinir, sinir)
	var g: float = float(q["guc"])
	var olcek: float = clampf(g / 40.0, 0.35, 1.2)
	a["guc"] = clampf(g + (float(hep[0]) + fark.call("guc", 12.0)) * olcek + float(ek[0]), 3.0, 100.0)
	a["moral"] = clampf(float(q["moral"]) + float(hep[1]) + float(ek[1]) + fark.call("moral", 12.0), 5.0, 100.0)
	a["ikmal"] = clampf(float(q["ikmal"]) + float(hep[2]) + float(ek[2]) + fark.call("ikmal", 12.0), 5.0, 100.0)
	a["ust"] = clampf(float(a["guc"]) * 1.05 + float(haz["ust"]), 10.0, 100.0)
	a["bas_guc"] = a["guc"]
	a["harp"] = hid
	a["cephe"] = str(q["cephe"])
	a["hedef"] = ""
	a["yol"] = 0
	var kis_onceki: String = str(a.get("kumandan", ""))
	var kis: String = str(q.get("kumandan", ""))
	# Oyuncunun ya da bir olayın atadığı kumandan korunur.
	if kis_onceki != "" and kis_onceki != str(a.get("taban_kumandan", b.get("kumandan", ""))) and KUMANDAN.has(kis_onceki) and _kisi_uygun(kis_onceki):
		_kumandan_koy(a, kis_onceki)
	elif kis != "" and not _kisi_uygun(kis):
		a["kumandan"] = ""; a["kumandan_ad"] = "Vekâleten bir ferik"; a["ozellik"] = [0, 0, 0]
	else:
		a["kumandan"] = kis; a["kumandan_ad"] = str(q.get("kumandan_ad", b.get("kumandan_ad", ""))); a["ozellik"] = [q["t"], q["s"], q["i"]]
	a["kum_son"] = a["kumandan"]
	_yer_yaz(hid, a)

func _kisi_uygun(kid: String) -> bool:
	var d: String = str(_oku("kisi." + kid, "gorevde"))
	return not (d in ["surgun", "oldu"])

func _kumandan_koy(a: Dictionary, kid: String) -> void:
	a["kumandan"] = kid
	a["kum_son"] = kid
	a["kumandan_ad"] = str((_veri("kisiler").get(kid, {}) as Dictionary).get("ad", kid.capitalize()))
	a["ozellik"] = KUMANDAN.get(kid, [0, 0, 0])

func _bas_hat(f: Dictionary) -> int:
	var b: int = int(f["bas"])
	var L: Array = f["duraklar"]
	for i: int in range(1, b + 1):  # içeride kaybedilmiş vilayet hattı geriye çeker
		if not (L[i]["iller"] as Array).is_empty() and not _bizde(L[i]["iller"]): return maxi(1, i - 1)
	while b < L.size() - 2 and not (L[b + 1]["iller"] as Array).is_empty() and _bizde(L[b + 1]["iller"], true): b += 1
	return b

func _bizde(iller: Array, sahip_de := false) -> bool:
	for il: String in iller:
		if str(_oku("tutan." + il, "OS")) == "OS" and (not sahip_de or str(_oku("sahip." + il, "OS")) == "OS"): return true
	return false

## Yıllar önceki kararlar harbe burada girer. Tarihî yol sıfır noktasıdır.
func _hazirlik(id: String, W: Dictionary) -> Dictionary:
	var g := 0.0; var m := 0.0; var ik := 0.0; var ust := 0.0
	var ek: Dictionary = {}; var cik: Dictionary = {}; var dus: Dictionary = {}; var ned: Array = []
	var ordu: float = _say("ordu", 45)
	var fo: float = ordu - float(W.get("ordu_ref", 45))
	g += clampf(fo * 0.2, -6, 5); m += clampf(fo * 0.15, -5, 4); ust += clampf(fo * 0.35, 0, 9)
	var gec: bool = id != "rus93"
	match _olgu("ordu_reformu"):
		"mektep": g += 2; m += 4; ik += 5; ned.append(["ordu_reformu", "Mektepli subaylar kıtaların başında."])
		"tam": g += 3; m += 5; ik += 9; ust += 4; ned.append(["ordu_reformu", "Manevra görmüş kurmay ve dolu depolar."])
		"yok":
			if gec: m -= 3; ik -= 3; ned.append(["ordu_reformu", "Ordu eski usulde kaldı."])
	if gec:
		match _olgu("silah"):
			"dagitildi": g += 2; m += 3; ned.append(["silah", "Yeni tüfekler neferin elinde."])
			"rumeli":
				ned.append(["silah", "Yeni tüfekler Rumeli kıtalarında."])
				for o: String in ["o2", "o5", "o7"]: _ekle(ek, o, [4, 3, 0])
			"hassa": _ekle(ek, "o1", [5, 3, 0])
			"yok": g -= 1; m -= 2
	# İkmal hatları
	var ref: Dictionary = {}
	var R: Array = {"rus93": [35, 15, 15], "yunan97": [42, 20, 20], "trablus": [45, 22, 22], "balkan": [45, 25, 25]}.get(id, [45, 25, 25])
	ref = {"rumeli": _say("rumeli_ikmal", R[0]) - float(R[0]), "dogu": _say("dogu_ikmal", R[1]) - float(R[1]), "guney": _say("guney_ikmal", R[2]) - float(R[2]), "deniz": _say("donanma", 30) - 30.0}
	for cid: String in W["cepheler"]:
		var f: Dictionary = _ctanim(cid, id)
		cik[cid] = clampf(float(ref.get(str(f.get("bolge", "rumeli")), 0.0)) * 0.4, -8, 14)
	var dy: String = _olgu("demiryolu")
	if id in ["buyuk", "itilaf", "tarafsiz"]:
		match dy:
			"anadolu":
				ned.append(["demiryolu", "Hat Sivas'ı geçti; kaput ve cephane Erzurum'a trenle geliyor."])
				if cik.has("kafkas"): cik["kafkas"] += 12
				if cik.has("irak"): cik["irak"] -= 3
			"ortak", "ingiliz":
				for c: String in ["irak", "filistin"]:
					if cik.has(c): cik[c] += 4
			"yok":
				ned.append(["demiryolu", "Demiryolu yok; doğuya her çuval kağnıyla gidiyor."])
				for c: String in cik: cik[c] -= 5 if c in ["kafkas", "irak", "filistin"] else 0
		if _olgu("hicaz_hatti") in ["yok", "yarim"]:
			if cik.has("hicaz"): cik["hicaz"] -= 8
			if cik.has("filistin"): cik["filistin"] -= 3
	# Rumeli orduları ve Balkan'ın mirası
	var ro: String = _olgu("rumeli_ordusu")
	if id == "balkan":
		if ro in ["tam", "saglam"]:
			ned.append(["rumeli_ordusu", "120 tabur terhis edilmedi, silah altında."])
			_ekle(ek, "o2", [8, 4, 0]); _ekle(ek, "o5", [8, 4, 0]); g += 2; m += 3; ik += 3
		if _olgu("balkan_ittifak") == "catlak":
			ned.append(["balkan_ittifak", "Balkan ittifakı çatlak: devletlerden biri dışarıda."]); dus["makedonya"] = 0.65
		if _olgu("arnavutluk") in ["sadik", "ozerk"]: _ekle(ek, "o7", [4, 5, 3])
	if id in ["buyuk", "itilaf", "tarafsiz"]:
		var bs: String = _olgu("balkan_sonuc")
		if ro == "saglam" or bs == "zafer":
			ned.append(["balkan_sonuc", "Rumeli kolorduları dağılmadı; 1914'e sağlam giriliyor."])
			g += 4; m += 6; ust += 8
			for o: String in ["o1", "o2", "o5"]: _ekle(ek, o, [8, 4, 3])
		elif bs == "beraberlik": g += 2; m += 4; ust += 4; ned.append(["balkan_sonuc", "Balkan'da hat tutuldu; ordunun çekirdeği duruyor."])
		elif ro == "dagildi" and bs == "bozgun": m -= 3
	# Donanma
	var dh: String = _olgu("donanma_hal")
	var don: float = _say("donanma", 30)
	if (dh in ["kucuk", "dretnot"]) and don >= 45:
		ned.append(["donanma_hal", "Denizde çalışır bir filo var."])
		if id == "balkan": dus["makedonya"] = float(dus.get("makedonya", 1.0)) * 0.9
		if id == "trablus": dus["trablus"] = 0.85
		if cik.has("canakkale"): dus["canakkale"] = 0.93
		if id == "rus93": dus["tuna"] = 0.93
	# Hazırlık puanı: ayrı ayrı küçük kalan kararlar birikince düşmanın hesabı bozulur.
	var pu: Dictionary = _hazirlik_puani(id)
	for cid: String in pu["cephe"]:
		if cik.has(cid): dus[cid] = float(dus.get(cid, 1.0)) * float(pu["cephe"][cid])
	ned.append_array(pu["nedenler"])
	return {"hep": [clampf(g, -10, 11), clampf(m, -10, 14), clampf(ik, -10, 20)], "ust": clampf(ust, 0, 14), "ek": ek, "ik": cik, "dus": dus, "nedenler": ned, "puan": pu["puan"]}

## Yılların hazırlığını tek ölçüye toplar: {puan, cephe:{id: düşman çarpanı}, nedenler}. Tarihî oyunda puan eşiğin altında kalır, çarpan 1'dir.
func _hazirlik_puani(id: String) -> Dictionary:
	var p := 0.0; var ned: Array = []; var c: Dictionary = {}
	match id:
		"rus93":
			var ri: float = _say("rumeli_ikmal", 35)
			if ri >= 40: p += 1.0; ned.append(["rumeli_ikmal", "Rumeli hattında trenler işliyor, ambarlar dolu."])
			if ri >= 50: p += 1.0
			if _olgu("kumanda_93") == "serdar": p += 1.5; ned.append(["kumanda_93", "Harbi Yıldız'ın telgrafı değil, serdar idare ediyor."])
			elif _olgu("kumanda_93") == "meclis": p += 0.5
			if not (_olgu("bulgar_1876") in ["kiyim", "yok"]): p += 0.5
			if _olgu("iflas") == "anlasmali": p += 1.0; ned.append(["iflas", "Alacaklıyla anlaşıldı; tüfek ve fişek veresiye geldi."])
			if _say("iliski.IN", 0) >= 15: p += 0.5
			if _say("hazine", 30) >= 45: p += 0.5
			var o := 0.0
			for a: String in ["o2", "o5", "o7"]:
				var A: Dictionary = _ordular().get(a, {})
				o += float(A.get("guc", 0)) - float((_veri("ordular").get(a, {}) as Dictionary).get("guc", 0))
			p += clampf(o / 10.0, -1.0, 1.5)
			c["tuna"] = clampf(1.0 - 0.11 * maxf(0.0, p - 1.0), 0.55, 1.0)
			c["kafkas93"] = clampf(1.0 - 0.04 * maxf(0.0, p - 1.0) - (0.06 if _say("dogu_ikmal", 15) >= 25 else 0.0), 0.75, 1.0)
		"balkan":
			match _olgu("ordu_reformu"):
				"tam": p += 2.0
				"mektep": p += 1.0
			if _olgu("silah") in ["dagitildi", "rumeli"]: p += 1.5
			if _olgu("rumeli_ordusu") in ["tam", "saglam"]: p += 3.0
			if _olgu("balkan_ittifak") == "catlak": p += 2.5
			if _olgu("arnavutluk") in ["sadik", "ozerk"]: p += 1.0
			var ri: float = _say("rumeli_ikmal", 45)
			if ri >= 45: p += 1.0; ned.append(["rumeli_ikmal", "Şark Demiryolu taburları gününde indirdi."])
			if ri >= 65: p += 1.0
			var od: float = _say("ordu", 38)
			if od >= 45: p += 1.0; ned.append(["ordu", "Kadrolar dolu, redif talimli."])
			if od >= 60: p += 1.0
			if _olgu("donanma_hal") in ["kucuk", "dretnot"] and _say("donanma", 30) >= 45: p += 0.5
			c["trakya"] = clampf(1.0 - 0.07 * (p - 9.8), 0.72, 1.14)
			c["makedonya"] = clampf(1.0 - 0.07 * (p - 9.8), 0.72, 1.14)
			c["arnavutluk"] = clampf(1.0 - 0.03 * (p - 8.0), 0.8, 1.0)
	return {"puan": p, "cephe": c, "nedenler": ned}

func _ekle(ek: Dictionary, o: String, d: Array) -> void:
	var e: Array = ek.get(o, [0.0, 0.0, 0.0])
	ek[o] = [float(e[0]) + float(d[0]), float(e[1]) + float(d[1]), float(e[2]) + float(d[2])]

# ───────────── formüller (motor.py) ─────────────
static func _m(x: float) -> float: return 0.5 + x / 200.0

func _cephedekiler(hid: String, cid: String) -> Array:
	var r: Array = []
	var O: Dictionary = _ordular()
	for oid: String in O:
		var a: Dictionary = O[oid]
		if str(a.get("harp", "")) == hid and str(a.get("cephe", "")) == cid:
			a["id"] = oid
			if str(a.get("kumandan", "")) != str(a.get("kum_son", "")) : _kumandan_koy(a, str(a["kumandan"]))
			if not a.has("ozellik"): a["ozellik"] = [0, 0, 0]
			if not a.has("ust"): a["ust"] = float(a["guc"]) * 1.05
			r.append(a)
	return r

static func _top(o: Array, ad: String) -> float:
	var g := 0.0; var s := 0.0
	for a: Dictionary in o: g += float(a["guc"]); s += float(a[ad]) * float(a["guc"])
	return s / maxf(0.1, g)

static func _guc(o: Array) -> float:
	var g := 0.0
	for a: Dictionary in o: g += float(a["guc"])
	return g

static func _kislik(o: Array) -> bool: return _guc(o) > 0.0 and _top(o, "ikmal") >= 50.0

func _hesap(f: Dictionary, H: Dictionary, t: int, o: Array, durus: String, r := 1.0) -> Dictionary:
	var L: Array = f["duraklar"]
	var n: int = L.size(); var h: int = int(H["hat"])
	var tk: Array = f["takvim"]
	var s: Array = tk[mini(t, tk.size() - 1)]
	var D0: float = float(s[0]); var niyet: String = str(s[1]); var kis: bool = int(s[2]) == 1
	if t in H.get("tepki", []): D0 *= 0.33
	var uz: int = maxi(0, int(H["bas"]) - h); var il: int = maxi(0, h - int(H["bas"]))
	var D: float = maxf(2.0, (D0 * float(H["dc"]) - float(H["hasar"])) * maxf(0.3, 1.0 - float(f["uzama"]) * uz) * (1.0 + float(f["derin"]) * il))
	for k: Dictionary in H["kusatma"]: D *= 1.0 - float(k["bag"])
	var B := 0.0
	for a: Dictionary in o:
		B += float(a["guc"]) * _m(a["moral"]) * _m(a["ikmal"]) * (1.0 + float(a["ozellik"][0 if durus == "taarruz" else 1]) / 100.0)
	B *= float(DUR[durus]) * (1.0 - 0.05 * il) * float({"rahat": 1.18, "cetin": 0.92}.get(str(oyun.durum.d.get("zorluk", "olagan")), 1.0))
	var arz: String = L[h]["arazi"]
	var kisk: float = 1.0 - float(KIS[arz]) if kis else 1.0
	if niyet == "T":
		D *= kisk
		if durus != "taarruz": B *= 1.0 + float(ARZ[arz]) * (1.5 if h == 0 else 1.0) + float(H["siper"])
		else: B *= kisk
	elif durus == "taarruz":
		var ar2: String = L[mini(h + 1, n - 1)]["arazi"]
		D *= 1.0 + float(ARZ[ar2]) * 0.8
		var k2: float = float(KIS[ar2]) if kis else 0.0
		B *= 1.0 - k2 * (0.4 if _kislik(o) else 1.0)
	B = maxf(B, 0.5) * r
	var d: float = K * (B - D) / (B + D) * float(TEMAS[durus + niyet])
	if (B >= 3.0 * D and durus == "taarruz") or (D >= 3.0 * B and niyet == "T"): d *= 1.25
	if durus != "taarruz" and d > 0: d *= 0.5
	if durus == "taarruz" and niyet == "S" and d < 0: d *= 0.4
	return {"d": clampf(d, -300, 300), "B": B, "D": D, "niyet": niyet, "kis": kis, "arz": arz}

func _kayiplar(W: Dictionary, f: Dictionary, x: Dictionary, durus: String) -> Array:
	var y: float = float(YOG[durus + str(x["niyet"])]); var sid: float = float(W["siddet"]) * float(f.get("sid", 1))
	return [0.12 * y * float(x["D"]) * sid * (1.25 if durus == "taarruz" else 0.9), 0.12 * y * float(x["B"]) * sid * (1.25 if x["niyet"] == "T" else 0.9)]

func _rng(hid: String, cid: String, t: int) -> RandomNumberGenerator:
	var r := RandomNumberGenerator.new()
	var toh: Variant = (durum.get("d") as Dictionary).get("tohum", 0)
	r.seed = hash("%s|%s|%s|%d" % [str(toh), hid, cid, t])
	return r

func _cephe_turu(hid: String, W: Dictionary, cid: String, f: Dictionary, H: Dictionary, o: Array) -> Dictionary:
	var h: Dictionary = hal[hid]
	var t: int = int(h["t"]); var ay: float = float(W["ay"]); var durus: String = H["durus"]
	var L: Array = f["duraklar"]; var n: int = L.size()
	var x: Dictionary = _hesap(f, H, t, o, durus, _rng(hid, cid, t).randf_range(0.92, 1.08))
	var d: float = x["d"]; var B: float = x["B"]; var D: float = x["D"]; var niyet: String = x["niyet"]; var arz: String = x["arz"]
	var kk: Array = _kayiplar(W, f, x, durus)
	var kb: float = kk[0]; var kd: float = kk[1]
	var G: float = maxf(0.1, _guc(o)); var has := 0.0
	var kisdag: bool = x["kis"] and arz in ["dag", "kale"]
	for a: Dictionary in o:
		var hs: float = float(a["guc"]) * (maxf(0, 45.0 - float(a["ikmal"])) / 45.0 * 0.12 + (0.05 if kisdag and not _kislik(o) else 0.0)) * minf(1.5, sqrt(ay))
		has += hs
		a["guc"] = float(a["guc"]) - minf(float(a["guc"]) * 0.7, kb * float(a["guc"]) / G + hs)
	H["hasar"] = 0.5 * (float(H["hasar"]) + kd)
	if niyet == "S" and durus == "tut": H["baski"] = float(H["baski"]) * 0.75
	H["siper"] = minf(0.15, float(H["siper"]) + 0.05) if durus == "tut" else 0.0
	var bas: float = float(H["baski"]) + d
	if durus != "taarruz": bas = minf(bas, 60)
	var olay: Array = []; var mor: float = _top(o, "moral"); var adim := 0
	var bizim_guc: Callable = func(p: Dictionary, q: Dictionary) -> bool: return float(p["guc"]) > float(q["guc"])
	while bas <= -100.0 and int(H["hat"]) > 0 and adim > -3:
		var i: int = int(H["hat"])
		H["hat"] = i - 1; adim -= 1
		bas = (bas + 100.0) * (1.0 if D >= 3.0 * B else 0.6)
		var du: Dictionary = L[i]
		if du["arazi"] == "kale" and du.has("kale") and not o.is_empty():
			var s2: Array = o.duplicate(); s2.sort_custom(bizim_guc)
			var g: Dictionary = s2[0]; var kale: Dictionary = du["kale"]
			var p: float = minf(float(kale["garnizon"]), float(g["guc"]) * 0.4)
			g["guc"] = float(g["guc"]) - p
			(H["kusatma"] as Array).append({"durak": i, "ad": du["ad"], "guc": p, "kalan": int(kale["omur"]) + (2 if float(g["ikmal"]) >= 50 else 0), "bag": float(kale["bag"])})
			olay.append("%s kuşatıldı; içeride %s nefer var." % [du["ad"], _sayi(p * BIN)])
			if kale.has("acik"): _isgal(f, {"ad": du["ad"], "iller": kale["acik"]}, false, hid)
		else:
			olay.append("%s elden çıktı, hat %s önünde kuruluyor." % [du["ad"], L[i - 1]["ad"]])
			_isgal(f, du, false, hid)
		for a: Dictionary in o: a["moral"] = clampf(float(a["moral"]) - 7, 5, 100); a["ikmal"] = clampf(float(a["ikmal"]) - 5, 5, 100)
		if mor < 32 and adim > -3: bas -= 55
	if int(H["hat"]) == 0 and adim < 0 and not H["sonhat"]:
		H["sonhat"] = true; bas = maxf(-30, bas)
		olay.append("Son hat: %s. Arkada başka hat yok." % L[0]["ad"])
		var top: float = maxf(1, _guc(o))
		for a: Dictionary in o:
			a["moral"] = clampf(float(a["moral"]) + 12, 30, 100)
			a["ikmal"] = clampf(float(a["ikmal"]) + 10, 30, 100)
			a["guc"] = float(a["guc"]) * (1.0 + 10.0 / top)
	if int(H["hat"]) == 0 and bas <= -100.0:
		bas = -100; H["cokus"] = true; olay.append("%s yarıldı. Cephe çöktü." % L[0]["ad"])
	while bas >= 100.0 and int(H["hat"]) < n - 1 and adim < 3:
		H["hat"] = int(H["hat"]) + 1; adim += 1
		bas = (bas - 100.0) * (1.0 if B >= 3.0 * D else 0.6)
		var dv: Dictionary = L[int(H["hat"])]
		for a: Dictionary in o: a["moral"] = clampf(float(a["moral"]) + 6, 5, 100)
		olay.append("%s hattına girildi." % str(dv["ad"]).trim_suffix(" hattı"))
		_isgal(f, dv, true, hid)
		for k: Dictionary in (H["kusatma"] as Array).duplicate():
			if int(k["durak"]) <= int(H["hat"]):
				(H["kusatma"] as Array).erase(k)
				var s3: Array = o.duplicate(); s3.sort_custom(bizim_guc)
				if not s3.is_empty(): s3[0]["guc"] = float(s3[0]["guc"]) + float(k["guc"])
				olay.append("%s kuşatması yarıldı, garnizon kurtuldu." % k["ad"])
	if int(H["hat"]) == n - 1: bas = minf(bas, 60)
	if adim != 0: H["siper"] = 0.0
	if adim == 0 and niyet == "T" and durus != "oyala" and d > -25:
		for a: Dictionary in o: a["moral"] = clampf(float(a["moral"]) + 3, 5, 100)
	for k: Dictionary in (H["kusatma"] as Array).duplicate():
		k["kalan"] = int(k["kalan"]) - 1
		if int(k["kalan"]) <= 0:
			(H["kusatma"] as Array).erase(k)
			olay.append("%s teslim oldu." % k["ad"]); bas -= 140.0 * float(k["bag"])
			_isgal(f, L[int(k["durak"])], false, hid)
			if str(k["ad"]).begins_with("Plevne"): _olgu_koy("plevne", "dustu", "Plevne düştü.", hid)
			for a: Dictionary in o: a["moral"] = clampf(float(a["moral"]) - 9, 5, 100)
	if int(H["hat"]) == 0: bas = maxf(-100, bas)
	H["baski"] = bas
	var tav: float = float(f["ikmal"]) + (20.0 if h["oncelik"] == cid else 0.0) - 6.0 * maxi(0, int(H["hat"]) - int(H["bas"])) - (12.0 if kisdag and not _kislik(o) else 0.0) + float(H["ik"])
	for a: Dictionary in o:
		a["moral"] = clampf(float(a["moral"]) + (50.0 - float(a["moral"])) * 0.05 - (3.0 if float(a["ikmal"]) < 30 else 0.0) - minf(6, (kb + has) / 6.0), 5, 100)
		a["ikmal"] = clampf(float(a["ikmal"]) + (clampf(tav + float(a["ozellik"][2]), 5, 100) - float(a["ikmal"])) * 0.5, 5, 100)
	(H["tarih"] as Array).append(int(H["hat"]))
	h["kayip_biz"] = float(h["kayip_biz"]) + kb + has; h["kayip_dusman"] = float(h["kayip_dusman"]) + kd
	var yon: String = "ileri" if adim > 0 else ("geri" if adim < 0 else "tutunma")
	return {"cephe": cid, "harp": hid, "ad": f["ad"], "yon": yon, "adim": adim, "d": roundi(d), "B": B, "D": D, "hat": int(H["hat"]), "baski": roundi(bas), "durus": durus, "niyet": niyet,
		"metin": _rapor_metni(f, H, adim, d, durus, niyet, x["kis"], has, kb), "kayip_biz": roundi((kb + has) * BIN / 100.0) * 100, "kayip_dusman": roundi(kd * BIN / 100.0) * 100, "olaylar": olay}

func _rapor_metni(f: Dictionary, H: Dictionary, adim: int, d: float, durus: String, niyet: String, kis: bool, has: float, kb: float) -> String:
	var yer: String = f["duraklar"][int(H["hat"])]["ad"]
	var on: String = f["duraklar"][mini(int(H["hat"]) + 1, (f["duraklar"] as Array).size() - 1)]["ad"]
	var dus: String = DEVLET.get(str(f.get("dusman", "")), "Düşman")
	var s: String
	if H["cokus"]: s = "Hat tutmadı. Kıtalar dağınık halde geri akıyor; %s için yol açık." % dus
	elif adim <= -2: s = "%s iki günde aşılmaz denen mevzileri aştı. Ordu ancak %s önünde durabildi." % [dus, yer]
	elif adim < 0: s = "%s bastırdı, hat bozuldu. Yeni hat %s." % [dus, yer]
	elif adim >= 2: s = "Düşman çözüldü; süvari önde, ordu %s hattına vardı." % yer.trim_suffix(" hattı")
	elif adim > 0: s = "Taarruz tuttu. Bayrak %s hattında." % yer.trim_suffix(" hattı")
	elif durus == "taarruz" and d < 0: s = "%s yönündeki taarruz tel örgü ve ateş altında kaldı; kıtalar çıktıkları sipere döndü." % on
	elif durus == "taarruz": s = "Taarruz yer kazandı ama hattı yarmadı. %s hâlâ karşımızda." % on
	elif durus == "oyala": s = "Artçılar çarpışa çarpışa çekiliyor, asıl kuvvet yıpranmadan duruyor."
	elif niyet == "T" and d >= 0: s = "%s üst üste yüklendi, %s dayandı." % [dus, yer]
	elif niyet == "T": s = "%s mevzileri dövülüyor. Hat duruyor ama siperler seyreliyor." % yer
	else: s = "Cephe sessiz. %s hattında devriye ateşi ve kazma sesi var." % yer.trim_suffix(" hattı")
	if kis and has > 0.8: s += " Kar düştü; donan nefer, vurulandan az değil." if has > kb * 0.5 else " Kış bastırdı, kaput yetişmiyor."
	elif has > kb and has > 0.5: s += " Hastalık ve açlık kurşundan çok can alıyor."
	return s

## Hat değişince durağın vilayetleri işgalle el değiştirir; kimin olacağını masa belirler.
func _isgal(f: Dictionary, du: Dictionary, bizim: bool, hid: String) -> void:
	var e: Array = []
	for il: String in du["iller"]:
		var tutan: String = str(_oku("tutan." + il, "OS")); var sahip: String = str(_oku("sahip." + il, "OS"))
		var yeni: String = "OS" if bizim else (sahip if sahip != "OS" else str((f.get("il_dusman", {}) as Dictionary).get(il, f.get("dusman", _tanim(hid).get("dusman", "RU")))))
		if not bizim and tutan != "OS": continue
		if tutan != yeni: e.append({"t": "il", "id": il, "v": yeni, "isgal": true})
	_uygula(e, ("%s cephesinde %s alındı." if bizim else "%s cephesinde %s kaybedildi.") % [f["ad"], du["ad"]], hid)

# ───────────── tur ─────────────
## Zamanı gelmiş bütün harplerin turunu oynatır (yoksa en yakın olanı).
func tur() -> Array:
	var L: Array = hazir()
	if L.is_empty():
		var en: String = ""
		for id: String in suren():
			if en == "" or float(hal[id]["sonraki"]) < float(hal[en]["sonraki"]): en = id
		if en != "": L = [en]
	var r: Array = []
	for id: String in L: r.append_array(_harp_turu(id))
	return r

func _harp_turu(hid: String) -> Array:
	var h: Dictionary = hal[hid]; var W: Dictionary = _tanim(hid); var r: Array = []
	if h["son"]: bitir(hid); return r
	var t: int = int(h["t"]); var O: Dictionary = _ordular(); var ust_ek: Array = []
	# Tarihin o turda getirdikleri: yeni ordular, katılımlar, kendiliğinden sevkler
	var T: Dictionary = _veri("ordular")
	for oid: String in T:
		var q: Dictionary = (T[oid] as Dictionary).get("harpler", {}).get(hid, {})
		if q.has("tur") and int(q["tur"]) <= t and str((O.get(oid, {}) as Dictionary).get("harp", "")) != hid:
			_seferber(hid, oid, q, h["haz"], O); ust_ek.append("%s kuruldu." % T[oid]["ad"])
	for k: Dictionary in W.get("katilim", []):
		if int(k["tur"]) == t and O.has(k["id"]) and O[k["id"]].get("harp", "") == hid:
			var a: Dictionary = O[k["id"]]
			a["guc"] = float(a["guc"]) + float(k["guc"]); a["ust"] = float(a["ust"]) + float(k["guc"]); a["moral"] = clampf(float(a["moral"]) + float(k.get("moral", 0)), 5, 100)
	for s: Array in W.get("sevk", []):
		if int(s[0]) == t and O.has(s[1]) and O[s[1]].get("harp", "") == hid and O[s[1]].get("cephe", "") == "yedek":
			var a: Dictionary = O[s[1]]
			a["cephe"] = "yolda"; a["hedef"] = s[2]; a["yol"] = int(s[3])
			if not a.get("elle", false): ust_ek.append("%s ihtiyattan %s cephesine sevk edildi." % [T[s[1]]["ad"], _ctanim(s[2], hid)["ad"]])
	for oid: String in O:
		var a: Dictionary = O[oid]
		if a.get("harp", "") == hid and a.get("cephe", "") == "yolda":
			if int(a["yol"]) <= 0: a["cephe"] = a["hedef"]; a["hedef"] = ""; _yer_yaz(hid, a)
			else: a["yol"] = int(a["yol"]) - 1
	# Sarıkamış: ordu karda kaldıysa Kafkas ordusunun çoğu yoktur
	if hid == "buyuk" and t == 1 and _olgu("sarikamis") == "felaket" and O.has("o3"):
		var a: Dictionary = O["o3"]
		a["guc"] = minf(float(a["guc"]), float(a["bas_guc"]) * 0.32); a["moral"] = minf(float(a["moral"]), 38)
	var cokus := false
	for cid: String in W["cepheler"]:
		var f: Dictionary = _ctanim(cid, hid); var H: Dictionary = h["cephe"][cid]
		if not _acik(hid, cid): continue
		if not H["acildi"]:
			H["acildi"] = true; H["baski"] = clampf(float(H["baski"]) + float(f.get("acilis_baski", 0)), -95, 95)
		var o: Array = _cephedekiler(hid, cid)
		if cid == "kafkas" and hid == "buyuk" and t == 1 and _guc(o) < 25: H["tepki"] = [1, 2]
		if o.is_empty(): o = [{"id": "mil", "guc": 3.0, "moral": 45.0, "ikmal": 30.0, "ust": 3.0, "ozellik": [0, 0, 0], "cephe": cid}]
		var x: Dictionary = _cephe_turu(hid, W, cid, f, H, o)
		if not ust_ek.is_empty(): x["olaylar"] = ust_ek + (x["olaylar"] as Array); ust_ek = []
		if int(f.get("kap", 0)) > 0 and t == int(f["kap"]) - 1 and int(H["hat"]) >= 1 and not H["cokus"]:
			H["kapali"] = true; H["hat"] = maxi(int(H["hat"]), int(H["bas"])) if int(H["hat"]) >= 2 else int(H["hat"])
			(x["olaylar"] as Array).append("Düşman bir gece sessizce gemilerine bindi. %s cephesi kapandı." % f["ad"])
			x["hat"] = int(H["hat"])
			_olgu_koy("bogaz", "gecilmedi", "Çanakkale geçilmedi.", hid)
			for a: Dictionary in o: if a["id"] != "mil": a["cephe"] = "yedek"
		if H["cokus"] and f.get("payitaht", false):
			cokus = true
			if cid == "canakkale": _olgu_koy("bogaz", "gecildi", "Boğaz geçildi, filo payitahtın önünde.", hid)
		r.append(x)
	_takviye(h, W, hid, O)
	h["t"] = t + 1
	h["sonraki"] = float(h["sonraki"]) + float(W["ay"])
	var mola: Dictionary = W.get("mola", {})  # kış mütarekesi
	if not mola.is_empty() and int(h["t"]) == int(mola["tur"]): h["sonraki"] = float(h["sonraki"]) + float(mola["ay"])
	_skorla(hid)
	(h["defter"] as Array).append({"t": t, "y": int(_say("yil", 0)), "m": int(_say("ay", 0)), "rapor": r})
	if (h["defter"] as Array).size() > 12: (h["defter"] as Array).pop_front()
	if cokus or int(h["t"]) >= int(W["azami_tur"]): h["son"] = true
	if cokus: h["sonraki"] = float(_simdi())
	_yaz_durum(hid)
	# Kısa adımlı harplerde son tur aynı ay biter; uzun adımlılarda mütareke adımın sonunda gelir.
	if h["son"] and int(floor(float(h["sonraki"]) + 0.001)) <= _simdi(): bitir(hid)
	return r

func _acik(hid: String, cid: String) -> bool:
	var f: Dictionary = _ctanim(cid, hid); var H: Dictionary = hal[hid]["cephe"][cid]; var t: int = int(hal[hid]["t"])
	if H["kapali"] or t < int(f.get("ac", 0)): return false
	if int(f.get("kap", 0)) > 0 and t >= int(f["kap"]): return false
	if f.has("ac_olgu") and not H["acildi"] and _olgu(str(f["ac_olgu"][0])) != str(f["ac_olgu"][1]): return false
	return true

func _takviye(h: Dictionary, W: Dictionary, hid: String, O: Dictionary) -> void:
	var ordu: float = _say("ordu", 45)
	var hav: float = ordu * 0.10 * minf(2, sqrt(float(W["ay"]))) * float(W.get("tk", 1))
	var L: Array = []; var T := 0.0
	for oid: String in O:
		var a: Dictionary = O[oid]
		if a.get("harp", "") != hid or not (h["cephe"] as Dictionary).has(str(a.get("cephe", ""))): continue
		var ih: float = (2.0 if a["cephe"] == h["oncelik"] else 1.0) * maxf(0, float(a["ust"]) - float(a["guc"]))
		L.append([a, ih]); T += ih
	if T <= 0: return
	var ver := 0.0
	for p: Array in L:
		var a: Dictionary = p[0]
		var g: float = minf(maxf(0, float(a["ust"]) - float(a["guc"])), hav * float(p[1]) / T)
		a["guc"] = float(a["guc"]) + g; ver += g
	h["borc_ordu"] = float(h["borc_ordu"]) + ver * float(W.get("tkb", 0.25))
	var tam: int = int(h["borc_ordu"])
	if tam > 0:
		h["borc_ordu"] = float(h["borc_ordu"]) - tam
		_uygula([{"t": "kaynak", "id": "ordu", "d": -tam}], "%s orduyu eritti." % W["ad"], hid)

func _skorla(hid: String) -> void:
	var h: Dictionary = hal[hid]; var W: Dictionary = _tanim(hid); var sk := 0.0
	for cid: String in W["agirlik"]:
		var f: Dictionary = _ctanim(cid, hid); var H: Dictionary = h["cephe"][cid]
		var b: float = maxf(1, float(f["bas"])); var N: float = float((f["duraklar"] as Array).size() - 1)
		var ta: Array = H["tarih"] if not (H["tarih"] as Array).is_empty() else [H["hat"]]
		var top := 0.0
		for q: Variant in ta: top += float(q)
		var hh: float = 0.6 * float(H["hat"]) + 0.4 * top / ta.size()
		var v: float = 100.0 * (hh - b) / (b if hh < b else maxf(1, N - b))
		if int(f.get("kap", 0)) > 0 and int(H["hat"]) >= int(b) and H["acildi"]: v = 60
		sk += float(W["agirlik"][cid]) * v
	h["skor"] = sk

# ───────────── harbin sonu ─────────────
## Masayı açtırmadan durdurur (olay metni barışı kendi bağladıysa).
func dur(id: String) -> void: bitir(id, false)

func bitir(id: String, masa := true) -> void:
	if hali(id) != "suruyor": return
	var h: Dictionary = hal[id]; var W: Dictionary = _tanim(id)
	_skorla(id)
	h["durum"] = "bitti"; h["bitis"] = _simdi()
	var O: Dictionary = _ordular()
	for oid: String in O:
		var a: Dictionary = O[oid]
		if str(a.get("harp", "")) != id: continue
		# Harpten kalan iz: ordu yıpranmış ya da pişmiş çıkar; farkın bir kısmı sonraki harbe taşınır.
		var iz: float = clampf((float(a["guc"]) - float(a["bas_guc"])) * 0.25, -6, 6) + clampf(float(h["skor"]) * 0.04, -4, 4)
		a["taban_guc"] = float(a["guc"]) - iz; a["taban_moral"] = float(a["moral"]) - clampf(float(h["skor"]) * 0.08, -6, 6); a["taban_ikmal"] = a["ikmal"]
		a["taban_kumandan"] = a["kumandan"]
		a["harp"] = ""; a["cephe"] = ""; a["hedef"] = ""; a["yol"] = 0
	_yaz_durum(id)
	if not masa: return
	# Hikâyenin kendi hesap olayı bu masayı ileride açacaksa söz onundur; yoksa masa hemen kurulur.
	var hikaye: bool = _hikaye_acar(str(W.get("baris", "")))
	if not (hikaye and id == "balkan"): _sonuc_olgulari(id, h)
	if not hikaye and str(W.get("baris", "")) != "" and oyun.has_method("masa_ac"): oyun.call("masa_ac", str(W["baris"]))

func _hikaye_acar(baris: String) -> bool:
	var simdi: int = _simdi()
	for e: Variant in (oyun.get("veri") as Dictionary).get("olaylar", []):
		if not (e is Dictionary) or (e as Dictionary).get("tur", "") != "zorunlu" or e.get("y") == null: continue
		if int(e["y"]) * 12 + int(e.get("m", 1)) - 1 < simdi: continue
		for s: Variant in e.get("secenek", []):
			for x: Variant in (s as Dictionary).get("etki", []):
				if x is Dictionary and x.get("t", "") == "baris" and x.get("id", x.get("v", "")) == baris: return true
	return false

func _sonuc_olgulari(id: String, h: Dictionary) -> void:
	var sk: int = skor(id)
	match id:
		"rus93":
			var t: int = int(h["cephe"]["tuna"]["hat"])
			_olgu_koy("hat_93", "ayastefanos" if t <= 0 else ("edirne" if t <= 2 else "balkan"), ["Ruslar Ayastefanos'a kadar geldi.", "Ruslar Edirne'de durduruldu.", "Balkan geçitleri tutuldu."][0 if t <= 0 else (1 if t <= 2 else 2)], id)
			if t >= 4: _olgu_koy("plevne", "tuttu", "Plevne düşmedi.", id)
		"yunan97":
			if sk < 0: _olgu_koy("harp_1897", "yenilgi", "Teselya'da yenildik.", id)
		"balkan":
			var tr: int = int(h["cephe"]["trakya"]["hat"]); var mk: int = int(h["cephe"]["makedonya"]["hat"])
			var iyi: bool = tr >= 3 or (mk >= 2 and tr >= 2)
			_olgu_koy("balkan_sonuc", "zafer" if sk >= 25 and tr >= 3 and mk >= 2 else ("beraberlik" if iyi else "bozgun"), "Balkan Harbi'nde ordunun hattı burada durdu.", id)
			var hal_: String = "saglam" if iyi else "dagildi"
			if _olgu("rumeli_ordusu") != hal_:
				_uygula([{"t": "olgu", "id": "rumeli_ordusu", "v": hal_}], "Rumeli orduları Balkan Harbi'nden sağlam çıktı." if iyi else "Rumeli orduları bozgunda dağıldı.", id)

func _yaz_durum(id: String) -> void:
	_ortak("harp")[id] = hali(id)
	_ortak("skor")[id] = skor(id)
	for cid: String in hal[id]["cephe"]:
		var H: Dictionary = hal[id]["cephe"][cid]
		_ortak("baski")[cid] = roundi(float(H["baski"])) if hali(id) == "suruyor" else 0
		var v: int = int(H["hat"]); var ht: Dictionary = _ortak("hat")
		if ht.get(cid) != v:
			if ht.has(cid) and durum.has_method("yaz"): durum.call("yaz", "hat." + cid, v, _neden("", id))
			else: ht[cid] = v

func _yer_yaz(hid: String, a: Dictionary) -> void:
	var cid: String = str(a.get("cephe", ""))
	if not (hal[hid]["cephe"] as Dictionary).has(cid): return
	var L: Array = _ctanim(cid, hid)["duraklar"]
	for i: int in range(int(hal[hid]["cephe"][cid]["hat"]), -1, -1):
		if not (L[i]["iller"] as Array).is_empty(): a["yer"] = L[i]["iller"][0]; return

# ───────────── emirler ─────────────
func emir(cephe_id: String, durus: String) -> void:
	var hid: String = _harbi(cephe_id)
	if hid != "" and DUR.has(durus): hal[hid]["cephe"][cephe_id]["durus"] = durus

## Olaydan gelen baskı: + bizim lehimize.
func baski_ekle(cephe_id: String, d: float) -> void:
	var hid: String = _harbi(cephe_id)
	if hid == "" or hali(hid) != "suruyor":  # harp başlamadıysa ilk günün hesabına yazılır
		_ortak("baski")[cephe_id] = clampi(int(_ortak("baski").get(cephe_id, 0)) + roundi(d), -80, 80)
		return
	var H: Dictionary = hal[hid]["cephe"][cephe_id]
	H["baski"] = clampf(float(H["baski"]) + d, -99, 99)
	_ortak("baski")[cephe_id] = roundi(float(H["baski"]))

func ordu_kaydir(ordu_id: String, cephe_id: String) -> int:
	var a: Dictionary = _ordular().get(ordu_id, {})
	var hid: String = str(a.get("harp", ""))
	if hid == "" or hali(hid) != "suruyor": return -1
	if cephe_id == a.get("cephe", ""): return 0
	if cephe_id in ["yedek", "ihtiyat"]:
		a["cephe"] = "yedek"; a["hedef"] = ""; a["elle"] = true; return 0
	if not (hal[hid]["cephe"] as Dictionary).has(cephe_id): return -1
	var yol: int = _yol(hid, str(a["cephe"]), cephe_id)
	a["cephe"] = "yolda"; a["hedef"] = cephe_id; a["yol"] = yol; a["elle"] = true
	return ceili(yol * float(_tanim(hid)["ay"]))

func _yol(hid: String, kaynak: String, hedef: String) -> int:
	var y: int = int(_ctanim(hedef, hid).get("uzak", 0))
	if kaynak != "yedek" and kaynak != "yolda": y += int(_ctanim(kaynak, hid).get("uzak", 0))
	if hedef == "kafkas" and _olgu("demiryolu") == "anadolu": y -= 1
	return maxi(0, y)

func kumandan(ordu_id: String, kisi_id: String) -> void:
	var a: Dictionary = _ordular().get(ordu_id, {})
	if a.is_empty() or a.get("kumandan", "") == kisi_id: return
	if a.get("harp", "") != "": a["moral"] = clampf(float(a["moral"]) - 3, 5, 100)  # at değiştirmenin bedeli
	_kumandan_koy(a, kisi_id)

## [{id, ad, t, s, i}] — görevde olan ve başka orduya bakmayan kumandanlar.
func kumandan_adaylari(_ordu_id := "") -> Array:
	var r: Array = []; var dolu: Array = []; var O: Dictionary = _ordular(); var Ks: Dictionary = _veri("kisiler"); var y: int = int(_say("yil", 1873))
	for oid: String in O:
		if O[oid].get("harp", "") != "": dolu.append(O[oid].get("kumandan", ""))
	for kid: String in KUMANDAN:
		if not Ks.has(kid) or kid in dolu or not _kisi_uygun(kid): continue
		var dn: Array = (Ks[kid] as Dictionary).get("donem", KDONEM.get(kid, [1873, 1919]))
		if y < int(dn[0]) or y > int(dn[1]): continue
		var z: Array = KDONEM.get(kid, [1873, 1919])
		if y < int(z[0]) or y > int(z[1]): continue
		r.append({"id": kid, "ad": Ks[kid].get("ad", kid), "t": KUMANDAN[kid][0], "s": KUMANDAN[kid][1], "i": KUMANDAN[kid][2]})
	return r
const KDONEM := {"osman_pasa": [1873, 1898], "ahmed_muhtar": [1873, 1912], "edhem_pasa": [1890, 1908], "enver": [1908, 1918], "mustafa_kemal": [1911, 1919], "liman": [1914, 1918], "cemal": [1911, 1918],
	"fahreddin": [1911, 1919], "halil_pasa": [1912, 1918], "goltz": [1885, 1916], "ahmed_izzet": [1900, 1919], "mahmud_sevket": [1900, 1913], "nazim_pasa": [1900, 1913], "ali_riza_pasa": [1900, 1919],
	"mahmud_muhtar": [1897, 1914], "abdullah_pasa": [1900, 1914], "huseyin_avni": [1873, 1876], "riza_pasa": [1885, 1908], "falkenhayn": [1917, 1918], "hafiz_hakki": [1911, 1915], "hasan_izzet": [1908, 1914], "recep_pasa": [1890, 1908],
	"karabekir": [1912, 1919], "suleyman_pasa": [1873, 1878], "abdulkerim_nadir": [1873, 1878], "sukru_pasa": [1905, 1913], "kress": [1914, 1918], "nuri_pasa": [1914, 1919],
	"dervis_pasa": [1873, 1890], "suleyman_askeri": [1911, 1915], "semsi_pasa": [1900, 1908]}

func ikmal_onceligi(cephe_id: String) -> void:
	var hid: String = _harbi(cephe_id)
	if hid != "": hal[hid]["oncelik"] = "" if hal[hid]["oncelik"] == cephe_id else cephe_id

# ───────────── arayüz sözlükleri ─────────────
func _ordu_sozluk(oid: String, hid: String) -> Dictionary:
	var a: Dictionary = _ordular()[oid]; var kid: String = str(a.get("kumandan", "")); var oz: Array = a.get("ozellik", [0, 0, 0])
	return {"id": oid, "ad": (_veri("ordular").get(oid, {}) as Dictionary).get("ad", oid), "guc": roundi(float(a["guc"])), "ust": roundi(float(a.get("ust", a["guc"]))), "moral": roundi(float(a["moral"])), "ikmal": roundi(float(a["ikmal"])),
		"kumandan": kid, "kumandan_ad": a.get("kumandan_ad", ""), "ozellik": oz, "cephe": a.get("cephe", ""), "hedef": a.get("hedef", ""),
		"yolda": a.get("cephe", "") == "yolda",
		"yol_ay": ceili(int(a.get("yol", 0)) * float(_tanim(hid)["ay"])) if a.get("cephe", "") == "yolda" else 0}

func bilgi(id: String) -> Dictionary:
	var W: Dictionary = _tanim(id); var h: Dictionary = _h(id)
	if h.is_empty(): return {}
	var ih: Array = []; var O: Dictionary = _ordular(); var c: Array = []
	for oid: String in O:
		if O[oid].get("harp", "") == id and O[oid].get("cephe", "") in ["yedek", "yolda"]: ih.append(_ordu_sozluk(oid, id))
	for cid: String in W["cepheler"]:
		if _acik(id, cid) or h["cephe"][cid]["acildi"]: c.append(cid)
	return {"id": id, "ad": W["ad"], "dusman": W["dusman"], "dusman_ad": DEVLET.get(W["dusman"], W["dusman"]), "tur": int(h["t"]) - int(h["t0"]) + 1, "azami_tur": int(W["azami_tur"]) - int(h["t0"]), "ay": W["ay"], "skor": skor(id), "durum": h["durum"],
		"kayip_biz": roundi(float(h["kayip_biz"]) * BIN), "kayip_dusman": roundi(float(h["kayip_dusman"]) * BIN), "cepheler": c, "ihtiyat": ih, "oncelik": h["oncelik"], "hazirlik": h["haz"]["nedenler"]}

func cephe(id: String) -> Dictionary:
	var hid: String = _harbi(id)
	if hid == "": return {}
	var h: Dictionary = hal[hid]; var W: Dictionary = _tanim(hid); var f: Dictionary = _ctanim(id, hid); var H: Dictionary = h["cephe"][id]
	var L: Array = f["duraklar"]; var d: Array = []; var ks: Array = []; var ol: Array = []
	for i: int in L.size(): d.append({"ad": L[i]["ad"], "arazi": L[i]["arazi"], "iller": L[i]["iller"], "bizde": i <= int(H["hat"])})
	for k: Dictionary in H["kusatma"]: ks.append({"ad": k["ad"], "kalan": int(k["kalan"]), "durak": int(k["durak"])}); d[int(k["durak"])]["kusatma"] = true
	var o: Array = _cephedekiler(hid, id)
	for a: Dictionary in o: ol.append(_ordu_sozluk(a["id"], hid))
	var x: Dictionary = _hesap(f, H, int(h["t"]), _dolu(o), H["durus"])
	return {"id": id, "ad": f["ad"], "harp": hid, "duraklar": d, "hat": int(H["hat"]), "baslangic": int(H["bas"]), "baski": roundi(float(H["baski"])), "durus": H["durus"], "kis": x["kis"],
		"bizim": {"guc": roundi(_guc(o)), "moral": roundi(_top(o, "moral")), "ikmal": roundi(_top(o, "ikmal")), "ordular": ol},
		"dusman": {"kod": f.get("dusman", ""), "ad": DEVLET.get(f.get("dusman", ""), "Düşman"), "guc": roundi(float(x["D"])), "niyet": x["niyet"]},
		"tahmin": tahmin(id, H["durus"]), "kusatmalar": ks, "harekatlar": _harekatlar(id), "oncelik": h["oncelik"] == id, "bitti": h["durum"] != "suruyor" or not _acik(hid, id), "konum": f["konum"]}

func _dolu(o: Array) -> Array:
	return o if not o.is_empty() else [{"guc": 3.0, "moral": 45.0, "ikmal": 30.0, "ozellik": [0, 0, 0]}]

func tahmin(id: String, durus: String) -> Dictionary:
	var hid: String = _harbi(id)
	var h: Dictionary = hal[hid]; var W: Dictionary = _tanim(hid); var f: Dictionary = _ctanim(id, hid); var H: Dictionary = h["cephe"][id]
	var x: Dictionary = _hesap(f, H, int(h["t"]), _dolu(_cephedekiler(hid, id)), durus)
	var kk: Array = _kayiplar(W, f, x, durus); var d: float = x["d"]; var b: float = float(H["baski"]); var L: Array = f["duraklar"]; var i: int = int(H["hat"])
	var yon := "tutunma"; var s: String
	var ust: float = 100.0 if durus == "taarruz" else 60.0
	if d <= -12 and x["niyet"] == "T":
		yon = "geri"
		var n: int = maxi(1, ceili((100.0 + b) / -d))
		s = ("%s %s düşer." if i > 0 else "%s son hat %s yarılır.") % [_sure(n * float(W["ay"])), L[i]["ad"]]
	elif d >= 12 and durus == "taarruz" and i < L.size() - 1:
		yon = "ileri"
		s = "%s %s hattına girilir." % [_sure(maxi(1, ceili((ust - b) / d)) * float(W["ay"])), str(L[i + 1]["ad"]).trim_suffix(" hattı")]
	elif durus == "taarruz" and d < 0: s = "Taarruz hattı oynatmaz, kan döker."
	else: s = "%s bu dönem tutar." % L[i]["ad"]
	return {"yon": yon, "metin": s, "d": roundi(d), "kayip_biz": roundi(float(kk[0]) * BIN / 100.0) * 100, "kayip_dusman": roundi(float(kk[1]) * BIN / 100.0) * 100}

static func _sure(ay: float) -> String:
	if ay < 1.0: return "Haftalar içinde"
	var n: int = ceili(ay)
	return "%s ayda" % (["", "Bir", "İki", "Üç", "Dört", "Beş", "Altı", "Yedi", "Sekiz", "Dokuz", "On", "On bir", "On iki"][n] if n <= 12 else str(n))

static func _sayi(x: float) -> String:
	var n: int = roundi(x / 100.0) * 100
	return "%d.%03d" % [n / 1000, n % 1000] if n >= 1000 else str(n)

func _harekatlar(cid: String) -> Array:
	var akis: Object = oyun.get("akis") as Object
	if akis != null and akis.has_method("harekatlar"): return akis.call("harekatlar", cid)
	var r: Array = []; var simdi: int = _simdi()
	var L: Variant = (oyun.get("veri") as Dictionary).get("olaylar", [])
	for e: Dictionary in L:
		if e.get("tur", "") != "harekat" or e.get("cephe", "") != cid: continue
		if e.get("y") != null and simdi < int(e["y"]) * 12 + int(e.get("m", 1)) - 1: continue
		if e.get("kosul") != null and not bool(durum.call("tutar", e["kosul"])): continue
		r.append(e["id"])
	return r

## Botların kullandığı akıllı duruş (harp.py: akilli).
func akilli_durus(cid: String) -> String:
	var hid: String = _harbi(cid)
	if hid == "": return "tut"
	var o: Array = _cephedekiler(hid, cid)
	if o.is_empty(): return "tut"
	var f: Dictionary = _ctanim(cid, hid); var H: Dictionary = hal[hid]["cephe"][cid]; var t: int = int(hal[hid]["t"])
	var d1: float = _hesap(f, H, t, o, "taarruz")["d"]; var x: Dictionary = _hesap(f, H, t, o, "tut"); var ni: String = x["niyet"]
	if ni == "S" and d1 > 30 and _top(o, "ikmal") > 30: return "taarruz"
	if ni == "T" and d1 > 60: return "taarruz"
	if ni == "T" and float(x["d"]) < -90 and _top(o, "moral") < 35: return "oyala"
	return "tut"
