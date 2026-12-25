#!/usr/bin/env python3
"""Juega la partida entera de tools/partidas.json y, por el camino, compara la pantalla y la memoria del juego con lo nuestro (tools/pintor.py).

Lo que se compara: el titulo y sus seis trozos; la ventana del mundo, casilla a casilla; el plano entero de pueblos y castillos, la vista de las
mazmorras, punto por punto; y en la memoria, el piso de cada nivel y los 49 sectores del espacio.

    coteja.py [cada]     una de cada tantas teclas (7)
"""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402
import pintor as T  # noqa: E402

MAPA = F.mapa()
CAS = {F.casilla(i)[2]: i for i in range(63, -1, -1)}


def ventana(m, x=28, y=8, an=456, al=144):
    return m.puntos(x, y, an, al)


def titulo():
    """[(trozos, puntos distintos)]"""
    m = M.Maquina()
    a = P.notas("command")
    m.hasta(("command", a["anima_titulo"]), tope=30000)
    r = []
    base = m.vram
    pag = lambda k: b"".join(F.cuatro_bits(bytes(base[k * 0x10000 + j * 256:k * 0x10000 + j * 256 + 256])) for j in range(212))    # noqa: E731
    r.append((0, sum(x != y for x, y in zip(pag(1), T.titulo().b))))
    for k in range(1, 7):
        m.hasta(("command", a["pinta_trozo"]), tope=3000)
        m.hasta(("command", a["espera"]), tope=300)
        r.append((k, sum(x != y for x, y in zip(pag(1), T.titulo(k).b))))
    return r


def mira(p):
    """Compara lo que hay ahora en la pantalla. Devuelve (que, distintos) o None."""
    m = p.m
    # solo cuando el juego espera una orden: en medio de una tienda o de una lista hay un letrero encima
    if p.donde not in ("out", "town", "dg") or m.w(m.z.sp) != p.a("lee_orden") + 6:
        return None
    if p.donde == "out" and m.w(m.z.sp + 2) != 0x3D58:
        return None
    if p.donde == "town":
        if p.v("estado_en_pantalla"):
            return None
        b = m.lee(p.a("planos") + p.v("plano") * 684, 684)
        pl = [[b[x * 18 + y] for y in range(18)] for x in range(38)]
        g = m.lee(p.a("gente"), 120)
        w = lambda i: F.con_signo(g[i] | g[i + 1] << 8)                # noqa: E731
        gente = [tuple(w(8 * k + 2 * j) for j in range(4)) for k in range(15) if w(8 * k) != -1]
        l = T.plano(0, gente, (p.v("px"), p.v("py")), pl)
        return "plano", sum(x != y for x, y in zip(ventana(m), l.trozo(28, 8, 456, 144)))
    if p.donde == "dg":
        if p.v("estado_en_pantalla"):
            return None
        a = p.a("laberinto")
        b = m.lee(a, 11 * 88)
        w = lambda i: F.con_signo(b[i] | b[i + 1] << 8)                # noqa: E731
        lab = [[tuple(w(x * 88 + y * 8 + 2 * k) for k in range(4)) for y in range(11)] for x in range(11)]
        l = T.Mazmorra(lab, p.v("px"), p.v("py"), p.v("rumbo")).pinta()
        return "mazmorra", sum(x != y for x, y in zip(ventana(m), l.trozo(28, 8, 456, 144)))
    if p.donde == "out":
        x, y, mal = p.v("x"), p.v("y"), 0
        n = p.v("ultima_cosa")
        c = m.lee(p.a("cosas"), 16 * (n + 1))
        w = lambda i: F.con_signo(c[i] | c[i + 1] << 8)                # noqa: E731
        cosas = {(w(16 * k + 4), w(16 * k + 6)): w(16 * k) for k in range(n, 0, -1)}
        for i in range(19):
            for j in range(9):
                mx, my = (x + i - 9) % 168, (y + j - 4) % 156
                if not 0 <= x + i - 9 < 168 or (i, j) == (9, 4):
                    continue
                t = cosas.get((mx, my), MAPA[my][mx])
                b = m.puntos(28 + i * 24, 8 + j * 16, 24, 16)
                if t == 0:                                             # el agua corre: las mismas filas, giradas
                    f = F.casilla(0)[2]
                    fs = [f[24 * q:24 * q + 24] for q in range(16)]
                    bs = [b[24 * q:24 * q + 24] for q in range(16)]
                    mal += sorted(fs) != sorted(bs)
                    continue
                vale = {t: (t,), 4: (4, 5), 7: (7, 8)}.get(t, (t, t + 1))
                vale = (4, 5, 6) if t == 4 else vale
                q = CAS.get(b)
                if q is None or not any(F.casilla(q)[2] == F.casilla(v)[2] for v in vale):
                    # las de encima van sobre su terreno: basta con que esten sus puntos
                    ok = any(all(z == 0 or z == b[k] for k, z in enumerate(F.casilla(v)[2])) for v in vale)
                    mal += not ok
        return "mundo", mal
    return None


def main():
    cada = int(sys.argv[1]) if len(sys.argv) > 1 else 7
    t0 = time.time()
    r = titulo()
    print("titulo: puntos distintos con 0 a 6 trozos: %s" % [b for _, b in r], flush=True)
    res = {"titulo": r}
    p, cuenta, malos, pisos, esp = P.Partida(), {}, [], {}, None
    ts = P.partidas()["completa"]["teclas"]
    n_ant = None
    for i, t in enumerate(ts):
        p.da(t)
        if p.donde == "dg":
            n = p.v("nivel_mazmorra")
            if n != n_ant and n and p.v("vida") > 0:
                b = p.m.lee(p.a("laberinto"), 968)
                q = T.piso(p.v("semilla"), p.v("x"), p.v("y"), n)
                d = sum(b[x * 88 + y * 8] != q[x][y] for x in range(11) for y in range(11))
                pisos[p.v("x"), p.v("y"), n] = d
            n_ant = n
        else:
            n_ant = None
        if p.donde == "space" and esp is None:
            a = p.a("sectores")
            v = lambda x, y, k: p.m.w(a + x * 406 + y * 58 + 2 * k)    # noqa: E731
            if v(3, 3, 3):
                q = T.espacio(p.v("semilla"))
                esp = sum((v(x, y, 0), (v(x, y, 1), v(x, y, 2)), (v(x, y, 3), v(x, y, 4))) != q[x][y][:3] for x in range(7) for y in range(7))
        if i % (1 if p.donde == "dg" else cada) == 0:
            z = mira(p)
            if z:
                c = cuenta.setdefault(z[0], [0, 0])
                c[0] += 1
                if z[1]:
                    c[1] += 1
                    malos.append((i, z))
    print("pantallas comparadas y distintas: %s" % cuenta)
    print("pisos de mazmorra: %d, distintos %s" % (len(pisos), {k: v for k, v in pisos.items() if v}))
    print("sectores distintos: %s de 49" % esp)
    print("acaba en %s, %d teclas, %.0f minutos de MSX; %.0f s" % (p.donde, len(ts), p.m.cuadro / 3600, time.time() - t0))
    print("malos:", malos[:20])
    res.update(cuenta=cuenta, pisos=len(pisos), pisos_mal=sum(1 for v in pisos.values() if v), sectores_mal=esp, acaba=p.donde, teclas=len(ts), cuadros=p.m.cuadro)
    with open(os.path.join(M.RAIZ, "work", "cotejo.json"), "w", encoding="utf-8") as f:
        json.dump(res, f)
    return 1 if malos or esp or res["pisos_mal"] or any(b for _, b in r) else 0


if __name__ == "__main__":
    sys.exit(main())
