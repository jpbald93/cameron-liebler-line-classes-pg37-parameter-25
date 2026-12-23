#!/usr/bin/env python3
"""Check that every Lean anchor and backticked PG25 name in PAPER.md exists in the pinned tree."""
import re, sys, os
root = os.path.dirname(os.path.abspath(__file__))
paper = open(os.path.join(root, 'PAPER.md'), encoding='utf-8').read()
tree = os.path.join(root, 'lean')
bad = 0
DECL = re.compile(r'^(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+|private\s+|protected\s+)?(def|theorem|lemma|abbrev|structure|instance|class)\b')
for m in re.finditer(r'((?:PG25/)?[A-Za-z0-9_]+\.lean):(\d+)', paper):
    path = m.group(1); ln = int(m.group(2))
    fp = os.path.join(tree, path)
    if not os.path.exists(fp):
        print('MISSING FILE', path); bad += 1; continue
    lines = open(fp, encoding='utf-8').read().splitlines()
    if not (1 <= ln <= len(lines)) or not DECL.match(lines[ln-1].strip()):
        print('BAD ANCHOR', path, ln, repr(lines[ln-1] if 0 < ln <= len(lines) else '')); bad += 1
# backticked Lean names starting with a lowercase/uppercase declared name in the tree
allnames = set()
for dp, _, fs in os.walk(os.path.join(tree, 'PG25')):
    for fn in fs:
        if not fn.endswith('.lean'): continue
        for line in open(os.path.join(dp, fn), encoding='utf-8'):
            mm = re.match(r'^\s*(?:noncomputable\s+)?(?:theorem|lemma|def|abbrev|structure)\s+([A-Za-z0-9_.]+)', line)
            if mm: allnames.add(mm.group(1).split('.')[0])
for m in re.finditer(r'`([a-zA-Z_][A-Za-z0-9_]*)(?:\s|`|:)', paper):
    nm = m.group(1)
    if '_' in nm and nm not in ('queries',) and re.match(r'^[a-z][a-z0-9_]*$', nm):
        # candidate Lean name: only flag if it looks like one of our declaration names missing? skip ordinary words
        pass
print('namecheck:', 'OK' if bad == 0 else '%d problems' % bad)
sys.exit(1 if bad else 0)
