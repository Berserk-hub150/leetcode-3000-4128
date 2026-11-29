#!/usr/bin/env node
// Convert existing TypeScript solutions into native JavaScript with the official
// TypeScript compiler. Never overwrite an existing solution. No judge claims.
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');
const {spawnSync} = require('node:child_process');
const vm = require('node:vm');
const ts = require('typescript');
if (ts.version !== '5.9.3') throw new Error('Install typescript@5.9.3');
const root = path.resolve(__dirname, '..');
const write = process.argv.includes('--write');
const pending = [];
for (let n=4000; n<=4128; n++) {
  const dir = path.join(root, 'problems', String(n));
  const metaPath = path.join(dir,'metadata.json');
  const srcPath = path.join(dir,'typescript.ts');
  const dstPath = path.join(dir,'javascript.js');
  if (!fs.existsSync(metaPath) || !fs.existsSync(srcPath) || fs.existsSync(dstPath)) continue;
  const meta = JSON.parse(fs.readFileSync(metaPath,'utf8'));
  if (!meta.languages.typescript || meta.languages.javascript) throw new Error('Metadata mismatch: '+n);
  const primary = meta.upstream;
  // Only process variants with explicit Doocs provenance. Do not silently
  // relicense other sources or adaptations.
  if (!primary || primary.repository !== 'doocs/leetcode' ||
      meta.secondary_upstream?.files?.typescript ||
      meta.additional_sources?.typescript || meta.adapted_sources?.typescript ||
      meta.manual_implementations?.typescript ||
      meta.languages.typescript !== 'imported-unverified') continue;
  const source = fs.readFileSync(srcPath,'utf8');
  const ast = ts.createSourceFile('solution.ts',source,ts.ScriptTarget.ES2022,true);
  // LeetCode expects a standalone script, not a CommonJS or ESM module.
  if (ts.isExternalModule(ast) || ast.parseDiagnostics.length) continue;
  const result = ts.transpileModule(source,{
    compilerOptions:{target:ts.ScriptTarget.ES2022,module:ts.ModuleKind.None,
      removeComments:false,alwaysStrict:false},
    fileName:'solution.ts',reportDiagnostics:true
  });
  const errors = (result.diagnostics||[]).filter(d=>d.category===ts.DiagnosticCategory.Error);
  if(errors.length) throw new Error(n+': '+errors.map(d=>ts.flattenDiagnosticMessageText(d.messageText,' ')).join('; '));
  const output = result.outputText.trim()+'\n';
  if (!output.trim()) throw new Error('Empty compiler output: '+n);
  new vm.Script(output,{filename:dstPath}); // parse, never execute upstream code
  pending.push({n,metaPath,dstPath,output,meta,source});
}
console.log('Convertible JavaScript variants: '+pending.length);
console.log(pending.map(p=>p.n).join(', '));
if (!write) { console.log('Dry run. Pass --write to add solutions.'); process.exit(0); }
for(const p of pending) {
  p.meta.languages.javascript='unverified';
  p.meta.manual_implementations ||= {};
  p.meta.manual_implementations.javascript={
    kind:'TypeScript compiler adaptation',
    algorithm_reference:p.meta.upstream.url,
    license:'CC-BY-SA-4.0',
    base_file:'typescript.ts',
    base_sha256:crypto.createHash('sha256').update(p.source).digest('hex'),
    compiler:'typescript@5.9.3',
    judge_accepted:false
  };
  fs.writeFileSync(p.dstPath,p.output,{flag:'wx'});
  fs.writeFileSync(p.metaPath,JSON.stringify(p.meta,null,2)+'\n');
}
for (const script of ['generate_index.py','report_coverage.py','report_language_coverage.py']) {
  const res=spawnSync(process.env.PYTHON || 'python',['scripts/'+script],{cwd:root,stdio:'inherit'});
  if(res.error || res.status!==0) throw new Error('Failed to regenerate '+script);
}
console.log('Generated '+pending.length+' files. Syntax checked only; judge acceptance is unverified.');
