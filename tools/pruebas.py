#!/usr/bin/env python3
"""Lo que se cuenta de secretos y fallos, comprobado con el juego en marcha. Donde se toca la memoria, se dice.

    pruebas.py
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco as D  # noqa: E402
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402
import partida as P  # noqa: E402

TS = P.partidas()["completa"]["teclas"]


def hasta(n):
    g = J.Jugador()
    g.linea(TS[:n])
    return g


def textos_que_dice(g, *ts):
    """Las direcciones que se le pasan a dice() mientras se dan esas teclas."""
    out, m = [], g.m
    d = (g.donde, g.a("dice"))
    for t in ts:
        m.toca(P.NOMBRE.get(t, t))
        while True:
            r = m.hasta(d, *P.MIRA)
            if r == d:
                out.append(m.z.h << 8 | m.z.l)
            elif g.cola_vacia():
                break
    return [J.F.texto(g.donde, a) for a in out]


def firma_secreta():
    """H, V y los dos puntos seguidos: salen los creditos de quien lo programo."""
    return textos_que_dice(hasta(52), "h", "V", ":")[-3:]


def llave():
    """En TOWN.COM no se siembra el azar: la celda de la llave es siempre la de la izquierda (60). Entradas en los dos castillos, en turnos distintos."""
    r = []
    for sitio in (33, 34):
        for k in (0, 1, 3):
            g = hasta(52)
            g.linea("_" * k)
            g.entra(sitio)
            r.append((sitio, k, g.v("celda_buena")))
    return r


def proteccion():
    """Con el ultimo sector cambiado, el juego no llega a su principal."""
    b = bytearray(D.abre().b)
    b[1439 * 512] ^= 1
    m = M.Maquina(disco=bytes(b))
    m.hasta(("command", P.notas("command")["busca_la_clave"]), tope=2000)
    try:
        m.hasta(("command", P.notas("command")["principal"]), tope=3000)
        return "arranca", 0
    except RuntimeError:
        return "no arranca", m.lee(0x9ADB)


def princesa():
    """princesa_al_lado mira siete de las ocho casillas: arriba a la derecha no cuenta. Se ponen a mano las posiciones."""
    g = hasta(170)
    assert g.donde == "town"
    e, r = g.guarda(), {}
    k = [q[0] for q in g.gente() if q[1] == 22][0]
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            if dx or dy:
                g.repon(e)
                m, z = g.m, g.m.z
                g.m.ponw(g.a("gente") + 8 * k + 2, g.v("px") + dx)
                g.m.ponw(g.a("gente") + 8 * k + 4, g.v("py") + dy)
                vuelve = z.pc
                z.sp -= 2
                m.ponw(z.sp, vuelve)
                z.pc = g.a("princesa_al_lado")
                m.hasta(vuelve)
                r["%d,%d" % (dx, dy)] = z.h << 8 | z.l
    return r


def mata_a_mondain():
    """El hechizo Kill, contra Mondain: le dobla la fuerza. La partida lleva cinco."""
    g = hasta(9175)
    assert g.donde == "mondain", g.donde
    g.linea("rsk")
    for _ in range(30):
        if max(abs(g.v("mx") - g.v("modx")), 0) + abs(g.v("my") - g.v("mody")) < 6:
            break
        g.da(">")
    for _ in range(6):
        a = g.v("fuerza_mondain")
        g.da("c")
        if g.v("fuerza_mondain") >= 2 * a:
            return a, g.v("fuerza_mondain")
    return a, g.v("fuerza_mondain")


def muerte():
    """Sin comida (puesta a cero a mano): el milagro. Vida y comida a 99, y todas las armas perdidas."""
    g = hasta(1044)
    g.m.ponw(g.a("comida"), 0)
    a = g.lista("armas", 16)
    g.da("_")
    while g.v("vida") != 99 or g.v("comida") != 99:
        g.da("_")
        if g.v("comida") < 90 and g.v("comida") > 0:
            break
    return a, g.lista("armas", 16), g.v("vida"), g.v("comida"), g.v("arma"), g.v("dinero")


def planos():
    """Los diez planos, comparados punto por punto con la pantalla. Al personaje se le pone a mano en la puerta de cada sitio, y se entra con la E."""
    import coteja
    r = {}
    for n in (33, 34) + tuple(range(1, 9)):
        g = hasta(52)
        x, y = J.SITIOS[n]
        g.m.ponw(g.a("x"), x)
        g.m.ponw(g.a("y"), y)
        g.da("e")
        while g.donde != "town":
            g.para()
        g.da("_")
        r[g.v("plano")] = coteja.mira(g)[1]
    return r


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    r = {}
    for f in (firma_secreta, llave, proteccion, princesa, mata_a_mondain, muerte, planos):
        r[f.__name__] = f()
        print("%-16s %s\n                 %s" % (f.__name__, r[f.__name__], f.__doc__.split("\n")[0]), flush=True)
    with open(os.path.join(M.RAIZ, "work", "pruebas.json"), "w", encoding="utf-8") as q:
        json.dump(r, q, ensure_ascii=False)


if __name__ == "__main__":
    main()
