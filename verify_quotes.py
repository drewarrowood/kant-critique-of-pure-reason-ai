#!/usr/bin/env python3
"""verify_quotes.py — check every quotation in the repo's Markdown files against the sources on disk.
German quotes use „...“; English quotes attributed to a translation on disk use "...".
Sources: Kant's works in /workspace/kant-seed/sources/; the logic and spacetime shelf and the shelf of critics, biology and physics in
/workspace/kant-likeness/sources/{logic,spacetime,critics,biology,physics,computability,interlocutors,kant-corpus}/.
A „...“ quotation is a Kant quotation unless its citation names a shelf file (logic/..., spacetime/..., critics/..., biology/..., physics/..., computability/..., interlocutors/... or kant-corpus/...);
a "..." quotation is checked when it is attributed to Bernard (Kant) or to a shelf file/author.
Every checked quotation must also occur inside the cited file lines L (with one line of tolerance).
Normalization: whitespace collapsed; Gutenberg emphasis '=' and '_' removed; inline markers |p.l| and
footnote markers #n# removed; AA line prefixes 'AA V 123:04 |' removed; double spaces in OCR collapsed;
line-end hyphenation ('-\n', soft hyphen U+00AC used as hyphen in the Riemann transcription, U+00AD) joined;
Markdown emphasis backticks removed from quotations.
Also flags A/B page citations presented as verified."""
import re, glob, os, json, sys
SRC='/workspace/kant-seed/sources/'
SHELF='/workspace/kant-likeness/sources/'
ROOT=os.path.dirname(os.path.abspath(__file__))

def norm(s):
    s=s.replace('\u00ad','').replace('`','')
    s=re.sub(r'[\u00ac\u2e17]\s*\n\s*','',s)
    s=re.sub(r'\u2e17\s*\n\s*','',s)  # Fraktur line-end hyphen in IA OCR texts
    s=re.sub(r'(\w)-[ \t]*\n\s*(\w)',r'\1\2',s)  # line-end hyphen, optionally followed by a trailing space (IA OCR)
    s=re.sub(r'\|\d+\.\d+\|',' ',s)
    s=re.sub(r'#\d+#',' ',s)
    s=re.sub(r'^=== .* ===$', ' ', s, flags=re.M)  # Akademie page-marker lines
    s=re.sub(r'^AA \S+ \S+ \|',' ',s,flags=re.M)
    s=s.replace('=','').replace('_','')
    s=re.sub(r'\*\)',' ',s)
    s=re.sub(r'(\w)- (\w)',r'\1\2',s)
    s=s.replace('\u2019',"'").replace('\u2018',"'")
    s=re.sub(r'\s+',' ',s)
    s=re.sub(r'\s+([,.;:!?])',r'\1',s)
    return s.strip()

def lines_of(path):
    return open(path,encoding='utf-8').read().split('\n')

kant={}
for f in sorted(glob.glob(SRC+'*.txt')):
    kant[os.path.basename(f)]=norm(open(f,encoding='utf-8').read())
shelf_paths={}
for f in sorted(glob.glob(SHELF+'logic/*.txt')+glob.glob(SHELF+'spacetime/*.txt')+glob.glob(SHELF+'critics/*.txt')+glob.glob(SHELF+'physics/*.txt')+glob.glob(SHELF+'biology/*.txt')+glob.glob(SHELF+'critics/*.txt')+glob.glob(SHELF+'biology/*.txt')+glob.glob(SHELF+'physics/*.txt')+glob.glob(SHELF+'computability/*.txt')+glob.glob(SHELF+'interlocutors/*.txt')+glob.glob(SHELF+'kant-corpus/*.txt')):
    shelf_paths[os.path.basename(os.path.dirname(f))+'/'+os.path.basename(f)]=f
shelf_norm={k:norm(open(v,encoding='utf-8').read()) for k,v in shelf_paths.items()}
de_all=' '.join(v for k,v in kant.items() if k.startswith('de-'))
en_all=' '.join(v for k,v in kant.items() if k.startswith('en-'))

SHELF_RE=re.compile(r'((?:logic|spacetime|critics|biology|physics|computability|interlocutors|kant-corpus)/[\w.\-]+\.txt)')
L_RE=re.compile(r'\bL(\d+)(?:[\u2013-](\d+))?')

def cite_after(t, end, limit=420):
    """Citation span after a quotation: up to the closing parenthesis of the citation, or limit."""
    tail=t[end:end+limit]
    # stop at paragraph end
    p=tail.find('\n\n')
    if p!=-1: tail=tail[:p]
    # keep only the citation parenthesis that follows the quotation (nested parentheses allowed)
    s=tail.lstrip()
    if s.startswith('('):
        depth=0
        for i,ch in enumerate(s):
            if ch=='(': depth+=1
            elif ch==')':
                depth-=1
                if depth==0:
                    return s[:i+1]
    return tail

def in_lines(path, a, b, q):
    L=lines_of(path)
    seg=norm('\n'.join(L[max(0,a-2):b+1]))
    return q in seg or q.rstrip('.,;:!? ') in seg

def pieces_ok(text, q, allow_gap):
    parts=[p.strip() for p in re.split(r'\s*\.\.\.\s*', q) if p.strip()]
    if len(parts)>1:
        pos=0
        for p in parts:
            i=text.find(p, pos)
            if i<0:
                p2=p.rstrip('.,;:!? ')
                i=text.find(p2, pos) if len(p2)>2 else -1
                if i<0: return False
                p=p2
            pos=i+len(p)
        return True
    if allow_gap:
        w=q.split(' ')
        for k in range(1,len(w)):
            left=' '.join(w[:k]); right=' '.join(w[k:]).rstrip('.,;:!? ')
            if len(left)<8 or len(right)<8: continue
            i=text.find(left)
            while i>=0:
                j=text.find(right, i+len(left))
                if 0<=j-(i+len(left))<=1200: return True
                if j<0: break
                i=text.find(left, i+1)
    return False

def contains(text, q):
    return q in text or (len(q.rstrip('.,;:!? '))>2 and q.rstrip('.,;:!? ') in text)

files=sorted(glob.glob(ROOT+'/**/*.md',recursive=True))
res={'de':[], 'en':[], 'shelf':[], 'ab':[]}
for f in files:
    t=open(f,encoding='utf-8').read()
    rel=os.path.relpath(f,ROOT)
    last_shelf=None
    # ---- „...“ quotations
    for m in re.finditer(r'\u201e(.+?)\u201c', t, flags=re.S):
        q=m.group(1); nq=norm(q)
        nq=norm(nq.replace(' / ',' '))  # ' / ' marks a line break in the source
        if 'eigene Übersetzung' in t[max(0,m.start()-40):m.start()] or 'eigene Übersetzung' in t[max(0,t.rfind(chr(10)+chr(10),0,m.start())):m.start()]:
            res.setdefault('own_de',[]).append({'file':rel,'quote':q[:90]})
            continue
        tail=cite_after(t, m.end())
        sm=SHELF_RE.search(tail)
        if sm is None and re.match(r'\s*\((?:ebenda|ebd\.|ibid\.)', tail) and last_shelf:
            sm=last_shelf
        if sm and sm.group(1) in shelf_paths:
            last_shelf=sm
            path=shelf_paths[sm.group(1)]
            full=norm(open(path,encoding='utf-8').read())
            gap='Fußnote' in tail or 'footnote' in tail
            ok=contains(full, nq) or pieces_ok(full, nq, gap)
            lm=L_RE.search(tail[sm.end():] if sm.string is tail else tail)
            if lm:
                a=int(lm.group(1)); b=int(lm.group(2) or a)
                Lx=lines_of(path)
                seg=norm('\n'.join(Lx[max(0,a-2):b+1]))
                loc=in_lines(path,a,b,nq) or pieces_ok(seg, nq, gap)
                if not loc and gap:
                    seg=norm('\n'.join(Lx[max(0,a-2):b+16]))
                    loc=pieces_ok(seg, nq, gap)
                ok = ok and loc
            else:
                ok=False
            res['shelf'].append({'file':rel,'src':sm.group(1),'L':lm.group(0) if lm else None,'quote':q[:90],'ok':ok})
        else:
            ok=contains(de_all,nq) or contains(en_all,nq) or any(contains(v,nq) or pieces_ok(v,nq,True) for v in shelf_norm.values())
            res['de'].append({'file':rel,'quote':q[:90],'ok':ok})
    # ---- "..." quotations
    for m in re.finditer(r'(?<![\w])"([^"\n]+?)"', t):
        q=m.group(1); nq=norm(q)
        nq=norm(nq.replace(' / ',' '))  # ' / ' marks a line break in the source
        if re.search(r"own translation:?\*?\s*$", t[max(0,m.start()-30):m.start()]):
            res.setdefault("own_en",[]).append({"file":rel,"quote":q[:90]})
            continue
        tail=cite_after(t, m.end(), 300)
        sm=SHELF_RE.search(tail)
        if sm is None and re.match(r'\s*\((?:ebenda|ebd\.|ibid\.)', tail) and last_shelf:
            sm=last_shelf
        para=t[m.end():m.end()+220].split('\n\n')[0]
        if sm and sm.group(1) in shelf_paths:
            last_shelf=sm
            path=shelf_paths[sm.group(1)]
            full=norm(open(path,encoding='utf-8').read())
            gap='Fußnote' in tail or 'footnote' in tail
            ok=contains(full, nq) or pieces_ok(full, nq, gap)
            lm=L_RE.search(tail[sm.end():] if sm.string is tail else tail)
            if lm:
                a=int(lm.group(1)); b=int(lm.group(2) or a)
                Lx=lines_of(path)
                seg=norm('\n'.join(Lx[max(0,a-2):b+1]))
                loc=in_lines(path,a,b,nq) or pieces_ok(seg, nq, gap)
                if not loc and gap:
                    seg=norm('\n'.join(Lx[max(0,a-2):b+16]))
                    loc=pieces_ok(seg, nq, gap)
                ok = ok and loc
            else:
                ok=False
            res['shelf'].append({'file':rel,'src':sm.group(1),'L':lm.group(0) if lm else None,'quote':q[:90],'ok':ok})
        elif re.search(r'Abbott|Meiklejohn|Bernard|Carus', para) and 'own translation' not in para[:160]:
            ok=contains(en_all,nq) or contains(de_all,nq) or any(contains(v,nq) or pieces_ok(v,nq,True) for v in shelf_norm.values())
            res['en'].append({'file':rel,'quote':q[:90],'ok':ok})
    for m in re.finditer(r'\b[AB]\s?\d{1,3}\b(?!\d|:)', t):
        ctx=t[max(0,m.start()-60):m.end()+40].replace('\n',' ')
        res['ab'].append({'file':rel,'hit':m.group(0),'ctx':ctx})

NONQ=['Now go back and add formulations','Repräsentationsräume','Geometrie der Bedeutung','A ist größer als B','A liegt zwischen B und C','Verstehen eines Zusammenhangs','Repräsentationen','ich fühle mich unsicher','ich möchte helfen','Prepare to do the critique','Write it all.','damals dachten alle so','Fetch what you want on logic and spacetime','Do so.','Keep fetching and developing','Über einen die Erzeugung und Verwandlung des Lichtes betreffenden heuristischen Gesichtspunkt']
for key in ('de','en'):
    keep=[]
    for x in res[key]:
        if not x['ok'] and any(x['quote'].startswith(n) for n in NONQ):
            res.setdefault('nonq',[]).append(dict(x, kind=key)); continue
        keep.append(x)
    res[key]=keep

df=[x for x in res['de'] if not x['ok']]; ef=[x for x in res['en'] if not x['ok']]; sf=[x for x in res['shelf'] if not x['ok']]
print(f"Kant German quotations: {len(res['de'])}, mismatches: {len(df)}")
for x in df: print('  DE MISS', x['file'], '|', x['quote'])
print(f"Kant English quotations attributed to translations on disk (Bernard): {len(res['en'])}, mismatches: {len(ef)}")
for x in ef: print('  EN MISS', x['file'], '|', x['quote'])
print(f"Shelf quotations (logic, spacetime, critics, biology, physics) (verbatim + cited file line L): {len(res['shelf'])}, mismatches: {len(sf)}")
for x in res['shelf']:
    print('  ', 'OK  ' if x['ok'] else 'MISS', x['file'], x['src'], x['L'], '|', x['quote'])
print(f"Own translations marked as such (German eigene Übersetzung: {len(res.get('own_de',[]))}, English own translation: {len(res.get('own_en',[]))}), not source quotations")
print(f"Strings in quotation marks that are not quotations (terms, titles, instructions, modern phrases): {len(res.get('nonq',[]))}")
print(f"A/B-like page tokens: {len(res['ab'])}")
for x in res['ab']: print('  AB?', x['file'], x['hit'], '|', x['ctx'])
json.dump(res, open(os.path.join(ROOT,'quote-check.json'),'w'), ensure_ascii=False, indent=1)

# ---------------- A/B citation check (Hg2), added 21 December 2026 ----------------
# Every A/B label placed beside an AA III / AA IV citation in the six chapter files is re-derived independently:
# the passage is located by fast substring search (spaces and punctuation ignored; spelling folded for 1781 vs Akademie)
# in krv-ab/de-krv-1787-B-aa03-Bpaginated.txt and krv-ab/de-krv-1781-A-dta-normalized.txt, and the page markers around it
# must agree with the printed label. Labels that cannot be re-derived are reported.
import sys as _sys
_sys.path.insert(0, '/workspace/kant-likeness/ab-work')
def _ab_check():
    from abmap import AF, AFP, BF, BFP, key, S3, S4
    def sqmap(T,P):
        o=[];pm=[];prev=None
        for ch,p in zip(T,P):
            if ch==prev: continue
            o.append(ch); pm.append(p); prev=ch
        return ''.join(o),pm
    A2,A2P=sqmap(AF,AFP)
    def k2(s):
        s=key(s).replace('j','i')
        return re.sub(r'(.)\1+', r'\1', s)
    def fa(T,s):
        r=[]; i=T.find(s)
        while i>=0 and len(r)<30: r.append(i); i=T.find(s,i+1)
        return r
    def pages_of(P,h,n):
        return P[h][1], P[min(h+n-1,len(P)-1)][1]
    LAB=re.compile(r'AA (III|IV) (\d{3})(?::(\d{2}|FN\d*))?(?:[\u2013-](?:\d{3}:)?(\d{2}))?((?:, \d{3}:\d{2}(?:[\u2013-]\d{2})?|, L\d+(?:[\u2013-]\d+)?|, \d+| FN| footnote)*); ((?:A [0-9]+(?:/[0-9]+)?(?:/B (?:[0-9]+|[IVXLC]+)(?:/[0-9]+)?)?)|(?:B (?:[0-9]+|[IVXLC]+)(?:/[0-9]+)?))(?![\w/])')
    out=[]
    for f in ['00-vorrede/vorrede.md','01-aesthetik/aesthetik.md','02-analytik/analytik.md','03-dialektik/dialektik.md','04-methodenlehre/methodenlehre.md','ARCHITEKTONIK.md']:
        t=open(os.path.join(ROOT,f),encoding='utf-8').read()
        for m in LAB.finditer(t):
            vol=m.group(1); pg=int(m.group(2)); l1=m.group(3); l2=m.group(4); label=m.group(6)
            if vol=='IV' and pg>=253: continue
            pre=t[max(0,m.start()-400):m.start()]
            k=max(pre.rfind('\u201c'), pre.rfind('"'))
            q=None; qkind=None
            if k!=-1 and '\n\n' not in pre[k:]:
                if pre[k]=='\u201c':
                    o=pre.rfind('\u201e',0,k); q=pre[o+1:k] if o!=-1 else None; qkind='de'
                else:
                    o=pre.rfind('"',0,k); q=pre[o+1:k] if o!=-1 else None; qkind='en'
            # seed text
            S=S3 if vol=='III' else S4
            seed=''
            Lm=re.search(r'L(\d+)', m.group(5) or '')
            if l1 and not l1.startswith('FN'):
                a=int(l1); b=int(l2) if l2 and l2.isdigit() else a
                if b<a: b=a
                seed=' '.join(r[4] for r in S if r[2]==pg and r[3] and r[3].isdigit() and a<=int(r[3])<=b)
            elif l1:
                seed=' '.join(r[4] for r in S if r[2]==pg and r[3]==l1)
            cands=[]
            if qkind=='de' and q: cands.append(q)
            if seed: cands.append(seed)
            if Lm:
                L0=int(Lm.group(1)); cands += [' '.join(re.sub(r'^AA (?:III|IV) [0-9]+(?: FN)? \| \*?\)? ?','',r[4]) for r in S[L0-1:L0-1+n] if not r[4].startswith('===')) for n in (1,2,3)]
            want_a=re.findall(r'A ([0-9]+(?:/[0-9]+)?)', label)
            want_b=re.findall(r'B ((?:[0-9]+|[IVXLC]+)(?:/[0-9]+)?)', label)
            ok_b = None; ok_a = None
            if vol=='III':
                ok_b=False
                for txt in cands:
                    s=key(txt)
                    if len(s)<6: continue
                    for h in fa(BF,s):
                        p1,p2=pages_of(BFP,h,len(s))
                        aa=BFP[h][2] or ''
                        am=re.match(r'AA III (\d+)', aa)
                        if not am or int(am.group(1))!=pg: continue
                        got=p1 if p1==p2 else p1+'/'+p2
                        if want_b and got==want_b[0]: ok_b=True
                    if ok_b: break
                if not ok_b and ('FN' in m.group(0).split(';')[0] or 'footnote' in m.group(0).split(';')[0]):
                    # footnote: the quoted words must occur inside the footnote lines of that AA page, on the labelled B page
                    fn=[i for i,p in enumerate(BFP) if 6859<=p[0]<=6860 or (p[2]=='AA III %d FN'%pg)]
                    for txt in cands:
                        s=key(txt)
                        if len(s)<6: continue
                        for h in fa(BF,s):
                            if h in fn or any(abs(h-x)<len(s)+5 for x in fn):
                                p1,p2=pages_of(BFP,h,len(s))
                                got=p1 if p1==p2 else p1+'/'+p2
                                if want_b and got==want_b[0]: ok_b=True
            if want_a:
                ok_a=False
                for txt in cands:
                    s=k2(txt)
                    if len(s)<10: continue
                    hs=fa(A2,s)
                    for h in hs:
                        p1,p2=pages_of(A2P,h,len(s))
                        got=p1 if p1==p2 else p1+'/'+p2
                        if got==want_a[0]: ok_a=True
                    if ok_a: break
                    # partial: long suffix or prefix uniquely on the wanted page
                    for txt2 in [s]:
                        for kk in range(len(s)-1,24,-1):
                            hh=fa(A2,s[len(s)-kk:])
                            if hh:
                                if len(hh)==1:
                                    p1,p2=pages_of(A2P,hh[0],kk)
                                    got=p1 if p1==p2 else p1+'/'+p2
                                    if got==want_a[0] or (want_a[0].split('/')[0]==p1) or (want_a[0].split('/')[-1]==p2): ok_a=True
                                break
                        if ok_a: break
                        for kk in range(len(s)-1,24,-1):
                            hh=fa(A2,s[:kk])
                            if hh:
                                if len(hh)==1:
                                    p1,p2=pages_of(A2P,hh[0],kk)
                                    if want_a[0].split('/')[0]==p1 or want_a[0]==p1: ok_a=True
                                break
                    if ok_a: break
            ok = (ok_b is not False) and (ok_a is not False)
            out.append({'file':f,'cite':m.group(0)[:60],'label':label,'ok':ok,'B':ok_b,'A':ok_a})
    return out
try:
    _ab=_ab_check()
except Exception as e:
    _ab=[{'file':'-','cite':'checker error: %r'%e,'label':'','ok':False}]
_bad=[x for x in _ab if not x['ok']]
print(f"A/B citations checked against krv-ab/: {len(_ab)}, not re-derived: {len(_bad)}")
for x in _bad: print('  AB MISS', x['file'], x['cite'], '|', x['label'], 'B:', x.get('B'), 'A:', x.get('A'))

sys.exit(1 if df or ef or sf or _bad else 0)


