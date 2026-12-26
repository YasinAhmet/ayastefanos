from harp import *
exec(open('run3.py').read().split("print('BÜYÜK tarihi')")[0].replace('from harp import *',''))
hK=copy.deepcopy(hT); hK['olay'][1]=[('canakkale','baski',55)]; pK=copy.deepcopy(pT); pK['d']['kafkas']={'*':'tut',9:'taarruz',10:'taarruz',11:'taarruz'}
import io,contextlib
for ad,h,p in(('tarihi',hT,pT),('ertelendi',hK,pK)):
    f=io.StringIO()
    with contextlib.redirect_stdout(f): oyna('buyuk',h,1,p,True)
    t=f.getvalue(); print(ad); print(t[:t.index('   irak')])
hs=dict(ordu=70,hep=(8,14,22),ust=12,kum={'o2':(8,12,8),'o5':(5,10,6)},H={'trakya':dict()},ek={'o2':(20,8,6),'o5':(18,8,6),'o7':(8,8,8)})
pA=dict(d=akilli,onc={'*':'trakya'})
print('BALKAN en iyi, ittifak tam'); oyna('balkan',hs,1,pA,True); dag('balkan',hs,pA)
hC=dict(hs); hC['dus']={'trakya':0.0}; print('çatlak BU'); 
