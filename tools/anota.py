#!/usr/bin/env python3
"""Compone src/<programa>.notes = src/<programa>.mano + lo que se sabe solo.

- lo escrito a mano en un programa para una rutina que esta igual en otros pasa a los demas, con las direcciones corridas (tools/comun.py);
- cada dato que esas rutinas nombran en el mismo sitio lleva el mismo nombre en todos;
- el comentario de cada sentencia que no tenga uno a mano, con lo que hace en C (tools/lector_c.py);
- los textos, con sus letras; las variables locales, con el nombre de su rutina; las etiquetas de los saltos.

    anota.py            los siete
"""
import bisect
import collections
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import comun  # noqa: E402
import lector_c as L  # noqa: E402
import letras  # noqa: E402
import programas as P  # noqa: E402

AUTO = "# --- de aqui abajo, automatico"
AVISO = "# --- lo de aqui abajo lo escribe tools/anota.py: no tocar a mano ---"


class Mano:
    """Lo escrito a mano de un programa: L, C, B, D y F por direccion."""

    def __init__(self, n):
        self.L, self.C, self.B, self.D, self.F, self.O = {}, {}, collections.OrderedDict(), {}, {}, set()
        ruta = P.ruta("src", n + ".mano")
        if not os.path.exists(ruta):
            return
        with open(ruta, encoding="utf-8") as f:
            for i, ln in enumerate(f):
                ln = ln.rstrip("\n")
                if not ln or ln[0] == "#":
                    continue
                p = ln.split(None, 2)
                try:
                    a = int(p[1], 16)
                except (ValueError, IndexError):
                    sys.exit("%s.mano:%d: %s" % (n, i + 1, ln))
                r = p[2] if len(p) > 2 else ""
                if p[0] == "L":
                    q = r.split(None, 1)
                    self.L[a] = (q[0], q[1] if len(q) > 1 else "")
                elif p[0] == "C":
                    self.C[a] = r
                elif p[0] == "B":
                    self.B.setdefault(a, []).append(r)
                elif p[0] == "D":
                    q = r.split(None, 2)
                    self.D[a] = (int(q[0], 16), q[1], q[2] if len(q) > 2 else "")
                elif p[0] == "F":
                    self.F[a] = r
                else:
                    sys.exit("%s.mano:%d: no se que es %s" % (n, i + 1, p[0]))


def propaga(manos):
    """Anade a cada programa lo escrito en los demas para las rutinas iguales; primero lo propio, luego por el orden de comun.ORDEN."""
    fam = comun.familias()
    puestos = {n: dict(m.L) for n, m in manos.items()}
    votos = {n: collections.defaultdict(collections.Counter) for n in P.PROGRAMAS}
    for h, l in fam.items():
        if len(l) < 2:
            continue
        veces = collections.Counter(x[0] for x in l)
        l = [x for x in l if veces[x[0]] == 1]                         # dos iguales en el mismo programa: no se sabe cual es cual
        orden = sorted(range(len(l)), key=lambda i: comun.ORDEN.index(l[i][0]))
        for i in orden:                                                # de este...
            n, a, da, z = l[i]
            m = manos[n]
            for j in orden:                                            # ...a los demas
                q, b, db, zb = l[j]
                if (q, b) == (n, a):
                    continue
                igual = all((x - a if a <= x < z else None) == (y - b if b <= y < zb else None) for x, y in zip(da, db))
                if not igual:
                    continue
                t = manos[q]
                d = b - a
                if n != q:
                    for x in range(a, z):
                        if x in m.L and x + d not in t.L and (len(h) > 7 or m.L[x][0].startswith(("pila_", "mete_en_pila"))):    # las muy cortas coinciden por casualidad
                            t.L[x + d] = m.L[x]
                            puestos[q][x + d] = m.L[x]
                        if x in m.C:
                            t.C.setdefault(x + d, m.C[x])
                        if x in m.B:
                            t.B.setdefault(x + d, m.B[x])
                    for x, y in zip(da, db):
                        votos[q][y][(n, x)] += 1
    # los datos: por donde los nombran las rutinas iguales
    for _ in range(3):
        for q in P.PROGRAMAS:
            t = manos[q]
            for y, c in votos[q].items():
                for (n, x), _v in c.most_common():
                    m = manos[n]
                    if x in m.D and y not in t.D and y not in t.L:
                        fin, nom, que = m.D[x]
                        t.D[y] = (y + fin - x, nom, que)
                        if x in m.F:
                            t.F.setdefault(y, m.F[x])
                        break
    # sin nombres repetidos ni datos que se pisen
    for q in P.PROGRAMAS:
        t, vistos = manos[q], set()
        propio = Mano(q)
        for a in sorted(t.L, key=lambda a: (a not in propio.L, a)):
            nom, que = t.L[a]
            while nom in vistos:
                nom = nom + "_bis"
            vistos.add(nom)
            t.L[a] = (nom, que)
        ant = None
        for a in sorted(t.D):
            fin, nom, que = t.D[a]
            if ant is not None and a < t.D[ant][0]:                    # se pisan: manda lo escrito a mano; si no, el de delante se acorta
                if a in propio.D or ant not in propio.D:
                    t.D[ant] = (a,) + t.D[ant][1:]
                else:
                    del t.D[a]
                    continue
            while nom in vistos:
                nom += "_bis"
            vistos.add(nom)
            t.D[a] = (fin, nom, que)
            ant = a


# de aqui en adelante, las piezas de la biblioteca de dibujo: un byte suelto no es una letra
FIN_DE_TEXTOS = {"out": 0x8900, "town": 0x8D00, "dg": 0x8180, "space": 0x7D00, "mondain": 0x7900}


def huecos(n, m):
    """Los datos que nadie ha explicado a mano: textos, y variables de cada rutina."""
    p = P.carga(n)
    params = {a for a, z in p.t.get("params", [])}
    dirs = set()                                                       # todo lo que nombra alguna instruccion
    for a in p.ins:
        o = P.operando(p, a)
        if o:
            dirs.add(o[0])
    for a, (fin, nom, _) in m.D.items():                               # y lo que nombran las tablas de textos
        if nom.startswith(("nombres_de_", "palabras_de_", "mensajes_de_", "ficheros_de_", "puntero_")):
            dirs |= {p.w(x) for x in range(a, fin - 1, 2)}
    rut = p.rutinas()
    usadas = {int(g[1], 16) for _, t in p.ins.values() for g in [re.search(r"\(0?([0-9a-f]{4})h\)", t)] if g}    # celdas que se leen o se escriben
    hechos = sorted((a, m.D[a][0]) for a in m.D)
    a_texto, orden = set(), sorted(p.ins)                              # lo que se carga justo delante de una rutina que escribe un texto
    for i, a in enumerate(orden):
        g = re.match(r"(?:call|jp) 0?([0-9a-f]{4})h$", p.ins[a][1])
        if g and m.L.get(int(g[1], 16), ("",))[0] in ("dice", "pon_texto", "pon_texto_vuelto", "letrero_texto", "largo_del_texto", "no_vale"):
            for b in orden[max(0, i - 3):i]:
                g2 = re.match(r"ld (?:hl|bc),0?([0-9a-f]{4})h$", p.ins[b][1])
                if g2:
                    a_texto.add(int(g2[1], 16))
    out = []
    for k, a, z in p.bloques:
        if k != "d" or a in params:
            continue
        x = a
        while x < z:
            dentro = [f for s, f in hechos if s <= x < f]
            if dentro:
                x = max(dentro)
                continue
            sig = min([s for s, f in hechos if s > x] + [z])
            j = x
            # un texto: letras y un cero
            e = p.b.find(b"\0", x - P.ORG, sig - P.ORG)
            trozo = p.b[x - P.ORG:e - P.ORG + P.ORG] if e >= 0 else b""
            if e == x - P.ORG and x in a_texto:
                j = x + 1
                out.append(("0", x, j, b""))
            elif e >= 0 and (len(trozo) >= 2 or len(trozo) == 1 and x in dirs and x not in usadas and trozo[0] >= 0x20 and x < FIN_DE_TEXTOS.get(n, 0x10000)) and all(c >= 0x20 and c != 0x7F or c in (8, 10, 13) for c in trozo):
                j = e + P.ORG + 1
                out.append(("T", x, j, trozo))
            elif all(c == 0 for c in p.b[x - P.ORG:sig - P.ORG]) or True:
                j = min([d for d in dirs if x < d < sig] + [sig])
                # si antes de la siguiente direccion nombrada empieza un texto, se corta ahi
                out.append(("V", x, j, p.b[x - P.ORG:j - P.ORG]))
            x = j
    return out, rut


def compon(n, m):
    p = P.carga(n)
    nom = {a: v[0] for a, v in m.L.items()}
    glo = {a: v[1] for a, v in m.D.items()}
    hs, rut = huecos(n, m)
    auto, cuenta = [], collections.Counter()
    vistos = set(nom.values()) | set(glo.values())
    for t, a, z, b in hs:
        if t == "T":
            s = letras.lee(b)
            auto.append("D 0x%04X 0x%04X txt_%04X  \"%s\"" % (a, z, a, s))
            glo.setdefault(a, "txt_%04X" % a)
        elif t == "0":
            auto.append("D 0x%04X 0x%04X vacio_%04X  Un texto vacio: solo pasa de linea" % (a, z, a))
            glo.setdefault(a, '""')
        else:
            i = bisect.bisect_right(rut, a)
            q = rut[i] if i < len(rut) else rut[-1]                    # MSX-C pone las variables de una rutina justo delante de ella
            base = "%s_v" % nom.get(q, "f%04X" % q)
            cuenta[base] += 1
            nm = base + str(cuenta[base])
            while nm in vistos:
                cuenta[base] += 1
                nm = base + str(cuenta[base])
            vistos.add(nm)
            glo.setdefault(a, nm)
            auto.append("D 0x%04X 0x%04X %s  %s" % (a, z, nm, "Variable de " + nom.get(q, "f%04X" % q) if z - a <= 4 and not any(b) or z - a <= 2 else "Datos de " + nom.get(q, "f%04X" % q)))
    for a, z in p.t.get("params", []):
        auto.append("D 0x%04X 0x%04X en_linea_%04X  A que distancia de la pila esta lo que saca la llamada de delante" % (a, z, a))
    x = L.Lee(n, nom, glo)
    textos = {}
    for f in x.ini:
        for a, s in x.rutina(f):
            textos.setdefault(a, []).append(s)
    for a in sorted(textos):
        if a in m.C:
            continue
        s = "; ".join(textos[a]).replace("return", "vuelve con" if any(t.startswith("return ") or ") return " in t for t in textos[a]) else "vuelve")
        s = re.sub(r"-> ([0-9A-F]{4})\b", lambda g: "a 0x" + g[1], s)
        if s == "vuelve":
            continue
        auto.append("C 0x%04X %s" % (a, s if len(s) < 230 else s[:226] + "..."))
    puestos = set(textos)
    for a in sorted(x.args):                                           # y para que es cada valor que se carga delante de una llamada
        if a not in m.C and a not in puestos and a in p.ins:
            auto.append("C 0x%04X %s" % (a, x.args[a][:200]))
    hechos = set(textos) | set(x.args) | set(m.C)
    for a in sorted(p.ins):                                            # que variable, que texto o que tabla nombra cada carga
        if a in hechos and (a in m.C or a in textos and any(textos[a]) or a in x.args):
            continue
        s = p.ins[a][1]
        g = re.match(r"ld \w+,\(0?([0-9a-f]{4})h\)$", s) or re.match(r"ld \w+,0?([0-9a-f]{4})h$", s)
        if not g:
            continue
        v = int(g[1], 16)
        if v < 0x140 or ("(" not in s and v < 0x500):
            continue
        t = None if "(" in s else x.texto(v)
        if t:
            auto.append("C 0x%04X %s" % (a, t[:200]))
        elif v in nom and "(" not in s:
            auto.append("C 0x%04X La rutina %s" % (a, nom[v]))
        elif v in glo:
            auto.append("C 0x%04X %s" % (a, glo[v]))
        elif v - 1 in glo and "ld a," in s:
            auto.append("C 0x%04X El byte alto de %s" % (a, glo[v - 1]))
    act = None
    nombres_ = set(nom.values()) | set(glo.values())
    orden = sorted(p.ins)
    for a in orden:
        if a in nom:
            act = nom[a]
        elif a in p.t["entries"] or a in x.ini:
            i = bisect.bisect_right(rut, a) - 1
            q = rut[i]
            auto.append("L 0x%04X %s" % (a, ("%s_%04X" % (nom[q], a)) if q in nom and q != a else "f%04X" % a))
    mano = P.ruta("src", n + ".mano")
    cab = open(mano, encoding="utf-8").read().rstrip("\n").split("\n") if os.path.exists(mano) else []
    propio = Mano(n)
    here = []
    for a, (q, c) in sorted(m.L.items()):
        if a not in propio.L:
            here.append("L 0x%04X %s  %s" % (a, q, c))
    for a, c in sorted(m.C.items()):
        if a not in propio.C:
            here.append("C 0x%04X %s" % (a, c))
    for a, l in m.B.items():
        if a not in propio.B:
            here += ["B 0x%04X %s" % (a, c) for c in l]
    for a, (z, q, c) in sorted(m.D.items()):
        if a not in propio.D:
            here.append("D 0x%04X 0x%04X %s  %s" % (a, z, q, c))
    for a, c in sorted(m.F.items()):
        if a not in propio.F:
            here.append("F 0x%04X %s" % (a, c))
    with open(P.ruta("src", n + ".notes"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(cab + [AVISO] + here + [AUTO] + auto) + "\n")
    return x


def main():
    manos = {n: Mano(n) for n in P.PROGRAMAS}
    propaga(manos)
    for n in P.PROGRAMAS:
        compon(n, manos[n])
        print("%-8s %5d nombres, %5d comentarios y %4d datos a mano o de otro programa" % (n, len(manos[n].L), len(manos[n].C), len(manos[n].D)))


if __name__ == "__main__":
    main()
