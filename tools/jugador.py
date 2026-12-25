#!/usr/bin/env python3
"""Quien busca la partida: mira la memoria del juego para decidir y prueba en una copia de la maquina, pero al juego solo le da teclas. Lo que sale de
aqui es la lista de teclas de tools/partidas.json.

Las reglas estan en el listado: paso_libre y golpea (OUT.COM), que_hay_en y turno_de_la_gente (TOWN.COM), no_se_puede_pasar y lanza_hechizo (DG.COM),
turno_de_cabina y atraca (SPACE.COM), turno_de_mondain (MONDAIN.COM).
"""
import os
import random
import sys
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

RUMBOS = {">": (1, 0), "<": (-1, 0), "^": (0, -1), "v": (0, 1)}
ALCANCE = (1, 1, 1, 1, 0, 1, 1, 3, 0, 0, 0, 1, 3, 1, 3, 3)
MAPA = F.mapa()
PLANOS = F.planos()
SITIOS = {n: (x, y) for n, x, y, _ in F.sitios()}


class Muerto(Exception):
    pass


class Jugador(P.Partida):
    def __init__(self, m=None, arranca=True, di=False):
        self.di, self.diario, self.azar, self.locura = di, [], random.Random(1), 0
        super().__init__(m, arranca)

    def nota(self, t):
        self.diario.append((len(self.teclas), t))
        if self.di:
            print("%6d  %s | vida %d comida %d exp %d dinero %d pasos %d" % (len(self.teclas), t, *(self.v(q) for q in ("vida", "comida", "experiencia", "dinero")), self.pasos), flush=True)

    vida = property(lambda s: s.v("vida"))
    pasos = property(lambda s: s.v("pasos") if s.donde in ("out", "town", "dg") else -1)

    def lista(self, n, k):
        return [self.v(n, i) for i in range(k)]

    # ------------------------------------------------------------ el mundo exterior
    def cosas(self):
        """[(ficha, dibujo, terreno, x, y, vida)] de lo que anda suelto."""
        n = self.v("ultima_cosa")
        b = self.m.lee(self.a("cosas"), 16 * (n + 1))
        w = lambda i: F.con_signo(b[i] | b[i + 1] << 8)                # noqa: E731
        return [(k, w(16 * k), w(16 * k + 2), w(16 * k + 4), w(16 * k + 6), w(16 * k + 8)) for k in range(1, n + 1)]

    @staticmethod
    def anda_a(x, y, d):
        """da_la_vuelta: el mundo es redondo, pero al salir por un lado se cambia de mitad (al_este, al_oeste)."""
        dx, dy = RUMBOS[d]
        y = (y + dy) % 156
        x += dx
        if x < 0 or x > 167:
            x, y = x % 168, y - 77 if y >= 77 else y + 77
        return x, y

    @staticmethod
    def pisa(t, transporte):
        """Se puede entrar en ese terreno con ese transporte (paso_libre)?"""
        if transporte < 3:
            return t not in (0, 3)
        if transporte < 5:
            return t == 0
        return t not in (2, 3) if transporte == 5 else False

    def camino(self, metas, evita=()):
        """Las flechas hasta la meta mas cercana."""
        t = self.v("transporte")
        ini = (self.v("x"), self.v("y"))
        metas = set(metas)
        ant, cola = {ini: None}, deque([ini])
        while cola:
            q = cola.popleft()
            if q in metas:
                r = []
                while ant[q]:
                    q, d = ant[q]
                    r.append(d)
                return r[::-1]
            for d in RUMBOS:
                s = self.anda_a(*q, d)
                if s in ant or s in evita or not self.pisa(MAPA[s[1]][s[0]], t):
                    continue
                ant[s] = (q, d)
                cola.append(s)
        return None

    def ataca_si_puede(self):
        """Un monstruo en linea y a tiro: se le da."""
        x, y, al = self.v("x"), self.v("y"), ALCANCE[self.v("arma")]
        t = self.v("transporte")
        orden = "a"
        if t in (4, 5):
            orden, al = "f", 3
        if not al:
            return False
        for k, d, te, mx, my, vi in self.cosas():
            if 19 <= d <= 47:
                for s, (dx, dy) in RUMBOS.items():
                    for i in range(1, al + 1):
                        if (x + dx * i, y + dy * i) == (mx, my) and all(MAPA[y + dy * j][x + dx * j] != 3 for j in range(1, i)):
                            self.da(orden, s)
                            return True
        return False

    def viaja(self, *metas, pelea=True, tope=1500):
        """Anda hasta una de esas casillas, peleando con lo que se ponga a tiro."""
        for _ in range(tope):
            if self.donde != "out":
                raise Muerto("fuera del mundo")
            if (self.v("x"), self.v("y")) in metas:
                return
            if self.vida <= 0 or self.v("vida") == 99 and self.v("comida") == 99:
                raise Muerto("en el mundo")
            if pelea and self.ataca_si_puede():
                continue
            estorbo = {(c[3], c[4]) for c in self.cosas() if c[1] >= 19}
            r = self.camino(metas, estorbo) or self.camino(metas)
            if not r:
                raise RuntimeError("no hay camino de %d,%d a %s con %d" % (self.v("x"), self.v("y"), metas, self.v("transporte")))
            self.da(r[0])
        raise RuntimeError("no llega")

    def entra(self, n):
        self.viaja(SITIOS[n])
        self.da("e")
        if self.donde == "out":
            self.para()
        assert self.donde in ("town", "dg"), self.donde

    def aborda(self, dibujo):
        """Va al transporte aparcado de ese dibujo (13 balsa, 14 fragata, 16 aeromovil, 17 lanzadera, 18 maquina del tiempo) y se sube."""
        q = [(c[3], c[4]) for c in self.cosas() if c[1] == dibujo]
        self.viaja(*q)
        self.da("b")
        return self.donde

    def baja(self):
        self.da("x")
        if self.v("transporte"):
            raise RuntimeError("no se puede bajar aqui")

    def hasta_cerca(self, n, tope=3000):
        """En el aeromovil: hasta donde se pueda bajar mas cerca del sitio, y el resto a pie."""
        meta = SITIOS[n]
        for _ in range(3):
            if (self.v("x"), self.v("y")) == meta:
                return
            r = self.camino([meta])
            if r:
                self.viaja(meta)
                return
            raise RuntimeError("no llega volando")

    # ------------------------------------------------------------ pueblos y castillos
    def paso(self, d):
        """Una flecha; con algo de locura, a veces otra cosa: asi se prueban caminos distintos."""
        if self.azar.random() < self.locura:
            d = self.azar.choice("<>^v_")
        self.da(d)

    def gente(self):
        b = self.m.lee(self.a("gente"), 120)
        w = lambda i: F.con_signo(b[i] | b[i + 1] << 8)                # noqa: E731
        return [(k, w(8 * k), w(8 * k + 2), w(8 * k + 4), w(8 * k + 6)) for k in range(15) if w(8 * k) != -1]

    def plano(self, x, y):
        return self.m.lee(self.a("planos") + self.v("plano") * 684 + x * 18 + y)

    def camino_plano(self, metas, fuera=False, quita=()):
        """Las flechas dentro del plano; fuera: hasta salir por un borde."""
        ini = (self.v("px"), self.v("py"))
        b = self.m.lee(self.a("planos") + self.v("plano") * 684, 684)
        gente = {(g[2], g[3]) for g in self.gente()} - set(quita)
        ant, cola, metas = {ini: None}, deque([ini]), set(metas)
        while cola:
            q = cola.popleft()
            if q in metas or fuera and not (0 <= q[0] < 38 and 0 <= q[1] < 18):
                r = []
                while ant[q]:
                    q, d = ant[q]
                    r.append(d)
                return r[::-1]
            if not (0 <= q[0] < 38 and 0 <= q[1] < 18):
                continue
            for d, (dx, dy) in RUMBOS.items():
                s = (q[0] + dx, q[1] + dy)
                if s in ant or s in gente:
                    continue
                if 0 <= s[0] < 38 and 0 <= s[1] < 18:
                    c = b[s[0] * 18 + s[1]]
                    if not (c == 1 or c > 50) or c == 63:
                        continue
                ant[s] = (q, d)
                cola.append(s)
        return None

    def aparta(self):
        """Los guardias tapan el paso: se aleja unos pasos hacia un sitio cualquiera, y ellos salen detras."""
        for _ in range(12):
            px, py = self.v("px"), self.v("py")
            m = (self.azar.randrange(38), self.azar.randrange(18))
            r = self.camino_plano([m])
            if r and 4 < len(r) < 30:
                break
        else:
            r = "_"
        for d in r[:self.azar.randrange(4, 14)]:
            if self.donde != "town" or self.vida <= 0:
                raise Muerto("apartandose")
            nx, ny = self.v("px") + RUMBOS.get(d, (0, 0))[0], self.v("py") + RUMBOS.get(d, (0, 0))[1]
            if any((g[2], g[3]) == (nx, ny) for g in self.gente()) or not (0 <= nx < 38 and 0 <= ny < 18):
                break
            self.da(d)

    def ve(self, *metas, tope=400):
        for _ in range(tope):
            if self.donde != "town" or self.vida <= 0:
                raise Muerto("en el plano")
            if (self.v("px"), self.v("py")) in metas:
                return
            r = self.camino_plano(metas)
            if r:
                self.paso(r[0])
            else:
                self.aparta()
        raise RuntimeError("no llega en el plano")

    def sal(self, tope=300):
        for _ in range(tope):
            if self.donde == "out":
                return
            if self.vida <= 0:
                raise Muerto("al salir")
            r = self.camino_plano((), fuera=True)
            self.paso(r[0] if r else "_")
        raise RuntimeError("no sale")

    def junto_a(self, x, y):
        return [(x + dx, y + dy) for dx, dy in RUMBOS.values()]

    def pega_a(self, dibujo, tope=300):
        """Persigue y ataca al primero de esa clase hasta que caiga."""
        al = ALCANCE[self.v("arma")]
        for _ in range(tope):
            if self.donde != "town" or self.vida <= 0:
                raise Muerto("persiguiendo")
            q = [g for g in self.gente() if g[1] == dibujo]
            if not q:
                return
            x, y = q[0][2], q[0][3]
            px, py = self.v("px"), self.v("py")
            for s, (dx, dy) in RUMBOS.items():
                if any((px + dx * i, py + dy * i) == (x, y) for i in range(1, al + 1)):
                    self.da("a", s)
                    break
            else:
                r = self.camino_plano(self.junto_a(x, y))
                self.paso(r[0] if r else "_")
        raise RuntimeError("no lo alcanza")

    def dispara_a_guardias(self):
        """Con un arma de alcance: si hay un guardia en linea y nada delante, se le tira."""
        al = ALCANCE[self.v("arma")]
        px, py = self.v("px"), self.v("py")
        gente = {(g[2], g[3]): g[1] for g in self.gente()}
        for s, (dx, dy) in RUMBOS.items():
            for i in range(1, al + 1):
                x, y = px + dx * i, py + dy * i
                if (x, y) in gente:
                    if gente[x, y] == 17:
                        self.da("a", s)
                        return True
                    break
                if not (0 <= x < 38 and 0 <= y < 18) or self.plano(x, y) != 1 and self.plano(x, y) < 51:
                    break
        return False

    def roba(self, sitio, lista, cual, maximo=300):
        """En el almacen de un castillo: espera los turnos justos para que el azar de el objeto que se quiere y nadie lo vea."""
        self.ve(sitio)
        ini, n = self.guarda(True), 16 if lista == "armas" else 6
        antes = self.lista(lista, n)[cual]
        for k in range(maximo):
            self.repon(ini)
            self.linea("_" * k + "s")
            if self.donde == "town" and not self.v("alarma") and self.lista(lista, n)[cual] > antes:
                self.nota("roba %s %d, tras %d turnos" % (lista, cual, k))
                return
        raise RuntimeError("no se deja robar")

    def princesa(self):
        q = [g for g in self.gente() if g[1] == 22]
        return (q[0][2], q[0][3]) if q else None

    def rescata(self):
        """Mata al bufon, coge la llave, abre la celda y se va con la princesa, a tiros con los guardias."""
        cerradura, ex = (31, 5), self.v("dinero")
        self.pega_a(19)
        if not self.v("lleva_llave"):
            raise Muerto("sin llave")
        for _ in range(500):
            if self.donde != "town" or self.vida <= 0:
                break
            me = (self.v("px"), self.v("py"))
            if not self.v("puerta_abierta"):
                if me == cerradura:
                    self.da("u")
                    continue
                r = self.camino_plano([cerradura])
                cerca = [g for g in self.gente() if g[1] == 17 and abs(g[2] - me[0]) + abs(g[3] - me[1]) < 4]
                if (not r or cerca) and self.dispara_a_guardias():
                    continue
                self.paso(r[0] if r else "_")
                continue
            q = self.princesa()
            if not q:
                raise Muerto("sin princesa")
            d = (q[0] - me[0], q[1] - me[1])
            r = self.camino_plano((), fuera=True, quita=(q,))
            junto = d in ((-1, 1), (-1, 0), (-1, -1), (0, 1), (0, -1), (1, 1), (1, 0))
            if (not r or max(map(abs, d)) > 2) and self.dispara_a_guardias():
                continue
            if not r or max(map(abs, d)) > 2 or len(r) == 1 and not junto:
                self.paso("_")
            else:
                self.paso(r[0])
        return self.donde == "out" and self.v("dinero") >= ex + 400


    # ------------------------------------------------------------ hablar y comprar
    def sitios_de(self, codigo):
        return [(x, y) for x in range(38) for y in range(18) if self.plano(x, y) == codigo]

    def rey_(self):
        """Habla con el rey: cobra la mision cumplida, o pide una."""
        self.ve(*self.sitios_de(62))
        k = self.v("rey")
        antes = self.v("misiones", k)
        self.da("t")
        if self.v("misiones", k) == antes and antes != 1:              # pregunta si es A (curarse) o B (la mision)
            self.da("b")
        for _ in range(4):
            if self.v("misiones", k) != antes:
                self.da("_")
        self.da("_")
        self.nota("el rey %d: mision %d -> %d, gemas %s" % (k, antes, self.v("misiones", k), self.lista("gemas", 4)))

    def cura(self, peniques):
        """El rey da vida y media por cada penique."""
        self.ve(*self.sitios_de(62))
        v = self.vida
        self.linea("ta%04d" % peniques)
        self.nota("paga %d peniques al rey: vida %d -> %d" % (peniques, v, self.vida))

    def compra_comida(self, paquetes):
        self.ve(*(self.sitios_de(56) + self.sitios_de(57)))
        c = self.v("comida")
        self.linea("tb%d~_" % paquetes)
        if self.v("comida") <= c:
            raise RuntimeError("no compra comida")
        self.nota("compra %d paquetes de comida" % paquetes)

    def compra(self, codigo, *letras):
        """En la tienda del plano que tenga ese codigo: 60 hechizos, 62 transportes, 56 y 57 comida."""
        self.ve(*[q for c in (codigo if isinstance(codigo, tuple) else (codigo,)) for q in self.sitios_de(c)])
        for q in letras:
            d = self.v("dinero")
            self.linea("tb" + q)
            self.da("_")
            if self.v("dinero") == d:
                raise RuntimeError("no compra " + q)
        self.nota("compra " + " ".join(letras))

    # ------------------------------------------------------------ mazmorras
    def casilla_dg(self, x, y):
        a = self.a("laberinto") + x * 88 + y * 8
        return tuple(F.con_signo(self.m.w(a + 2 * i)) for i in range(4))

    def camino_dg(self, metas, sin_monstruos=False):
        ini = (self.v("px"), self.v("py"))
        ant, cola = {ini: None}, deque([ini])
        while cola:
            q = cola.popleft()
            if q in metas:
                r = []
                while ant[q]:
                    r.append(q)
                    q = ant[q]
                return r[::-1]
            for dx, dy in RUMBOS.values():
                s = (q[0] + dx, q[1] + dy)
                if s in ant or not (0 <= s[0] < 11 and 0 <= s[1] < 11):
                    continue
                c = self.casilla_dg(*s)
                if c[0] in (1, 8) or self.casilla_dg(*q)[0] in (2, 3) and c[0] in (2, 3) or not sin_monstruos and c[1] != -1 and s not in metas:
                    continue
                ant[s] = q
                cola.append(s)
        return None

    def mira_a(self, dx, dy):
        """Gira hasta mirar hacia ahi. rumbo: 3 norte, 4 sur, 2 este, 1 oeste."""
        quiero = {(0, -1): 3, (0, 1): 4, (1, 0): 2, (-1, 0): 1}[dx, dy]
        izquierda = {3: 1, 4: 2, 2: 3, 1: 4}
        for _ in range(4):
            r = self.v("rumbo")
            if r == quiero:
                return
            self.da("<" if izquierda[r] == quiero else ">" if izquierda[quiero] == r else "v")

    def prepara(self, que, n):
        """Arma, armadura o hechizo en la mano."""
        self.linea("r" + que + chr(97 + n))

    def delante(self):
        dx, dy = {3: (0, -1), 4: (0, 1), 2: (1, 0), 1: (-1, 0)}[self.v("rumbo")]
        return self.v("px") + dx, self.v("py") + dy

    def limpia_delante(self):
        """Si hay un monstruo delante, se le ataca; si es una pared con puerta secreta, se busca."""
        x, y = self.delante()
        if 0 <= x < 11 and 0 <= y < 11 and self.casilla_dg(x, y)[0] == 2:
            self.da("i")
            return True
        if 0 <= x < 11 and 0 <= y < 11 and self.casilla_dg(x, y)[1] != -1:
            self.da("a")
            return True
        return False

    def ve_dg(self, metas, tope=400):
        for _ in range(tope):
            if self.donde != "dg" or self.vida <= 0:
                raise Muerto("en la mazmorra")
            me = (self.v("px"), self.v("py"))
            if me in metas:
                return
            r = self.camino_dg(metas) or self.camino_dg(metas, True)
            if not r:
                raise RuntimeError("sin camino en el piso %d" % self.v("nivel_mazmorra"))
            self.mira_a(r[0][0] - me[0], r[0][1] - me[1])
            if not self.limpia_delante():
                self.da("^")

    def escalera(self, cual):
        """cual: 6 baja, 7 sube. Por la escalera del piso, o con el hechizo si lo hay y se esta donde vale."""
        n = self.v("nivel_mazmorra")
        h = 5 if cual == 6 else 6
        me = (self.v("px"), self.v("py"))
        if self.v("hechizos", h) > 0 and (me[0] & 1 or me[1] & 1) and self.casilla_dg(*me)[0] not in (8, cual) and not (cual == 6 and n == 10):
            if self.v("hechizo") != h:
                self.prepara("s", h)
            self.da("c")
        elif self.casilla_dg(*me)[0] != cual:
            e = [(x, y) for x in range(11) for y in range(11) if self.casilla_dg(x, y)[0] == cual]
            self.ve_dg(e)
        if self.v("rumbo") in (1, 2):
            self.da(">")
        self.da("k")
        if self.donde == "dg" and self.v("nivel_mazmorra") == n:
            raise RuntimeError("la escalera no va: piso %d, %s, rumbo %d, %s" % (n, me, self.v("rumbo"), self.casilla_dg(self.v("px"), self.v("py"))))

    def caza(self, cual, pisos):
        """Baja hasta esos pisos y busca al monstruo cual (numero de la tabla); lo mata con Kill."""
        for _ in range(60):
            n = self.v("nivel_mazmorra")
            if n < pisos[0]:
                self.escalera(6)
                continue
            q = [(x, y) for x in range(11) for y in range(11) if self.casilla_dg(x, y)[1] == cual]
            if not q:                                                  # no ha nacido en este piso: al otro, y vuelta
                self.escalera(6 if n == pisos[0] else 7)
                continue
            if self.v("hechizo") != 10:
                self.prepara("s", 10)
            mision = [i for i in range(9) if self.v("misiones", i) == -1]
            for _ in range(150):
                if self.vida <= 0:
                    raise Muerto("cazando")
                x, y = self.delante()
                if 0 <= x < 11 and 0 <= y < 11 and self.casilla_dg(x, y)[1] == cual:
                    self.da("c")
                    self.nota("mata al %d en el piso %d; misiones %s" % (cual, self.v("nivel_mazmorra"), self.lista("misiones", 9)))
                    return mision
                q = [(x, y) for x in range(11) for y in range(11) if self.casilla_dg(x, y)[1] == cual]
                if not q:
                    break
                me = (self.v("px"), self.v("py"))
                r = self.camino_dg(q) or self.camino_dg(q, True)
                if not r:
                    self.da("_")
                    continue
                self.mira_a(r[0][0] - me[0], r[0][1] - me[1])
                x, y = self.delante()
                if self.casilla_dg(x, y)[1] == cual:
                    continue
                if not self.limpia_delante():
                    self.da("^")
        raise RuntimeError("no aparece")

    def sube(self):
        while self.donde == "dg":
            self.escalera(7)


def prueba(g, que, veces=30, locura=0.0):
    """Hace que(g); si acaba mal, vuelve al principio y prueba otra vez con otro azar (el nuestro: el del juego sale de lo que se teclea)."""
    ini = g.guarda()
    d = len(g.diario)
    for i in range(veces):
        g.azar.seed(i)
        g.locura = locura if i else 0
        try:
            r = que(g)
            if r is not False:
                g.locura = 0
                return i
        except (Muerto, RuntimeError, AssertionError) as e:
            if g.di > 1:
                print("      intento %d: %s" % (i, e), flush=True)
        g.repon(ini)
        del g.diario[d:]
    g.locura = 0
    raise RuntimeError("no sale")


def haz(g, acciones, puntos, fin, ancho=40, largo=300, firma=None, di=0, grupo=None, por_grupo=3):
    """Busqueda en haz: de cada situacion prueba todas las acciones en una copia de la maquina y se queda con las mejores. Deja g al final del camino."""
    vivos = [(0, g.guarda(True), list(g.teclas))]
    for paso in range(largo):
        nuevos, vistas = [], set()
        for _, e, ts in vivos:
            g.repon(e)
            g.teclas = list(ts)
            for a in acciones(g):
                g.repon(e)
                g.teclas = list(ts)
                try:
                    if callable(a):
                        a()
                    else:
                        g.linea(a)
                except (RuntimeError, Muerto):
                    continue
                if fin(g):
                    return paso
                p = puntos(g)
                if p is None:
                    continue
                f = firma(g) if firma else None
                if f is not None:
                    if f in vistas:
                        continue
                    vistas.add(f)
                nuevos.append((p, len(nuevos), g.guarda(True), list(g.teclas), grupo(g) if grupo else None))
        if not nuevos:
            raise RuntimeError("el haz se queda sin salidas en el paso %d" % paso)
        nuevos.sort(key=lambda q: -q[0])
        vivos, cuantos = [], {}
        for p, _, e, ts, k in nuevos:                                  # unas pocas de cada grupo, para no quedarse todas en el mismo rincon
            if grupo and cuantos.get(k, 0) >= por_grupo:
                continue
            cuantos[k] = cuantos.get(k, 0) + 1
            vivos.append((p, e, ts))
            if len(vivos) >= ancho:
                break
        if di and paso % di == 0:
            print("      haz %d: %.1f, %d" % (paso, vivos[0][0], len(nuevos)), flush=True)
    raise RuntimeError("el haz no llega")




# ---------------------------------------------------------------- el espacio
ATRAQUE_X = [F.con_signo(v) for v in F.palabras("space", "atraque_x", 12)]
ATRAQUE_Y = [F.con_signo(v) for v in F.palabras("space", "atraque_y", 12)]
RUMBO_DE_PUERTO = (1, 0, 3, 2)


class Espacio:
    """El juego en el espacio: los sectores y la nave del jugador."""

    def __init__(self, g):
        self.g = g

    def sector(self, x=None, y=None):
        x, y = (self.g.v("sector_x") if x is None else x), (self.g.v("sector_y") if y is None else y)
        b = self.g.m.lee(self.g.a("sectores") + x * 406 + y * 58, 58)
        return [F.con_signo(b[2 * i] | b[2 * i + 1] << 8) for i in range(29)]

    def nave(self):
        """x, y, clase, combustible, escudo, rumbo"""
        i = 5 + 6 * self.g.v("mi_nave")
        return self.sector()[i:i + 6]

    def cazas(self):
        return {(x, y): self.sector(x, y)[0] for x in range(7) for y in range(7)}

    # rumbo: 0 izquierda, 1 derecha, 2 arriba, 3 abajo; lo que da cada giro (gira, SPACE.COM 0x361A)
    GIRA = {"<": (3, 2, 0, 1), ">": (2, 3, 1, 0)}

    def pon_rumbo(self, r):
        for _ in range(3):
            q = self.nave()[5]
            if q == r:
                return
            self.g.da("<" if self.GIRA["<"][q] == r else ">")

    def va(self, eje, meta, fuerza=1):
        """Con la nave parada: la lleva hasta esa x (eje 0) o esa y (eje 1), y la para."""
        g = self.g
        d = meta - self.nave()[eje]
        if not d:
            return
        self.pon_rumbo((1 if d > 0 else 0) if eje == 0 else (3 if d > 0 else 2))
        fuerza = min(fuerza, abs(d))
        while fuerza > 1 and abs(d) % fuerza:
            fuerza -= 1
        for _ in range(fuerza):
            g.da("^")
        ini = g.guarda(True)
        for n in range(400):
            g.repon(ini)
            g.linea("." * n + "v" * fuerza)
            if g.donde != "space":
                raise Muerto("volando")
            if self.nave()[eje] == meta and not g.v("vel_x") and not g.v("vel_y"):
                return
            if (self.nave()[eje] - meta) * d > 0 and n > 3:
                break
        raise RuntimeError("no acierta a parar en %d" % meta)

    def atraca(self, lado):
        """En el puerto lado (0 izquierda, 1 derecha, 2 arriba, 3 abajo) de la base de este sector: se pone enfrente y entra despacio."""
        g, s = self.g, self.sector()
        cl = self.nave()[2]
        x, y = s[3] + ATRAQUE_X[lado * 3 + cl], s[4] + ATRAQUE_Y[lado * 3 + cl]
        if lado < 2:
            self.va(1, y)
            self.pon_rumbo(RUMBO_DE_PUERTO[lado])
        else:
            self.va(0, x)
            self.pon_rumbo(RUMBO_DE_PUERTO[lado])
        d = g.v("dinero")
        g.da("^")
        for _ in range(400):
            if g.v("dinero") == d - 500:
                g.nota("atraca en el lado %d: %s" % (lado, self.nave()))
                return
            g.da(".")
        raise RuntimeError("no atraca")

    def embarca(self, lado):
        """Tras atracar, la nave que esta en ese lado: la flecha de ese lado."""
        self.g.da("<>^v"[lado])
        self.g.nota("embarca en la del lado %d: %s" % (lado, self.nave()))

    # ------------------------------------------------------------ la cabina
    def frena(self):
        """Desde arriba: la nave, quieta."""
        g = self.g
        for _ in range(60):
            vx, vy = g.v("vel_x"), g.v("vel_y")
            if not vx and not vy:
                return
            self.pon_rumbo((1 if vx > 0 else 0) if vx else (3 if vy > 0 else 2))
            g.da("v")
        raise RuntimeError("no frena")

    def cabina(self, dx, dy):
        """De arriba a la cabina, moviendose hacia (dx, dy): hacia ahi se saltara."""
        g = self.g
        if (F_signo(g.v("vel_x")), F_signo(g.v("vel_y"))) != (dx, dy):
            self.frena()
            self.pon_rumbo({(-1, 0): 0, (1, 0): 1, (0, -1): 2, (0, 1): 3}[dx, dy])
            g.da("^")
        g.da("V")
        if not g.v("vista_de_frente"):
            raise RuntimeError("no pasa a la cabina")

    def salta(self):
        g = self.g
        a = (g.v("sector_x"), g.v("sector_y"))
        g.da("h")
        for _ in range(40):
            if (g.v("sector_x"), g.v("sector_y")) != a:
                break
            g.da(".")
        else:
            raise RuntimeError("no salta")
        g.nota("sector %d,%d: %d cazas; %s" % (g.v("sector_x"), g.v("sector_y"), self.sector()[0], self.nave()))

    def derriba(self, intentos=25):
        """Un caza sin recibir: de varias maneras de hacerlo, la primera en que el escudo no baja."""
        g = self.g
        ini, e = g.guarda(True), self.nave()[4]
        for i in range(intentos):
            g.repon(ini)
            g.linea("." * i)
            try:
                self.dispara()
            except (Muerto, RuntimeError):
                continue
            if g.v("naves_derribadas") == 20:                          # el letrero del as del espacio espera una tecla
                g.da("_")
            if self.nave()[4] == e:
                return
        raise RuntimeError("siempre dan a la nave")

    def dispara(self):
        """Derriba un caza: lleva la mira y tira cuando la copia de la maquina dice que se da."""
        g = self.g
        n = g.v("naves_derribadas")
        for _ in range(600):
            if g.donde != "space" or g.vida <= 0:
                raise Muerto("en la cabina")
            if g.v("naves_derribadas") > n or not self.sector()[0]:
                return
            cx, cy, t = g.v("caza_x"), g.v("caza_y"), g.v("caza_tamano")
            if not cx:
                g.da(".")
                continue
            iz, de, ar, ab = (g.v(q, t) for q in ("caza_izquierda", "caza_derecha", "caza_arriba", "caza_abajo"))
            ex, ey = cx + (iz + de) // 2 - g.v("mira_x"), cy + (ar + ab) // 2 - g.v("mira_y")
            if abs(ex) <= de - iz + 8 and abs(ey) <= ab - ar + 6:
                ini = g.guarda(True)
                g.da("f")
                if g.v("naves_derribadas") > n:
                    return
                g.repon(ini)
            mx, my = g.v("mira_dx"), g.v("mira_dy")
            if abs(ex) > 6:
                q = "." if mx and F_signo(mx) == F_signo(ex) else ">" if ex > 0 else "<"
            elif abs(ey) > 3:
                q = "." if my and F_signo(my) == F_signo(ey) else "v" if ey > 0 else "^"
            else:
                q = "."
            g.da(q)
        raise RuntimeError("no le da")


def F_signo(v):
    return (v > 0) - (v < 0)


def contra_mondain(g):
    """Rompe la gema del mal y va a por Mondain a tiros, hasta el cuento del final."""
    def sala(x, y):
        return g.m.lee(g.a("sala") + x * 9 + y)

    def camino(metas):
        ini, mo = (g.v("mx"), g.v("my")), (g.v("modx"), g.v("mody"))
        ant, cola = {ini: None}, deque([ini])
        while cola:
            q = cola.popleft()
            if q in metas:
                r = []
                while ant[q]:
                    q, d = ant[q]
                    r.append(d)
                return r[::-1]
            for d, (dx, dy) in RUMBOS.items():
                s = (q[0] + dx, q[1] + dy)
                if s in ant or not (0 <= s[0] < 19 and 0 <= s[1] < 9) or s == mo or sala(*s):
                    continue
                ant[s] = (q, d)
                cola.append(s)
        return None
    gema = [(x, y) for x in range(19) for y in range(9) if sala(x, y) == 6][0]
    al = ALCANCE[g.v("arma")]
    for _ in range(2000):
        if g.donde != "mondain":
            raise Muerto("contra Mondain")
        if g.v("ganado"):
            g.nota("Mondain, vencido")
            return
        if g.vida <= 0:
            raise Muerto("contra Mondain")
        me, mo = (g.v("mx"), g.v("my")), (g.v("modx"), g.v("mody"))
        if not g.v("gema_rota"):
            if max(abs(me[0] - gema[0]), abs(me[1] - gema[1])) <= 1:
                g.da("g")
                g.nota("rompe la gema")
                continue
            r = camino([(gema[0] + dx, gema[1] + dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1)])
            g.da(r[0] if r else "_")
            continue
        tiros = {}
        for d, (dx, dy) in RUMBOS.items():
            for i in range(1, al + 1):
                q = (mo[0] - dx * i, mo[1] - dy * i)
                if not (0 <= q[0] < 19 and 0 <= q[1] < 9) or sala(*q) and q != me:
                    break
                tiros[q] = d
        if me in tiros:
            g.da("a", tiros[me])
        else:
            r = camino(tiros)
            g.da(r[0] if r else "_")
    raise RuntimeError("no acaba")
