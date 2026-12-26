from harp import *
TR={'ova':'ova','nehir':'nehir','tepe':'tepe','dag':'dağ','col':'çöl','siper':'siper','kale':'kale','deniz':'deniz'}
def cephe(w,c):
    f=W[w]['fr'][c]; o=[]
    o.append('`cephe: %s` · `harp: %s` · `baslangic: %d` · `ikmal: %d` · `uzama: %.2f` · `derinlik: %.2f`%s'%(c,w,f['bas'],f['ikmal'],f.get('uzama',.06),f.get('derin',.08),(' · `siddet: %.1f`'%f['sid']) if 'sid' in f else ''))
    o.append('| # | Durak | Arazi | İller | Kale (ömür/garnizon/bağlama) |\n|---|---|---|---|---|')
    for i,x in list(enumerate(f['durak']))[::-1]:
        o.append('| %d%s | %s | %s | %s | %s |'%(i,' ◀' if i==f['bas'] else '',x[0],x[1],x[2] and '`'+x[2].replace(' ','`, `')+'`' or '–',('%d tur / %d / %.2f'%(x[3],x[4],x[5])) if x[3] else '–'))
    tk=f['takvim']; ac=f.get('ac',0)
    o.append('`takvim: '+', '.join('–' if i<ac else '%d%s%s'%(a,b,'k' if k else '') for i,(a,b,k) in enumerate(tk))+'`')
    return '\n'.join(o)
if __name__=='__main__':
    for w in W:
        for c in W[w]['fr']: print(cephe(w,c)); print()
