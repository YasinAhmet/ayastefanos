from harp import *
hT=dict(ordu=45,
 sevk={1:[('o1','canakkale',0)],4:[('o2','kafkas',1),('o1','yedek',0)],5:[('o5','yedek',0)]},
 yeni={1:[('o5',46,64,60,'canakkale',0,14,0)],9:[('o7',26,55,45,'filistin',0,6,0)]},
 olay={0:[('kafkas','kayip',.0)],1:[('kafkas','kayip',.62),('kafkas','moral',-22),('canakkale','baski',55)],3:[('irak','guc+',9),('irak','moral',12)],4:[('hicaz','guc+',0)],5:[('filistin','kayip',.12),('hicaz','guc+',9),('hicaz','moral',12)],7:[('filistin','moral',8)]})
pT=dict(d={'kafkas':{'*':'tut',0:'taarruz',5:'tut',9:'taarruz',10:'taarruz',11:'taarruz'},'canakkale':{'*':'tut'},'irak':{'*':'tut',3:'taarruz'},'filistin':{'*':'tut'},'hicaz':{'*':'tut'}},onc={0:'filistin',1:'canakkale',2:'canakkale',3:'canakkale',4:'irak',9:'kafkas',10:'kafkas',11:'kafkas'})
print('BÜYÜK tarihi'); oyna('buyuk',hT,1,pT,True); dag('buyuk',hT,pT)
hP=dict(ordu=60,hep=(4,6,10),ust=8,H={'kafkas':dict(ik=14),'filistin':dict(ik=14),'irak':dict(ik=12)},
 sevk={1:[('o1','canakkale',0)],3:[('o2','kafkas',0)],4:[('o5','kafkas',0),('o1','filistin',0)]},
 yeni={1:[('o5',50,66,62,'canakkale',0,14,0)],9:[('o7',26,55,45,'filistin',0,6,0)]},
 olay={1:[('canakkale','baski',55)]})
pA=dict(d=akilli,onc={0:'kafkas',1:'canakkale',2:'canakkale',3:'kafkas',4:'kafkas',5:'irak',6:'irak',7:'filistin',8:'filistin','*':'filistin'})
print('BÜYÜK hazırlıklı, kış taarruzu yok, Şerif sadık'); W2=W; oyna('buyuk',hP,1,pA,True); dag('buyuk',hP,pA)

pB=dict(d=akilli,onc={'*':'trakya15'})
print('İTİLAF orta'); h=dict(ordu=45); oyna('itilaf',h,1,pB,True); dag('itilaf',h,pB)
print('İTİLAF zayıf (dagildi)'); h=dict(ordu=35,hep=(-8,-8,-8)); dag('itilaf',h,pB)
print('İTİLAF Rumeli sağlam'); h=dict(ordu=60,hep=(8,8,10),ust=8,bas={'trakya15':4}); dag('itilaf',h,pB)
print('TARAFSIZ orta'); h=dict(ordu=50,); pC=dict(d=akilli,onc={'*':'kafkas'}); oyna('tarafsiz',h,1,pC,True); dag('tarafsiz',h,pC)
print('TARAFSIZ iyi'); h=dict(ordu=62,hep=(8,8,12),ust=8,H={'kafkas':dict(ik=14)}); dag('tarafsiz',h,pC)
hK=copy.deepcopy(hT); hK['olay'][1]=[('canakkale','baski',55)]; pK=copy.deepcopy(pT); pK['d']['kafkas']={'*':'tut',9:'taarruz',10:'taarruz',11:'taarruz'}
print('BÜYÜK tarihi ama Sarıkamış ertelendi'); dag('buyuk',hK,pK)
hK=copy.deepcopy(hP); print('BÜYÜK Rumeli sağlam (o5 60, ek)'); hK['hep']=(8,10,14); hK['ordu']=66; dag('buyuk',hK,pA)
