#!/usr/bin/env python3
"""Run each command in one restored Unix V1 shell and print its transcript."""

import sys

from v1_smoke import main


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit("usage: simh_run.py CMD [CMD ...]")
    sys.exit(main([], guest_commands=sys.argv[1:]))
