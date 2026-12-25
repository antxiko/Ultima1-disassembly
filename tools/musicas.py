#!/usr/bin/env python3
"""Las nueve melodias del disco (ULT*.MCP): su formato, y su listado en src/musicas.asm.

Cada fichero: 256 bytes de cabecera (que el juego se salta: el titulo, el tempo y los nombres de las pistas, de quien las escribio) y sucesos de
cuatro bytes. Un 0xFE en el primero acaba una pista; el juego toca las tres primeras, una por canal del PSG.

    nota, duracion, sonido, volumen    la nota (0 a 0x6C) dura tantos cuadros; con el tercer byte a 0 es silencio. El cuarto no se usa
    E2 _ _ n     articulacion: el resto de n entre 10 dice cuantos octavos de la nota suenan antes de soltarla (7: entera)
    FC           principio de una repeticion;  FB n     vuelve al ultimo FC, n veces en total
    FA t         tempo: el juego no lo usa, y cada unidad de duracion es un cuadro
    los demas (FD, el final de compas, y E0) se saltan

    musicas.py genera     src/musicas.asm y work/musicas.bin
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import monta  # noqa: E402

RAIZ = monta.RAIZ
NOTAS = ("do", "do#", "re", "re#", "mi", "fa", "fa#", "sol", "sol#", "la", "la#", "si")
# el numero con que la pide el juego (la tabla de nombres del programa) y donde suena
ORDEN = {1: "ULT13", 2: "ULT1", 3: "ULT23", 4: "ULT7", 5: "ULT6", 6: "ULT12R", 7: "ULT16R", 8: "ULT22", 9: "ULT19"}


def lee(n):
    import disco
    return disco.lee(n + ".MCP")


def titulo(b):
    return b[2:0x20].decode("latin1").rstrip(" 0")


def pistas(b):
    """Los sucesos de las tres pistas que se tocan, buscadas como lo hace m_empieza."""
    out, p = [], 0x100
    for _ in range(3):
        while p < len(b) and b[p] != 0xFE:
            p += 4
        p += 4
        q, l = p, []
        while q + 3 < len(b) and b[q] != 0xFE:
            l.append((q, tuple(b[q:q + 4])))
            q += 4
        out.append(l)
    return out


def nombre_nota(n):
    return "%s%d" % (NOTAS[n % 12], n // 12 - 1)


def dice(e):
    n, a, b, c = e
    if n < 0x6D:
        return "%s, %d cuadros" % (nombre_nota(n), a) if b else "silencio, %d cuadros" % a
    return {0xE0: "de quien la escribio: no se usa", 0xE2: "articulacion %d" % (c % 10), 0xFA: "tempo %d: no se usa" % (b if b else a), 0xFB: "repite: %d veces en total" % (b or a),
            0xFC: "principio de repeticion", 0xFD: "fin de compas", 0xFE: "fin de pista"}.get(n, "no se usa")


def genera():
    out = ["; Ultima I (Pony Canyon) para MSX2: las nueve melodias, los ficheros ULT*.MCP, uno detras de otro. Lo genera tools/musicas.py.",
           "; Cuatro bytes por suceso: nota, duracion en cuadros, sonido (0 es silencio) y volumen (no se usa). El formato entero, en tools/musicas.py.", "", "\torg 0", ""]
    todo = b""
    for f in monta.MUSICAS:
        n = f.split(".")[0]
        b = lee(n)
        k = [i for i, x in ORDEN.items() if x == n][0]
        todo += b
        out.append("; ===== %s: la melodia %d. Titulo en el fichero: \"%s\" =====" % (f, k, titulo(b)))
        out.append("%s:\t; la cabecera, que el juego se salta" % n.lower())
        for i in range(0, 0x100, 16):
            out.append("\tdefb " + ",".join("0%02xh" % x for x in b[i:i + 16]))
        p = 0
        for i in range(0x100, len(b), 4):
            e = tuple(b[i:i + 4])
            t = dice(e) if p <= 3 or e[0] == 0xFE else "detras de la tercera pista: no se toca (%s)" % dice(e)
            if p == 0 and e[0] != 0xFE:
                t = "delante de la primera pista"
            out.append("\tdefb " + ",".join("0%02xh" % x for x in e) + "\t; " + t)
            if e[0] == 0xFE:
                p += 1
                if p <= 3:
                    out.append("%s_pista_%d:" % (n.lower(), p))
        out.append("")
    with open(os.path.join(RAIZ, "src", "musicas.asm"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out) + "\n")
    with open(os.path.join(RAIZ, "work", "musicas.bin"), "wb") as f:
        f.write(todo)
    print("musicas: %d bytes en %d ficheros" % (len(todo), len(monta.MUSICAS)))


if __name__ == "__main__":
    genera()
