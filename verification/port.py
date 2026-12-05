#!/usr/bin/env python3
"""Mechanical port of the import closure of FleetWeilRH to Lean's module system.
Usage: port.py <source repo> <dest dir>
For each file in the closure: prepend `module`, turn each `import X` into `public import X`,
and insert `@[expose] public section` after the import block. Nothing else is touched."""
import os, re, sys
src, dst = sys.argv[1], sys.argv[2]
seen = {}; stack = ['FleetWeilRH']
while stack:
    m = stack.pop()
    if m in seen: continue
    p = os.path.join(src, m.replace('.', '/') + '.lean')
    text = open(p).read(); seen[m] = text
    for i in re.findall(r'^import\s+(\S+)', text, flags=re.M):
        if not i.startswith('Mathlib'): stack.append(i)
for m, text in sorted(seen.items()):
    lines = text.split('\n')
    pre = []
    if lines[0].startswith('/-') and not lines[0].startswith('/-!'):
        # an ordinary leading comment (licence header) stays before `module`
        e = next(i for i, l in enumerate(lines) if l.rstrip().endswith('-/'))
        pre, lines = lines[:e+1], lines[e+1:]
    # the import block is the leading run of import/blank lines
    k = 0; last_import = -1
    while k < len(lines) and (lines[k].startswith('import ') or lines[k].strip() == ''):
        if lines[k].startswith('import '): last_import = k
        k += 1
    assert last_import >= 0, m
    assert not any(l.startswith('import ') for l in lines[last_import+1:]), m
    head = pre + ['module', ''] + ['public ' + l if l.startswith('import ') else l for l in lines[:last_import+1]]
    out = head + ['', '@[expose] public section'] + lines[last_import+1:]
    open(os.path.join(dst, m + '.lean'), 'w').write('\n'.join(out))
print(len(seen), 'modules ported')
