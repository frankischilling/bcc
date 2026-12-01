#!/usr/bin/env python3
"""Recognize draft changes confined to the standalone PDP-11 linker."""

import argparse
from pathlib import Path
import re
import subprocess
import sys


BOOTSTRAP = 'pdp-11/bcc-pdp/bootstrap/'
SUITE = 'tests/run_suite.py'
TEST_NAMES = ('archive', 'object', 'relocation', 'link_words', 'globals',
              'selection', 'layout', 'link_output')
TEST_PATHS = {f'{BOOTSTRAP}test_{name}.py' for name in TEST_NAMES}
DOCS = {'docs/historical-audit.md', BOOTSTRAP + 'README.md'}
LINKER_SOURCE = re.compile(re.escape(BOOTSTRAP) + r'linker/[a-z][a-z0-9_]*\.b')
REGISTRATION = re.compile(
    r"^        enqueue\(\[sys\.executable, str\(root/'("
    + re.escape(BOOTSTRAP) + r"test_(?:" + '|'.join(TEST_NAMES) + r")\.py)'\),\n"
    r"                 '--compiler', str\(compiler\)\], '[^'\n]+'\)\n",
    re.MULTILINE,
)


def linker_registrations(source):
    """Read the contiguous host test registrations starting with the archive test."""
    first = REGISTRATION.search(source)
    if not first or first[1] != BOOTSTRAP + 'test_archive.py':
        raise ValueError('missing archive test registration')
    entries = {}
    end = first.start()
    while match := REGISTRATION.match(source, end):
        if match[1] in entries:
            raise ValueError('duplicate linker test registration')
        entries[match[1]] = match[0]
        end = match.end()
    return source[:first.start()] + source[end:], entries


def select_scope(changes, base_suite, head_suite):
    changed_tests = set()
    relevant = False
    for status, path in changes:
        if status not in {'A', 'M'}:
            return 'full'
        if path in TEST_PATHS:
            changed_tests.add(path)
            relevant = True
        elif LINKER_SOURCE.fullmatch(path):
            relevant = True
        elif path not in DOCS and path != SUITE:
            return 'full'
    if not relevant:
        return 'full'
    base_other, base_entries = linker_registrations(base_suite)
    head_other, head_entries = linker_registrations(head_suite)
    retained = {path: entry for path, entry in head_entries.items() if path in base_entries}
    added = head_entries.keys() - base_entries.keys()
    if (base_other == head_other and list(retained.items()) == list(base_entries.items())
            and changed_tests <= head_entries.keys() and added <= changed_tests):
        return 'linker'
    return 'full'


def git(*args):
    return subprocess.check_output(['git', *args])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    command = parser.add_mutually_exclusive_group(required=True)
    command.add_argument('--base', help='exact PR base commit from the event')
    command.add_argument('--linker-tests', action='store_true', help='list the registered focused tests')
    args = parser.parse_args()
    if args.linker_tests:
        _, entries = linker_registrations(Path(SUITE).read_text())
        print('\n'.join(entries))
        return

    mode = 'full'
    try:
        if not re.fullmatch(r'[0-9a-f]{40}', args.base):
            raise ValueError('invalid base commit')
        parents = git('show', '-s', '--format=%P', 'HEAD').decode().split()
        if len(parents) != 2 or parents[0] != args.base:
            raise ValueError('checkout does not match the pull request merge commit')
        paths = git('diff', '--name-status', '--no-renames', '-z', args.base, 'HEAD', '--')
        fields = iter(paths.decode().split('\0')[:-1])
        mode = select_scope(zip(fields, fields, strict=True), git('show', f'{args.base}:{SUITE}').decode(),
                            git('show', f'HEAD:{SUITE}').decode())
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        print(f'Using full conformance: {error}', file=sys.stderr)
    print(mode)


if __name__ == '__main__':
    main()
