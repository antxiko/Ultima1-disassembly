#!/usr/bin/env python3
"""Los siete programas del disco, su trazado y sus rutinas: lo que comparten las demas herramientas.

    P.PROGRAMAS            los nombres, en el orden en que se pasan el mando
    P.carga("out")         un Programa: bytes, trazado, instrucciones y rutinas
"""
import json
import os
import re
import subprocess
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import z80trace as T  # noqa: E402

ORG = 0x100
PROGRAMAS = ("command", "gen", "out", "town", "dg", "space", "mondain")
QUE = {"command": "la presentacion, COMMAND.COM", "gen": "el menu y la creacion del personaje, GEN.COM", "out": "el mundo exterior, OUT.COM",
       "town": "los pueblos y los castillos, TOWN.COM", "dg": "las mazmorras, DG.COM", "space": "el espacio, SPACE.COM", "mondain": "el combate con Mondain y el final, MONDAIN.COM"}
Z80DASM = r"C:/Users/Antxiko/AppData/Local/Programs/pasmo/z80dasm.exe"
CON_DIR = {0x01, 0x11, 0x21, 0x31, 0x22, 0x2A, 0x32, 0x3A, 0xC2, 0xC3, 0xC4, 0xCA, 0xCC, 0xCD, 0xD2, 0xD4, 0xDA, 0xDC, 0xE2, 0xE4, 0xEA, 0xEC, 0xF2, 0xF4, 0xFA, 0xFC}


def ruta(*c):
    return os.path.join(RAIZ, *c)


class Programa:
    def __init__(self, n):
        self.n = n
        with open(ruta("work", "disco", n.upper() + ".COM"), "rb") as f:
            self.b = f.read()
        self.fin = ORG + len(self.b)
        with open(ruta("work", n + ".trace.json"), encoding="utf-8") as f:
            self.t = json.load(f)
        self.bloques = [(k, a, z) for k, a, z in self.t["blocks"]]
        self._ins = None

    def by(self, a, n=1):
        r = self.b[a - ORG:a - ORG + n]
        return r[0] if n == 1 else r

    def w(self, a):
        return self.b[a - ORG] | self.b[a - ORG + 1] << 8

    @property
    def ins(self):
        """{direccion: (bytes, texto)}: con z80dasm, que solo hace los mnemonicos."""
        if self._ins is None:
            self._ins = desmonta(self)
        return self._ins

    def rutinas(self):
        """Donde empieza cada rutina: lo que se llama, las entradas dadas a mano y la primera instruccion detras de unos datos."""
        ini = {a for k, a, z in self.bloques if k == "c" and a >= ORG}
        ents = set()
        for a, (n, s) in self.ins.items():
            g = re.match(r"call (?:\w+,)?0?([0-9a-f]{4})h$", s)
            if g and int(g[1], 16) in self.ins:
                ents.add(int(g[1], 16))
        with open(ruta("src", self.n + ".entries"), encoding="utf-8") as f:
            for ln in f:
                p = ln.split("#")[0].split()
                if p and p[0].startswith("0x"):
                    ents.add(int(p[0], 16))
        params = {z for a, z in self.t.get("params", [])}
        return sorted(ents | (ini - params))

    def tramos(self):
        """[(desde, hasta)] de codigo de cada rutina: hasta la siguiente, o hasta los datos."""
        r = self.rutinas()
        fin = sorted(set(r) | {self.fin} | {a for k, a, z in self.bloques if k == "d" and a not in {x for x, _ in self.t.get("params", [])}})
        import bisect
        return [(a, fin[bisect.bisect_right(fin, a)]) for a in r]


def desmonta(p):
    tmp = ruta("work", "_%s_%d.bin" % (p.n, os.getpid()))
    env = dict(os.environ, TMP=ruta("work"), TEMP=ruta("work"))
    out = {}
    for k, a, z in p.bloques:
        if k != "c":
            continue
        with open(tmp, "wb") as f:
            f.write(p.b[a - ORG:z - ORG])
        r = subprocess.run([Z80DASM, "-a", "-t", "-g", hex(a), tmp], capture_output=True, text=True, env=env)
        for ln in r.stdout.splitlines():
            g = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})\t([0-9a-f ]+)", ln)
            if g and not g[1].startswith("org"):
                out[int(g[2], 16)] = (len(g[3].split()), re.sub(r"\s+", " ", g[1]))
    os.remove(tmp)
    return out


_ya = {}


def carga(n):
    if n not in _ya:
        _ya[n] = Programa(n)
    return _ya[n]


def traza(n):
    r = subprocess.run([sys.executable, ruta("tools", "z80trace.py"), ruta("work", "disco", n.upper() + ".COM"), hex(ORG), ruta("src", n + ".entries"),
                        ruta("work", n), ruta("src", n + ".nocode")], capture_output=True, text=True)
    if r.returncode:
        sys.exit(r.stderr)
    return r.stdout


def operando(p, a):
    """(direccion que nombra la instruccion, dentro del programa, y en que byte de ella esta) o None."""
    n = p.ins[a][0]
    b = p.by(a, 4)
    o = 0
    if b[0] in (0xDD, 0xFD) and n == 4 and b[1] in (0x21, 0x22, 0x2A):
        o = 2
    elif b[0] == 0xED and n == 4:
        o = 2
    elif b[0] in CON_DIR and n == 3:
        o = 1
    if not o:
        return None
    v = b[o] | b[o + 1] << 8
    return (v, o) if ORG <= v < p.fin + 0x4000 else None
