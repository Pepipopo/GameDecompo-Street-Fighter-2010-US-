"""Minimal two-pass 6502 assembler for the ca65-syntax subset the disassembler emits.
Used to prove the disassembly rebuilds the original ROM byte-for-byte.

Usage: python3 asm.py <src_dir> <out.nes>
"""
import sys, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from op6502 import REV

SEG_BASE, SEG_SIZE, SEG_ORDER = {}, {}, []


def load_cfg(path):
    """Read MEMORY areas from an ld65 config (segment name == memory area name, or HEADER->HDR)."""
    SEG_BASE.clear(); SEG_SIZE.clear(); SEG_ORDER.clear()
    txt = open(path).read()
    mem = txt.split('MEMORY', 1)[1].split('}', 1)[0]
    for m in re.finditer(r'(\w+)\s*:\s*start\s*=\s*\$([0-9A-Fa-f]+)\s*,\s*size\s*=\s*\$([0-9A-Fa-f]+)', mem):
        name = 'HEADER' if m.group(1) == 'HDR' else m.group(1)
        SEG_BASE[name] = int(m.group(2), 16)
        SEG_SIZE[name] = int(m.group(3), 16)
        SEG_ORDER.append(name)

ZP_OF = {'abs': 'zp', 'abx': 'zpx', 'aby': 'zpy'}


class AsmError(Exception):
    pass


def num(tok):
    if tok.startswith('$'):
        return int(tok[1:], 16)
    if tok.startswith('%'):
        return int(tok[1:], 2)
    return int(tok)


class Asm:
    def __init__(self, srcdir):
        self.srcdir = srcdir
        self.sym = {}

    def lines(self, fname):
        for ln, raw in enumerate(open(os.path.join(self.srcdir, fname)), 1):
            line = raw.split(';', 1)[0].strip()
            if not line:
                continue
            m = re.match(r'\.include\s+"([^"]+)"', line)
            if m:
                yield from self.lines(m.group(1))
                continue
            yield fname, ln, line

    def ev(self, e, strict):
        e = e.strip()
        if e.startswith('<'):
            v = self.ev(e[1:], strict)
            return None if v is None else v & 0xFF
        if e.startswith('>'):
            v = self.ev(e[1:], strict)
            return None if v is None else v >> 8
        terms = re.split(r'([+-])', e)
        total, sign = 0, 1
        for t in terms:
            t = t.strip()
            if t == '+':
                sign = 1
                continue
            if t == '-':
                sign = -1
                continue
            if re.match(r'^(\$[0-9A-Fa-f]+|%[01]+|\d+)$', t):
                v = num(t)
            elif t in self.sym:
                v = self.sym[t]
            else:
                if strict:
                    raise AsmError('undefined symbol ' + t)
                return None
            total += sign * v
        return total

    def parse_operand(self, op):
        """Return (mode-family, expr, force_abs)."""
        op = op.strip()
        if op == '' :
            return 'imp', None, False
        if op.lower() == 'a':
            return 'acc', None, False
        if op.startswith('#'):
            return 'imm', op[1:], False
        m = re.match(r'^\((.+),\s*[xX]\)$', op)
        if m:
            return 'izx', m.group(1), False
        m = re.match(r'^\((.+)\),\s*[yY]$', op)
        if m:
            return 'izy', m.group(1), False
        m = re.match(r'^\((.+)\)$', op)
        if m:
            return 'ind', m.group(1), True
        fam = 'abs'
        m = re.match(r'^(.+),\s*([xXyY])$', op)
        if m:
            op = m.group(1)
            fam = 'abx' if m.group(2).lower() == 'x' else 'aby'
        force = False
        if op.startswith('a:'):
            op, force = op[2:], True
        return fam, op, force

    def assemble(self, main):
        for pas in (1, 2):
            seg = None
            pc = {s: SEG_BASE[s] for s in SEG_ORDER}
            out = {s: bytearray() for s in SEG_ORDER}
            for fname, ln, line in self.lines(main):
                try:
                    m = re.match(r'^([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+)$', line)
                    if m:
                        v = self.ev(m.group(2), pas == 2)
                        if v is not None:
                            self.sym[m.group(1)] = v
                        continue
                    m = re.match(r'^([A-Za-z_][A-Za-z0-9_]*):\s*(.*)$', line)
                    if m:
                        name = m.group(1)
                        if pas == 1 and name in self.sym:
                            raise AsmError('duplicate label ' + name)
                        self.sym[name] = pc[seg]
                        line = m.group(2).strip()
                        if not line:
                            continue
                    m = re.match(r'^\.incbin\s+"([^"]+)"$', line)
                    if m:
                        data = open(os.path.join(self.srcdir, m.group(1)), 'rb').read()
                        out[seg] += data
                        pc[seg] += len(data)
                        continue
                    m = re.match(r'^\.segment\s+"([^"]+)"$', line)
                    if m:
                        seg = m.group(1)
                        continue
                    m = re.match(r'^\.res\s+([^,]+),\s*(.+)$', line)
                    if m:
                        cnt = self.ev(m.group(1), True)
                        fill = self.ev(m.group(2), True)
                        out[seg] += bytes([fill & 0xFF]) * cnt
                        pc[seg] += cnt
                        continue
                    m = re.match(r'^\.(byte|word)\s+(.+)$', line)
                    if m:
                        items = [x for x in re.split(r',(?=(?:[^"]*"[^"]*")*[^"]*$)', m.group(2))]
                        for it in items:
                            it = it.strip()
                            if it.startswith('"'):
                                for ch in it.strip('"'):
                                    out[seg].append(ord(ch))
                                pc[seg] += len(it.strip('"'))
                                continue
                            v = self.ev(it, pas == 2) or 0
                            if m.group(1) == 'byte':
                                if pas == 2 and not 0 <= v <= 0xFF:
                                    raise AsmError('byte out of range')
                                out[seg].append(v & 0xFF)
                                pc[seg] += 1
                            else:
                                out[seg] += bytes((v & 0xFF, v >> 8 & 0xFF))
                                pc[seg] += 2
                        continue
                    m = re.match(r'^([A-Za-z]{3})\s*(.*)$', line)
                    if not m:
                        raise AsmError('cannot parse')
                    mn = m.group(1).upper()
                    fam, e, force = self.parse_operand(m.group(2))
                    if (mn, 'rel') in REV:
                        v = self.ev(e, pas == 2)
                        op = REV[(mn, 'rel')]
                        if v is None:
                            r = 0
                        else:
                            r = v - (pc[seg] + 2)
                            if pas == 2 and not -128 <= r <= 127:
                                raise AsmError('branch out of range')
                        out[seg] += bytes((op, r & 0xFF))
                        pc[seg] += 2
                        continue
                    if fam in ('imp', 'acc'):
                        mode = fam if (mn, fam) in REV else ('imp' if fam == 'acc' else 'acc')
                        out[seg].append(REV[(mn, mode)])
                        pc[seg] += 1
                        continue
                    v = self.ev(e, pas == 2)
                    if fam == 'imm':
                        out[seg] += bytes((REV[(mn, 'imm')], (v or 0) & 0xFF))
                        pc[seg] += 2
                        continue
                    if fam in ('izx', 'izy'):
                        out[seg] += bytes((REV[(mn, fam)], (v or 0) & 0xFF))
                        pc[seg] += 2
                        continue
                    mode = fam
                    if fam in ZP_OF and not force and v is not None and v < 0x100 and (mn, ZP_OF[fam]) in REV:
                        mode = ZP_OF[fam]
                    if (mn, mode) not in REV:
                        raise AsmError('bad mode %s %s' % (mn, mode))
                    if mode in ('zp', 'zpx', 'zpy'):
                        out[seg] += bytes((REV[(mn, mode)], v & 0xFF))
                        pc[seg] += 2
                    else:
                        v = v or 0
                        out[seg] += bytes((REV[(mn, mode)], v & 0xFF, v >> 8 & 0xFF))
                        pc[seg] += 3
                except AsmError as ex:
                    raise AsmError('%s:%d: %s  [%s]' % (fname, ln, ex, line))
        img = bytearray()
        for s in SEG_ORDER:
            if len(out[s]) != SEG_SIZE[s]:
                raise AsmError('segment %s is %d bytes, expected %d' % (s, len(out[s]), SEG_SIZE[s]))
            img += out[s]
        return bytes(img)


if __name__ == '__main__':
    load_cfg(os.path.join(sys.argv[1], 'nes.cfg'))
    a = Asm(sys.argv[1])
    img = a.assemble('main.asm')
    open(sys.argv[2], 'wb').write(img)
    print('wrote', len(img), 'bytes')
