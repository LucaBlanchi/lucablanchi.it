"""Package only the public verification files explicitly linked by a paper."""
import gzip
import hashlib
import io
from pathlib import Path
import re
import zipfile

CHECKS = Path(__file__).resolve().parents[1] / 'public/ai-math/checks'


def supplements(slug, html, action):
    """Return Hexagon files and keep the website's multi-file download in sync."""
    files = {}
    bundle = CHECKS / (slug + '-proof.zip')
    links = {CHECKS / link for link in re.findall(r'href="/ai-math/checks/([^"]+)"', html)}
    for path in sorted(links):
        if not path.resolve().is_relative_to(CHECKS):
            raise ValueError(f'Invalid supplement path: {path}')
        if path == bundle or path.name == 'SHA256SUMS':
            continue  # Generated below.
        if not path.is_file():
            raise ValueError(f'Missing supplement: {path}')
        if path.suffix == '.cpp':
            raise ValueError(f'Hexagon does not accept C++ ancillary files: {path.name}')
        if path.suffix not in ('.py', '.json', '.csv', '.tsv') and not path.name.endswith('.json.gz'):
            continue
        if path.name in files:
            raise ValueError(f'Duplicate ancillary filename: {path.name}')
        files[path.name] = path

    if bundle in links and not any(name.endswith('.py') for name in files):
        raise ValueError('Link the Python source of the verification archive')
    if len(files) <= 1 and bundle not in links and bundle.exists():
        raise ValueError(f'Unreferenced verification archive: {bundle.name}')

    contents = {name: p.read_bytes() for name, p in files.items()}
    ancillary = {}
    for name, data in contents.items():
        if name.endswith('.json.gz'):
            name = name.removesuffix('.gz')
            data = gzip.decompress(data)
        if name in ancillary:
            raise ValueError(f'Duplicate ancillary filename: {name}')
        ancillary[name] = data

    if any(b'lucablanchi.it' in content.lower() for content in ancillary.values()):
        raise ValueError('Remove personal site references from ancillary files')

    if len(files) > 1 or bundle in links:
        folders = {p.parent for p in files.values()}
        if len(folders) != 1 or CHECKS in folders:
            raise ValueError('Use one dedicated checks directory for a multi-file supplement')
        folder = folders.pop()
        readme = folder / 'README.md'
        if readme.exists():
            contents['README.md'] = readme.read_bytes()
        manifest = folder / 'SHA256SUMS'
        if manifest.exists() or manifest in links:
            contents['SHA256SUMS'] = ''.join(
                f'{hashlib.sha256(data).hexdigest()}  {name}\n'
                for name, data in contents.items()
            ).encode()
        stream = io.BytesIO()
        with zipfile.ZipFile(stream, 'w') as archive:
            for name, data in contents.items():
                archive.writestr(zipfile.ZipInfo(name), data, zipfile.ZIP_DEFLATED)
        outputs = {bundle: stream.getvalue()}
        if 'SHA256SUMS' in contents:
            outputs[manifest] = contents['SHA256SUMS']
        for target, data in outputs.items():
            if not target.exists() or target.read_bytes() != data:
                if action == 'check':
                    raise ValueError(f'Stale {target.name}. Run npm run paper:build')
                target.write_bytes(data)

    for path in links:
        if not path.is_file():
            raise ValueError(f'Missing supplement: {path}')
    return ancillary
