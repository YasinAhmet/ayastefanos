"""plan/kosu/ornek.json'u üretir: 02-SOZLESME madde 4 biçiminde, her şeyden en az bir örnek.
Arayüz ve çekirdek ajanları gerçek içerik gelene kadar bununla çalışır."""
import json, os
H = os.path.dirname(os.path.abspath(__file__)); K = json.load(open(os.path.join(H, "..", "03-KAYIT.json"), encoding="utf-8"))
E = json.load(open(os.path.join(H, "..", "..", "game", "data", "events.json"), encoding="utf-8"))
cmp = lambda s, c, v: {"op": "cmp", "c": c, "sol": s, "sag": v}
t = lambda s, k=None: {"k": k, "t": s}
def sec(ad, etki, sonuc, iz, k=None, tarihi=False): return dict(ad=ad, k=k, etki=etki, sonuc=sonuc, iz=iz, tarihi=tarihi)
def olay(id, y, m, tur, baslik, metin, secenek, **x):
    o = dict(id=id, y=y, m=m, bitis=None, tur=tur, baslik=baslik, metin=metin, gorus=[], secenek=secenek, kosul=None, yuva=None,
             cipa=None, yer=None, iplik=None, gorsel=None, alternatif=False, kaynak=[], tarihte=None, ihmal=None, cephe=None); o.update(x); return o
kay = lambda id, d: {"t": "kaynak", "id": id, "d": d}
olg = lambda id, v: {"t": "olgu", "id": id, "v": v}
KAY = [("hazine","Hazine",30,1),("borc","Borç",55,1),("ordu","Ordu",45,1),("donanma","Donanma",60,1),("mesruiyet","Meşruiyet",50,1),("itibar","İtibar",45,1),
       ("subay","Subay hoşnutsuzluğu",10,0),("sanayi","Sanayi",10,0),("dogu_ikmal","Doğu ikmali",15,0),("guney_ikmal","Güney ikmali",15,0),("rumeli_ikmal","Rumeli ikmali",35,0)]
olaylar = [
 olay("ornek_iflas",1875,10,"zorunlu","Faiz günü",[t("Hazinede faizi ödeyecek altın yok. Galata bekliyor, Paris bekliyor. ([[Düyun-u Umumiye]])"),t("Borç bu kadar ağırken kimse yeni kredi açmıyor.",cmp("borc",">=",50))],
  [sec("Faizi yarıya indirdiğinizi ilan edin.",[kay("hazine",12),kay("itibar",-15),olg("iflas","tek_tarafli"),{"t":"sira","id":"ornek_tepki","ay":4}],"Galata'da camlar indi; Londra borsasında Osmanlı tahvili düştü.","1875'te faizi tek taraflı yarıya indirdiniz.",tarihi=True),
   sec("Alacaklıları masaya çağırın.",[kay("hazine",-6),kay("itibar",6),olg("iflas","anlasmali")],"Bankerler geldi, ama ellerinde teminat listesiyle.","1875'te alacaklılarla masaya oturdunuz.",cmp("itibar",">=",40)),
   sec("Sarayın ve donanmanın giderini kesin.",[kay("donanma",-12),kay("mesruiyet",5),olg("iflas","ic_kesinti"),{"t":"kisi","id":"huseyin_avni","alan":"tutum","d":-15}],"Tersanede tezgâhlar durdu.","1875'te donanmanın parasını kestiniz.")],
  cipa="C1",yer="galata",iplik="borc",gorus=[dict(k=None,kisi="maliye_nazir",t="Bugün ödersek yarın maaş yok."),dict(k=cmp("donanma",">=",50),kisi="huseyin_avni",t="Zırhlıları Avrupa'nın gözü önünde bağlayamayız.")],
  kaynak=["ÖRNEK VERİ: kaynak değildir"],tarihte="Örnek satır: tarihte faiz tek taraflı indirildi."),
 olay("ornek_tepki",1876,2,"tepki","Galata'nın cevabı",[t("Bankerler yeni teminat istiyor.")],[sec("Gümrük gelirini gösterin.",[kay("hazine",10),kay("borc",8)],"İmza atıldı.","Gümrükleri teminat gösterdiniz.",tarihi=True),sec("Reddedin.",[kay("mesruiyet",4),{"t":"iliski","id":"FR","d":-10}],"Elçi kapıyı sertçe kapattı.","Galata'yı geri çevirdiniz.")],yer="galata",iplik="borc"),
 olay("ornek_harp",1877,4,"zorunlu","Prut geçildi",[t("Rus ordusu Prut'u geçti.")],[sec("Tuna'yı tutun.",[{"t":"harp","id":"h93","v":"basla"},{"t":"ordu","id":"o_tuna","alan":"moral","d":5}],"Ordu Tuna boyuna yayıldı.","Tuna'yı savundunuz.",tarihi=True),sec("Balkan geçitlerine çekilin.",[{"t":"harp","id":"h93","v":"basla"},{"t":"cephe","id":"tuna","d":-10},{"t":"ordu","id":"o_tuna","alan":"ikmal","d":10}],"Ordu geçitleri kazıyor.","Tuna'yı bırakıp geçitlere çekildiniz.")],cipa="C3",yer="tuna"),
 olay("ornek_plevne",1877,9,"harekat","Plevne'den huruç",[t("Osman Paşa'nın erzağı bitiyor.")],[sec("Huruç emri verin.",[{"t":"ordu","id":"o_tuna","alan":"guc","d":-15},olg("plevne","huruc")],"Gece yarısı köprüye yüründü.","Osman Paşa'ya huruç emri verdiniz."),sec("Son ekmeğe kadar dayansın.",[olg("plevne","dustu")],"Plevne aralıkta düştü.","Plevne'yi yalnız bıraktınız.",tarihi=True)],cephe="tuna",yer="plevne"),
 olay("ornek_barisa",1878,3,"zorunlu","Ayastefanos",[t("Ruslar Yeşilköy'de.",cmp("hat.tuna","<=",2)),t("Ruslar geçitlerde durdu; yine de masa kuruldu.",cmp("hat.tuna",">=",3))],[sec("Masaya oturun.",[{"t":"baris","id":"b1878","v":"ac"}],"Murahhaslar yola çıktı.","Masaya oturdunuz.",tarihi=True)],cipa="C4",yer="ayastefanos"),
 olay("ornek_girisim",1879,1,"girisim","Donanmayı Haliç'ten çıkar",[t("Zırhlılar bağlı duruyor.")],[sec("Kazanları yakın.",[kay("hazine",-8),kay("donanma",8),olg("donanma_hal","kucuk")],"Dumanlar Marmara'da.","Donanmayı Haliç'ten çıkardınız.")],yer="halic",alternatif=True,bitis=[1896,12]),
 olay("ornek_son",1879,6,"zorunlu","Defter kapanıyor",[t("Örnek veri burada biter.")],[sec("Hesabı görün.",[{"t":"son","id":"son","v":"hesap"}],"","Defteri kapattınız.",tarihi=True)]),
]
V = dict(surum=3, kaynaklar=[dict(id=a,ad=b,baslangic=c,gorunur=bool(d),aciklama="") for a,b,c,d in KAY], olgular={k:{x:v[x] for x in("ad","baslangic","degerler")} for k,v in K.items()},
 devletler=E["nations"], iller=[dict(id=p["id"],ad=p["name"],sahip=p["own"],tutan=p["ctl"],bolge=p.get("region"),asayis=60,metin=p.get("text","")) for p in E["provinces"]], yerler=E["landmarks"],
 kisiler={k:dict(ad=v.get("name") or v.get("title") or k,unvan=v.get("title",""),gorsel=v.get("image"),tutum=0,durum="gorevde") for k,v in E["persons"].items()},
 ordular={"o_tuna":dict(ad="Tuna Ordusu",guc=60,moral=55,ikmal=45,yer="tuna",kumandan="osman_pasa"),"o_kafkas":dict(ad="Anadolu Ordusu",guc=45,moral=50,ikmal=30,yer="erzurum",kumandan="ahmed_muhtar")},
 harpler={"h93":dict(ad="93 Harbi",dusman="RU",cepheler=["tuna","kafkas93"],baris="b1878",azami_tur=10)},
 cepheler={"tuna":dict(ad="Tuna ve Balkan",harp="h93",duraklar=["İstanbul","Edirne","Geçitler","Plevne","Tuna"],hat=4,iller=["dogu_rumeli","tuna"],arazi=[1.2,1.0,1.4,1.2,1.1],dusman=[60,70,80,85,85],ordular=["o_tuna"]),
           "kafkas93":dict(ad="Kafkas",harp="h93",duraklar=["Erzurum","Soğanlı","Kars","Sınır"],hat=3,iller=["erzurum","kars"],arazi=[1.3,1.3,1.4,1.0],dusman=[50,55,60,60,55],ordular=["o_kafkas"])},
 barislar={"b1878":dict(ad="Ayastefanos",karsi="RU",harp="h93",maddeler=[dict(id="kars",ad="Kars ve Batum Rusya'ya",israr=30,yumusat=15,etki=[{"t":"il","id":"kars","v":"RU","isgal":False},olg("elviye","rus")],yumusak=[olg("elviye","bolunmus")],yumusak_ad="Yalnız Batum"),dict(id="tazminat",ad="Harp tazminatı",israr=15,yumusat=8,etki=[kay("borc",20)],yumusak=[kay("borc",10)],yumusak_ad="Taksitli tazminat")])},
 dunya=[dict(id="berlin_kongresi",y=1878,m=6,ad="Berlin'de kongre",metin="Büyük Devletler Berlin'de toplandı.",etki=[],kayma=0)], olaylar=olaylar,
 sonlar={"ornek":dict(ad="Örnek Son",sira=99,k=None,metin="Örnek veri bitti.",eksenler={})}, gazete=[dict(y=1875,k=None,t="Örnek manşet: Tahviller düştü.")], nufus=E["population"], sozluk=E["codex"])
json.dump(V, open(os.path.join(H, "ornek.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(olaylar), "olay,", os.path.getsize(os.path.join(H, "ornek.json"))//1024, "KB")
