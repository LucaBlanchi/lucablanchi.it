"""Build the site and submission artifacts from standalone amsart papers."""
import argparse
import hashlib
import html
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile

from supplements import supplements

ROOT = Path(__file__).resolve().parents[1]
PAPERS = ROOT / 'src/content/ai-math'
DEST = ROOT / 'src/generated/ai-math'
TOOLS = ROOT / '.tools'
os.environ['PATH'] = os.pathsep.join(map(str, [TOOLS, *TOOLS.glob('TinyTeX/bin/*'), os.environ['PATH']]))


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pdf(source, work):
    shutil.copyfile(source, work / 'main.tex')
    for _ in range(3):
        proc = subprocess.run(['pdflatex', '-interaction=nonstopmode', '-halt-on-error',
                               '-no-shell-escape', 'main.tex'], cwd=work, stdout=subprocess.PIPE)
        log = proc.stdout.decode(errors='replace')
        if proc.returncode:
            raise ValueError(log[-1200:])
        if 'Rerun' not in log and 'undefined' not in log:
            break
    issues = re.findall(r'^.*(?:Overfull|undefined|multiply defined|Rerun|Missing character).*$', log, re.M)
    if issues:
        raise ValueError('\n'.join(issues))
    return (work / 'main.aux').read_text()


def pandoc(tex, fmt='html5'):
    proc = subprocess.run(['pandoc', '--sandbox', '-f', 'latex', '-t', fmt, '--wrap=none', '--math-method=mathml'],
                          text=True, input=tex, capture_output=True)
    if proc.returncode or (proc.stderr and fmt != 'plain'):
        raise ValueError(proc.stderr[:1000])
    return proc.stdout.strip()


def render(tex, aux):
    """Use LaTeX's resolved numbers and Pandoc's native MathML."""
    labels = dict(re.findall(r'\\newlabel{([^}]+)}{{([^}]*)}', aux))
    bib = dict(re.findall(r'\\bibcite{([^}]+)}{([^}]+)}', aux))
    preamble, body = tex.split(r'\maketitle')
    macros = '\n'.join(re.findall(r'^\\newcommand.*', preamble, re.M))
    macros += re.sub(r'\\DeclareMathOperator{(.*?)}{(.*?)}', r'\\newcommand{\1}{\\operatorname{\2}}',
                     '\n'.join(re.findall(r'^\\DeclareMathOperator.*', preamble, re.M)))
    # In print the label is plain text. Only HTML links to the site's downloads.
    body = re.sub(r'\\suppfile\{([\w./-]+)\}', r'\\href{/ai-math/checks/\1}', body)
    body = body.split(r'\end{document}')[0]
    body = re.sub(r'\\begin{thebibliography}{.*?}', r'\\section*{References}', body)
    body = body.replace(r'\end{thebibliography}', '')
    body = re.sub(r'\\bibitem(?:\[.*?\])?{(.*?)}',
                  lambda m: r'\hypertarget{bib-'+m[1]+r'}{}['+bib[m[1]]+'] ', body)

    def cite(m):
        links = [r'\hyperlink{bib-'+k.strip()+'}{'+bib[k.strip()]+'}' for k in m[2].split(',')]
        return '[' + ', '.join(links + ([m[1]] if m[1] else [])) + ']'

    body = re.sub(r'\\cite(?:\[(.*?)\])?{(.*?)}', cite, body)
    body = re.sub(r'\\(eq)?ref{(.*?)}', lambda m: r'\hyperlink{'+m[2]+'}{'+
                  ('('+labels[m[2]]+')' if m[1] else labels[m[2]])+'}', body)
    body = re.sub(r'\\begin{equation}\\label{(.*?)}', lambda m: r'\[\tag{'+labels[m[1]]+r'}\label{'+m[1]+'}', body)
    body = body.replace(r'\end{equation}', r'\]')
    body = body.replace(r'\begin{align*}', r'\[\begin{aligned}').replace(r'\end{align*}', r'\end{aligned}\]')
    equations = []

    def display(m):
        tag = re.search(r'\\tag{(.*?)}', m[1])
        anchor = re.search(r'\\label{(.*?)}', m[1])
        equations.append((tag and tag[1], anchor and anchor[1]))
        return r'\['+re.sub(r'\\(?:tag|label){.*?}', '', m[1])+r'\]'

    body = re.sub(r'\\\[(.*?)\\\]', display, body, flags=re.S)
    section = sub = counter = 0
    appendix = False
    by_section = r'\newtheorem{theorem}{Theorem}[section]' in preamble

    def heading(m):
        nonlocal section, sub, counter, appendix
        if m[0] == r'\appendix':
            section, appendix = 0, True
            return ''
        if m[1]:
            if m[1] == 'section':
                section += 1
                sub = 0
                if by_section:
                    counter = 0
            else:
                sub += 1
            n = chr(64 + section) if appendix else str(section)
            return '\\'+m[1]+'{'+('Appendix ' if appendix and not sub else '')+n+('.'+str(sub) if sub else '')+'. '
        kind = m[2]
        name = kind.capitalize()
        if kind == 'proof':
            return r'\emph{'+(m[3] or name)+'.} '
        if r'\newtheorem*{'+kind+'}' not in preamble:
            counter += 1
            name += ' '+(str(section)+'.' if by_section else '')+str(counter)
        return r'\textbf{'+name+(' ('+m[3]+')' if m[3] else '')+'.} '

    env = '(theorem|proposition|lemma|corollary|proof)'
    body = re.sub(r'\\appendix|\\(section|subsection){|\\begin{'+env+r'}(?:\[(.*?)\])?', heading, body)
    body = re.sub(r'\\end{'+env+'}', lambda m: ' □\n\n' if m[1]=='proof' else '\n\n', body)
    body = re.sub(r'\\label{(.*?)}', r'\\hypertarget{\1}{}', body)
    body = re.sub(r'\\(?:begin|end){(?:samepage|center)}', '', body).replace(r'\qed', '□')
    result = pandoc(macros+'\n\n'+body)
    numbers = iter(equations)

    def wrap(m):
        tag, anchor = next(numbers)
        ident = ' id="'+anchor+'"' if anchor else ''
        number = '<span class="equation-number">('+tag+')</span>' if tag else ''
        return '<span class="paper-equation"'+ident+'>'+m[0]+number+'</span>'

    result = re.sub(r'<math [^>]*display="block".*?</math>', wrap, result, flags=re.S)
    if next(numbers, None) or 'class="math ' in result:
        raise ValueError('Unrendered display math')
    result = re.sub(r'<(/?)h([12])\b', lambda m:'<'+m[1]+'h'+str(int(m[2])+1), result)
    result = result.replace('<h2 class="unnumbered" id="references">', '<h2 id="references">')
    items = re.findall(r'<h2 id="([^"]+)">(.*?)</h2>', result)
    toc = ''.join(f'<li><a href="#{key}">{text}</a></li>' for key,text in items)
    if len(items)>3:
        result = '<nav class="paper-toc" aria-label="Contents"><ol>'+toc+'</ol></nav>\n'+result
    ids = re.findall(' id="([^"]+)"', result)
    missing = set(re.findall('href="#([^"]+)"', result))-set(ids)
    if missing or len(ids)!=len(set(ids)):
        raise ValueError(f'Check anchors {missing}')
    return result


def metadata(tex):
    fields = dict(re.findall(r'^% ([\w-]+): (.*)$', tex, re.M))

    def command(name):
        return re.search(r'^\\'+name+r'(?:\[.*?\])?{(.*)}$', tex, re.M)[1]

    abstract = tex.split(r'\begin{abstract}')[1].split(r'\end{abstract}')[0].strip()
    if not command('thanks') or not command('author'):
        raise ValueError('Missing attribution')
    title = pandoc(command('title'), 'plain')
    codes = re.findall(r'\d\d[A-Z]\d\d', command('subjclass'))
    if not 1 <= len(codes) <= 5 or not 1 <= len(title) <= 240 or not 1 <= len(abstract) <= 8000:
        raise ValueError('Check MSC codes, title and abstract lengths')
    if not re.fullmatch(r'\d{4}-\d\d-\d\d', fields['date']):
        raise ValueError('Expected ISO date')
    return {
        'title': title,
        'abstract': abstract,
        'subject': fields['subject'],
        'crossListSubjects': fields.get('cross-list', '').split(),
        'mscCodes': codes,
        'tags': pandoc(command('keywords'), 'plain').split(', '),
    }, fields


def process(source, action):
    tex = source.read_text()
    if 'lucablanchi.it' in tex.lower():
        raise ValueError('Use permanent citations and local ancillary files in manuscripts')
    slug = source.stem
    path = DEST / (slug+'.json')
    document = DEST / (slug+'.pdf')
    data = json.loads(path.read_text()) if path.exists() else {}
    fresh = (data.get('sourceHash') == digest(source) and document.exists()
             and data.get('pdfHash') == digest(document) and data.get('builderHash') == digest(Path(__file__)))
    if action == 'check':
        if not fresh:
            raise ValueError('Stale outputs')
        supplements(slug, data['html'], action)
        return
    if fresh and action == 'build':
        supplements(slug, data['html'], action)
        return
    meta, fields = metadata(tex)
    if not fresh or action=='rebuild':
        with tempfile.TemporaryDirectory() as temp:
            work = Path(temp)
            aux = pdf(source, work)
            data = dict(title=meta['title'], date=fields['date'], formalization=fields.get('lean'),
                        leanScope=fields.get('scope'), abstract=' '.join(pandoc(meta['abstract'], 'plain').split()),
                        abstractHtml=pandoc(meta['abstract']), html=render(tex, aux),
                        sourceHash=digest(source), builderHash=digest(Path(__file__)),
                        pdfHash=digest(work / 'main.pdf'))
            DEST.mkdir(exist_ok=True, parents=True)
            shutil.copyfile(work / 'main.pdf', document)
            path.write_text(json.dumps(data, ensure_ascii=False, indent=2)+'\n')
    ancillary = supplements(slug, data['html'], action)
    if action == 'hexagon':
        folder = ROOT / '.review/hexagon' / slug
        folder.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(folder/'source.zip','w',zipfile.ZIP_DEFLATED) as z:
            z.write(source,'main.tex')
            for name, content in ancillary.items():
                z.writestr('anc/' + name, content)
        shutil.copyfile(document, folder/'main.pdf')
        (folder/'editorial-metadata.json').write_text(json.dumps(meta, indent=2, ensure_ascii=False)+'\n')
        print(folder)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=['build','rebuild','check','hexagon'])
    parser.add_argument('slug', nargs='*')
    args = parser.parse_args()
    sources = {p.stem:p for p in PAPERS.glob('*.tex')}
    if args.action == 'check' and not args.slug:
        stale = {p.stem for p in DEST.glob('*') if p.suffix in ('.pdf','.json')} - sources.keys()
        if stale:
            parser.error(f'Orphaned outputs {stale}')
    if args.action=='hexagon' and not args.slug:
        parser.error('Choose the paper(s) to prepare')
    failed = []
    for slug in args.slug or sorted(sources):
        try:
            process(sources[slug], args.action)
        except Exception as e:
            print(slug, type(e).__name__, e, flush=True)
            failed.append(slug)
    if failed:
        raise SystemExit(1)
