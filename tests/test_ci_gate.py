#!/usr/bin/env python3
"""The CI gates must not accept failed, cancelled, skipped or absent lanes."""
import importlib.util
import itertools
from pathlib import Path
import subprocess
import unittest

GATE = Path(__file__).resolve().parents[1] / '.github/scripts/require-success.sh'
SPEC = importlib.util.spec_from_file_location('test_scope', GATE.with_name('test_scope.py'))
SCOPE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(SCOPE)


class Gate(unittest.TestCase):
    def run_gate(self, values, count=3):
        return subprocess.run(['sh', str(GATE), str(count), *values], capture_output=True, text=True, timeout=5)

    def test_all_lane_states(self):
        for count in (1, 2, 3):
            for values in itertools.product(('success', 'failure', 'cancelled', 'skipped'), repeat=count):
                with self.subTest(count=count, values=values):
                    result = self.run_gate(values, count)
                    self.assertEqual(result.returncode, 0 if values == ('success',) * count else 1)

    def test_missing_or_extra_lanes(self):
        for expected in (1, 2, 3, 5):
            for count in range(7):
                if count != expected:
                    with self.subTest(expected=expected, count=count):
                        self.assertEqual(self.run_gate(['success'] * count, expected).returncode, 2)

    def test_five_lane_host_gate(self):
        self.assertEqual(self.run_gate(['success'] * 5, 5).returncode, 0)
        for index in range(5):
            values = ['success'] * 5
            values[index] = 'skipped'
            self.assertEqual(self.run_gate(values, 5).returncode, 1)

    def test_unknown_states(self):
        for count in (1, 2, 3):
            for value in ('', 'pending', 'SUCCESS', '--pair', '3'):
                with self.subTest(count=count, value=value):
                    self.assertEqual(self.run_gate([value] + ['success'] * (count - 1), count).returncode, 1)

    def test_bootstrap_gate_covers_all_lanes(self):
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        gate = workflow.split('  b_bootstrap:\n', 1)[1].split('\n  assembly:', 1)[0]
        self.assertIn('needs: [scope, b_bootstrap_checks, b_native, b_native_rebuild]', gate)
        self.assertIn("if: ${{ !cancelled() && needs.scope.outputs.mode != 'linker' }}", gate)
        self.assertIn('BOOTSTRAP_RESULT: ${{ needs.b_bootstrap_checks.result }}', gate)
        self.assertIn('NATIVE_RESULT: ${{ needs.b_native.result }}', gate)
        self.assertIn('REBUILD_RESULT: ${{ needs.b_native_rebuild.result }}', gate)
        self.assertIn('require-success.sh 3 "$BOOTSTRAP_RESULT" "$NATIVE_RESULT" "$REBUILD_RESULT"', gate)

    def test_native_matrix_preserves_every_seed(self):
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        lane = workflow.split('  b_native:\n', 1)[1].split('  b_native_rebuild:\n', 1)[0]
        self.assertIn('cc: [gcc, clang]', lane)
        self.assertIn('stage: [host, 1, 2, 3]', lane)
        self.assertIn('NATIVE_COMPILER=../bcc', lane)
        self.assertIn('NATIVE_COMPILER=../bcc-b/build/stage${{ matrix.stage }}/bbc NATIVE_FLAGS=--bootstrap', lane)
        self.assertIn('test_elfimage.py --close-faults', lane)
        self.assertIn('test_x64.py --close-faults', lane)
        makefile = (GATE.parents[2] / 'native-b/Makefile').read_text()
        tests = makefile.split('NATIVE_TESTS :=', 1)[1].split('native-stage-test:', 1)[0]
        expected = ('elfimage', 'x64', 'labels', 'ops', 'calls', 'data', 'resolver',
                    'runtime', 'argv', 'control', 'memory', 'scalar', 'arity', 'frontend')
        for name in expected:
            self.assertEqual(tests.count('test_' + name + '.py'), 1)
        self.assertIn('../pdp-11/bcc-pdp/bootstrap/test_source_reader.py', tests)

    def test_unix_v1_gate_covers_all_lanes(self):
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        gate = workflow.split('  unix-v1:\n', 1)[1].split('\n  b-passes-v1:', 1)[0]
        self.assertIn('needs: [scope, unix_v1_seed, unix_v1_runtime, unix_v1_bootstrap]', gate)
        self.assertIn("if: ${{ !cancelled() && needs.scope.outputs.mode != 'linker' }}", gate)
        for variable, lane in (('SEED', 'seed'), ('RUNTIME', 'runtime'), ('RESOLVER', 'bootstrap')):
            self.assertIn(variable + '_RESULT: ${{ needs.unix_v1_' + lane + '.result }}', gate)
        self.assertIn('require-success.sh 3 "$SEED_RESULT" "$RUNTIME_RESULT" "$RESOLVER_RESULT"', gate)

    def test_invalid_lane_count(self):
        for count in ('', '0', '1', '4', '-1', 'two', '--pair'):
            with self.subTest(count=count):
                self.assertEqual(self.run_gate(['success'] * 3, count).returncode, 2)
        self.assertEqual(subprocess.run(['sh', str(GATE)], capture_output=True, timeout=5).returncode, 2)

    def test_only_scope_and_result_gates_use_lightweight_runners(self):
        import re
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        jobs = re.split(r'^  ([A-Za-z0-9_-]+):\n', workflow, flags=re.MULTILINE)
        slim = []
        for index in range(1, len(jobs), 2):
            name, body = jobs[index:index + 2]
            if 'runs-on: ubuntu-slim' in body:
                slim.append(name)
                self.assertIn('timeout-minutes: 5', body)
                if name == 'scope':
                    self.assertIn('test_scope.py --base', body)
                else:
                    self.assertIn('require-success.sh', body)
                self.assertNotIn('run: make', body)
        self.assertEqual(set(slim), {'scope', 'b_bootstrap', 'host', 'sanitizers', 'sanitizer_generated', 'unix-v1',
                                     'b-vm', 'b-passes-v1', 'b-toolchain-v1'})

    def test_host_suite_concurrency_is_explicit(self):
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        self.assertEqual(workflow.count('BCC_TEST_JOBS=4 make test\n'), 2)
        self.assertIn('BCC_TEST_JOBS=4 make -C bccasm "${{ matrix.target }}"', workflow)
        runner = GATE.parents[2] / 'tests/run_suite.py'
        self.assertIn("os.environ.get('BCC_TEST_JOBS', '1')", runner.read_text())

    def test_workflow_supplies_explicit_counts(self):
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        self.assertIn('needs: [scope, host_tests, b_bootstrap_checks, b_native, b_native_rebuild, assembly]', workflow)
        self.assertIn('require-success.sh 5 "$HOST_RESULT" "$BOOTSTRAP_RESULT" "$NATIVE_RESULT" '
                      '"$REBUILD_RESULT" "$ASSEMBLY_RESULT"', workflow)
        self.assertIn('require-success.sh 2 "$COMPILER_RESULT" "$GENERATED_RESULT"', workflow)


class Scope(unittest.TestCase):
    def registration(self, name):
        return (f"        enqueue([sys.executable, str(root/'{SCOPE.BOOTSTRAP}test_{name}.py'),\n"
                f"                 '--compiler', str(compiler)], '{name}')\n")

    def test_focused_linker_registration(self):
        archive = self.registration('archive')
        obj = self.registration('object')
        changes = [('A', SCOPE.BOOTSTRAP + 'linker/object.b'),
                   ('A', SCOPE.BOOTSTRAP + 'test_object.py'), ('M', SCOPE.SUITE)]
        self.assertEqual(SCOPE.select_scope(changes, archive + 'tail', archive + obj + 'tail'), 'linker')
        for base, head, paths in (
            (archive, archive + obj, changes + [('M', 'bcc-c/main.c')]),
            (archive, archive + obj, changes + [('T', SCOPE.BOOTSTRAP + 'linker/archive.b')]),
            (archive, archive, changes),
            (archive, archive + obj + 'changed other behavior', changes),
            (archive + obj, archive, [('M', SCOPE.BOOTSTRAP + 'linker/archive.b')]),
            (archive, archive + obj, [changes[0], changes[2]]),
            (archive, archive + obj, [changes[0], ('M', changes[1][1]), changes[2]]),
            (archive, archive, [('M', 'docs/historical-audit.md')]),
        ):
            with self.subTest(head=head, paths=paths):
                self.assertEqual(SCOPE.select_scope(paths, base, head), 'full')

    def test_focused_runs_are_restricted_to_repo_drafts(self):
        workflow = (GATE.parents[1] / 'workflows/conformance.yml').read_text()
        scope = workflow.split('  scope:\n', 1)[1].split('  linker_draft:\n', 1)[0]
        self.assertIn('ready_for_review', workflow)
        self.assertIn("github.event_name == 'pull_request' && github.event.pull_request.draft", scope)
        self.assertIn('github.event.pull_request.head.repo.full_name == github.repository', scope)
        self.assertIn("needs.scope.result == 'skipped' || needs.scope.outputs.mode == 'full'", workflow)


if __name__ == '__main__':
    unittest.main()
