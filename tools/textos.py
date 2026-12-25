#!/usr/bin/env python3
"""Todos los textos de los siete programas, tal como salen en la pantalla, y su traduccion (tools/traducciones.tsv).

Los programas OUT, TOWN y DG guardan muchos con el hiragana y el katakana cambiados y los dan la vuelta al pintarlos (pon_texto_vuelto): aqui salen
como se ven. Un texto es una tira acabada en cero de las zonas de datos.

    textos.py lista         los textos, con el programa y la direccion
    textos.py comprueba     que todos los que hay tengan traduccion, y ninguna de sobra
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import letras  # noqa: E402
import programas as P  # noqa: E402

TSV = P.ruta("tools", "traducciones.tsv")
VUELTOS = {"dice", "pon_texto_vuelto", "letrero_texto"}                # en OUT, TOWN y DG


def vuelta(b):
    """Lo que hace pon_texto_vuelto: cambia hiragana por katakana y al reves, menos el guion largo y los signos."""
    o = bytearray()
    for c in b:
        if c < 0x86 or c >= 0xDE or c in (0x90, 0xB0) or 0xA0 <= c < 0xA6:
            o.append(c)
        else:
            o.append(c ^ 0x20)
    return bytes(o)


def vueltas(n):
    """Las direcciones de los textos que el programa n pinta dados la vuelta: las que carga en el registro del texto delante de la llamada."""
    if n not in ("out", "town", "dg"):
        return set()
    p, nom, out = P.carga(n), {}, set()
    with open(P.ruta("src", n + ".notes"), encoding="utf-8") as f:
        for ln in f:
            q = ln.split()
            if len(q) > 2 and q[0] == "L":
                nom[int(q[1], 16)] = q[2]
    orden = sorted(p.ins)
    for i, a in enumerate(orden):
        g = re.match(r"(?:call|jp) 0?([0-9a-f]{4})h$", p.ins[a][1])
        if not g or nom.get(int(g[1], 16)) not in VUELTOS:
            continue
        reg = "bc" if nom[int(g[1], 16)] == "letrero_texto" else "hl"
        for b in reversed(orden[max(0, i - 9):i]):
            s = p.ins[b][1]
            if s.startswith(("call", "jp", "ret")):
                break
            g2 = re.match(r"ld %s,0?([0-9a-f]{4})h$" % reg, s)
            if g2:
                out.add(int(g2[1], 16))
                break
    # los que se eligen de una tabla o entre dos y van a dice
    with open(P.ruta("src", n + ".notes"), encoding="utf-8") as f:
        d = {q[3]: (int(q[1], 16), int(q[2], 16)) for q in (x.split() for x in f) if len(q) > 3 and q[0] == "D"}
    for t in ("mensajes_de_paso", "palabras_de_hechizos"):
        if t in d and t == "mensajes_de_paso":
            pass
    return out


def inventario():
    """[(programa, direccion, bytes, texto como se ve)]"""
    out = []
    for n in P.PROGRAMAS:
        p, vs = P.carga(n), vueltas(n)
        with open(P.ruta("src", n + ".notes"), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"D 0x(\w+) 0x(\w+) txt_\w+  \"", ln)
                if g:
                    a, z = int(g[1], 16), int(g[2], 16)
                    b = p.b[a - P.ORG:z - P.ORG - 1]
                    if not b.strip():
                        continue
                    out.append((n, a, b, letras.lee(vuelta(b) if a in vs else b)))
    return out


def traducciones():
    out = {}
    if os.path.exists(TSV):
        with open(TSV, encoding="utf-8") as f:
            for i, ln in enumerate(f):
                if ln.startswith("#") or not ln.strip():
                    continue
                q = ln.rstrip("\n").split("\t")
                if len(q) != 3:
                    sys.exit("traducciones.tsv:%d: tres columnas" % (i + 1))
                out[q[0]] = (q[1], q[2])
    return out


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    l, tr = inventario(), traducciones()
    if sys.argv[1] == "lista":
        for n, a, _, s in l:
            print("%-8s 0x%04X  %s  |  %s" % (n, a, s, tr.get(s, ("",))[0]))
        return 0
    hay = {s for _, _, _, s in l}
    faltan, sobran = [s for s in hay if s not in tr], [s for s in tr if s not in hay]
    for s in faltan[:20]:
        print("  sin traducir: " + s)
    for s in sobran[:20]:
        print("  no esta en el disco: " + s)
    print("  %d textos, %d distintos; %d sin traducir, %d de sobra" % (len(l), len(hay), len(faltan), len(sobran)))
    return 1 if faltan or sobran else 0


if __name__ == "__main__":
    sys.exit(main())
