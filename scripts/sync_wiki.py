#!/usr/bin/env python3
"""Prepare the published wiki from reviewed repository pages, without pushing."""
import argparse
from pathlib import Path, PurePosixPath
import posixpath
import re
import subprocess
from urllib.parse import quote

ROOT = Path(__file__).resolve().parents[1]
REPOSITORY = 'https://github.com/frankischilling/bcc'
# Keep existing page URLs, whose original filenames included an extra .md.
LEGACY = {'B_LANGUAGE', 'WIKI_ARRAYS_POINTERS', 'WIKI_CONTROL_STRUCTURES',
          'WIKI_DATA_TYPES', 'WIKI_EXAMPLES', 'WIKI_FILE_IO', 'WIKI_FUNCTIONS',
          'WIKI_IO_FUNCTIONS', 'WIKI_RUNTIME_LIBRARY', 'WIKI_STRING_OPERATIONS',
          'WIKI_SYSTEM_CALLS', 'WIKI_TESTS'}


def page_name(source):
    return source.name if source.stem in LEGACY else source.stem


def revision_tree(revision):
    records = subprocess.check_output(
        ['git', 'ls-tree', '-rtz', '--full-tree', revision], cwd=ROOT)
    tree = {PurePosixPath('.'): 'tree'}
    for record in records.split(b'\0'):
        if record:
            header, path = record.split(b'\t', 1)
            tree[PurePosixPath(path.decode('utf-8', 'surrogateescape'))] = header.split()[1].decode()
    return tree


def render(source, text, revision, tree):
    def link(match):
        title, target = match.groups()
        if target.startswith(('https://', 'http://', '#', 'mailto:')):
            return match[0]
        path, separator, fragment = target.partition('#')
        resolved = PurePosixPath(posixpath.normpath(source.parent / path))
        if resolved not in tree:
            raise ValueError(f'{source.name}: invalid local link {target}')
        if resolved.parent == PurePosixPath('wiki') and resolved.suffix == '.md':
            url = REPOSITORY+'/wiki/'+quote(page_name(resolved))
        else:
            kind = 'blob' if tree[resolved] == 'blob' else 'tree'
            url = f'{REPOSITORY}/{kind}/{revision}/'+quote(resolved.as_posix())
        if separator: url += '#'+fragment
        return f'[{title}]({url})'
    text = re.sub(r'\[([^\]\n]+)\]\(([^)\n]+)\)', link, text)
    status = f'Implementation notes reflect [revision {revision[:7]}]({REPOSITORY}/tree/{revision}).'
    status += '\n\n'
    heading, newline, rest = text.partition('\n')
    return heading+'\n\n'+status+rest.lstrip('\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path, help='local checkout of bcc.wiki.git')
    parser.add_argument('--revision', required=True, help='commit containing the reviewed pages')
    parser.add_argument('--check', action='store_true', help='compare without writing')
    args = parser.parse_args()
    revision = subprocess.check_output(['git', 'rev-parse', '--verify', args.revision+'^{commit}'], cwd=ROOT, text=True).strip()
    target = args.directory.resolve(strict=True)
    if target == ROOT or not (target/'.git').exists():
        parser.error('destination must be a separate Git checkout')
    tree = revision_tree(revision)
    pages = {path for path in tree if path.parent == PurePosixPath('wiki') and path.suffix == '.md'}
    working = {PurePosixPath('wiki', path.name) for path in (ROOT / 'wiki').glob('*.md')}
    if pages != working:
        names = ', '.join(str(path) for path in sorted(pages ^ working))
        parser.error(f'working wiki page list differs from the requested revision ({names})')
    rendered = []
    for source in sorted(pages):
        committed = subprocess.check_output(['git', 'show', f'{revision}:{source}'], cwd=ROOT)
        if committed != (ROOT / source).read_bytes():
            parser.error(f'{source.name} differs from the requested revision; commit and review it first')
        rendered.append((target / (page_name(source) + '.md'),
                         render(source, committed.decode('utf-8'), revision, tree)))
    changed = 0
    for path, content in rendered:
        if path.exists() and path.read_text() == content: continue
        changed += 1
        print(('DIFF: ' if args.check else 'WRITE: ')+path.name)
        if not args.check: path.write_text(content)
    print(f'{len(pages)} pages checked; {changed} changed')
    return bool(changed) if args.check else 0


if __name__ == '__main__':
    raise SystemExit(main())
