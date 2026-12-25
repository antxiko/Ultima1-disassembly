#!/usr/bin/env python3
"""Los GIF: la partida de tools/partidas.json jugada por el propio juego en nuestra maquina, con las teclas y sin tocar la memoria. Cada imagen es lo
que se ve cuando el juego vuelve a mirar el teclado, y dura lo que de verdad ha tardado (con un tope, que se dice en ESCENAS).

    escenas.py CARPETA [otras]     con otras, solo las que no son de la partida
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
import partida as P  # noqa: E402

# nombre: (primera tecla, ultima, tope en milisegundos por imagen)
ESCENAS = {
    "crear_personaje": (2, 51, 500), "por_el_mundo": (52, 91, 400), "el_rey": (105, 127, 900), "robar": (127, 172, 250), "rescate": (172, 300, 180),
    "mazmorra": (1213, 1276, 450), "aeromovil": (3492, 3560, 250), "despegue_y_atraque": (5886, 5962, 120), "salto_y_combate": (5962, 5998, 220),
    "aterrizaje": (8330, 8409, 120), "viaje_en_el_tiempo": (9165, 9176, 2500), "contra_mondain": (9176, 9260, 220), "muere_mondain": (10030, 10094, 300),
}


def guarda_gif(fs, ruta):
    """[(imagen, milisegundos)]; junta las iguales."""
    from PIL import Image
    ims, ds = [], []
    for i, d in fs:
        if ims and ims[-1].tobytes() == i.tobytes():
            ds[-1] += d
        else:
            ims.append(i)
            ds.append(d)
    q = [i.resize((512, 424), 0).quantize(32, method=Image.Quantize.FASTOCTREE, dither=0) for i in ims]
    q[0].save(ruta, save_all=True, append_images=q[1:], duration=[max(20, min(65000, d)) for d in ds], loop=0, optimize=True)
    print("%-28s %3d imagenes, %5.1f s, %4d KB" % (os.path.basename(ruta), len(q), sum(ds) / 1000, os.path.getsize(ruta) // 1024), flush=True)


def presentacion(c):
    """De encender al titulo: el logotipo que se funde y se abre, el eslogan y el dragon."""
    p = P.Partida(arranca=False)
    m = p.m
    a = P.notas("command")
    m.hasta(("command", a["rotulo_de_creditos"]), tope=2000)
    fs = []
    for _ in range(420):
        m.corre(12)
        fs.append((m.foto(), 100))
    guarda_gif(fs, os.path.join(c, "presentacion.gif"))


def final(c, p):
    """Desde la ultima tecla: el cuento que sube y los creditos."""
    m, fs = p.m, []
    m.toca(" ")
    while len(fs) < 700:
        m.corre(14)
        fs.append((m.foto(), 120))
        if m.z.pc == P.FIN:
            break
    fs.append((fs[-1][0], 3000))
    guarda_gif(fs, os.path.join(c, "final.gif"))


def rueda(g, f, tope, despues=0):
    """[(imagen, ms)] de cada tecla que da f(g); con despues, sigue esos cuadros mas sin tocar nada."""
    e, k, fs = g.guarda(), len(g.teclas), []
    try:
        f(g)                                                           # primero a ciegas, que las busquedas dan marcha atras; luego, sus teclas
    except J.Muerto:
        pass
    ts = g.teclas[k:]
    if ts:
        g.repon(e)
    for t in ts:
        q = g.m.cuadro
        g.da(t)
        fs.append((g.m.foto(), max(60, min(tope, int((g.m.cuadro - q) * 1000 / 60)))))
    for _ in range(despues // 6):
        g.m.corre(6)
        fs.append((g.m.foto(), 100))
    return fs


def otras(c):
    """Lo que la partida no ensenia. Solo la muerte en el mundo toca la memoria: la comida, a cero."""
    def pub(g):
        g.ve((22, 5))
        g.linea("^^>")
        for _ in range(8):
            g.linea("tb")
            g.da("_")

    def sin_comida(g):
        g.m.ponw(g.a("comida"), 0)
        g.m.toca(" ")

    def al_sol(g):
        e = J.Espacio(g)
        e.frena()
        e.va(1, 72)
        e.pon_rumbo(0)
        for _ in range(5):
            g.da("^")
        for _ in range(60):
            g.da(".")

    def secreto(g):
        g.linea("hV:")

    ts = P.partidas()["completa"]["teclas"]
    for n, k, f, tope, sigue in (("taberna", 1074, pub, 700, 0), ("muerte_en_el_mundo", 1044, sin_comida, 400, 900), ("muerte_en_el_sol", 5962, al_sol, 150, 300),
                                 ("texto_oculto", 52, secreto, 1200, 0), ("tiendas", 1074, lambda g: g.linea(ts[1074:1140]), 400, 0),
                                 ("mision_cumplida", 1330, lambda g: g.linea(ts[1330:1352]), 3000, 0)):
        g = J.Jugador()
        g.linea(ts[:k])
        guarda_gif(rueda(g, f, tope, sigue), os.path.join(c, n + ".gif"))


def main():
    c = sys.argv[1]
    if len(sys.argv) > 2:
        return otras(c)
    os.makedirs(c, exist_ok=True)
    presentacion(c)
    p = P.Partida()
    ts = P.partidas()["completa"]["teclas"]
    abiertas = {}
    for i, t in enumerate(ts[:-1]):
        q = p.m.cuadro
        p.da(t)
        for n, (a, z, tope) in ESCENAS.items():
            if a <= i <= z:
                ms = min(tope, int((p.m.cuadro - q) * 1000 / 60))
                abiertas.setdefault(n, []).append((p.m.foto(), max(60, ms)))
                if i == z:
                    guarda_gif(abiertas.pop(n), os.path.join(c, n + ".gif"))
    final(c, p)
    otras(c)


if __name__ == "__main__":
    main()
