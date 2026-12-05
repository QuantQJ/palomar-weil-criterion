#!/usr/bin/env python3
"""Checks the port. Usage: port_check.py <checkout of QuantQJ/weil-gaussian-lean at 4c72ebdd> <this repository>
1. recomputes the import closure of FleetWeilRH in the source checkout;
2. checks that this repository contains exactly those modules besides its four own modules;
3. undoes the three mechanical edits of PORTING.md and compares each file with the source, byte for byte;
4. checks that every .lean file has a `module` header line and at most 10,000 lines;
5. searches the .lean files, comments removed, for sorry / axiom / native_decide / admit."""
import os, re, sys
src, dst = sys.argv[1], sys.argv[2]
seen = {}; stack = ['FleetWeilRH']
while stack:
    m = stack.pop()
    if m in seen: continue
    text = open(os.path.join(src, m.replace('.', '/') + '.lean')).read(); seen[m] = text
    for i in re.findall(r'^\s*(?:public\s+)?(?:meta\s+)?import\s+(\S+)', text, flags=re.M):
        if not i.startswith('Mathlib'): stack.append(i)
print('closure of FleetWeilRH in source:', len(seen), 'modules,', sum(t.count('\n') for t in seen.values()), 'lines')
own = {'Challenge', 'Solution', 'Statements', 'Verify'}
here = {f[:-5] for f in os.listdir(dst) if f.endswith('.lean')}
print('top-level .lean files here:', len(here), '| not in closure and not own:', sorted(here - set(seen) - own),
      '| closure modules missing here:', sorted(set(seen) - here))
bad = []
for m, text in sorted(seen.items()):
    t = open(os.path.join(dst, m + '.lean')).read()
    t = t.replace('module\n\n', '', 1).replace('\n\n@[expose] public section', '', 1)
    t = re.sub(r'^public import ', 'import ', t, flags=re.M)
    if t != text: bad.append(m)
print('files that differ from source after undoing the port:', bad)
allf = []
for root, dirs, files in os.walk(dst):
    dirs[:] = [d for d in dirs if d not in ('.lake', '.git')]
    allf += [os.path.join(root, f) for f in files if f.endswith('.lean')]
nomod = []; big = []; hits = []; mx = 0
for p in sorted(allf):
    t = open(p).read(); n = len(t.splitlines()); mx = max(mx, n)
    if n > 10000: big.append(p)
    code = re.sub(r'/-.*?-/', '', t, flags=re.S); code = re.sub(r'--.*', '', code)
    if not re.search(r'^module\s*$', code, flags=re.M) or not code.lstrip().startswith('module'): nomod.append(p)
    for kw in ('sorry', 'axiom', 'native_decide', 'admit'):
        if re.search(r'\b' + kw + r'\b', code): hits.append((os.path.relpath(p, dst), kw))
print('.lean files:', len(allf), '| without module header:', nomod, '| over 10,000 lines:', big, '| longest:', mx, 'lines')
print('keyword hits outside comments:', hits)
