#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas todas desde los ficheros del disco (tools/formatos.py y tools/pintor.py). Un punto de SCREEN 7 es el doble de alto que
de ancho: las de tamano natural se dan con las filas dobladas.

    imagenes.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as T  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

PAL = F.paleta()
PAL_DG = F.paleta_en("dg", 0x88A9)
MUNDO = [("ness", 19), ("calamar", 21), ("tortuga_dragon", 23), ("barco_pirata", 25), ("encapuchado", 27), ("oso", 29), ("arquero_oculto", 31), ("caballero_oscuro", 33),
         ("ent_maligno", 35), ("ladron", 37), ("orco", 39), ("caballero", 41), ("nigromante", 43), ("montaraz_maligno", 45), ("brujo_errante", 47)]


def im(d, pal=PAL, z=1, alto=2):
    an, al, b = d
    i = Image.new("P", (an, al))
    i.putpalette([c for x in F.rgb(pal) for c in x])
    i.putdata(b)
    return i.convert("RGB").resize((an * z, al * z * alto), 0)


def fila(ims, sep=6, fondo=(40, 40, 40), por=None):
    por = por or len(ims)
    w, h = max(i.width for i in ims), max(i.height for i in ims)
    fs = (len(ims) + por - 1) // por
    r = Image.new("RGB", (por * (w + sep) + sep, fs * (h + sep) + sep), fondo)
    for k, i in enumerate(ims):
        r.paste(i, (sep + k % por * (w + sep), sep + k // por * (h + sep)))
    return r


def gif(ims, ruta, ms):
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=ms, loop=0)


def mapa(x0=0, y0=0, an=168, al=156, tam=(24, 16)):
    m = F.mapa()
    t = [im(F.casilla(i), alto=1).resize(tam, Image.BOX if tam != (24, 16) else 0) for i in range(10)]
    r = Image.new("RGB", (an * tam[0], al * tam[1]))
    for y in range(al):
        for x in range(an):
            r.paste(t[m[y0 + y][x0 + x]], (x * tam[0], y * tam[1]))
    return r


def con_nombres(c):
    """Un continente, con los numeros de sus sitios."""
    x0, y0 = c % 2 * 84, c // 2 * 78
    r = mapa(x0, y0, 84, 78, (12, 16))
    d = ImageDraw.Draw(r)
    for n, x, y, q in F.sitios():
        if x // 84 + y // 78 * 2 == c:
            px, py = (x - x0) * 12, (y - y0) * 16
            col = {"pueblo": (255, 255, 0), "castillo": (255, 80, 80), "monumento": (0, 255, 255), "mazmorra": (255, 255, 255)}[F.clase_de_sitio(n)]
            w = 7 * len(str(n)) + 3
            d.rectangle((px + 13, py + 1, px + 13 + w, py + 13), fill=(0, 0, 0))
            d.text((px + 15, py + 1), str(n), fill=col)
            d.rectangle((px - 1, py - 1, px + 12, py + 16), outline=col)
    return r


def piso_desde_arriba(semilla, x, y, nivel, z=16):
    q = T.piso(semilla, x, y, nivel)
    r = Image.new("RGB", (11 * z, 11 * z))
    d = ImageDraw.Draw(r)
    col = {0: (30, 30, 30), 1: (170, 170, 190), 2: (120, 90, 160), 3: (150, 90, 30), 6: (30, 90, 220), 7: (30, 180, 60), 8: (230, 60, 60)}
    for i in range(11):
        for j in range(11):
            d.rectangle((i * z, j * z, i * z + z - 2, j * z + z - 2), fill=col[q[i][j]])
    return r


def sectores(semilla):
    """El mapa de la orden I en el espacio, con los numeros de cazas."""
    q = T.espacio(semilla)
    r = Image.new("RGB", (7 * 60, 7 * 44))
    d = ImageDraw.Draw(r)
    for x in range(7):
        for y in range(7):
            n, sol, base, _ = q[x][y]
            d.rectangle((x * 60, y * 44, x * 60 + 58, y * 44 + 42), fill=(0, 0, 40), outline=(90, 90, 160))
            if sol[0]:
                d.ellipse((x * 60 + sol[0] * 58 // 512 - 3, y * 44 + sol[1] * 42 // 160 - 3, x * 60 + sol[0] * 58 // 512 + 3, y * 44 + sol[1] * 42 // 160 + 3), fill=(255, 220, 0))
            if base[0]:
                d.rectangle((x * 60 + base[0] * 58 // 512 - 3, y * 44 + base[1] * 42 // 160 - 3, x * 60 + base[0] * 58 // 512 + 3, y * 44 + base[1] * 42 // 160 + 3), fill=(255, 255, 255))
            if n:
                d.text((x * 60 + 4, y * 44 + 2), "%d" % n, fill=(255, 90, 90))
    x, y = 3, 3
    d.ellipse((x * 60 + 8, y * 44 + 16, x * 60 + 18, y * 44 + 24), fill=(80, 140, 255))
    return r


def puntos_de(nombre, an, al, colores):
    b = F.fichero("SPACE.COM")
    a = F.dir_de("space", nombre) - 0x100
    return an, al, bytes(colores.get(b[a + 2 * (y * an + x)], 0) for y in range(al) for x in range(an))


def main():
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    s = lambda i, n: i.save(os.path.join(c, n), optimize=True)         # noqa: E731
    # presentacion
    s(T.titulo().imagen(PAL, (1, 2)), "titulo.png")
    s(T.origen().imagen(PAL, (1, 2)).crop((60, 0, 460, 200)), "logotipo_origin.png")
    ts, _ = T.trozos_del_titulo()
    gif([T.titulo(k).imagen(PAL, (1, 2)) for k in range(len(ts) + 1)], os.path.join(c, "titulo_relampago.gif"), [900] + [100] * len(ts))
    s(fila([im((F.letra(i)[0], 8, F.letra(i, 7)[2])) for i in range(256)], 2, por=32), "letras.png")
    # el mundo
    s(mapa(), "mapa_mundo_real.png")
    s(mapa(tam=(6, 8)), "mapa_mundo.png")
    for k in range(4):
        s(con_nombres(k), "mapa_continente_%d.png" % (k + 1))
    s(fila([im(F.casilla(i), z=2) for i in range(64)], por=16), "casillas_mundo.png")
    for n, i in MUNDO:
        gif([im(F.casilla(i), z=4), im(F.casilla(i + 1), z=4)], os.path.join(c, "monstruo_%s.gif" % n), 400)
    s(fila([im(F.casilla(i), z=3) for i in (11, 12, 13, 14, 16, 17, 18)]), "transportes.png")
    s(im(F.dibujo("SKULL.BIN"), z=2), "calavera.png")
    # pueblos y castillos
    s(fila([im(F.casilla_pueblo(i), z=4) for i in range(64)], por=16), "casillas_pueblo.png")
    for p in range(10):
        l = T.plano(p, F.gente(p))
        s(Image.fromarray(__import__("numpy").array(l.imagen(PAL))[8:152, 28:484]).resize((912, 576), 0), "plano_%d.png" % p)
    s(fila([im(F.casilla_pueblo(i), z=6) for i in (18, 19, 50, 17, 21, 22, 20)]), "personajes_pueblo.png")
    # mazmorras
    for i in range(25):
        s(im(F.recorta(F.dibujo("MSXDANG.BIN"), i % 8 * 48, i // 8 * 32, 48, 32), PAL_DG, 4, 2), "mazmorra_%02d.png" % i)
    s(im(F.recorta(F.dibujo("MSXDANG.BIN"), 48, 96, 48, 32), PAL_DG, 4, 2), "mazmorra_ataud.png")
    for i, n in ((26, "sube"), (27, "baja")):
        l = T.Lienzo()
        T.figura(l, i, 1)
        T.figura(l, 28, 1)
        s(l.imagen(PAL_DG, (1, 2)).crop((28, 16, 484, 304)), "escalera_%s.png" % n)
    s(fila([piso_desde_arriba(503, 53, 22, n) for n in range(1, 11)], por=5), "mazmorra_diez_pisos.png")
    # el espacio
    d = F.dibujo("MSXSPACE.BIN")
    s(fila([im(F.recorta(d, r * 48, k * 19, 48, 19), z=2) for k in range(3) for r in range(4)], por=4), "naves.png")
    d = F.dibujo("MSXFIGHT.BIN")
    s(fila([im(F.recorta(d, k * 32, 0, 32, 19), z=3) for k in range(7)]), "cazas.png")
    s(im(puntos_de("dibujo_base", 36, 20, {1: 7}), z=6), "base.png")
    s(im(puntos_de("dibujo_sol", 30, 18, {1: 6, 2: 2}), z=6), "sol.png")
    s(im(puntos_de("dibujo_tierra", 34, 18, {1: 1, 2: 1, 3: 3, 4: 7}), z=6), "tierra.png")
    s(sectores(503), "sectores_ejemplo.png")
    # Mondain
    d = F.dibujo("MSXMOND.BIN")
    s(fila([im(F.recorta(d, i % 16 * 24, i // 16 * 16, 24, 16), z=3) for i in range(32)], por=16), "casillas_mondain.png")
    t = lambda i: im(F.recorta(d, i % 16 * 24, i // 16 * 16, 24, 16), z=4)    # noqa: E731
    gif([t(2), t(3)], os.path.join(c, "mondain_mago.gif"), 300)
    gif([t(11), t(12), t(13), t(12)], os.path.join(c, "mondain_murcielago.gif"), 200)
    gif([t(i) for i in (6, 7, 8, 9, 10, 9, 8, 7)], os.path.join(c, "gema_del_mal.gif"), 150)
    gif([t(i) for i in (14, 15, 16, 17, 18, 19)], os.path.join(c, "fuego.gif"), 150)
    b = F.fichero("MONDAIN.COM")
    l = T.Lienzo()
    a = F.dir_de("mondain", "sala") - 0x100
    for x in range(19):
        for y in range(9):
            l.pega(F.recorta(d, b[a + x * 9 + y] % 16 * 24, b[a + x * 9 + y] // 16 * 16, 24, 16), x * 24 + 28, y * 16 + 8)
    l.pega(F.recorta(d, 48, 0, 24, 16), 15 * 24 + 28, 4 * 16 + 8)
    s(l.imagen(PAL, (1, 2)).crop((28, 16, 484, 304)), "sala_de_mondain.png")
    print(len(os.listdir(c)), "ficheros")


if __name__ == "__main__":
    main()
