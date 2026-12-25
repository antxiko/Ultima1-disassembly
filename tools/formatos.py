#!/usr/bin/env python3
"""Los datos del disco, leidos como los lee el juego: dibujos, letras, mapa, planos, listas. Sin nada mas que Python.

Un dibujo es (ancho, alto, bytes), un byte por punto con su color de 0 a 15.
"""
import functools
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import letras  # noqa: E402
import programas as P  # noqa: E402

_d = {}


def fichero(n):
    if n not in _d:
        _d[n] = D.abre().lee(n)
    return _d[n]


def dir_de(prog, nombre):
    """Donde esta una tabla de un programa, por su nombre en el listado (.mano o .notes)."""
    for ext in (".mano", ".notes"):
        with open(P.ruta("src", prog + ext), encoding="utf-8") as f:
            for ln in f:
                q = ln.split()
                if len(q) > 3 and q[0] == "D" and q[3] == nombre:
                    return int(q[1], 16)
    raise KeyError((prog, nombre))


def palabra(prog, a):
    b = fichero(prog.upper() + ".COM")
    return b[a - 0x100] | b[a - 0xFF] << 8


@functools.lru_cache(None)
def palabras(prog, nombre, n):
    a = dir_de(prog, nombre)
    return [palabra(prog, a + 2 * i) for i in range(n)]


def con_signo(v):
    return v - 0x10000 if v & 0x8000 else v


def texto(prog, a):
    b = fichero(prog.upper() + ".COM")
    return letras.lee(b[a - 0x100:b.index(b"\0", a - 0x100)])


def textos(prog, nombre, n):
    return [texto(prog, a) for a in palabras(prog, nombre, n)]


# ---------------------------------------------------------------- colores
def paleta():
    """Los 16 colores del juego (COMMAND.COM, 0x9424): (rojo, verde, azul) de 0 a 7."""
    return [(v >> 4 & 7, v >> 8 & 7, v & 7) for v in palabras("command", "paleta", 16)]


def paleta_en(prog, a, alreves=False):
    """Una paleta como se manda al puerto 0x9A: rojo y azul en un byte, y el verde en el otro."""
    b = fichero(prog.upper() + ".COM")[a - 0x100:a - 0x100 + 32]
    return [(b[2 * i] >> 4 & 7, b[2 * i + 1] & 7, b[2 * i] & 7) for i in range(16)]


def rgb(p):
    return [tuple(c * 255 // 7 for c in x) for x in p]


# ---------------------------------------------------------------- dibujos
def cuatro_bits(b):
    o = bytearray()
    for x in b:
        o += bytes((x >> 4, x & 15))
    return bytes(o)


@functools.lru_cache(None)
def dibujo(n):
    """MSXTILES, MSXTOWN, MSXDANG, MSXFIGHT, MSXMOND, MSXSPACE y SKULL: ancho y alto, y dos puntos por byte (carga_dibujos)."""
    b = fichero(n)
    an, al = b[0] | b[1] << 8, b[2] | b[3] << 8
    return an, al, cuatro_bits(b[4:4 + an // 2 * al])


def recorta(d, x, y, an, al):
    w, _, b = d
    return an, al, b"".join(b[(y + j) * w + x:(y + j) * w + x + an] for j in range(al))


@functools.lru_cache(None)
def casilla(n):
    """Los 64 dibujos de 24 x 16 del mundo exterior."""
    return recorta(dibujo("MSXTILES.BIN"), n % 16 * 24, n // 16 * 16, 24, 16)


@functools.lru_cache(None)
def casilla_pueblo(n):
    """Los 64 dibujos de 12 x 8 de los pueblos y los castillos."""
    return recorta(dibujo("MSXTOWN.BIN"), n % 32 * 12, n // 32 * 8, 12, 8)


def letra(n, color=1, fondo=0):
    """FONT.BIN: 256 letras de 8 x 16, un bit por punto; el juego las pinta de 8 x 8 filas de dos en dos (16 bytes, de izquierda a derecha y de arriba abajo)."""
    b = fichero("FONT.BIN")[n * 16:n * 16 + 16]
    return 16, 8, bytes(color if b[i] >> (7 - j) & 1 else fondo for i in range(16) for j in range(8))


# ---------------------------------------------------------------- el mundo
@functools.lru_cache(None)
def mapa():
    """168 x 156 casillas, ya con su dibujo: terreno() corre los codigos (5 y 6 pasan a 6 y 8 ...)."""
    b = fichero("MAP.BIN")
    o = []
    for y in range(156):
        f = []
        for x in range(168):
            v = b[y * 84 + x // 2]
            v = v & 15 if x & 1 else v >> 4
            if v >= 5:
                v += 1
                if v == 8:
                    v += 1
            f.append(v)
        o.append(f)
    return o


def sitios():
    """[(numero, x, y, nombre)] de los 84 pueblos, castillos, monumentos y mazmorras (OUT.COM, 0x9196)."""
    b = fichero("OUT.COM")[0x9196 - 0x100:]
    ns = textos("out", "nombres_de_sitios", 85)
    # que_sitio_hay compara desde el principio: el numero es 85 menos lo que queda por mirar
    return [(i + 1, b[i], b[84 + i], ns[i + 1]) for i in range(84)]


def clase_de_sitio(n):
    return "pueblo" if n < 33 else "castillo" if n < 41 else "monumento" if n < 49 else "mazmorra"


@functools.lru_cache(None)
def planos():
    """Los diez planos: [columna][fila], 38 x 18."""
    b = fichero("TCD.BIN")
    return [[list(b[p * 684 + x * 18:p * 684 + x * 18 + 18]) for x in range(38)] for p in range(10)]


def gente(p):
    """[(dibujo, x, y, vida)] de cada plano, sin los huecos."""
    a = dir_de("town", "gente_de_los_planos") + p * 120
    r = [tuple(con_signo(palabra("town", a + 8 * i + 2 * j)) for j in range(4)) for i in range(15)]
    return [x for x in r if x[0] != -1]


def plano_de(n):
    """Que plano tiene el sitio n (entra_en_pueblo y entra_en_castillo)."""
    return (n - 1) % 8 + 2 if n < 33 else (n - 1 - 32) % 2


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for n, x, y, q in sitios():
        print("%2d %-10s %3d,%3d  %s" % (n, clase_de_sitio(n), x, y, q), "plano %d" % plano_de(n) if n < 41 else "")
    print(paleta())
    for i in range(10):
        print(i, gente(i))
