const fs = require('fs');
const vm = require('vm');
const html = fs.readFileSync(__dirname + '/../assets/web/index.html', 'utf8');
const src = html.split('<script>')[1].split('</script>')[0];
function extractFunction(name) {
  const start = src.indexOf('function ' + name + '(');
  if (start < 0) throw Error('Missing ' + name);
  const brace = src.indexOf('{', start); let depth = 0, quote = null, escape = false;
  for (let i = brace; i < src.length; i++) {
    const c = src[i];
    if (quote) { if (escape) escape = false; else if (c === '\\') escape = true; else if (c === quote) quote = null; continue; }
    if (c === '"' || c === "'" || c === '`') { quote = c; continue; }
    if (c === '{') depth++;
    if (c === '}') { depth--; if (depth === 0) return src.slice(start, i + 1); }
  }
  throw Error('Unclosed ' + name);
}
function extractConst(name) {
  const m = new RegExp('const\\s+' + name + '\\s*=').exec(src);
  if (!m) throw Error('Missing const ' + name);
  const start = m.index; let depth = 0, quote = null, escape = false;
  for (let i = src.indexOf('=', start) + 1; i < src.length; i++) {
    const c = src[i];
    if (quote) { if (escape) escape = false; else if (c === '\\') escape = true; else if (c === quote) quote = null; continue; }
    if (c === '"' || c === "'" || c === '`') { quote = c; continue; }
    if (c === '{') depth++;
    else if (c === '}') depth--;
    else if (c === ';' && depth === 0) return src.slice(start, i + 1);
  }
  throw Error('Unclosed const ' + name);
}
const fn = ['rank','pearson','gammaln','betacf','ibeta','tP','gammaQ','fP','chiP','erf','testT'];
const cn = ['mean','variance','sd','median','quantile'];
const code = [...cn.map(extractConst), ...fn.map(extractFunction)].join('\n') + ';this.api={mean,variance,sd,median,quantile,rank,pearson,tP,chiP,fP,testT};';
const context = { Math, Map, Number, Array }; vm.createContext(context); vm.runInContext(code, context); const a = context.api;
function near(got, expected, tolerance = 1e-3) { if (!Number.isFinite(got) || Math.abs(got - expected) > tolerance) throw Error(`Expected ${expected}, got ${got}`); }
near(a.mean([1,2,3]), 2); near(a.variance([1,2,3]), 1); near(a.sd([1,2,3]), 1); near(a.median([1,9,3]), 3); near(a.quantile([1,2,3,4], .5), 2.5); near(a.pearson([1,2,3],[2,4,6]), 1, 1e-10); near(a.tP(2.22813885,10), .05, 2e-4); near(a.chiP(3.84145882,1), .05, 2e-4); near(a.fP(4.102821,2,10), .05, 2e-3); near(a.testT([1,2,3,4,5],3).t, 0, 1e-12);
console.log('PASS: 10 numerical smoke assertions');
