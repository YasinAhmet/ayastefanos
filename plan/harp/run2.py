from harp import *
hT=dict(ordu=38,H={}); pT=dict(d={'trakya':{'*':'tut',0:'taarruz'},'makedonya':{'*':'tut',0:'taarruz'},'arnavutluk':{'*':'tut'}},onc={'*':None})
# mütareke: 4. ve 5. tur arası; kuşatma sayacı -2; ordular toparlanır
hT['olay']={}
print('BALKAN tarihi'); oyna('balkan',hT,1,pT,True); dag('balkan',hT,pT)
hP=dict(ordu=60,hep=(6,10,16),ust=8,kum={'o2':(5,10,8),'o5':(0,8,4)},H={'trakya':dict()},ek={'o2':(14,8,4),'o5':(12,8,4)})
pA=dict(d=akilli,onc={'*':'trakya'})
print('BALKAN hazırlıklı (terhis yok, reform)'); oyna('balkan',hP,1,pA,True); dag('balkan',hP,pA)
hC=dict(hP); hC['dus']={'makedonya':.55}; print('BALKAN hazırlıklı + çatlak(SR)'); dag('balkan',hC,pA)
hC=dict(hT); hC['dus']={'makedonya':.55}; print('BALKAN tarihi + çatlak'); dag('balkan',hC,pA)
hC=dict(hT); hC['dus']={'trakya':.01}; 
hM=dict(ordu=45,hep=(3,5,6),ek={'o2':(8,4,0),'o5':(8,4,0)}); print('BALKAN orta (terhis yok)'); oyna('balkan',hM,1,pA,True); dag('balkan',hM,pA)
