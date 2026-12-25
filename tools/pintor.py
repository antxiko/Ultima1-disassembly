#!/usr/bin/env python3
"""Las pantallas del juego, dibujadas desde los ficheros del disco con lo que hacen sus rutinas (las direcciones, en cada funcion).

Un lienzo son 512 x 212 puntos, un byte por punto. tools/coteja.py las compara, punto por punto, con la VRAM del juego.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

ANCHO, ALTO = 512, 212


class Lienzo:
    def __init__(self, an=ANCHO, al=ALTO, fondo=0):
        self.an, self.al, self.b = an, al, bytearray([fondo]) * (an * al)

    def punto(self, x, y, c):
        if 0 <= x < self.an and 0 <= y < self.al:
            self.b[y * self.an + x] = c

    def linea(self, x1, y1, x2, y2, c):
        """La orden LINE del V9938."""
        nx, ny = abs(x2 - x1), abs(y2 - y1)
        ix, iy = 1 if x2 >= x1 else -1, 1 if y2 >= y1 else -1
        may = ny > nx
        if may:
            nx, ny = ny, nx
        e, x, y = (nx - 1) >> 1, x1, y1
        for _ in range(nx + 1):
            self.punto(x, y, c)
            if may:
                y += iy
                if e < ny:
                    e += nx
                    x += ix
            else:
                x += ix
                if e < ny:
                    e += nx
                    y += iy
            e -= ny

    def rellena(self, x1, y1, x2, y2, c):
        for y in range(y1, y2 + 1):
            self.b[y * self.an + x1:y * self.an + x2 + 1] = bytes([c]) * (x2 - x1 + 1)

    def pega(self, d, x, y, transparente=False):
        an, al, b = d
        for j in range(al):
            f = b[j * an:j * an + an]
            p = (y + j) * self.an + x
            if transparente:
                for i, c in enumerate(f):
                    if c:
                        self.b[p + i] = c
            else:
                self.b[p:p + an] = f

    def trozo(self, x, y, an, al):
        return b"".join(bytes(self.b[(y + j) * self.an + x:(y + j) * self.an + x + an]) for j in range(al))

    def imagen(self, paleta, escala=(1, 1)):
        from PIL import Image
        i = Image.new("P", (self.an, self.al))
        i.putpalette([c for x in F.rgb(paleta) for c in x])
        i.putdata(bytes(self.b))
        i = i.convert("RGB")
        return i.resize((self.an * escala[0], self.al * escala[1]), 0) if escala != (1, 1) else i


# ---------------------------------------------------------------- la presentacion (COMMAND.COM)
def titulo(trozos=0):
    """TITLE.BIN descomprimido (descomprime_titulo, 0x896B) y los primeros trozos de TITLE.DIF encima (pinta_trozo, 0x8AEF)."""
    b, o, i = F.fichero("TITLE.BIN"), bytearray(), 0
    ant = b[0]
    i = 1
    while len(o) < 0xD400 and i < len(b):
        c = b[i]
        i += 1
        if c != ant:
            o.append(ant)
        else:                                                          # dos iguales: detras, cuantos son en total
            n = b[i] or 256
            i += 1
            o += bytes([ant]) * n
            if i >= len(b):
                break
            c = b[i]
            i += 1
        ant = c
    l = Lienzo()
    d = F.cuatro_bits(bytes(o[:ANCHO // 2 * ALTO]))
    l.b[:len(d)] = d
    d, p = F.fichero("TITLE.DIF"), 0
    for _ in range(trozos):
        x, y, an, al = (d[p + 2 * k] | d[p + 2 * k + 1] << 8 for k in range(4))
        l.pega((an, al, F.cuatro_bits(d[p + 8:p + 8 + an // 2 * al])), x, y)
        p += 8 + an // 2 * al
    return l


def trozos_del_titulo():
    d, p, r = F.fichero("TITLE.DIF"), 0, []
    while p < len(d):
        x, y, an, al = (d[p + 2 * k] | d[p + 2 * k + 1] << 8 for k in range(4))
        r.append((x, y, an, al))
        p += 8 + an // 2 * al
    return r, p == len(d)


def origen(c=1):
    """El logotipo de Origin, ORIGIN.BIN: 89 filas de 42 bytes, un bit por punto, donde lo deja funde_logotipo (88, 2)."""
    b, l = F.fichero("ORIGIN.BIN"), Lienzo()
    for y in range(89):
        for x in range(336):
            if b[y * 42 + x // 8] >> (7 - x % 8) & 1:
                l.punto(88 + x, 2 + y, c)
    return l


# ---------------------------------------------------------------- mundo, pueblos, mazmorras
def mundo(x, y, dibujo):
    """La ventana de 19 x 9: dibujo(x, y) dice cual va en cada casilla del mapa."""
    l = Lienzo()
    for i in range(19):
        for j in range(9):
            l.pega(F.casilla(dibujo(x + i - 9, y + j - 4)), i * 24 + 28, j * 16 + 8)
    return l


def plano(p, gente=(), jugador=None, plano_=None):
    """El plano entero, 38 x 18 (pinta_plano, 0x585E, y pinta_gente, 0x590B, de TOWN.COM): de la casilla 51 en adelante se ve el suelo."""
    l, q = Lienzo(), plano_ or F.planos()[p]
    for x in range(38):
        for y in range(18):
            l.pega(F.casilla_pueblo(q[x][y] if q[x][y] < 51 else 1), x * 12 + 28, y * 8 + 8)
    for d, x, y, _ in gente:
        l.pega(F.casilla_pueblo(d), x * 12 + 28, y * 8 + 8)
    if jugador:
        l.pega(F.casilla_pueblo(18), jugador[0] * 12 + 28, jugador[1] * 8 + 8)
    return l


PX = F.palabras("dg", "perspectiva_x", 6)
PY = F.palabras("dg", "perspectiva_y", 6)
FIG = {}


def figura(l, n, dist, c=7):
    """pinta_figura (DG.COM, 0x825D): hasta la 25, los dibujos de 48 x 32 de MSXDANG.BIN, cada punto repetido; de la 26 a la 29, escaleras a lineas."""
    e = min(max(dist, 1), 4)
    b = F.fichero("DG.COM")
    if n < 26:
        z = 5 - e
        a = 0x8229 + 4 * z - 0x100
        x0, y0 = b[a] | b[a + 1] << 8, b[a + 2] | b[a + 3] << 8
        d = F.recorta(F.dibujo("MSXDANG.BIN"), n % 8 * 48, n // 8 * 32, 48, 32)[2]
        for j in range(32 * z):
            for i in range(48 * z):
                if d[j // z * 48 + i // z]:                            # se copia con TIMP: el color 0 no se pinta
                    l.punto(x0 + i, y0 + j, d[j // z * 48 + i // z])
        return
    a = b[0x8225 + 2 * (n - 26) - 0x100] | b[0x8226 + 2 * (n - 26) - 0x100] << 8
    s8 = lambda v: v - 256 if v > 127 else v                           # noqa: E731
    base = b[0x8221 + e - 1 - 0x100]
    ult = None
    while b[a - 0x100] != 0x7F:
        nuevo = b[a - 0x100] == 0x7E
        a += nuevo
        x, y = 256 + (s8(b[a - 0x100]) >> e - 1), (s8(b[a - 0xFF]) >> e - 1) + base & 255
        a += 2
        if nuevo:
            l.punto(x, y, c)
        else:
            l.linea(ult[0], ult[1], x, y, c)
        ult = (x, y)


class Mazmorra:
    """La vista de una mazmorra (pinta_vista, DG.COM, 0x49B0). lab[x][y] = (que hay, monstruo, cosa, vida)."""

    def __init__(self, lab, x, y, rumbo):
        self.l, self.lab, self.x, self.y, self.r = Lienzo(), lab, x, y, rumbo

    def c(self, x, y):
        return self.lab[x][y][0] if 0 <= x < 11 and 0 <= y < 11 else 0

    def pared(self, d, lado, hueco=False):
        """pared_izquierda, pared_derecha, hueco_izquierdo y hueco_derecho."""
        if d > 5:
            return
        a, b = (PX[d - 1] if d else 0), PX[d]
        ya, yb = (PY[d] if hueco else PY[d - 1] if d else 0), PY[d]
        X = (lambda v: 27 + v) if lado == "i" else (lambda v: 484 - v)
        self.l.linea(X(a), ya + 7, X(b), yb + 7, 7)
        self.l.linea(X(a), 152 - ya, X(b), 152 - yb, 7)

    def frente(self, d):
        """pared_de_frente: encima de uno se mete ocho puntos."""
        m = 0 if d else 8
        if d > 5:
            return
        x1, x2, y1, y2 = m + PX[d] + 27, 484 - PX[d] - m, m + PY[d] + 7, 152 - PY[d] - m
        self.l.linea(x1, y1, x2, y1, 7)
        self.l.linea(x1, y2, x2, y2, 7)
        return x1, x2, y1, y2

    def esquina(self, d, lado):
        if d <= 5:
            x = PX[d] + 27 if lado == "i" else 484 - PX[d]
            self.l.linea(x, PY[d] + 7, x, 152 - PY[d], 7)

    def puerta_de_lado(self, d, lado):
        """puerta_izquierda y puerta_derecha: la pared y, dentro, el marco."""
        if d > 5:
            return
        self.pared(d, lado)
        a, b = (PX[d - 1] if d else 0), PX[d]
        ya, yb = (PY[d - 1] if d else 0), PY[d]
        ax, ay = abs(int((a - b) / 9)), abs(int((ya - yb) / 5))
        X = (lambda v: 27 + v) if lado == "i" else (lambda v: 484 - v)
        self.l.linea(X(2 * ax + a), 152 - ay - ya - 1, X(2 * ax + a), yb + 7 - ay, 7)
        self.l.linea(X(2 * ax + a), yb + 7 - ay, X(6 * ax + a), ay + yb + 7, 7)
        self.l.linea(X(6 * ax + a), ay + yb + 7, X(6 * ax + a), 152 - yb + 2 * ay - (2 if d == 1 else 0), 7)

    def puerta(self, d):
        """puerta_de_frente"""
        m = 0 if d else 8
        if d >= 5:
            return
        self.frente(d)
        x1, x2 = PX[d + 1] + 27, 484 - PX[d + 1]
        ab, ar = 152 - PY[d] - m, PY[d + 1] + 7
        self.l.linea(x2, ab, x1, ab, 7 if d else 0)                    # el umbral se borra: en la puerta en que se esta, se borra tambien el del marco
        self.l.linea(x1, ab, x1, ar, 7)
        self.l.linea(x1, ar, x2, ar, 7)
        self.l.linea(x2, ar, x2, ab, 7)

    def campo(self, d):
        """campo_de_fuerza"""
        if d > 5:
            return
        p = abs(int((2 * PY[d] - 145) / 4))
        for i in (1, 2, 3):
            y = PY[d] + p * i + d // 2 + 7
            self.l.linea(PX[d] + 27, y, 484 - PX[d], y, 2)

    def fondo(self, d, x, y):
        """pinta_casilla_del_fondo y pinta_monstruo"""
        t, mo, co = self.lab[x][y][:3]
        ns = self.r in (3, 4)
        if mo != -1:
            if t in (1, 2, 3):
                self.frente(d)
            if t == 6:
                self.esca(27, d + 1)
            if t == 7:
                self.esca(26, d + 1)
            if d < 5:
                figura(self.l, mo, d + 1)
        elif t in (1, 2):
            self.frente(d)
        elif t == 3:
            self.puerta(d)
        elif t == 8:
            self.campo(d)
        elif t == 6 and d + 1 <= 5:
            self.esca(27, d + 1)
            self.esca(28 if ns else 29, d + 1)
        elif t == 7 and d + 1 <= 5:
            self.esca(26, d + 1)
            self.esca(28 if ns else 29, d + 1)
        if co == 5:
            figura(self.l, 25, d + 1)
        elif co == 4:
            figura(self.l, 11, d + 1)

    def esca(self, n, d):
        figura(self.l, n, d)

    def lado(self, d, c, q):
        if c in (1, 2):
            self.pared(d, q)
        elif c == 3:
            self.puerta_de_lado(d, q)
        else:
            self.pared(d, q, hueco=True)

    def tapa(self, x, y):
        m = self.lab[x][y][1]
        return m not in (-1, 20, 11, 9)

    def pinta(self):
        x, y = self.x, self.y
        dx, dy = {3: (0, -1), 4: (0, 1), 2: (1, 0), 1: (-1, 0)}[self.r]
        (ix, iy), (ex, ey) = {3: ((-1, 0), (1, 0)), 4: ((1, 0), (-1, 0)), 2: ((0, -1), (0, 1)), 1: ((0, 1), (0, -1))}[self.r]
        en_puerta, aqui = self.c(x, y) == 3, self.c(x, y)
        n = 1
        while not (self.c(x + dx * n, y + dy * n) in (1, 2, 3) or self.tapa(x + dx * n, y + dy * n)):
            n += 1
        n = min(n, 5)
        ver = n
        if aqui in (1, 2):
            self.frente(0)
            return self.l
        d, ci, cd, fi, fd = n, 100, 100, 100, 100
        fuera = lambda c: 0 if c in (0, 7, 6, 8) else 1                # noqa: E731
        if en_puerta and self.c(x + dx, y + dy) in (1, 2, 3):
            self.frente(0)
        else:
            if en_puerta:
                self.puerta(0)
            fx, fy = x + dx * n, y + dy * n
            while d:
                fx, fy = fx - dx, fy - dy
                if not (en_puerta and d <= 1):
                    a, b = self.c(fx + ix, fy + iy), self.c(fx + ex, fy + ey)
                    self.lado(d, a, "i")
                    self.lado(d, b, "d")
                    a, b = fuera(a), fuera(b)
                    if d == ver:
                        fi, fd = a, b
                    else:
                        if ci != a:
                            self.esquina(d, "i")
                        if cd != b:
                            self.esquina(d, "d")
                    ci, cd = a, b
                self.fondo(d, fx + dx, fy + dy)
                d -= 1
            if not en_puerta:
                self.fondo(0, x, y)
            mx, my = x + dx * n, y + dy * n
            if self.tapa(mx, my) and self.c(mx, my) != 3 and ver < 5:
                a, b = self.c(mx + ix, my + iy), self.c(mx + ex, my + ey)
                self.lado(ver + 1, a, "i")
                self.lado(ver + 1, b, "d")
                if not fuera(a):
                    self.esquina(ver, "i")
                if not fuera(b):
                    self.esquina(ver, "d")
            else:
                if fi == 1:
                    self.esquina(ver, "i")
                if fd == 1:
                    self.esquina(ver, "d")
        if en_puerta:
            co = self.lab[x][y][2]
            if co == 5:
                figura(self.l, 25, 1)
            elif co == 4:
                figura(self.l, 11, 1)
        return self.l


# ---------------------------------------------------------------- el azar del juego y lo que se hace con el
class Azar:
    """azar (OUT.COM, 0x926E): la semilla mas 0x9248, girada tres veces a la derecha."""

    def __init__(self, semilla):
        self.s = semilla & 0xFFFF

    def __call__(self, desde, hasta):
        v = (self.s + 0x9248) & 0xFFFF
        for _ in range(3):
            v = v >> 1 | (v & 1) << 15
        self.s = v
        return (v & 0x3FF) % (min(hasta, 255) - desde + 1) + desde


def piso(semilla, x, y, nivel):
    """El plano fijo de un piso (hace_el_piso, DG.COM, 0x4428): depende de la semilla del personaje, del sitio de la mazmorra y del nivel."""
    az = Azar(semilla + x * 5 + y * 3 + nivel * 17)
    sa, sb = F.palabras("dg", "secretas_a", 16), F.palabras("dg", "secretas_b", 16)
    q = [[0] * 11 for _ in range(11)]
    for i in range(11):
        q[i][0] = q[0][i] = q[10][i] = q[i][10] = 1
    for i in range(2, 9, 2):
        for j in (2, 4, 6, 8):
            q[i][j] = 1
    for i in range(2, 9, 2):
        for j in range(1, 10, 2):
            v = az(1, 5) - 1
            q[i][j] = 2 if v == 4 else v
    for _ in range(nivel * 2 + 1):
        v = 8 if az(1, 255) > 160 else 1
        k = az(1, 16) - 1
        if nivel & 1:
            q[sa[k]][sb[k]] = v
        else:
            q[sb[k]][sa[k]] = v
    q[1][1] = 0
    if nivel & 1:
        q[7][3], q[3][7] = 7, 6
    else:
        q[7][3], q[3][7] = 6, 7
    if nivel == 10:
        q[7][3] = 0
    if nivel == 1:
        q[1][1], q[7][3] = 7, 0
    return q


def espacio(semilla):
    """Los 49 sectores (hace_un_sector, SPACE.COM, 0x2786): [x][y] = (cazas, sol, base, naves). Salen de la semilla: siempre los mismos."""
    az = Azar(semilla * 3 // 2)
    q = [[None] * 7 for _ in range(7)]
    for x in range(7):
        for y in range(7):
            n = az(0, 240) // 40
            n = 0 if n > 3 else n
            sol = base = (0, 0)
            if az(1, 200) < 77:
                a = az(50, 160)
                sol = (a * 2, az(50, 120))
            if az(1, 200) < 77:
                a = az(50, 160)
                base = (a * 2, az(50, 100))
                if abs(base[0] - sol[0]) < 40 or abs(base[1] - sol[1]) < 40:
                    base = (0, 0)
            naves = 0
            if base[0]:
                naves = az(0, 98) % 3
                if naves:
                    lado, cl = az(0, 199) % 4, az(0, 98) % 3
                    if naves == 2:
                        while az(0, 199) % 3 == cl:
                            pass
                        while az(0, 98) % 3 == lado:
                            pass
            q[x][y] = (n, sol, base, naves)
    q[3][3] = (0, (220, 70), (320, 100), 2)
    return q
