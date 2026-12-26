import sys; sys.path.insert(0,'/tmp/claude-0/s/355775813555/scratchpad')
from motor import *
import collections
T,S='T','S'
def D(*a): return list(a)+['',0,0,0][len(a)-1:] if False else a
def d(ad,arz,il='',om=0,gr=0,bg=0): return (ad,arz,il,om,gr,bg)
W={}
W['rus93']=dict(ay=1,siddet=1,tk=1,fr={
 'tuna':dict(uzama=.08,bas=5,ikmal=50,durak=[d('Çatalca–Ayastefanos','siper'),d('Edirne','kale','edirne tekfurdagi',1,8,.1),d('Filibe–Balkan güneyi','ova','dogu_rumeli'),d('Şıpka–Balkan geçitleri','dag'),d('Plevne–Lom','kale','tuna',5,20,.35),d('Tuna hattı','nehir','dobruca'),d('Eflak kıyısı','ova')],
  derin=.25,takvim=[(60,S,0),(85,S,0),(155,T,0),(205,T,0),(130,T,0),(135,T,0),(105,S,0),(115,S,0),(270,T,1),(340,T,1)]),
 'kafkas93':dict(uzama=.12,bas=3,ikmal=42,durak=[d('Erzincan–Bayburt','dag'),d('Erzurum–Deveboynu','kale','erzurum',3,8,.25),d('Kars','kale','kars',1,8,.2),d('Ardahan–Bayazıt hududu','dag'),d('Gümrü–Ahıska','dag'),d('Tiflis yolu','dag','kafkasya')],
  derin=.2,takvim=[(30,S,0),(62,T,0),(33,T,0),(28,S,0),(30,S,0),(36,S,0),(50,T,0),(112,T,1),(20,T,1),(18,S,1)])})
W['yunan97']=dict(ay=.25,siddet=.10,tk=.3,fr={
 'teselya':dict(derin=.05,bas=1,ikmal=62,durak=[d('Serfiçe–Selanik yolu','dag'),d('Alasonya–Milona','dag'),d('Yenişehir','ova','teselya'),d('Farsala–Velestin','ova'),d('Dömeke','tepe'),d('Lamia–Furka','dag')],
  takvim=[(28,T,0),(22,S,0),(20,S,0),(17,S,0),(16,S,0),(18,S,0)])})
W['trablus']=dict(ay=2,siddet=.25,tk=.05,fr={
 'trablus':dict(uzama=.35,derin=.4,bas=3,ikmal=34,durak=[d('Fizan–Kufra','col'),d('İç vahalar','col','trablusgarp'),d('Derne–Aziziye siperleri','siper'),d('Kıyı kasabaları','ova'),d('Rıhtım: köprübaşı atıldı','deniz')],
  takvim=[(22,T,0),(14,T,0),(13,T,0),(14,S,0),(15,T,0),(16,T,0),(17,S,0)])})
W['balkan']=dict(ay=.5,siddet=.9,tk=.55,fr={
 'trakya':dict(uzama=.12,bas=4,ikmal=42,durak=[d('Çatalca–Bolayır','siper'),d('Çorlu–Tekfurdağı','ova','tekfurdagi'),d('Lüleburgaz–Pınarhisar','nehir'),d('Kırkkilise–Edirne','kale','edirne gumulcine',9,13,.2),d('Meriç–Tunca hududu','tepe'),d('Filibe yolu','dag','dogu_rumeli'),d('Sofya yolu','dag','tuna')],
  takvim=[(66,T,0),(72,T,0),(66,T,0),(50,T,1),(44,S,1),(48,S,1),(54,S,1),(56,S,0)]),
 'makedonya':dict(uzama=.08,bas=4,ikmal=40,durak=[d('Arnavutluk dağları','dag'),d('Manastır–Kesriye','tepe','manastir kesriye'),d('Selanik–Vardar','ova','selanik serez'),d('Üsküp–Kumanova','tepe','uskup'),d('Kosova hududu','tepe','kosova'),d('Niş yolu','tepe','nis')],
  takvim=[(82,T,0),(86,T,0),(74,T,0),(50,T,1),(40,S,1),(40,S,1),(42,S,1),(42,S,0)]),
 'arnavutluk':dict(uzama=.10,bas=2,ikmal=34,durak=[d('Avlonya–Berat','dag'),d('Yanya–İşkodra','kale','yanya iskodra',9,10,.3),d('Narda–Taraboş hududu','dag'),d('Preveze–Bar','tepe'),d('Çetine–Agrinyo','dag')],
  takvim=[(26,T,0),(34,T,0),(36,T,0),(36,T,1),(30,S,1),(36,T,1),(42,T,1),(44,T,0)])})
W['buyuk']=dict(ay=4,siddet=1.25,tk=1.5,tkb=.10,fr={
 'kafkas':dict(derin=.2,bas=3,ikmal=34,durak=[d('Sivas–Kızılırmak','dag'),d('Erzincan–Trabzon','dag','trabzon'),d('Erzurum–Van','kale','erzurum van bitlis'),d('Köprüköy hududu','dag'),d('Sarıkamış–Kars','kale','kars'),d('Ardahan–Batum','dag','batum'),d('Tiflis–Bakü','dag','kafkasya')],
  takvim=[(42,T,1),(44,T,0),(42,S,0),(62,T,1),(56,T,0),(52,T,0),(46,S,1),(24,S,0),(16,S,0),(6,S,1),(7,S,0),(9,S,0)]),
 'canakkale':dict(sid=2.2,bas=4,ikmal=62,ac=1,kap=4,durak=[d('Marmara: filo payitaht önünde','deniz'),d('Bolayır–Kilitbahir','tepe'),d('Conkbayırı–Alçıtepe','tepe'),d('Kıyı siperleri','siper'),d('Boğaz ağzı: tabya ve mayın','siper'),d('Adalar','deniz','ege_adalari')],
  takvim=[(0,S,0),(112,T,0),(104,T,0),(40,S,1)]),
 'irak':dict(uzama=.10,bas=5,ikmal=30,durak=[d('Musul önü','dag'),d('Samarra','ova'),d('Bağdat–Selmanıpak','nehir','bagdat'),d('Kut','nehir'),d('Kurna–Amara','nehir'),d('Basra–Fav','ova','basra'),d('Ahvaz','col')],
  takvim=[(21,T,0),(14,T,0),(17,T,0),(18,S,0),(16,S,0),(20,S,0),(36,T,0),(25,T,0),(24,S,0),(24,S,0),(24,S,0),(20,T,0)]),
 'filistin':dict(uzama=.03,derin=.45,bas=4,ikmal=38,durak=[d('Halep–Amanos','dag'),d('Şam–Humus','ova','suriye beyrut'),d('Nablus–Şeria','tepe'),d('Gazze–Birüssebi','siper','kudus'),d('el-Ariş–Sina','col'),d('Kanal boyu','siper'),d('Kahire yolu','ova','misir')],
  takvim=[(34,S,0),(36,S,0),(34,S,0),(36,S,0),(38,S,0),(42,S,0),(50,T,0),(28,T,0),(40,S,0),(80,T,0),(36,T,0),(160,T,0)]),
 'hicaz':dict(uzama=.25,bas=4,ikmal=30,ac=4,durak=[d('Maan–Tebük','col'),d('Medain Salih hattı','col'),d('Medine','kale','hicaz',9,8,.4),d('Rabiğ–Bedir','col'),d('Mekke–Taif–Cidde','ova')],
  takvim=[(0,S,0)]*4+[(25,T,0),(24,T,0),(12,T,0),(11,S,0),(12,T,0),(12,S,0),(13,S,0),(14,T,0)])})
W['itilaf']=dict(ay=4,siddet=1.25,tk=1.5,tkb=.10,fr={
 'trakya15':dict(bas=3,uzama=.08,derin=.35,ikmal=52,durak=[d('Çatalca','siper'),d('Çorlu–Tekfurdağı','ova','tekfurdagi'),d('Edirne','kale','edirne',3,12,.3),d('Meriç','nehir'),d('Gümülcine','tepe','gumulcine'),d('Filibe','dag','dogu_rumeli'),d('Sofya','dag','tuna')],
  takvim=[(64,T,1),(58,T,0),(48,S,0),(44,S,1),(46,T,0),(42,S,0),(40,S,1),(34,S,0),(14,S,0)]),
 'selanik16':dict(bas=1,uzama=.08,derin=.10,ikmal=46,durak=[d('Selanik çevresi','siper'),d('Vardar–Struma','nehir'),d('Dobropolje','dag'),d('Üsküp','tepe','uskup manastir'),d('Niş','tepe','nis')],
  takvim=[(30,S,1),(28,T,0),(28,S,0),(27,S,1),(26,S,0),(25,S,0),(24,S,1),(20,S,0),(10,S,0)])})
W['tarafsiz']=dict(ay=4,siddet=1.25,tk=1.5,tkb=.10,fr={
 'canakkale':dict(sid=2.2,bas=4,kap=3,ikmal=62,durak=W['buyuk']['fr']['canakkale']['durak'],takvim=[(100,T,0),(84,T,0),(34,S,1)]),
 'kafkas':dict(derin=.2,bas=3,ikmal=34,durak=W['buyuk']['fr']['kafkas']['durak'],takvim=[(56,T,0),(52,T,0),(46,S,1),(24,S,0),(16,S,0),(6,S,1),(7,S,0),(9,S,0)])})
# ordular: id: (guc,moral,ikmal,cephe,t,s,ikm)
def ordular(w,h):
    p=h
    if w=='rus93':
        L=[('o2',62,55,50,'tuna',-10,-8,0),('o7',26,72,50,'tuna',0,20,0),('o1',16,55,55,'tuna',0,0,0),('o5',38,65,50,'yedek',10,0,0),('o3',46,65,46,'kafkas93',10,15,0)]
    if w=='yunan97':
        L=[('o5',50,65,60,'teselya',5,5,3)]
    if w=='trablus': L=[('o9',12,72,30,'trablus',10,15,0)]
    if w=='balkan':
        L=[('o2',57,45,36,'trakya',-5,-5,-5),('o5',60,42,34,'makedonya',-5,0,-5),('o7',27,50,34,'arnavutluk',0,10,0)]
    if w=='buyuk':
        L=[('o3',45,60,38,'kafkas',5,8,0),('o1',45,60,60,'yedek',0,8,0),('o2',36,55,50,'yedek',0,8,0),('o4',34,58,42,'filistin',0,5,5),('o6',18,50,30,'irak',0,5,0),('o8',12,50,35,'hicaz',0,12,0)]
    if w=='itilaf': L=[('o1',45,62,60,'trakya15',0,8,0),('o2',36,57,52,'trakya15',0,8,0),('o5',24,55,50,'selanik16',5,5,0)]
    if w=='tarafsiz': L=[('o3',50,60,46,'kafkas',5,8,0),('o1',50,62,62,'canakkale',0,8,0),('o2',40,57,52,'canakkale',0,8,0)]
    R=[]
    for id,g,mo,ik,y,t,s,i in L:
        e=p.get('ek',{}).get(id,(0,0,0)); e2=p.get('hep',(0,0,0))
        a=A(id,cl(g+e[0]+e2[0],3,100),cl(mo+e[1]+e2[1],5,100),cl(ik+e[2]+e2[2],5,100),y,t,s,i); a.ust=cl(a.guc*1.05+p.get('ust',0),10,100); R.append(a)
        k=p.get('kum',{}).get(id)
        if k: a.t,a.s,a.i=k
    return R
def oyna(w,h,seed,pol,iz=False,sev={}):
    rng=random.Random(seed); X=copy.deepcopy(W[w]); O=ordular(w,h); ordu=h.get('ordu',45)
    H={c:dict(hat=h.get('bas',{}).get(c,f['bas']),bas=h.get('bas',{}).get(c,f['bas']),baski=0,t=0,hasar=0,kusatma=[],dc=h.get('dus',{}).get(c,1),**h.get('H',{}).get(c,{})) for c,f in X['fr'].items()}
    n=max(len(f['takvim']) for f in X['fr'].values()); log=collections.defaultdict(list); kb=kd=0
    for t in range(n):
        for (id,c,su) in sev.get(t,[])+h.get('sevk',{}).get(t,[]):
            for a in O:
                if a.id==id: a.yer='yolda'; a.hedef=c; a.yol=su
        yeni=h.get('yeni',{}).get(t,[])
        for (id,g,mo,ik,c,tt,ss,ii) in yeni:
            a=A(id,g,mo,ik,c,tt,ss,ii); a.ust=g*1.05+h.get('ust',0); O.append(a)
        for a in O:
            if a.yer=='yolda':
                if a.yol<=0: a.yer=a.hedef
                else: a.yol-=1
        cep={c:[a for a in O if a.yer==c] for c in X['fr']}
        ev=h.get('olay',{}).get(t,[])
        for (c,k,v) in ev:
            if k in('baski',): H[c]['baski']+=v
            elif k=='kayip':
                for a in cep[c]: a.guc*=1-v
            elif k=='guc+':
                if cep[c]: cep[c][0].guc+=v; cep[c][0].ust+=v
            elif k=='moral':
                for a in cep[c]: a.moral=cl(a.moral+v,5,100)
            elif k=='ikmal':
                for a in cep[c]: a.ikmal=cl(a.ikmal+v,5,100)
            else: H[c][k]=v
        onc=pol.get('onc',{}).get(t,pol.get('onc',{}).get('*'))
        for c,f in X['fr'].items():
            if t<f.get('ac',0) or (f.get('kap') and t>=f['kap']) or H[c].get('kapali'): continue
            H[c]['t']=t; H[c]['oncelik']=(onc==c)
            du=pol['d'](t,c,f,H[c],cep[c]) if callable(pol['d']) else pol['d'].get(c,{}).get(t,pol['d'].get(c,{}).get('*','tut'))
            if c=='kafkas' and t==1 and sum(a.guc for a in cep[c])<25 and w=='buyuk': H[c]['tepki']=[((1,2),.33)]
            if not cep[c]: 
                a=A('mil',3,45,30,c); a.ust=3; cep[c]=[a]
            r=tur(X,f,H[c],cep[c],du,rng); r['t']=t+1; r['g']=round(sum(a.guc for a in cep[c])); r['m']=round(sum(a.moral*a.guc for a in cep[c])/max(.1,sum(a.guc for a in cep[c]))); r['i']=round(sum(a.ikmal*a.guc for a in cep[c])/max(.1,sum(a.guc for a in cep[c])))
            log[c].append(r); kb+=r['kb']; kd+=r['kd']
            if f.get('kap') and t==f['kap']-1 and H[c]['hat']>=2: H[c]['hat']=4
        ordu=takviye(X,cep,ordu,onc)
    if iz:
        for c in log:
            print('  ',c)
            for r in log[c]: print('     t%2d %-7s/%s B%3d D%3d Δ%+4d hat%d b%+4d güç%3d m%2d i%2d kb%.1f kd%.1f %s'%(r['t'],r['durus'],r['n'],r['B'],r['D'],r['d'],r['hat'],r['b'],r['g'],r['m'],r['i'],r['kb'],r['kd'],', '.join(r['o'])))
        print('   ordu kaynağı',round(ordu),'kayıp biz/düşman (bin)',round(kb*2),round(kd*2))
    AG={'rus93':{'tuna':.7,'kafkas93':.3},'yunan97':{'teselya':1},'trablus':{'trablus':1},'balkan':{'trakya':.45,'makedonya':.4,'arnavutluk':.15},'buyuk':{'kafkas':.25,'canakkale':.25,'irak':.2,'filistin':.2,'hicaz':.1},'itilaf':{'trakya15':.65,'selanik16':.35},'tarafsiz':{'canakkale':.5,'kafkas':.5}}[w]
    sk=0
    for c,g in AG.items():
        f=X['fr'][c]; b=H[c]['bas']; N=len(f['durak'])-1; hs=[r['hat'] for r in log[c]] or [b]; hh=.6*H[c]['hat']+.4*sum(hs)/len(hs)
        v=100*(hh-b)/b if hh<b else 100*(hh-b)/(N-b)
        if f.get('kap') and H[c]['hat']>=b: v=60
        sk+=g*v
    H['skor']=sk
    return {c:H[c]['hat'] for c in log},kb,kd,ordu,H
def akilli(t,c,f,H,ords):
    H2=dict(H); 
    if not ords: return 'tut'
    d1=tahmin(f,H2,ords,'taarruz')[0]; d2,B,D,ni,_,_=tahmin(f,H2,ords,'tut')
    if ni=='S' and d1>30 and sum(a.ikmal*a.guc for a in ords)/sum(a.guc for a in ords)>30: return 'taarruz'
    if ni=='T' and d1>60: return 'taarruz'
    if ni=='T' and d2<-90 and sum(a.moral for a in ords)/len(ords)<35: return 'oyala'
    return 'tut'
def dag(w,h,pol,sev={},N=200):
    C=collections.defaultdict(collections.Counter); K=[]
    for s in range(N):
        r=oyna(w,h,s,pol,sev=sev); K.append((r[1]*2,r[2]*2,r[3],r[4]['skor']))
        for c,v in r[0].items(): C[c][v]+=1
    for c in C: print('   ',c,{k:round(100*v/N) for k,v in sorted(C[c].items())})
    print('    ort. kayıp (bin) biz %d düşman %d · ordu kaynağı %d · SKOR %d'%tuple(sum(x[i] for x in K)/N for i in range(4)))
