import math,random,copy
K=300
ARZ={'ova':0,'nehir':.15,'tepe':.20,'dag':.35,'col':.15,'siper':.45,'kale':.40,'deniz':.60}
KIS={'dag':.35,'kale':.25,'tepe':.15,'ova':.12,'nehir':.12,'siper':.10,'col':0,'deniz':.10}
TEMAS={('tut','T'):1,('taarruz','S'):1,('taarruz','T'):1.2,('tut','S'):.12,('oyala','T'):.7,('oyala','S'):0}
YOG={('tut','T'):1,('taarruz','S'):1,('taarruz','T'):1.2,('tut','S'):.15,('oyala','T'):.5,('oyala','S'):.08}
DUR={'tut':1.0,'taarruz':1.1,'oyala':.8}
def m(x): return .5+x/200
def cl(x,a,b): return max(a,min(b,x))
class A:  # ordu
    def __init__(s,id,guc,moral,ikmal,yer,t=0,s_=0,i=0,ad=''):
        s.id,s.guc,s.moral,s.ikmal,s.yer,s.t,s.s,s.i=id,guc,moral,ikmal,yer,t,s_,i; s.yol=0;s.hedef=None
def guc_biz(ords,durus,kis_arz=None):
    B=0
    for a in ords: B+=a.guc*m(a.moral)*m(a.ikmal)*(1+(a.t if durus=='taarruz' else a.s)/100)
    return B
def kislik(ords):
    g=sum(a.guc for a in ords); return g>0 and sum(a.ikmal*a.guc for a in ords)/g>=50
def tahmin(f,H,ords,durus,r=1.0):
    n=len(f['durak']); h=H['hat']; tk=f['takvim']; t=min(H['t'],len(tk)-1)
    D0,niyet,kis=tk[t]
    for (tt,c) in H.get('tepki',[]):
        if t in tt: D0=D0*c
    uz=max(0,H['bas']-h); il=max(0,h-H['bas'])
    D=max(2,(D0*H['dc']-H['hasar'])*max(.3,1-f.get('uzama',.06)*uz)*(1+f.get('derin',.08)*il))
    for k in H['kusatma']: D*=(1-k['bag'])
    B=guc_biz(ords,durus)*DUR[durus]*(1-.05*il)
    arz=f['durak'][h][1]; kisk=(1-KIS[arz]) if kis else 1
    if niyet=='T': 
        if durus!='taarruz': B*=1+ARZ[arz]*(1.5 if h==0 else 1)+H.get('siper',0); D*=kisk
        else: D*=kisk; B*=kisk
    elif durus=='taarruz':
        hh=min(h+1,n-1); ar2=f['durak'][hh][1]; D*=1+ARZ[ar2]*.8; k2=(1-KIS[ar2]) if kis else 1
        k2=1-(1-k2)*(0.4 if kislik(ords) else 1); B*=k2
    B=max(B,.5)*r
    d=K*(B-D)/(B+D)*TEMAS[(durus,niyet)]
    if (B>=3*D and durus=='taarruz') or (D>=3*B and niyet=='T'): d*=1.25
    if durus!='taarruz' and d>0: d*=.5
    if durus=='taarruz' and niyet=='S' and d<0: d*=.4
    return cl(d,-300,300),B,D,niyet,kis,arz
def tur(W,f,H,ords,durus,rng):
    r=rng.uniform(.92,1.08)
    d,B,D,niyet,kis,arz=tahmin(f,H,ords,durus,r)
    n=len(f['durak']); sid=W['siddet']*f.get('sid',1); y=YOG[(durus,niyet)]
    G=sum(a.guc for a in ords) or 1
    kb=.12*y*D*sid*(1.25 if durus=='taarruz' else .9)
    kd=.12*y*B*sid*(1.25 if niyet=='T' else .9)
    has=0
    for a in ords:
        hs=a.guc*(max(0,45-a.ikmal)/45*.12+(.05 if kis and arz in('dag','kale') and not kislik(ords) else 0))*min(1.5,W['ay']**.5)
        k=min(a.guc*.7,kb*a.guc/G+hs); has+=hs; a.guc-=k; 
    H['hasar']=.5*(H['hasar']+kd)
    if niyet=='S' and durus=='tut': H['baski']*=.75
    H['siper']=min(.15,H.get('siper',0)+.05) if durus=='tut' else 0
    H['baski']+=d
    if durus!='taarruz': H['baski']=min(H['baski'],60)
    olay=[]; mor=sum(a.moral*a.guc for a in ords)/max(.1,sum(a.guc for a in ords)) if ords else 0
    adim=0
    while H['baski']<=-100 and H['hat']>0 and adim>-3:
        i=H['hat']; H['hat']-=1; adim-=1; H['baski']=(H['baski']+100)*(1 if D>=3*B else .6)
        du=f['durak'][i]
        if du[1]=='kale' and du[3] and ords:
            g=max(ords,key=lambda a:a.guc); p=min(du[4],g.guc*.4); g.guc-=p
            H['kusatma'].append(dict(durak=i,guc=p,kalan=du[3]+(2 if g.ikmal>=50 else 0),bag=du[5])); olay.append('kuşatma:'+du[0])
        for a in ords: a.moral=cl(a.moral-7,5,100); a.ikmal=cl(a.ikmal-5,5,100)
        if mor<32 and adim>-3: H['baski']-=55
        olay.append('kayıp→'+f['durak'][H['hat']][0])
    if H['hat']==0 and adim<0 and not H.get('son') and f.get('sonhat',1):
        H['son']=1; H['baski']=max(-30,H['baski']); olay.append('SON HAT')
        for a in ords: a.moral=cl(a.moral+12,30,100); a.guc=a.guc+f.get('sonhat',1)*10*a.guc/max(1,sum(x.guc for x in ords)); a.ikmal=cl(a.ikmal+10,30,100)
    if H['hat']==0 and H['baski']<=-100: H['baski']=-100; olay.append('ÇÖKÜŞ'); H['cokus']=1
    while H['baski']>=100 and H['hat']<n-1 and adim<3:
        H['hat']+=1; adim+=1; H['baski']=(H['baski']-100)*(1 if B>=3*D else .6)
        for a in ords: a.moral=cl(a.moral+6,5,100)
        olay.append('ileri→'+f['durak'][H['hat']][0])
        for k in list(H['kusatma']):
            if k['durak']<=H['hat']: H['kusatma'].remove(k); max(ords,key=lambda a:a.guc).guc+=k['guc']; olay.append('kurtuldu')
    if H['hat']==n-1: H['baski']=min(H['baski'],60)
    if adim!=0: H['siper']=0
    if adim==0 and niyet=='T' and durus!='oyala' and d>-25: 
        for a in ords: a.moral=cl(a.moral+3,5,100)
    for k in list(H['kusatma']):
        k['kalan']-=1
        if k['kalan']<=0:
            H['kusatma'].remove(k); olay.append('düştü:'+f['durak'][k['durak']][0]); H['baski']-=140*k['bag']
            for a in ords: a.moral=cl(a.moral-9,5,100)
    if H['hat']==0: H['baski']=max(-100,H['baski'])
    tav=f['ikmal']+(20 if H.get('oncelik') else 0)-6*max(0,H['hat']-H['bas'])-(12 if kis and arz in('dag','kale') and not kislik(ords) else 0)+H.get('ik',0)
    for a in ords:
        a.moral=cl(a.moral+(50-a.moral)*.05-(3 if a.ikmal<30 else 0)-min(6,(kb+has)/6),5,100)
        a.ikmal=cl(a.ikmal+(cl(tav+a.i,5,100)-a.ikmal)*.5,5,100)
    H['t']+=1
    return dict(d=round(d),B=round(B),D=round(D),n=niyet,kb=round(kb+has,1),kd=round(kd,1),hat=H['hat'],b=round(H['baski']),o=olay,durus=durus)
def takviye(W,cep,ordu,onc):
    hav=ordu*.10*min(2,W['ay']**.5)*W.get('tk',1); L=[(a,2 if onc==c else 1) for c in cep for a in cep[c]]
    ih=[(a,w*max(0,a.ust-a.guc)) for a,w in L]; T=sum(x for _,x in ih)
    ver=0
    for a,x in ih:
        if T>0: g=min(max(0,a.ust-a.guc),hav*x/T); a.guc+=g; ver+=g
    return ordu-ver*W.get('tkb',.25)
