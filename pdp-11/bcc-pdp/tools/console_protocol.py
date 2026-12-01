"""Frame one guest command without confusing its output with the shell prompt."""
import math
import re


class TelnetConsole:
    """Read SIMH console data across socket boundaries (RFC 854)."""

    def __init__(self, sock):
        self.socket = sock
        self.state = 'data'

    def read(self):
        chunk = self.socket.recv(4096)
        if not chunk:
            raise EOFError('SIMH closed the guest console')
        output = bytearray()
        for byte in chunk:
            if self.state == 'data':
                if byte == 255:
                    self.state = 'command'
                else:
                    output.append(byte)
            elif self.state == 'command':
                if byte in (251, 252, 253, 254):  # WILL, WONT, DO, DONT
                    self.state = 'option'
                elif byte == 250:  # SB starts a subnegotiation
                    self.state = 'subnegotiation'
                else:
                    if byte == 255:
                        output.append(byte)
                    self.state = 'data'
            elif self.state == 'option':
                self.state = 'data'
            elif self.state == 'subnegotiation':
                if byte == 255:
                    self.state = 'subcommand'
            else:
                self.state = 'data' if byte == 240 else 'subnegotiation'
        return bytes(output)


def command_line(command, marker):
    if not re.fullmatch(r'[A-Za-z0-9_]+', marker):
        raise ValueError('invalid console completion marker')
    return f'{command}; echo; echo {marker}'


def completion_pattern(marker):
    return re.compile(rb'\r?\n' + re.escape(marker.encode('ascii')) + rb' ?\r?\n# $')


def program_output(raw, line, marker, *, show_command=None):
    text = raw.decode('latin-1').replace('\r\n', '\n')
    echo = line + '\n'
    if text.startswith(echo):
        text = text[len(echo):]
        if show_command is not None:
            text = show_command + "\n" + text
    # The restored echo leaves a space after its final argument.
    suffix = re.search(r'\n' + re.escape(marker) + r' ?\n# \Z', text)
    if suffix is None:
        raise ValueError('guest command has no shell completion marker')
    return text[:suffix.start()]


def compile_failure(output, produced, diagnostic=None):
    """Require a driver failure, no executable, and any requested message."""
    failed = re.search(
        rb'(?:^|[\r\n])b: (?:pass failed|assembler failed|program exceeds 16 KB|'
        rb'(?:unresolved|missing|truncated) assembler relocation)[\r\n]',
        output) is not None
    requested = diagnostic is None or diagnostic.encode('utf-8') in output
    return not produced and failed and requested


def positive_seconds(value):
    """Parse a finite deadline interval without accepting zero or NaN."""
    seconds = float(value)
    if not math.isfinite(seconds) or seconds <= 0:
        raise ValueError('timeout must be a positive finite number of seconds')
    return seconds


class StageProgress:
    """Recognize short, complete test-stage lines without forwarding console controls."""

    def __init__(self):
        self.line = bytearray()
        self.overflow = False

    def feed(self, data):
        stages = []
        for byte in data:
            if byte in (10, 13):
                if not self.overflow:
                    match = re.fullmatch(rb'BCC_STAGE ([a-z]{1,32})', self.line)
                    if match:
                        stages.append(match[1].decode('ascii'))
                self.line.clear()
                self.overflow = False
            elif len(self.line) < 64:
                self.line.append(byte)
            else:
                self.overflow = True
        return stages
