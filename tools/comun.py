#!/usr/bin/env python3
"""Encuentra las rutinas que estan iguales en varios programas, con las direcciones corridas.

Dos rutinas son la misma si sus bytes coinciden quitando las direcciones, y si las direcciones se corresponden siempre igual.
    comun.py            resumen y familias
    familias()          [{programa: direccion}]; y datos(): {(programa, direccion): (programa, direccion) de referencia}
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import programas as P  # noqa: E402

ORDEN = ("out", "town", "dg", "space", "mondain", "gen", "command")    # de donde se toma el nombre: el primero que la tenga


def huella(p, a, z):
    """Los bytes de la rutina con las direcciones tapadas, y las direcciones en orden."""
    out, dirs, x = bytearray(), [], a
    while x < z:
        if x not in p.ins:                                             # los bytes en linea de saca_de_pila
            out += p.by(x, 2)
            x += 2
            continue
        n = p.ins[x][0]
        b = bytearray(p.by(x, n) if n > 1 else [p.by(x)])
        o = P.operando(p, x)
        if o:
            v, k = o
            if v < p.fin and not (b[0] in (0x01, 0x11, 0x21) and v < 0x500 and v not in p.ins):
                b[k] = b[k + 1] = 0
                dirs.append(v)
        out += b
        x += n
    return bytes(out), dirs


def familias():
    d = collections.defaultdict(list)
    for n in ORDEN:
        p = P.carga(n)
        for a, z in p.tramos():
            h, dirs = huella(p, a, z)
            d[h].append((n, a, dirs, z))
    return d


def main():
    d = familias()
    tot = collections.Counter()
    unicos = collections.defaultdict(list)
    for h, l in d.items():
        ps = {x[0] for x in l}
        for n, a, _, z in l:
            tot[(n, len(ps) > 1)] += z - a
            if len(ps) == 1:
                unicos[n].append((a, z))
    for n in P.PROGRAMAS:
        print("%-8s comun %6d bytes, propio %6d en %d rutinas" % (n, tot[(n, True)], tot[(n, False)], len(unicos[n])))
        if "-v" in sys.argv:
            print("   ", " ".join("%04X-%04X" % x for x in sorted(unicos[n])))


if __name__ == "__main__":
    main()
