#!/usr/bin/env python3
"""Saca los ficheros del disco y lo vuelve a montar con los siete programas y las nueve musicas reensamblados.

    monta.py extrae          todos los ficheros a work/disco
    monta.py monta CARPETA   mete en el disco los .bin de esa carpeta y comprueba que sale byte a byte
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

PROGRAMAS = [(n, n.upper() + ".COM") for n in ("command", "gen", "out", "town", "dg", "space", "mondain")]
MUSICAS = ["ULT1.MCP", "ULT6.MCP", "ULT7.MCP", "ULT12R.MCP", "ULT13.MCP", "ULT16R.MCP", "ULT19.MCP", "ULT22.MCP", "ULT23.MCP"]


def extrae():
    d = D.abre()
    os.makedirs(os.path.join(RAIZ, "work", "disco"), exist_ok=True)
    for n, _, _, _ in d.fichas:
        with open(os.path.join(RAIZ, "work", "disco", n), "wb") as g:
            g.write(d.lee(n))


def monta(c):
    d = D.abre()
    o = bytearray(d.b)
    partes = []
    for n, f in PROGRAMAS:
        with open(os.path.join(c, n + ".bin"), "rb") as g:
            partes.append((f, g.read()))
    with open(os.path.join(c, "musicas.bin"), "rb") as g:
        m = g.read()
    for f in MUSICAS:
        largo = len(d.lee(f))
        partes.append((f, m[:largo]))
        m = m[largo:]
    assert not m
    for f, b in partes:
        _, largo, cad, _ = next(x for x in d.fichas if x[0] == f)
        assert len(b) == largo, (f, len(b), largo)
        assert cad == list(range(cad[0], cad[0] + len(cad))), f        # los ficheros van seguidos
        p = D.DATOS + (cad[0] - 2) * D.TROZO
        o[p:p + largo] = bytes(largo)
        o[p:p + largo] = b
    igual = bytes(o) == d.b
    print("  ultima1.dsk: %d bytes, %s" % (len(o), "igual que el original" if igual else "DISTINTO"))
    return 0 if igual else 1


if __name__ == "__main__":
    sys.exit(monta(sys.argv[2]) if sys.argv[1] == "monta" else extrae())
