#!/usr/bin/env python3
"""Exercise archive publication using local bytes and an overlapping download."""
import errno
import hashlib
import importlib.util
import io
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch


ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location('archive_fetch', ROOT / 'historical-docs/fetch.py')
archive = importlib.util.module_from_spec(spec)
spec.loader.exec_module(archive)
ORIGINAL = b'cataloged scan'
ENTRY = {'url': 'https://example.test/scan', 'sha256': hashlib.sha256(ORIGINAL).hexdigest()}


class ArchiveFetch(unittest.TestCase):
    def test_overlapping_downloads(self):
        for other in (ORIGINAL, b'independent local scan'):
            with self.subTest(other=other), tempfile.TemporaryDirectory() as directory:
                path = Path(directory) / 'scan'
                def other_writer(*args, **kwargs):
                    path.write_bytes(other)
                    return io.BytesIO(ORIGINAL)
                with patch.object(archive, 'urlopen', other_writer):
                    if other == ORIGINAL:
                        self.assertEqual(archive.retrieve(ENTRY, path, False), 'verified')
                    else:
                        with self.assertRaisesRegex(ValueError, 'local file differs'):
                            archive.retrieve(ENTRY, path, False)
                self.assertEqual(path.read_bytes(), other)
                self.assertEqual(list(path.parent.iterdir()), [path])

    def test_filesystem_without_hard_links(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'scan'
            with patch.object(archive, 'urlopen', return_value=io.BytesIO(ORIGINAL)), \
                 patch.object(archive.os, 'link', side_effect=OSError(errno.ENOTSUP, 'unsupported')):
                self.assertEqual(archive.retrieve(ENTRY, path, False), 'downloaded')
            self.assertEqual(archive.retrieve(ENTRY, path, True), 'verified')


    @unittest.skipIf(os.name == 'nt', 'Windows uses exclusive rename')
    def test_failed_exclusive_copy_can_retry(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'scan'
            def short_copy(source, output):
                output.write(source.read(2))
                raise OSError('disk full')
            with patch.object(archive, 'urlopen', side_effect=lambda *a, **kw: io.BytesIO(ORIGINAL)), \
                 patch.object(archive.os, 'link', side_effect=OSError(errno.ENOTSUP, 'unsupported')):
                with patch.object(archive.shutil, 'copyfileobj', short_copy):
                    with self.assertRaisesRegex(OSError, 'disk full'):
                        archive.retrieve(ENTRY, path, False)
                self.assertFalse(path.exists())
                self.assertEqual(archive.retrieve(ENTRY, path, False), 'downloaded')


if __name__ == '__main__':
    unittest.main()
