#!/usr/bin/env python3
"""Lee el codigo compilado con MSX-C 1.1: ejecuta en simbolico cada bloque basico y escribe la sentencia de C que hace.

El compilador pasa los tres primeros parametros en HL, DE y BC (o en A, E y C si son de un byte) y los demas en la pila, que limpia quien
llama; devuelve en HL (o en A). Las variables locales son celdas fijas, entre las rutinas. Las rutinas de su biblioteca que hacen de operador
(multiplicar, dividir, comparar con signo, sacar de la pila) se sustituyen por la operacion.

    lector_c.py <programa> [desde] [hasta]     las sentencias, por rutina
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import letras  # noqa: E402
import programas as P  # noqa: E402

PARES = {"hl": "hl", "de": "de", "bc": "bc"}
COND = {"nz": "z", "z": "nz", "nc": "c", "c": "nc", "po": "pe", "pe": "po", "p": "m", "m": "p"}
# operadores de la biblioteca, por su nombre en el listado: (lo que devuelve HL, registros que estropea)
OPERADORES = {"compara_con_signo", "compara_bc_con_signo", "multiplica", "divide", "divide_sin_signo", "a_la_derecha_sin_signo", "a_la_derecha", "a_la_izquierda",
              "saca_de_pila", "pila_4", "pila_6", "pila_8", "pila_10", "mete_en_pila_4", "mete_en_pila_6", "iguales_bc", "iguales_de", "desplaza_derecha"}


def k(n):
    return ("k", n & 0xFFFF)


def mas(a, b):
    if a[0] == "k" and b[0] == "k":
        return k(a[1] + b[1])
    if a[0] == "k":
        a, b = b, a
    if b == ("k", 0):
        return a
    if b[0] == "k" and a[0] == "+" and a[2][0] == "k":
        return mas(a[1], k(a[2][1] + b[1]))
    if b[0] == "k" and a[0] == "sp":
        return ("sp", a[1] + (b[1] if b[1] < 0x8000 else b[1] - 0x10000))
    if b[0] == "k" and a[0] == "-" and a[2][0] == "k":
        return mas(a[1], k(b[1] - a[2][1]))
    if a[0] == "+" and a[2][0] == "k":
        return ("+", ("+", a[1], b), a[2])
    if b[0] == "+" and b[2][0] == "k":
        return ("+", ("+", a, b[1]), b[2])
    ca, ba = coef(a)
    cb, bb = coef(b)
    if ba == bb:
        return ("*", ba, k(ca + cb))
    return ("+", a, b)


def coef(a):
    return (a[2][1], a[1]) if a[0] == "*" and a[2][0] == "k" else (1, a)


def menos(a, b):
    if b[0] == "k":
        return mas(a, k(-b[1]))
    if a == b:
        return k(0)
    return ("-", a, b)


def lo(e):
    if e[0] == "k":
        return ("k", e[1] & 255)
    if e[0] == "z":
        return e[1]
    if e[0] == "m2":
        return ("m1", e[1])
    if e[0] == "par":
        return e[2]
    return ("lo", e)


def hi(e):
    if e[0] == "k":
        return ("k", e[1] >> 8)
    if e[0] == "z":
        return ("k", 0)
    if e[0] == "m2":
        return ("m1", mas(e[1], k(1)))
    if e[0] == "par":
        return e[1]
    return ("hi", e)


def junta(h, l):
    if h[0] == "hi" and l[0] == "lo" and h[1] == l[1]:
        return h[1]
    if h[0] == "k" and l[0] == "k":
        return k(h[1] << 8 | l[1])
    if h[0] == "m1" and l[0] == "m1" and h[1] == mas(l[1], k(1)):
        return ("m2", l[1])
    if h == ("k", 0):
        return ("z", l)
    if h[0] == "hop" and l == bytes_op(h[1], lo(h[2]), lo(h[3])):
        return mas(h[2], h[3]) if h[1] == "+" else menos(h[2], h[3])
    if h[0] == l[0] and h[0] in ("&b", "|b", "^b") and junta(h[1], l[1])[0] != "par" and junta(h[2], l[2])[0] != "par":
        return (h[0][0], junta(h[1], l[1]), junta(h[2], l[2]))
    return ("par", h, l)


def bytes_op(o, a, b):
    """a op b, de 8 bits; si son las mitades bajas de dos valores de 16, se recuerda para juntarlas con las altas."""
    if a[0] == "k" and b[0] == "k":
        v = {"+": a[1] + b[1], "-": a[1] - b[1], "&": a[1] & b[1], "|": a[1] | b[1], "^": a[1] ^ b[1]}[o]
        return ("k", v & 255)
    if o in "+-|^" and b == ("k", 0):
        return a
    return (o + "b", a, b)


# lo que el analisis no ve, porque la rutina guarda el registro al entrar y lo saca despues por otro
FIRMAS = {"pinta_casilla": set("hldebc"), "letrero_texto": set("hlebc"), "azar": set("hlde"), "vacia_teclado": set(), "musica": {"a"}, "ruido": {"l"}, "espera_vdp": set(), "vdp_libre": set(), "sube_mensajes": set(), "mueve_el_agua": set(),
          "copia_a_vram": set("hldebc"), "copia_de_vram": set("hldebc"), "vdp_estado": {"a"}, "orden_vdp": set("hl"), "altavoz": {"a"}}


ORDINAL = ("Primer parametro", "Segundo parametro", "Tercer parametro", "Cuarto parametro", "Quinto parametro", "Sexto parametro", "Septimo parametro")
PARAMETROS = {
    "situa": ("Columna", "Renglon"), "pon_texto": ("Texto", "Color"), "pon_texto_vuelto": ("Texto", "Color"), "pon_letra": ("Letra", "Color"),
    "pon_numero": ("Numero", "Cifras", "Relleno", "Color"), "letrero_texto": ("Columna", "Renglon", "Texto"), "dice": ("Mensaje",), "suena": ("Ruido",),
    "azar": ("Desde", "Hasta"), "linea": ("De x", "De y", "A x", "A y", "Color"), "rellena": ("De x", "De y", "A x", "A y", "Color"),
    "linea_desde_la_ultima": ("A x", "A y", "Color"), "espera": ("Cuanto",), "espera_tecla": ("Color del cursor",), "lee_tecla": ("Color del cursor",),
    "copia_memoria": ("De donde", "A donde", "Cuantos bytes"), "rellena_memoria": ("Desde", "Cuantos bytes", "Con que"), "musica": ("Melodia",),
    "pinta_casilla": ("Dibujo", "Columna", "Fila"), "fopen": ("Fichero", "Modo"), "fread": ("A donde", "De cuantos bytes", "Cuantos", "Fichero abierto"),
    "fwrite": ("De donde", "De cuantos bytes", "Cuantos", "Fichero abierto"), "fclose": ("Fichero abierto",), "alloc": ("Cuantos bytes",), "ruido": ("Cual",),
    "lee_fichero": ("Fichero", "A donde", "Cuantos bytes"), "carga_dibujos": ("Fichero", "A que direccion de la VRAM"), "casilla": ("x", "y", "Desde que ficha"),
    "adorno_izquierdo": ("Columna", "Renglon"), "adorno_derecho": ("Columna", "Renglon"), "apunta_trozo": ("Que", "Cuantos bytes"), "recupera_trozo": ("A donde", "Cuantos bytes"),
    "busca_cosa": ("x", "y", "Desde que ficha"), "anade_cosa": ("Dibujo", "Terreno", "x", "y", "Vida"), "bdos": ("Funcion de MSX-DOS",), "tolower": ("Letra",), "toupper": ("Letra",),
    "punto": ("x", "y", "Color"), "punto_en_pantalla": ("x", "y", "Color"), "lista_de_cosas": ("Cantidades", "Nombres", "Desde", "Hasta", "La que se lleva"),
    "copia_a_vram": ("De donde", "Cuantos bytes"), "copia_de_vram": ("A donde", "Cuantos bytes"), "strcpy": ("A donde", "De donde"), "largo_del_texto": ("Texto",),
    "siembra": ("Semilla",), "terreno": ("x", "y"), "continente": ("x", "y"), "gasta_combustible": ("Cuanto",), "gasta_escudo": ("Cuanto",), "free": ("Que",),
    "elige_de_la_lista": ("Cantidades", "Nombres", "Desde", "Hasta", "La de ahora"), "rectangulo": ("De x", "De y", "A x", "A y", "Color", "Modo"),
}
CON_PUNTERO = {"copia_memoria", "fread", "fwrite", "apunta_trozo", "recupera_trozo", "pon_texto", "pon_texto_vuelto", "largo_del_texto", "lee_fichero", "execl", "strcpy", "memmove"}


class Lee:
    def __init__(self, n, nombres=None, globales=None, tipos=None):
        self.p = P.carga(n)
        self.nom = nombres or {}                                       # direccion -> nombre de rutina
        self.glo = globales or {}                                      # direccion -> nombre de variable o tabla
        self.ini = self.p.rutinas()
        self.tram = dict(self.p.tramos())
        self.ent = set(self.p.t["entries"])
        self.ceros = re.match(rb"\0*", self.p.b[0x4A:]).end() + 0x4A   # hasta aqui, variables a cero: un numero asi solo es una direccion si se usa como tal
        self.usadas = {int(g[1], 16) for _, t in self.p.ins.values() for g in [re.search(r"\(0?([0-9a-f]{4})h\)", t)] if g}
        self.puntero = False                                          # un numero pequeno solo se nombra si va a una rutina que espera una direccion
        self.sent = {}                                                 # direccion -> sentencia
        self.pars, self.dev = {}, {}
        ruta = P.ruta("work", "firmas_%s.json" % n)
        self.ruta = ruta
        if tipos is None:
            self.firmas()

    # ------------------------------------------------------------------ que registros usa cada rutina
    def usa_define(self, a):
        """(lee, escribe) de 8 bits de una instruccion que no es una llamada."""
        s = self.p.ins[a][1]
        op, _, r = s.partition(" ")
        x = r.split(",")
        u, d = set(), set()

        def reg(t):
            t = t.strip()
            g = re.match(r"^\((hl|de|bc|sp|ix|iy)", t)
            if g:
                return set(g[1]) if g[1] in ("hl", "de", "bc") else set()
            if t in ("hl", "de", "bc", "af"):
                return set(t) - {"f"}
            return {t} if len(t) == 1 and t in "abcdehl" else set()
        if op == "ld":
            u |= reg(x[1]) | (reg(x[0]) if x[0].startswith("(") else set())
            if not x[0].startswith("("):
                d |= reg(x[0])
        elif op in ("inc", "dec", "rl", "rr", "rlc", "rrc", "sla", "sra", "srl"):
            u |= reg(x[0])
            if not x[0].startswith("("):
                d |= reg(x[0])
        elif op in ("add", "adc", "sbc") and len(x) == 2:
            if op == "sbc" and x[0] == x[1]:
                d |= reg(x[0])
            else:
                u |= reg(x[0]) | reg(x[1])
                d |= reg(x[0])
        elif op in ("sub", "and", "or", "xor", "cp"):
            u |= reg(x[0]) | {"a"}
            if op in ("xor", "sub") and x[0] == "a":
                u = set()
            if op != "cp" and not (op in ("or", "and") and x[0] == "a"):
                d |= {"a"}
        elif op == "ex":
            if s == "ex de,hl":
                u |= set("dehl")
                d |= set("dehl")
            elif "(sp)" in s:
                u |= reg(x[1])
                d |= reg(x[1])
        elif op == "push":
            if x[0] != "af" and a not in self.prologo:                 # guardar un registro no es usarlo
                u |= reg(x[0])
        elif op == "pop":
            d |= reg(x[0])
        elif op in ("cpl", "neg", "rla", "rra", "rlca", "rrca", "daa"):
            u, d = {"a"}, {"a"}
        elif op == "djnz":
            u, d = {"b"}, {"b"}
        elif op in ("ldir", "lddr", "ldi", "ldd"):
            u, d = set("hldebc"), set("hldebc")
        elif op in ("cpir", "cpi"):
            u, d = set("ahlbc"), set("hlbc")
        elif op in ("otir", "outi", "inir", "ini"):
            u, d = set("hlbc"), set("hlb")
        elif op == "exx":
            d |= set("hldebc")
        elif op == "out":
            u |= reg(x[1]) | ({"c"} if x[0] == "(c)" else set())
        elif op == "in":
            d |= reg(x[0])
            u |= {"c"} if x[1] == "(c)" else set()
        elif op in ("bit", "set", "res"):
            u |= reg(x[1])
        elif op == "jp" and "(" in r:
            u |= reg(r)
        return u, d

    @staticmethod
    def destino(s):
        g = re.match(r"^(call|jp|jr|djnz)\s+(?:(\w+),)?(0?[0-9a-f]{4}h|\$[+-]\d+)$", s)
        if not g:
            return None
        return g[1], g[2], g[3]

    def salto(self, a):
        """(tipo, condicion, destino) o None"""
        s = self.p.ins[a][1]
        g = self.destino(s)
        if not g:
            return None
        op, c, t = g
        return op, c, (a + int(t[1:]) if t[0] == "$" else int(t[:-1], 16))

    def firmas(self):
        """Los parametros (registros que lee antes de escribirlos) y lo que devuelve cada rutina, por punto fijo."""
        ins, orden = self.p.ins, sorted(self.p.ins)
        sig = {a: b for a, b in zip(orden, orden[1:])}
        for a, z in self.p.t.get("params", []):
            pass
        self.prologo = set()
        for f in self.ini:                                             # las rutinas en ensamblador guardan los registros al entrar
            x, l = f, []
            while x in ins and (ins[x][1].startswith("push ") or ins[x][1] == "di"):
                l.append((x, ins[x][1]))
                x += ins[x][0]
            if any(q in ("push af", "push ix", "push iy") for _, q in l):
                self.prologo |= {a for a, _ in l}
        usos = {a: self.usa_define(a) for a in orden}
        saltos = {a: self.salto(a) for a in orden}
        self.pars = {a: set() for a in self.ini}
        self.dev = {a: set() for a in self.ini}
        de_quien = {}
        for a in self.ini:
            x = a
            while x < self.tram[a]:
                if x in ins:
                    de_quien[x] = a
                    x += ins[x][0]
                else:
                    x += 1
        dentro = {a: [] for a in self.ini}
        for x, a in de_quien.items():
            dentro[a].append(x)
        todo = set("abcdehl")
        ops = {}
        for a, n in self.nom.items():
            if n in OPERADORES or n.startswith(("compara_", "pila_", "saca_de_pila", "mete_en_pila")):
                ops[a] = n
        fijas = {a: FIRMAS[n] for a, n in self.nom.items() if n in FIRMAS}
        self.pars.update(fijas)
        viva = {}
        for _ in range(12):
            cambio = False
            for f in self.ini:
                xs = sorted(dentro[f], reverse=True)
                if not xs:
                    continue
                for _v in range(30):
                    otra = False
                    for x in xs:
                        s = ins[x][1]
                        sal = saltos[x]
                        nx = x + ins[x][0]
                        if nx not in ins:                              # los dos bytes en linea
                            nx = nx + 2
                        sale = set()
                        if sal:
                            op, c, t = sal
                            if op == "call":
                                pu = self.pars.get(t, set())
                                n = ops.get(t, "")
                                if n.startswith("compara_"):
                                    pu, df = set("hl") | (set("bc") if "bc" in n or "iguales_bc" in n else set("de")), {"a"}
                                elif n.startswith(("pila_", "saca_de_pila")):
                                    pu, df = set(), set("hlde")
                                elif n.startswith("mete_en_pila"):
                                    pu, df = set("hl"), set("de")
                                else:
                                    df = todo
                                des = viva.get(nx, set())
                                sale = (des - df) | pu | (des if c else set())
                                if df is todo and t in self.dev:
                                    r = ({"a"} if "a" in des else set()) | (set("hl") if "h" in des or "l" in des else set())
                                    if not r <= self.dev[t]:
                                        self.dev[t] |= r
                                        cambio = True
                            else:
                                des = viva.get(t, set()) if de_quien.get(t) == f else self.pars.get(t, set()) if t in self.pars else viva.get(t, set())
                                if de_quien.get(t) != f and t in self.dev and not self.dev[f] <= self.dev[t]:
                                    self.dev[t] |= self.dev[f]
                                    cambio = True
                                cond = c or op == "djnz"
                                sale = set(des) | (viva.get(nx, set()) if cond else set())
                                if op == "djnz":
                                    sale |= {"b"}
                        elif s.startswith("ret"):
                            sale = set(self.dev[f]) | (viva.get(nx, set()) if s != "ret" else set())
                        else:
                            u, d = usos[x]
                            sale = (viva.get(nx, set()) - d) | u
                        if sale != viva.get(x):
                            viva[x] = sale
                            otra = True
                    if not otra:
                        break
                e = viva.get(f, set()) & todo
                if e != self.pars[f] and f not in fijas:
                    self.pars[f] = set(e)
                    cambio = True
            if not cambio:
                break
        self.usos = usos
        self.viva, self.de_quien, self.saltos, self.sig, self.ops = viva, de_quien, saltos, sig, ops

    # ------------------------------------------------------------------ texto
    def texto(self, a, corto=True):
        """La cadena que hay en a, si la hay."""
        p = self.p
        if not (P.ORG <= a < p.fin) or a in p.ins:
            return None
        i = a - P.ORG
        j = p.b.find(b"\0", i, i + 90)
        if j - i < 2 or any(b < 0x20 and b not in (10, 8, 13) or b == 0x7F for b in p.b[i:j]):
            return None
        if sum(1 for b in p.b[i:j] if b >= 0x20) < 2:
            return None
        return '"' + letras.lee(p.b[i:j]).replace("<0A>", "\\n") + '"'

    def dir(self, a, w=False):
        if a in self.glo:
            return self.glo[a]
        for d in range(1, 3):
            if a - d in self.glo and not w:
                return "hi(%s)" % self.glo[a - d] if d == 1 and not w else self.glo[a - d] + "+%d" % d
        return "v%04X" % a

    def s(self, e, pr=0):
        """Expresion a texto."""
        t = e[0]
        if t == "k":
            n = e[1]
            if n in self.nom and pr != 99:
                return "&" + self.nom[n]
            if n in self.glo and n >= P.ORG and (n >= 0x500 or self.puntero):
                return self.glo[n]
            if n >= 0x140:
                x = self.texto(n)
                if x:
                    return x
                if P.ORG + 0x4A <= n < self.p.fin and n not in self.p.ins and n > 0x600 and (n - P.ORG > self.ceros or n in self.usadas):
                    return "v%04X" % n
            return str(n) if n < 0x8000 else ("-%d" % (0x10000 - n) if n > 0xFC00 else "0x%04X" % n)
        if t == "v":
            return e[1]
        if t == "sp":
            return "&s%d" % e[1]
        if t == "m2" or t == "m1":
            a = e[1]
            if a[0] == "k":
                return self.dir(a[1], t == "m2") if a[1] < 0xF000 or a[1] in self.glo else "[%04X]" % a[1]
            if a[0] == "sp":
                return "s%d" % a[1]
            if a[0] == "+" and a[2][0] == "k" and a[2][1] >= 0x140 and a[2][1] < 0xFC00:
                i = a[1]
                b = self.dir(a[2][1]) if a[2][1] < self.p.fin + 0x4000 else "[%04X]" % a[2][1]
                if t == "m2" and i[0] == "*" and i[2][0] == "k" and i[2][1] % 2 == 0:
                    i = i[1] if i[2][1] == 2 else ("*", i[1], k(i[2][1] // 2))
                    return "%s[%s]" % (b, self.s(i))
                return "%s%s[%s]" % (b, "b" if t == "m2" else "", self.s(i))
            return ("*(int*)" if t == "m2" else "*") + self.s(a, 9)
        if t == "z":
            return self.s(e[1], pr)
        if t == "lo":
            return "(char)" + self.s(e[1], 9)
        if t == "hi":
            return "hi(" + self.s(e[1]) + ")"
        if t == "par":
            return "(%s:%s)" % (self.s(e[1]), self.s(e[2]))
        if t in ("lop", "hop"):
            return "%s(%s%s%s)" % (t[:2], self.s(e[2], 4), e[1], self.s(e[3], 5))
        if t == "call":
            return e[1]
        if t == "-" and e[2][0] != "k" or t in ("<<b", "&", "|", "^", "/", "%", ">>", "<<", "+", "*"):
            a, b = e[1], e[2]
            pri = {"|": 1, "^": 1, "&": 2, "<<b": 3, "+": 4, "-": 4, ">>": 3, "<<": 3, "*": 6, "/": 6, "%": 6}[t]
            op = t.rstrip("b")
            if t == "+" and b[0] == "k" and b[1] > 0xF000:
                op, b = "-", k(-b[1])
            if t == "+" and b[0] == "k" and b[1] >= 0x140 and b[1] < 0xF000:
                r = self.s(b, 5) + "+" + self.s(a, 4)
            else:
                r = self.s(a, pri) + op + self.s(b, pri + 1)
            return "(" + r + ")" if pr > pri else r
        if t[-1] == "b" and len(t) == 2:
            a, b = e[1], e[2]
            op = t[0]
            if op == "+" and b[0] == "k" and b[1] > 0x80:
                op, b = "-", ("k", 256 - b[1])
            r = self.s(a, 5) + op + self.s(b, 5)
            return "(" + r + ")" if pr > 3 else r
        if t == "u":
            return "%s(%s)" % (e[1], self.s(e[2]))
        return "?" + str(e)

    def func(self, a):
        return self.nom.get(a, "f%04X" % a)

    # ------------------------------------------------------------------ la ejecucion simbolica
    def bloques(self, f):
        """Principios de bloque de la rutina: destinos de salto, menos el de la comparacion de igualdad de 16 bits (jr nz,$+4)."""
        ins, z = self.p.ins, self.tram[f]
        lid, x = {f}, f
        saltados = set()
        while x < z:
            if x not in ins:
                x += 2
                continue
            n, s = ins[x]
            sal = self.saltos[x]
            if s.startswith("jr nz,$+4") or s.startswith("jr nz,$+5"):
                t = sal[2]
                y = x + n
                resto = []
                while y < t and y in ins:
                    resto.append(ins[y][1])
                    y += ins[y][0]
                if len(resto) in (1, 2) and resto[-1].startswith("cp "):
                    saltados.add(x)
                    x += n
                    continue
            if sal and sal[0] != "call" and f <= sal[2] < z:
                lid.add(sal[2])
            if (sal and sal[0] != "call") or s.startswith("ret"):
                lid.add(x + n)
            x += n
        return sorted(a for a in lid if a < z), saltados

    def rutina(self, f):
        """Escribe self.sent para la rutina f."""
        ins, z = self.p.ins, self.tram[f]
        lid, saltados = self.bloques(f)
        lset = set(lid)
        prof = {f: 0}
        self.nr = 0
        pend = {}
        self.args = getattr(self, "args", {})                          # direccion -> para que es lo que carga
        out = []                                                       # (direccion, texto con marcas de llamada)
        usados = set()
        for bi, b in enumerate(lid):
            if b not in ins:
                continue
            fin = lid[bi + 1] if bi + 1 < len(lid) else z
            r = {}
            for pa in ("hl", "de", "bc"):
                r[pa[0]], r[pa[1]] = ("hi", ("v", pa.upper())), ("lo", ("v", pa.upper()))
            r["a"] = ("v", "A")
            if b == f:
                ps = self.pars[f]
                if "a" in ps and not ("h" in ps and "l" in ps):
                    pass
                for i, pa in enumerate(("hl", "de", "bc")):
                    if pa[0] not in ps and pa[1] in ps:
                        r[pa[1]] = ("v", pa[1].upper())
            pila = [("v", "s%d" % i) for i in range(prof.get(b, 0))]
            nivel0 = len(pila)
            fl = ("?",)
            x = b
            ult = None
            quien = {}                                                 # registro -> la instruccion que lo ha cargado
            empuja = []                                                # las que han metido cada cosa en la pila

            def par(q):
                return junta(r[q[0]], r[q[1]])

            def pon(q, e):
                r[q[0]], r[q[1]] = hi(e), lo(e)

            def val8(t):
                t = t.strip()
                if len(t) == 1 and t in "abcdehl":
                    return r[t]
                if t in ("(hl)", "(de)", "(bc)"):
                    return mem(par(t[1:3]), 1)
                g = re.match(r"^0?([0-9a-f]{2})h$", t)
                if g:
                    return ("k", int(g[1], 16))
                g = re.match(r"^\(0?([0-9a-f]{4})h\)$", t)
                if g:
                    return mem(k(int(g[1], 16)), 1)
                return ("v", t)

            def mem(a, n):
                if a[0] == "sp":
                    i = -a[1]
                    if n == 2 and a[1] % 2 == 0:
                        j = len(pila) - 1 - (a[1] - base_sp[0]) // 2
                        if 0 <= j < len(pila) and False:
                            return pila[j]
                return ("m1" if n == 1 else "m2", a)
            base_sp = [0]

            def sp0():
                return ("sp", -2 * len(pila) - marco[0])
            marco = [0]

            def dice(a, t):
                out.append((a, t))

            def guarda(a, d, v, n):
                """*d = v; une las dos mitades de una palabra."""
                if n == 1 and out and isinstance(out[-1][1], tuple) and out[-1][1][0] == "st1" and d == mas(out[-1][1][1], k(1)):
                    l = out[-1][1][2]
                    w = junta(v, l)
                    if w[0] != "par":
                        out[-1] = (a, ("st2", out[-1][1][1], w))
                        return
                if n == 1 and out and isinstance(out[-1][1], tuple) and out[-1][1][0] == "st1" and out[-1][1][1] == mas(d, k(1)):
                    h = out[-1][1][2]
                    w = junta(h, v)
                    if w[0] != "par":
                        out[-1] = (a, ("st2", d, w))
                        return
                dice(a, ("st%d" % n, d, v))
            while x < fin:
                if x not in ins:
                    x += 2
                    continue
                n, s = ins[x]
                op, _, rr = s.partition(" ")
                y = [t.strip() for t in rr.split(",")]
                sal = self.saltos[x]
                sale_bloque = False
                if s == "ex de,hl":
                    for u_, v_ in (("h", "d"), ("l", "e")):
                        quien[u_], quien[v_] = quien.get(v_), quien.get(u_)
                elif not sal:
                    for q in self.usos[x][1]:
                        quien[q] = x
                    if op == "push":
                        empuja.append(x)
                    elif op == "pop" and empuja:
                        empuja.pop()
                if op == "ld":
                    dd, ss = y
                    if dd in PARES:
                        g = re.match(r"^0?([0-9a-f]{4})h$", ss)
                        g2 = re.match(r"^\(0?([0-9a-f]{4})h\)$", ss)
                        pon(dd, k(int(g[1], 16)) if g else ("m2", k(int(g2[1], 16))) if g2 else ("v", ss))
                    elif dd == "sp":
                        if ss == "hl":
                            e = par("hl")
                            if e[0] == "sp":
                                marco[0] = -e[1] - 2 * len(pila)
                    elif len(dd) == 1:
                        r[dd] = val8(ss)
                    elif dd.startswith("("):
                        g = re.match(r"^\(0?([0-9a-f]{4})h\)$", dd)
                        if g and ss in PARES:
                            v = par(ss)
                            d = k(int(g[1], 16))
                            if v != ("m2", d):
                                dice(x, ("st2", d, v))
                                pend[d] = v
                        elif g:
                            dice(x, ("st1", k(int(g[1], 16)), r["a"]))
                        elif dd in ("(hl)", "(de)", "(bc)"):
                            guarda(x, par(dd[1:3]), val8(ss), 1)
                        else:
                            dice(x, "%s = %s" % (dd, self.s(val8(ss))))
                elif op in ("inc", "dec"):
                    q = y[0]
                    d = 1 if op == "inc" else -1
                    if q in PARES:
                        pon(q, mas(par(q), k(d)))
                    elif q == "sp" or q in ("ix", "iy"):
                        pass
                    else:
                        v = val8(q)
                        if fl[0] in ("and0", "or0") and op == "inc" and q == "a" and fl[0] == "and0":
                            fl = ("cmp16", fl[1], k(0xFFFF))
                            r["a"] = bytes_op("+", v, ("k", 1))
                        else:
                            w = bytes_op("+" if d > 0 else "-", v, ("k", 1))
                            if v[0] == "-b" and v[2] == ("k", 1) and d > 0:
                                w = v[1]
                            if v[0] == "+b" and v[2] == ("k", 1) and d < 0:
                                w = v[1]
                            if len(q) == 1:
                                r[q] = w
                                fl = ("tst8", w) if w[0] not in ("+b", "-b") else ("cmp8", v, ("k", 1 if d < 0 else 255))
                                if q == "a" and d < 0:
                                    fl = ("cmp8", v, ("k", 1))
                            else:
                                dice(x, ("st1", par(q[1:3]) if q in ("(hl)", "(de)") else ("v", q), w))
                                fl = ("tst8", w)
                elif op == "add" and y[0] in PARES or op == "add" and y[0] == "hl":
                    if y[1] == "sp":
                        e = par("hl")
                        r_ = mas(sp0(), e) if e[0] == "k" else ("v", "SP+" + self.s(e))
                        pon("hl", r_)
                    else:
                        pon("hl", mas(par("hl"), par(y[1])))
                elif op in ("add", "sub", "and", "or", "xor", "adc", "sbc", "cp") and not (op in ("adc", "sbc", "add") and y[0] in ("hl", "ix", "iy")):
                    q = y[-1]
                    a, v = r["a"], val8(q)
                    sim = {"add": "+", "sub": "-", "and": "&", "or": "|", "xor": "^"}.get(op)
                    if q == "a" and op in ("or", "and"):
                        fl = ("tst8", a)
                    elif q == "a" and op in ("xor", "sub"):
                        r["a"], fl = ("k", 0), ("cero",)
                    elif q == "a" and op == "add":
                        r["a"] = ("<<b", a, ("k", 1))
                        fl = ("tst8", r["a"])
                    elif op == "cp":
                        fl = ("cmp8", a, v)
                        if x + n in saltados:                          # la igualdad de 16 bits
                            t = self.saltos[x + n][2]
                            w = x + n + ins[x + n][0]
                            a2 = a
                            while w < t:
                                s2 = ins[w][1]
                                if s2.startswith("ld a,"):
                                    a2 = val8(s2[5:])
                                    if s2[5:] == "(hl)":
                                        pass
                                elif s2.startswith("cp "):
                                    v2 = val8(s2[3:])
                                w += ins[w][0]
                            fl = ("eq16", junta(a2, a), junta(v2, v))
                            r["a"] = a2
                            x = t
                            continue
                    elif op in ("add", "sub"):
                        if op == "sub":
                            fl = ("cmp8", a, v)
                        r["a"] = ("lop", sim, *self.mitades(a, v)) if self.mitad_baja(a) and self.siguen(x, "adc" if op == "add" else "sbc") else bytes_op(sim, a, v)
                        if op == "add":
                            fl = ("tst8", r["a"])
                        self.baja = (a, v, sim)
                    elif op in ("adc", "sbc"):
                        la, lv, ls = getattr(self, "baja", (a, v, "+"))
                        w1, w2 = junta(a, la), junta(v, lv)
                        r["a"] = ("hop", ls, w1, w2)
                        fl = ("cmp16", w1, w2) if op == "sbc" else ("?",)
                    else:
                        if op == "or" and ((a[0] in ("lo", "z", "m1", "k", "-b", "lop") or True) and junta(v, a)[0] != "par"):
                            fl = ("cmp16", junta(v, a), k(0))
                            r["a"] = ("or0", a, v)
                        elif op == "or" and junta(a, v)[0] != "par":
                            fl = ("cmp16", junta(a, v), k(0))
                            r["a"] = ("or0", a, v)
                        elif op == "or" and a[0] == "-b" and a[2][0] == "k" and junta(v, a[1])[0] != "par":
                            fl = ("cmp16", junta(v, a[1]), a[2])
                            r["a"] = ("or0", a, v)
                        elif op == "or" and a[0] == "lop" and a[1] == "-" and a[3][0] in "kz":
                            fl = ("cmp16", a[2], a[3])
                            r["a"] = ("or0", a, v)
                        elif op == "and" and (junta(v, a)[0] != "par") and v[0] != "k" and a[0] != "k":
                            fl = ("and0", junta(v, a))
                            r["a"] = ("or0", a, v)
                        else:
                            r["a"] = bytes_op(sim, a, v)
                            fl = ("tst8", r["a"])
                elif s == "ex de,hl":
                    r["h"], r["l"], r["d"], r["e"] = r["d"], r["e"], r["h"], r["l"]
                elif op == "push":
                    pila.append(par(y[0]) if y[0] in PARES else ("v", "AF:" + self.s(r["a"])) if y[0] == "af" else ("v", y[0]))
                    if y[0] == "af":
                        pila[-1] = ("af", r["a"], fl)
                elif op == "pop":
                    v = pila.pop() if pila else ("v", "pila")
                    if y[0] in PARES:
                        pon(y[0], ("v", self.s(v[1])) if v[0] == "af" else v)
                    elif y[0] == "af":
                        if v[0] == "af":
                            r["a"], fl = v[1], v[2]
                        else:
                            r["a"] = hi(v)
                elif sal and op == "call":
                    t, c = sal[2], sal[1]
                    nm = self.func(t)
                    o = self.ops.get(t)
                    if o and o.startswith("compara_") and not c:
                        q = "bc" if "bc" in o else "de"
                        fl = ("cmps" if "con_signo" in o else "eq16" if "iguales" in o else "cmp16", par("hl"), par(q))
                        r["a"] = ("v", "A")
                    elif o in ("iguales_bc", "iguales_de"):
                        fl = ("eq16", par("hl"), par(o[-2:]))
                    elif o and (o.startswith("pila_") or o == "saca_de_pila"):
                        d = int(o[5:]) if o.startswith("pila_") else self.p.w(x + 3)
                        d -= 2                                         # la direccion de vuelta de la rutina de apoyo
                        if o == "saca_de_pila":
                            pass
                        j = d // 2
                        v = pila[-1 - j] if 0 <= j < len(pila) else ("v", "arg%d" % (4 + j - len(pila) - 1 - marco[0] // 2))
                        pon("hl", v)
                        pon("de", ("v", "?"))
                    elif o and o.startswith("mete_en_pila"):
                        d = int(o.split("_")[-1]) - 2 if o[-1].isdigit() else self.p.w(x + 3) - 2
                        j = d // 2
                        v = par("hl")
                        if 0 <= j < len(pila):
                            pila[-1 - j] = v
                        dice(x, "pila[%d] = %s" % (d, self.s(v)))
                        self.usa(v, usados)
                    elif o in ("multiplica", "divide", "divide_sin_signo", "a_la_derecha_sin_signo", "a_la_derecha", "a_la_izquierda", "desplaza_derecha"):
                        h, d = par("hl"), par("de")
                        if o == "multiplica":
                            v = ("*", h, d) if d[0] == "k" else ("*", d, h)
                            pon("hl", v)
                        elif o.startswith("divide"):
                            pon("hl", ("/", h, d))
                            pon("de", ("%", h, d))
                        else:
                            pon("hl", (">>" if "derecha" in o else "<<", h, ("z", r["b"]) if o == "desplaza_derecha" else d))
                        r["a"] = ("v", "A")
                    else:
                        ps = self.pars.get(t, set())
                        ar = []
                        self.puntero = nm in CON_PUNTERO
                        for i, q in enumerate(("hl", "de", "bc")):
                            if q[0] in ps:
                                ar.append(self.s(par(q)))
                                self.usa(par(q), usados)
                            elif q[1] in ps:
                                ar.append(self.s(r[q[1]]))
                                self.usa(r[q[1]], usados)
                        if "a" in ps and ("a" not in ("h" if "h" in ps else "")):
                            ar.insert(0, self.s(r["a"]) if r["a"][0] not in ("or0", "hop") else "A")
                            self.usa(r["a"], usados)
                        np = self.pila_args(x + n)
                        self.explica(nm, t, par, r, quien, empuja, pila, np, x + n)
                        for i in range(np):
                            if i < len(pila):
                                e = pila[-1 - i]
                                ar.append(self.s(e))
                                self.usa(e, usados)
                        self.puntero = False
                        self.nr += 1
                        rid = "r%d" % self.nr
                        dice(x, ("call", rid, c, fl, "%s(%s)" % (nm, ", ".join(ar))))
                        dv = self.dev.get(t, set())
                        if not c:
                            res = ("call", rid)
                            if "a" in dv and "h" not in dv:
                                r["a"] = res
                                r["h"], r["l"] = ("hi", res), ("lo", res)
                            else:
                                pon("hl", res)
                                r["a"] = lo(res)
                            pon("de", ("v", "DE?"))
                            pon("bc", ("v", "BC?"))
                        else:
                            pon("hl", ("v", "HL"))
                            r["a"] = ("v", "A")
                        fl = ("tst8", r["a"])
                        quien = {}
                elif sal:
                    c, t = sal[1], sal[2]
                    sale_bloque = True
                    self.cierra(f, x, t, x + n if (c or op == "djnz") else None, r, pila, nivel0, dice, usados, lset, prof, par, z)
                    if op == "djnz":
                        dice(x, "si --B, a %s" % self.eti(f, t, z))
                    else:
                        self.usa_fl(fl, usados)
                        fl = self.cambia(fl)
                        cola = not (f <= t < z)
                        dst = self.eti(f, t, z)
                        if cola and t in self.pars:
                            ps, ar = self.pars[t], []
                            for q in ("hl", "de", "bc"):
                                if q[0] in ps:
                                    ar.append(self.s(par(q)))
                                    self.usa(par(q), usados)
                                elif q[1] in ps:
                                    ar.append(self.s(r[q[1]]))
                                    self.usa(r[q[1]], usados)
                                elif q == "hl" and "a" in ps:
                                    ar.append(self.s(r["a"]))
                                    self.usa(r["a"], usados)
                            dst = "return %s(%s)" % (self.func(t), ", ".join(ar))
                        dice(x, ("if", c, fl, dst))
                elif op == "ret":
                    c = y[0] or None
                    dv = self.dev.get(f, set())
                    v = ""
                    if "h" in dv:
                        v = " " + self.s(par("hl"))
                        self.usa(par("hl"), usados)
                    elif "a" in dv and r["a"][0] not in ("or0", "hop"):
                        v = " " + self.s(r["a"])
                        self.usa(r["a"], usados)
                    self.usa_fl(fl, usados)
                    dice(x, ("if", c, fl, "return" + v))
                    if c:
                        self.cierra(f, x, None, x + n, r, pila, nivel0, dice, usados, lset, prof, par, z)
                    sale_bloque = True
                elif s == "cpl":
                    r["a"] = bytes_op("^", r["a"], ("k", 255))
                elif op == "sbc" and y == ["hl", "de"]:
                    e = menos(par("hl"), par("de"))
                    fl = ("cmp16", par("hl"), par("de"))
                    pon("hl", e)
                elif op in ("srl", "rr", "rl", "sla", "rlca", "rrca", "rla", "rra", "neg", "sra", "rlc", "rrc", "daa"):
                    q = y[0] or "a"
                    if q in r:
                        r[q] = ("u", op, r[q])
                    fl = ("?",)
                elif op in ("di", "ei", "nop", "halt", "scf", "ccf"):
                    if op in ("di", "ei", "halt"):
                        dice(x, op)
                elif op in ("out", "in", "ldir", "lddr", "otir", "outi", "ini", "inir", "jp", "exx", "bit", "set", "res", "cpir", "rst", "ex", "add", "adc", "sbc", "ldi"):
                    if op == "out":
                        dice(x, "out(%s, %s)" % (y[0].strip("()") if y[0] != "(c)" else self.s(r["c"]), self.s(r.get(y[1], ("v", y[1])))))
                    elif op == "ldir":
                        dice(x, "copia(%s <- %s, %s)" % (self.s(par("de")), self.s(par("hl")), self.s(par("bc"))))
                        pon("de", ("v", "DE"))
                        pon("hl", ("v", "HL"))
                        pon("bc", k(0))
                    elif op == "in":
                        if y[0] in r:
                            r[y[0]] = ("v", "in(%s)" % y[1].strip("()"))
                    else:
                        dice(x, s)
                        for q in PARES:
                            if op not in ("bit", "set", "res") and y[0] in PARES:
                                pon(y[0], ("v", y[0].upper()))
                    fl = ("?",)
                ant = x
                x += n
                ult = s
            if not sale_bloque and b in ins:
                self.cierra(f, ant, x if x < z else None, None, r, pila, nivel0, dice, usados, lset, prof, par, z)
                if x >= z and x in self.p.ins and ult not in ("ret",):
                    dice(ant, ("cae", x))
        # segunda pasada: texto
        res = []
        for a, t in out:
            if isinstance(t, tuple):
                if t[0] in ("st1", "st2"):
                    d = self.s(("m2" if t[0] == "st2" else "m1", t[1]))
                    e = t[2]
                    v = self.s(e)
                    if e[0] == "+" and e[1] == ("m2", t[1]) and e[2][0] == "k":
                        q = e[2][1]
                        t = "%s++" % d if q == 1 else "%s--" % d if q == 0xFFFF else "%s += %s" % (d, self.s(e[2])) if q < 0x8000 else "%s -= %d" % (d, 0x10000 - q)
                    elif e[0] == "+" and e[1] == ("m2", t[1]):
                        t = "%s += %s" % (d, self.s(e[2]))
                    elif e[0] == "-" and e[1] == ("m2", t[1]):
                        t = "%s -= %s" % (d, self.s(e[2]))
                    else:
                        t = "%s = %s" % (d, v)
                elif t[0] == "call":
                    pre = t[1] + " = " if t[1] in usados else ""
                    t = ("if (%s) " % self.cond(t[2], t[3]) if t[2] else "") + pre + t[4]
                elif t[0] == "if":
                    t = "if (%s) %s" % (self.cond(t[1], t[2]), t[3]) if t[1] else t[3]
                elif t[0] == "cae":
                    t = "sigue en " + self.func(t[1])
            res.append((a, t))
        self.lid = lid
        return res

    def explica(self, nm, t, par, r, quien, empuja, pila, np, sig):
        """De cada parametro de una llamada, en la instruccion que lo carga: cual es y cuanto vale."""
        ps, l = self.pars.get(t, set()), []
        cola = PARAMETROS.get(nm, ())
        if "a" in ps:
            l.append((quien.get("a"), self.s(r["a"]) if r["a"][0] not in ("or0", "hop") else "A"))
        for q in ("hl", "de", "bc"):
            if q[0] in ps:
                l.append((quien.get(q[1]), self.s(par(q))))
            elif q[1] in ps:
                l.append((quien.get(q[1]), self.s(r[q[1]])))
        for i in range(np):
            l.append((empuja[-1 - i] if i < len(empuja) else None, self.s(pila[-1 - i]) if i < len(pila) else "?"))
        for i, (a, v) in enumerate(l):
            if a is None or "?" in v:
                continue
            que = cola[i] if i < len(cola) else ORDINAL[i] if i < len(ORDINAL) else "otro parametro"
            self.args.setdefault(a, "%s de %s: %s" % (que, nm, v) if not cola else "%s: %s" % (que, v))
        for i in range(np):
            self.args.setdefault(sig + i, "Fuera de la pila: %s" % (cola[len(l) - np + i] if len(l) - np + i < len(cola) else "un parametro"))

    def usa(self, e, u):
        if isinstance(e, tuple):
            if e and e[0] == "call" and len(e) == 2:
                u.add(e[1])
            for x in e[1:]:
                self.usa(x, u)

    def usa_fl(self, fl, u):
        for e in fl[1:]:
            self.usa(e, u)

    def eti(self, f, t, z):
        return "-> %04X" % t if f <= t < z else "-> " + self.func(t)

    def mitad_baja(self, a):
        return True

    def mitades(self, a, v):
        return a, v

    def siguen(self, x, op):
        return False

    def cierra(self, f, x, t, sig, r, pila, nivel0, dice, usados, lset, prof, par, z):
        """Al acabar un bloque: los valores que siguen vivos al otro lado, a su nombre."""
        vivos = set()
        self.nuevo = {}
        for q in (t, sig):
            if q is not None and f <= q < z:
                vivos |= self.viva.get(q, set())
                prof.setdefault(q, len(pila))
        for i in range(len(pila)):
            nm = ("v", "s%d" % i)
            if pila[i] != nm:
                e = pila[i][1] if pila[i][0] == "af" else pila[i]
                dice(x, "s%d = %s" % (i, self.s(e)))
                self.usa(e, usados)
        for q in ("hl", "de", "bc"):
            e = par(q)
            if q[0] in vivos and e != ("v", q.upper()) and e != ("v", "DE?") and e != ("v", "BC?"):
                dice(x, "%s = %s" % (q.upper(), self.s(e)))
                self.usa(e, usados)
                self.nuevo[e] = ("v", q.upper())
            elif q[1] in vivos and q[0] not in vivos and e != ("v", q.upper()):
                dice(x, "%s = %s" % (q[1].upper(), self.s(r[q[1]])))
                self.usa(r[q[1]], usados)
        if "a" in vivos and r["a"] != ("v", "A") and r["a"][0] not in ("or0", "hop"):
            dice(x, "A = %s" % self.s(r["a"]))
            self.usa(r["a"], usados)

    def cambia(self, e):
        """Un valor que acaba de pasar a un registro se nombra por el."""
        if not isinstance(e, tuple):
            return e
        if e in self.nuevo and e[0] != "k":
            return self.nuevo[e]
        return tuple(self.cambia(x) for x in e)

    def cond(self, c, fl):
        t = fl[0]
        S = self.s
        if t in ("cmp16", "cmp8", "eq16", "cmps"):
            a, b = fl[1], fl[2]
            if t == "cmp8" and b[0] == "k" and 0x20 < b[1] < 0x7F and c in ("z", "nz", "c", "nc"):
                bs = "%d'%s'" % (b[1], chr(b[1]))
            else:
                bs = S(b, 4)
            if t == "cmps" and b[0] == "k" and b[1] >= 0x8000:
                bs = str(b[1] - 0x10000)
            if t == "cmps" and a[0] == "k" and a[1] < 0x140:
                a = ("v", str(a[1]))
            if t == "cmp16" and a == ("k", 0) and c == "c":
                return "0 < " + S(b, 4)
            if t == "cmp16" and a == ("k", 0) and c == "nc":
                return S(b, 4) + " == 0"
            if t == "cmp16" and a[0] == "k" and c in ("c", "nc") and b[0] != "k":
                return S(b, 4) + (" > " if c == "c" else " <= ") + S(a, 4)
            o = {"z": "==", "nz": "!=", "c": "<", "nc": ">=", "m": "< (signo)", "p": ">= (signo)"}[c] if c in ("z", "nz", "c", "nc", "m", "p") else c
            return "%s %s %s%s" % (S(a, 4), o, bs, "" if t != "cmp16" or c in ("z", "nz") or b[0] == "k" and b[1] < 256 else "u")
        if t == "tst8":
            a = fl[1]
            if c in ("m", "p"):                                        # el signo del byte alto es el del numero
                if a[0] == "hi":
                    a = a[1]
                elif a[0] == "m1" and a[1][0] in "k+":
                    a = ("m2", mas(a[1], k(-1)))
            return {"z": "!" + S(a, 9), "nz": S(a, 9), "m": S(a, 9) + " < 0", "p": S(a, 9) + " >= 0"}.get(c, c + "?" + S(a, 9))
        if t == "and0":
            return ("!" if c == "z" else "") + "(%s)" % S(fl[1])
        return c + "?"

    def firma(self, f):
        ps, ar = self.pars[f], []
        for q in ("hl", "de", "bc"):
            if q[0] in ps:
                ar.append(q.upper())
            elif q[1] in ps:
                ar.append(q[1].upper())
        if "a" in ps:
            ar.insert(0, "A")
        d = self.dev[f]
        return "%s(%s)%s" % (self.func(f), ", ".join(ar), " : int" if "h" in d else " : char" if "a" in d else "")

    def pila_args(self, x):
        """Cuantos parametros se quitan de la pila detras de la llamada: los pop bc seguidos."""
        n = 0
        while x in self.p.ins and self.p.ins[x][1] in ("pop bc", "pop hl", "pop af", "pop de"):
            q = self.p.ins[x][1]
            if q != "pop bc" and n == 0:
                break
            if q != "pop bc":
                break
            n += 1
            x += self.p.ins[x][0]
        return n


def nombres(n, solo_mano=False):
    """{direccion: nombre} de rutinas y de datos: los de las notas del programa."""
    r, g = {}, {}
    for ext in (".notes",):
        ruta = P.ruta("src", n + ext)
        if os.path.exists(ruta):
            with open(ruta, encoding="utf-8") as f:
                for ln in f:
                    p = ln.split()
                    if solo_mano and ln.startswith("# --- de aqui abajo, automatico"):
                        break
                    if len(p) >= 3 and p[0] == "L":
                        r[int(p[1], 16)] = p[2]
                    elif len(p) >= 4 and p[0] == "D":
                        g[int(p[1], 16)] = p[3]
    return r, g


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    n = sys.argv[1]
    a = int(sys.argv[2], 16) if len(sys.argv) > 2 else P.ORG
    z = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x10000
    x = Lee(n, *nombres(n, True))
    for f in x.ini:
        if not a <= f < z:
            continue
        res = x.rutina(f)
        lid = set(x.lid)
        out = ["\n%04X %s:" % (f, x.firma(f))]
        eti = f
        usadas = {t for v, t in res if False}
        for v, t in res:
            pas = [e for e in lid if eti < e <= v]
            if pas:
                eti = pas[-1]
                out.append("\n %04X:" % eti)
            out.append(" " + t + ";")
        print("".join(out))


if __name__ == "__main__":
    main()
