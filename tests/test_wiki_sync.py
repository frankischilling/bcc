#!/usr/bin/env python3
"""Check wiki publication against the selected Git tree."""
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]


class WikiSync(unittest.TestCase):
    def test_reviewed_tree(self):
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / 'source'
            dest = Path(directory) / 'published'
            subprocess.run(['git', 'clone', '-q', '--shared', '--no-checkout', str(ROOT),
                            str(source)], check=True)
            subprocess.run(['git', 'checkout', 'HEAD', '--', 'wiki', 'scripts/sync_wiki.py',
                            '.gitattributes'], cwd=source, check=True)
            script = source / 'scripts/sync_wiki.py'
            shutil.copyfile(ROOT / 'scripts/sync_wiki.py', script)
            subprocess.run(['git', 'init', '-q', str(dest)], check=True)
            command = [sys.executable, str(script), str(dest), '--revision', 'HEAD']
            # The linked source files exist in the commit and are absent from this checkout.
            subprocess.run(command, check=True, capture_output=True)
            subprocess.run([*command, '--check'], check=True, capture_output=True)
            self.assertTrue((dest / 'Home.md').is_file())
            saved = (dest / 'Home.md').read_bytes()
            for name in ('Home.md', 'unreviewed.md'):
                page = source / 'wiki' / name
                if page.exists():
                    original = page.read_bytes()
                    page.unlink()
                else:
                    original = None
                    page.write_text('# Working draft\n')
                result = subprocess.run(command, capture_output=True)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn(name.encode(), result.stderr)
                self.assertEqual((dest / 'Home.md').read_bytes(), saved)
                if original is None:
                    page.unlink()
                else:
                    page.write_bytes(original)
            (source / 'wiki/Home.md').write_text('# Working draft\n')
            result = subprocess.run(command, capture_output=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(b'differs from the requested revision', result.stderr)
            self.assertEqual((dest / 'Home.md').read_bytes(), saved)


if __name__ == '__main__':
    unittest.main()
