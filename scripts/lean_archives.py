"""Export only the pinned Git trees. Never package a working directory."""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'public/ai-math/checks'


def matches_snapshot(manuscript, snapshot, spec):
    if manuscript == snapshot:
        return True
    # A reviewed abstract revision must leave the entire rest of the source unchanged.
    digest = spec.get('reviewedAbstractSha256')
    if not digest:
        return False
    pattern = rb'\\begin\{abstract\}(.*?)\\end\{abstract\}'
    current, original = [list(re.finditer(pattern, tex, re.S)) for tex in (manuscript, snapshot)]
    return (len(current) == len(original) == 1
            and hashlib.sha256(current[0][1]).hexdigest() == digest
            and manuscript[:current[0].start()] == snapshot[:original[0].start()]
            and manuscript[current[0].end():] == snapshot[original[0].end():])


def archive(repo, slug, spec):
    project, commit = spec['project'], spec['commit']
    paths = ['LICENSE', project]
    if spec.get('companion'):
        paths.append(spec['companion'] + '/paper')
    if not re.fullmatch('[0-9a-f]{40}', commit) or not all(
        re.fullmatch('[a-z0-9-]+', name) for name in (slug, project, spec.get('companion', project))
    ):
        raise ValueError(f'Invalid project or commit for {slug}')

    prefix = slug + '-lean/'
    data = subprocess.check_output(
        ['git', '-C', repo, 'archive', '--format=zip', '-9', '--prefix='+prefix, commit, '--', *paths],
        env={**os.environ, 'TZ': 'UTC'})
    stream = io.BytesIO(data)
    with zipfile.ZipFile(stream, 'a') as z:
        def read(name):
            return z.read(prefix + project + '/' + name)

        for file in ('lean-toolchain', 'lakefile.toml', 'lake-manifest.json', 'Challenge.lean',
                     'Solution.lean', 'README.md', 'formalization.yaml', 'comparator.json'):
            if not read(file):
                raise ValueError(f'Missing {project}/{file}')
        snapshot = json.loads(read('paper/snapshot.json'))
        if snapshot['source'] != f'src/content/ai-math/{slug}.tex':
            raise ValueError(f'Wrong manuscript for {slug}')
        for name, digest in snapshot['sha256'].items():
            if hashlib.sha256(read('paper/' + name)).hexdigest() != digest:
                raise ValueError(f'Invalid snapshot file {name}')
        source = (ROOT / snapshot['source']).read_bytes()
        manuscript = re.sub(rb'\A(?:% (?:date|lean|scope|subject|cross-list): [^\n]*\n)+', b'', source)
        if not matches_snapshot(manuscript, read('paper/main.tex'), spec) or b'% lean: ' not in source:
            raise ValueError(f'Review the statement correspondence and snapshot for {slug}')
        if z.testzip() or any({'.lake', '.git', '__pycache__'} & set(Path(n).parts)
                              or n.endswith(('.pyc', '.olean')) for n in z.namelist()):
            raise ValueError(f'Invalid archive for {slug}')
        entry = zipfile.ZipInfo(prefix+'README.md', z.getinfo(prefix+'LICENSE').date_time)
        entry.create_system = 3
        entry.external_attr = 0o100644 << 16
        z.writestr(entry, f"""# Lean supplement

Open [{project}/README.md]({project}/README.md) and run the reproduction commands
inside that directory. The [manuscript]({project}/paper/main.tex) and the proof
sources are included. Lake downloads the pinned external dependencies.

[Source commit](https://github.com/LucaBlanchi/lean-formalizations/tree/{commit}/{project})
""")
    return stream.getvalue()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo', type=Path, default=ROOT.parent / 'lean-formalizations')
    parser.add_argument('--check', action='store_true')
    parser.add_argument('slugs', nargs='*')
    args = parser.parse_args()
    records = json.loads((ROOT / 'src/data/publications.json').read_text())
    projects = {s: r['lean'] for s, r in records.items() if 'lean' in r}
    for slug in args.slugs or projects:
        if slug not in projects:
            parser.error(f'No pinned release for {slug}')
        data = archive(args.repo, slug, projects[slug])
        path = OUT / (slug+'-lean.zip')
        checksum = (hashlib.sha256(data).hexdigest()+'  '+path.name+'\n').encode()
        for file, content in [(path, data), (path.with_suffix('.zip.sha256'), checksum)]:
            if args.check:
                if file.read_bytes() != content:
                    raise SystemExit(f'Stale artifact: {file}')
            else:
                file.write_bytes(content)
        print(f'{slug}: {len(data):,} bytes')


if __name__ == '__main__':
    main()
