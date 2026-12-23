import re, sys, json

src = open(sys.argv[1], encoding='utf-8').read()
for a, b in [(r'\PGL', r'\mathrm{PGL}'), (r'\PG', r'\mathrm{PG}'), (r'\FF', r'\mathbb{F}'),
             (r'\ZZ', r'\mathbb{Z}'), (r'\BD', r'\mathsf{BD}'), (r'\DD', r'\mathsf{D}'), (r'\CP', r'\mathsf{CP}'),
             (r'\st', r'\mathrm{star}'), (r'\li', r'\mathrm{line}')]:
    src = src.replace(a, b)

body = src.split('\\begin{document}', 1)[1]
body, bib = body.split('\\begin{thebibliography}', 1)
bib = bib.rsplit('\\end{thebibliography}', 1)[0]
body = body.replace('\\maketitle', '')
m = re.search(r'\\begin\{abstract\}(.*?)\\end\{abstract\}', body, re.S)
abstract = m.group(1).strip()
body = body.replace(m.group(0), '')

refs = dict(re.findall(r'\\bibitem\{([^}]*)\}(.*?)(?=\\bibitem|$)', bib, re.S))

labels = {}
sec_num = 0
thm_n = 0
eq_n = 0
tab_n = 0
sub_n = 0
out = []

def textcmd(s):
    s = re.sub(r'\\emph\{([^{}]*)\}', r'*\1*', s)
    s = re.sub(r'\\textit\{([^{}]*)\}', r'*\1*', s)
    s = re.sub(r'\\textbf\{([^{}]*)\}', r'**\1**', s)
    s = re.sub(r'\\texttt\{([^{}]*)\}', r'`\1`', s)
    s = s.replace('\\textsection', '§')
    s = s.replace('~', ' ')
    s = s.replace('\\,', ' ')
    s = s.replace('\\;', ' ')
    s = s.replace('\\!', '')
    s = s.replace('---', '—').replace('--', '–')
    s = s.replace('``', '“').replace("''", '”')
    s = s.replace('\\%', '%').replace('\\_', '_').replace('\\&', '&').replace('\\#', '#')
    s = s.replace('\\square', '□').replace('$\\square$', '□')
    s = s.replace('\\qed', '□')
    s = re.sub(r'\\label\{[^}]*\}', '', s)
    s = re.sub(r'\\index\{[^}]*\}', '', s)
    s = re.sub(r'\\url\{([^}]*)\}', r'\1', s)
    return s

def fix_lists(t):
    t = t.replace('\\begin{itemize}', '').replace('\\end{itemize}', '')
    t = t.replace('\\begin{enumerate}', '').replace('\\end{enumerate}', '')
    t = re.sub(r'\\setlength\{[^}]*\}\{[^}]*\}', '', t)
    def rep(m):
        lab = m.group(1)
        if lab:
            lab = re.sub(r'\\textup\{([^}]*)\}', r'\1', lab).strip()
            return '\n- ' + lab + ' '
        return '\n- '
    t = re.sub(r'\\item(?:\[([^\]]*)\])?', rep, t)
    return t

def cite(m):
    pre = m.group(1) or ''
    pre = pre.strip('[]').replace('~', ' ').strip()
    keys = [k.strip() for k in m.group(2).split(',')]
    if pre:
        return '[' + ', '.join(keys) + ', ' + pre + ']'
    return '[' + '; '.join(keys) + ']'

body = re.sub(r'\\cite(\[[^\]]*\])?\{([^}]*)\}', cite, body)
# protect display math blocks (equation, gather, gather*, align)
blocks = []
def stash(m):
    blocks.append(m.group(0))
    return '\x00BLOCK%d\x00' % (len(blocks) - 1)
body = re.sub(r'\\begin\{(align\*?|gather\*?|equation\*?|aligned)\}.*?\\end\{\1\}', stash, body, flags=re.S)
body = re.sub(r'\\\[.*?\\\]', stash, body, flags=re.S)

# labels for display equations are assigned when restoring blocks
for bi, b in enumerate(blocks):
    for lab in re.findall(r'\\label\{([^}]*)\}', b):
        eq_n += 1
        labels[lab] = '(%d)' % eq_n
        blocks[bi] = b.replace('\\label{%s}' % lab, '')

body = re.sub(r'\\eqref\{([^}]*)\}', lambda m: '\x01EQ:%s\x01' % m.group(1), body)
body = re.sub(r'\\ref\{([^}]*)\}', lambda m: '\x01REF:%s\x01' % m.group(1), body)

lines = body.split('\n')
buf = []
i = 0

def flush_para():
    global buf
    text = '\n'.join(buf).strip()
    buf = []
    if not text:
        return
    text = textcmd(text)
    text = re.sub(r'[ \t]+\n', '\n', text)
    text = re.sub(r'\n{3,}', '\n\n', text)
    out.append(text)

def collect_env(start_line, env):
    """collect from i (line after \begin{env}) until \end{env}; return (inner_lines, next_i, tail)"""
    inner = []
    j = start_line
    while j < len(lines) and ('\\end{%s}' % env) not in lines[j]:
        inner.append(lines[j]); j += 1
    tail = ''
    if j < len(lines):
        k = lines[j].find('\\end{%s}' % env)
        tail = lines[j][:k]
        rest = lines[j][k + len('\\end{%s}' % env):].strip()
        if rest:
            inner.append(rest)
    return inner, j + 1, tail

while i < len(lines):
    ln = lines[i]
    m = re.match(r'\\section\*?\{([^}]*)\}\s*(\\label\{([^}]*)\})?', ln)
    if m:
        flush_para(); sec_num += 1; thm_n = 0; sub_n = 0
        if m.group(3): labels[m.group(3)] = str(sec_num)
        out.append('\n## %d. %s\n' % (sec_num, textcmd(m.group(1))))
        i += 1; continue
    m = re.match(r'\\subsection\*?\{(.*?)\}\s*(\\label\{([^}]*)\})?\s*$', ln)
    if m:
        flush_para()
        sub_n += 1
        subn = sub_n
        if m.group(3): labels[m.group(3)] = '%d.%d' % (sec_num, subn)
        out.append('\n### %s %s\n' % ('%d.%d' % (sec_num, subn), textcmd(m.group(1))))
        i += 1; continue
    m = re.match(r'\\paragraph\{(.*?)\}\s*(\\label\{([^}]*)\})?\s*(.*)$', ln)
    if m:
        flush_para()
        if m.group(3): labels[m.group(3)] = str(sec_num)
        head = '**%s**' % textcmd(m.group(1))
        rest = m.group(4).strip()
        if rest:
            out.append('\n' + head + ' ' + textcmd(rest))
        else:
            # paragraph heading on its own line, body follows as new paragraph
            out.append('\n' + head + '\n')
        i += 1; continue
    m = re.match(r'\\begin\{(theorem|corollary|lemma|proposition|definition|remark)\}(\[(.*?)\])?(\\label\{([^}]*)\})?', ln)
    if m:
        flush_para()
        env = m.group(1); opt = m.group(3); label = m.group(5)
        thm_n += 1
        num = '%d.%d' % (sec_num, thm_n)
        name = {'theorem': 'Theorem', 'corollary': 'Corollary', 'lemma': 'Lemma',
                'proposition': 'Proposition', 'definition': 'Definition', 'remark': 'Remark'}[env]
        rest = ln[m.end():]
        inner, ni, _ = collect_env(i + 1, env)
        allin = ([rest] if rest.strip() else []) + inner
        joined = '\n'.join(allin)
        lm = re.search(r'\\label\{([^}]*)\}', joined)
        if lm: label = lm.group(1)
        if label: labels[label] = num
        text = fix_lists(textcmd(joined.strip()))
        text = re.sub(r'\n\s*\n', '\n', text)
        opttxt = (' (%s)' % textcmd(opt)) if opt else ''
        out.append('\n**%s %s%s.** %s\n' % (name, num, opttxt, text))
        i = ni; continue
    m = re.match(r'\\begin\{proof\}(\[(.*?)\])?', ln)
    if m:
        flush_para()
        opt = m.group(2)
        rest = ln[m.end():]
        inner, ni, _ = collect_env(i + 1, 'proof')
        allin = ([rest] if rest.strip() else []) + inner
        joined = '\n'.join(allin).strip()
        lm = re.search(r'\\label\{([^}]*)\}', joined)
        if lm: labels[lm.group(1)] = 'proof'
        text = fix_lists(textcmd(joined))
        text = re.sub(r'\n\s*\n', '\n', text)
        head = '*Proof' + (' (%s)' % textcmd(opt) if opt else '') + '.*'
        out.append('\n%s %s *q.e.d.*\n' % (head, text.strip()))
        i = ni; continue
    m = re.match(r'\\begin\{(itemize|enumerate)\}', ln)
    if m:
        flush_para()
        env = m.group(1)
        inner, ni, _ = collect_env(i + 1, env)
        text = '\n'.join(inner)
        # split on \item or \item[...]
        parts = re.split(r'\\item(\[[^\]]*\])?', text)
        # parts[0] is leading; then alternating label, body
        md = []
        n = 0
        k = 1
        while k < len(parts):
            lab = parts[k] or ''
            body_i = parts[k + 1] if k + 1 < len(parts) else ''
            lab = lab.strip('[]')
            lab = re.sub(r'\\textup\{([^}]*)\}', r'\1', lab)
            t = textcmd(body_i)
            t = re.sub(r'\s+', ' ', t).strip()
            t = t.replace('\\begin{itemize}', '').replace('\\end{itemize}', '')
            t = re.sub(r'\\item\s*', ' ', t)
            if env == 'enumerate':
                n += 1
                pre = (re.sub(r'\\textup\{([^}]*)\}', r'\1', lab) or ('(%d)' % n))
                md.append(('- ' if False else (pre + ' ')) + t)
            else:
                md.append('- ' + (lab + ' ' if lab else '') + t)
            k += 2
        out.append('\n' + '\n'.join(md) + '\n')
        i = ni; continue
    if re.match(r'\\begin\{table\}', ln):
        flush_para()
        inner, ni, _ = collect_env(i + 1, 'table')
        chunk = '\n'.join([ln] + inner)
        tab_n += 1
        # caption and label
        ci = chunk.find('\\caption{')
        cap = ''
        if ci >= 0:
            k = ci + len('\\caption{'); depth = 1; j = k
            while j < len(chunk) and depth > 0:
                if chunk[j] == '{': depth += 1
                elif chunk[j] == '}': depth -= 1
                j += 1
            cap = chunk[k:j-1]
            tail_l = chunk[j:j+200]
            lm = re.search(r'\\label\{([^}]*)\}', tail_l)
            if lm: labels[lm.group(1)] = str(tab_n)
        # remove caption text from chunk so cell parser does not see it
        chunk = re.sub(r'\\caption\{.*', '', chunk, count=1, flags=re.S)
        # tabular body
        tm = re.search(r'\\begin\{tabular\}\{[^}]*\}(.*?)\\end\{tabular\}', chunk, re.S)
        tbody = tm.group(1) if tm else ''
        # rows: split on \\ (control+newline)
        raw_rows = re.split(r'\\\\\s*(?:\\hline|\\midrule|\\bottomrule|\\toprule)?', tbody)
        rows = []
        for rr in raw_rows:
            rr = re.sub(r'\\(toprule|midrule|bottomrule|hline|centering|small|footnotesize)\b', '', rr)
            rr = rr.replace('\\addlinespace', '')
            rr = rr.strip()
            if not rr: continue
            if rr.startswith('\\midrule') or rr == '\\midrule': continue
            cells = [textcmd(c.strip()) for c in rr.split('&')]
            cells = [c.strip().replace('|', r'\vert{}') for c in cells]
            rows.append(cells)
        # drop trailing empty columns if uniform
        ncol = max(len(r) for r in rows)
        rows = [r + [''] * (ncol - len(r)) for r in rows]
        md = []
        if rows:
            md.append('| ' + ' | '.join(rows[0]) + ' |')
            md.append('|' + '|'.join(['---'] * ncol) + '|')
            for r in rows[1:]:
                if r and all(not c for c in r): continue
                md.append('| ' + ' | '.join(r) + ' |')
        out.append('\n' + '\n'.join(md) + '\n')
        out.append('\n*Table %d.* %s\n' % (tab_n, textcmd(cap)))
        i = ni; continue
    m = re.match(r'\\subsection\*\{([^}]*)\}\s*$', ln)
    if m:
        flush_para()
        out.append('\n### %s\n' % textcmd(m.group(1)))
        i += 1; continue
    if ln.strip() == '':
        flush_para(); i += 1; continue
    buf.append(ln); i += 1
flush_para()

md = '\n'.join(out)
md = re.sub(r'\x01REF:([^\x01]*)\x01', lambda m: labels.get(m.group(1), '??' + m.group(1)), md)
md = re.sub(r'\x01EQ:([^\x01]*)\x01', lambda m: labels.get(m.group(1), '(??' + m.group(1) + ')'), md)
# restore display math blocks
def restore(mm):
    b = blocks[int(mm.group(1))].strip()
    bm = re.match(r'\\begin\{(\w+\*?)\}(.*?)\\end\{\1\}\s*$', b, re.S)
    if bm:
        env = bm.group(1); b = bm.group(2)
        if env.startswith('align'):
            b = '\\begin{aligned}' + b + '\\end{aligned}'
        elif env.startswith('gather'):
            b = '\\begin{gathered}' + b + '\\end{gathered}'
    b = b.strip()
    if b.startswith('\\[') and b.endswith('\\]'):
        b = b[2:-2].strip()
    return '\n$$\n' + b + '\n$$\n'
md = re.sub(r'\x00BLOCK(\d+)\x00', restore, md)
open(sys.argv[2], 'w', encoding='utf-8').write(md)
json.dump({'labels': labels, 'abstract': abstract, 'refs': refs}, open(sys.argv[2] + '.meta.json', 'w'), indent=1)
print('wrote', sys.argv[2], len(md), 'chars; labels', len(labels), 'eq', eq_n, 'tab', tab_n)
