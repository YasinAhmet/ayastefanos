// İş akışı betiklerini ajan çalıştırmadan sınar: sözdizimi, meta, evre adları, ajan sayısı, eşzamanlılık.
import fs from 'fs'
const AF = Object.getPrototypeOf(async () => {}).constructor
for (const f of (process.argv.slice(2).length ? process.argv.slice(2) : ['a-icerik.js','b-motor.js','c-oynat.js'])) {
  const src = fs.readFileSync(new URL(f, import.meta.url), 'utf8').replace('export const meta', 'const meta') 
  let n = 0, uz = 0, evre = new Set()
  const agent = async (p, o = {}) => { n++; uz = Math.max(uz, p.length); evre.add(o.phase); if (/undefined|\[object/.test(p)) throw Error(`${f} ${o.label}: bozuk istem`); await 0; return 'ok' }
  const parallel = ts => Promise.all(ts.map(t => Promise.resolve().then(t).catch(e => { console.log('!!', e.message); return null })))
  const meta = await new AF('agent', 'parallel', 'pipeline', 'phase', 'log', 'args', 'budget', src + '\n;return meta')(agent, parallel, null, () => {}, () => {}, f.includes('editor') ? {perdeler:['P1','P6'],son:'02:30'} : f.includes('w-oynat') ? {kim:['iz','koltuk','denge','arayuz','tarih'],son:'02:45',not:'x'} : ['P1a','P5c','P6b','kisiler','dunya'], {}).catch(e => { throw Error(f + ': ' + e.message) })
  console.log(f, 'ajan:', n, 'en uzun istem:', uz, 'evreler:', [...evre].join(', '))
}
