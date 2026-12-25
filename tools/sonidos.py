#!/usr/bin/env python3
"""Las nueve melodias y los diez ruidos, tocados por el propio juego en nuestra maquina: se llama a su rutina musica() o ruido() y se apunta lo que
escribe en el PSG, o cada cambio del altavoz de las teclas. De ahi, a MP3.

    sonidos.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402
import musicas  # noqa: E402
import partida as P  # noqa: E402
import psg_sintesis as S  # noqa: E402

DONDE = {1: "titulo", 2: "lord_british", 3: "mundo", 4: "pueblos", 5: "castillos", 6: "mazmorras", 7: "sin_usar", 8: "cabina", 9: "mondain"}
RUIDOS = {0: "no_se_pasa", 1: "error", 2: "golpe_recibido", 3: "ataque_enemigo", 4: "paso", 5: "hechizo", 6: "hechizo_fallido", 7: "golpe_o_tiro", 8: "disparo_en_el_espacio", 9: "motor"}


def juego():
    """La partida, recien entrada en el mundo exterior, y parada en lee_tecla."""
    p = P.Partida()
    t = P.partidas()["completa"]["teclas"]
    p.linea(t[:t.index("n")])                                          # la n quita el sonido: hasta justo antes
    assert p.donde == "out"
    return p


def llama(p, rutina, a=None, hl=None, de=None):
    """Llama a una rutina del juego como si la llamara el, y deja la maquina en su primera instruccion."""
    z = p.m.z
    z.sp -= 2
    p.m.ponw(z.sp, z.pc)
    if a is not None:
        z.a = a
    if hl is not None:
        z.h, z.l = hl >> 8, hl & 255
    z.pc = p.a(rutina)
    return z.sp + 2


def cuadros_de(n, p):
    """[escrituras del PSG en cada cuadro] de una vuelta de la melodia n."""
    m = p.m
    vuelve = m.z.pc
    llama(p, "musica", a=n)
    m.hasta(("out", p.a("m_empieza")), tope=2000)
    m.sonidos()
    ini = m.reloj
    m.hasta(vuelve, tope=2000)
    # hasta que vuelva a empezar
    m.hasta(("out", p.a("m_empieza")), tope=30000)
    fin = m.reloj
    k = int((fin - ini) / M.CUADRO) + 1
    out = [[] for _ in range(k)]
    for t, r, v in m.sonidos():
        i = int((t - (ini & 0xFFFFFFFF)) / M.CUADRO)
        if 0 <= i < k:
            out[i].append((r, v))
    m.hasta(vuelve, tope=2000)
    return out


def ondas(p, n):
    """El ruido n: muestras a 44.100 Hz, de los cambios del altavoz."""
    import ctypes as ct
    import numpy as np
    m = p.m
    nc, cl = ct.c_int.in_dll(m.d, "n_clics"), (ct.c_uint32 * (1 << 16)).in_dll(m.d, "clics")
    vuelve = m.z.pc
    nc.value = 0
    ini = m.reloj
    llama(p, "ruido", hl=n)
    m.hasta(vuelve, tope=2000)
    c = [(((cl[i] >> 1) - (ini & 0x7FFFFFFF)) & 0x7FFFFFFF, cl[i] & 1) for i in range(nc.value)]
    dur = m.reloj - ini
    hz, reloj = 44100, 3579545.0
    alto = np.zeros(int(dur * hz / reloj * 8) + 8, dtype=np.float32)
    for (t, v), (t2, _) in zip(c, c[1:] + [(dur, 0)]):
        if v:
            alto[int(t * hz * 8 / reloj):int(t2 * hz * 8 / reloj)] = 1
    x = alto[:len(alto) // 8 * 8].reshape(-1, 8).mean(1)
    y = np.empty_like(x)                                               # sin la continua
    a = b = 0.0
    for i, q in enumerate(x):
        b = q - a + 0.995 * b
        a = q
        y[i] = b
    return y * 0.6 * 32767, c


def main():
    import numpy as np
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    p = juego()
    for n in range(1, 10):
        q = cuadros_de(n, p)
        w = S.sintetiza(q)
        r = os.path.join(c, "musica_%d_%s.mp3" % (n, DONDE[n]))
        S.a_mp3(np.concatenate([w, np.zeros(22050, dtype=np.asarray(w).dtype)]), r)
        print("musica %d %-7s %-26s %5d cuadros, %5.1f s" % (n, musicas.ORDEN[n], musicas.titulo(musicas.lee(musicas.ORDEN[n])), len(q), len(q) / 60), flush=True)
    for n in range(10):
        w, cl = ondas(p, n)
        S.a_mp3(np.concatenate([w, np.zeros(8000, np.float32)]), os.path.join(c, "ruido_%d_%s.mp3" % (n, RUIDOS[n])))
        print("ruido %d %-22s %4d cambios, %.2f s" % (n, RUIDOS[n], len(cl), len(w) / 44100), flush=True)


if __name__ == "__main__":
    main()
