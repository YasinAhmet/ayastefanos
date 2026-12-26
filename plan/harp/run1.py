from harp import *
# 1877 tarihi
hT=dict(ordu=45,sevk={2:[('o5','tuna',1)]})
pT=dict(d={'tuna':{'*':'tut',4:'taarruz',5:'tut'},'kafkas93':{'*':'tut',3:'taarruz',4:'taarruz',5:'tut'}},onc={'*':None})
print('RUS93 tarihi'); oyna('rus93',hT,1,pT,True); dag('rus93',hT,pT)
hP=dict(ordu=62,hep=(6,5,14),ust=6,H={'tuna':dict(),'kafkas93':dict()},ek={'o2':(8,0,0),'o3':(4,0,6)},kum={'o2':(5,8,5)},sevk={1:[('o5','tuna',0)]})
print('RUS93 hazırlıklı'); pA=dict(d=akilli,onc={'*':'tuna'}); oyna('rus93',hP,1,pA,True); dag('rus93',hP,pA)
print('RUS93 tarihî ordu + akıllı'); dag('rus93',hT,pA)
print('YUNAN tarihi'); h=dict(ordu=45); p=dict(d={'teselya':{'*':'taarruz',0:'tut'}}); oyna('yunan97',h,1,p,True); dag('yunan97',h,p)
print('YUNAN goltz'); h2=dict(ordu=55,hep=(6,6,12)); oyna('yunan97',h2,1,p,True); dag('yunan97',h2,p)
print('TRABLUS tarihi'); h=dict(ordu=45); p=dict(d={'trablus':{'*':'tut'}}); oyna('trablus',h,1,p,True); dag('trablus',h,p)
h2=dict(ordu=55,ek={'o9':(12,8,20)}); pA2=dict(d=akilli,onc={'*':'trablus'}); print('TRABLUS hazırlıklı'); oyna('trablus',h2,1,pA2,True); dag('trablus',h2,pA2)
h3=dict(ordu=45,ek={'o9':(-5,-10,-10)}); print('TRABLUS yasak'); dag('trablus',h3,p)
