#!/usr/bin/env bash
# Üç süreçle N oyun (varsayılan 600) oynatır, birleştirip özetler.  oyun/testler/kosu.sh [N] [bot|hepsi] [veri]
set -u
KOK="$(cd "$(dirname "$0")/../.." && pwd)"; N="${1:-600}"; BOT="${2:-hepsi}"; VERI="${3:-}"
CIK="${CIKTI:-$(mktemp -d)}"; mkdir -p "$CIK"; T0=$(date +%s.%N); PID=()
for p in 0 1 2; do
  A=$((N * p / 3 + 1)); B=$((N * (p + 1) / 3)); [ "$B" -lt "$A" ] && continue
  EK=(); [ -n "$VERI" ] && EK=(--veri "$VERI")
  "$KOK/plan/kosu/godot.sh" --headless --path "$KOK" -s res://oyun/testler/sim.gd -- \
    --tohum "$A..$B" --bot "$BOT" --sure "${SN:-85}" --cikti "$CIK/p$p.json" "${EK[@]}" >"$CIK/p$p.log" 2>&1 & PID+=($!)
done
for x in "${PID[@]}"; do wait "$x"; done
python3 - "$CIK" "$(echo "$(date +%s.%N) - $T0" | bc 2>/dev/null || echo 0)" "$N" <<'PY'
import json,sys,glob,re
from collections import Counter,defaultdict
cik,sn,n=sys.argv[1],float(sys.argv[2]),int(sys.argv[3])
O=[];ids={};ms=[]
for f in sorted(glob.glob(cik+'/p*.json')):
    d=json.load(open(f)); O+=d['oyunlar']; ids.update(dict(d['olaylar'])); ms.append(d['ms'])
hata=Counter()
for f in glob.glob(cik+'/p*.log'):
    L=open(f,errors='replace').read().split('\n')
    for i,l in enumerate(L):
        if 'ERROR' in l and 'at exit' not in l:
            yer=next((x.strip() for x in L[i+1:i+4] if 'at:' in x),''); hata[l.strip()[:160]+' '+yer[:120]]+=1
g=Counter(e for o in O for e in o['olaylar'])
hic=sorted(i for i in ids if not g[i])
tak=Counter(o['takilma'] for o in O if o['takilma'])
son=Counter(o['son'] for o in O if not o['takilma'])
eks=defaultdict(Counter); cipa=defaultdict(Counter); harp=defaultdict(list); hd=defaultdict(Counter); masa=defaultdict(Counter); botson=defaultdict(Counter)
egri=defaultdict(lambda:[[] for _ in range(6)])
for o in O:
    for k,v in o['eksenler'].items(): eks[k][v]+=1
    for k,v in o['cipalar'].items(): cipa[k][v]+=1
    for k,(d,s) in o['harpler'].items(): harp[k].append(s); hd[k][d]+=1
    for k,v in o['masalar'].items(): masa[k][v]+=1
    if not o['takilma']: botson[o['bot']][o['son']]+=1
    for y,s in o['egri'].items():
        for i,v in enumerate(s): egri[int(y)][i].append(v)
def yz(c,m=99): return ', '.join(f'{k or "(boş)"} {v}' for k,v in c.most_common(m))
q=lambda a,p: sorted(a)[min(len(a)-1,int(p*len(a)))]
print(f'KOŞU {len(O)}/{n} oyun · {sn:.0f} sn (süreç ms: {ms}) · takılma {sum(tak.values())} · betik hatası {sum(hata.values())}')
for k,v in hata.most_common(12): print(f'  HATA x{v}: {k}')
for k,v in tak.most_common(12): print(f'  TAKILMA x{v}: {k}')
print('SONLAR:',yz(son)); 
for b,c in botson.items(): print(f'  {b}:',yz(c,5))
for k,c in eks.items(): print(f'  eksen {k}:',yz(c))
print('ÇIPA SÜRÜMLERİ:'); 
for k,c in sorted(cipa.items(),key=lambda x:min(x[1])): print(f'  {k} {sum(c.values())} ({min(c)}…{max(c)})')
tc=Counter(k for o in O if o['bot']=='tarihi' for k in o['cipalar']); print('  tarihi bot:',yz(tc))
print('HARPLER:')
for k,a in harp.items(): print(f'  {k}: {len(a)} oyun, skor %10/50/90 = {q(a,.1)}/{q(a,.5)}/{q(a,.9)}, en iyi {max(a)}, durum {dict(hd[k])}, bot ortancası', {b:q([o['harpler'][k][1] for o in O if o['bot']==b and k in o['harpler']] or [0],.5) for b in botson})
print('MASALAR:',{k:dict(v) for k,v in masa.items()})
print('KAYNAK EĞRİSİ (%10/50/90): yıl hazine borc ordu donanma mesruiyet itibar')
for y in sorted(egri):
    if (y-1873)%5==0 or y>=1914: print(' ',y,'  '.join(f'{q(a,.1)}/{q(a,.5)}/{q(a,.9)}' for a in egri[y] if a))
sf=[i for i in ids if g[i] and g[i]<=max(1,len(O)//100)]
print(f'OLAY: {len(ids)} kayıtlı, {len(ids)-len(hic)} geldi, seyrek (≤%1) {len(sf)}')
print(f'HİÇ GELMEYEN {len(hic)}:',', '.join(f'{i}({ids[i]})' for i in hic[:150]))
z=[o['zincir'] for o in O if not o['takilma']]
if z: print('ZİNCİR uzunluğu en az/ortanca/en çok:',min(z),q(z,.5),max(z))
json.dump({'oyun':len(O),'saniye':sn,'takilma':tak,'sonlar':son,'eksenler':eks,'cipalar':cipa,'harp_skor':harp,'harp_durum':hd,'masalar':masa,'hic_gelmeyen':hic,'gelis':g,'hata':hata,'egri':{y:[[q(a,.1),q(a,.5),q(a,.9)] for a in s if a] for y,s in egri.items()}},open(cik+'/ozet.json','w'),ensure_ascii=False,indent=1)
print('özet:',cik+'/ozet.json')
sys.exit(1 if tak or hata or len(O)<n else 0)
PY
