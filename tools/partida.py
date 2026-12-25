#!/usr/bin/env python3
"""Jugar con las teclas: cada tecla se da cuando el programa esta mirando el teclado, y se espera a que vuelva a mirarlo.

    p = Partida(); p.da("a", "derecha")      las teclas, una a una
    p.v("vida")                              una variable, por su nombre en el listado
    partidas()                               las de tools/partidas.json: {nombre: {"que": ..., "teclas": "..."}}

Las teclas se guardan en una linea: > < ^ v son las flechas, _ el espacio, ~ RETURN, * ESC, : los dos puntos, V la letra uve, y las demas letras, ellas
mismas. Un punto es dejar pasar una vuelta sin tocar nada (en el espacio la nave no espera).
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402

NOMBRE = {">": "derecha", "<": "izquierda", "^": "arriba", "v": "abajo", "_": " ", "~": "return", "*": "esc", "V": "v"}
SIGNO = {v: k for k, v in NOMBRE.items()}
NOTAS = {}


def notas(n):
    """{nombre: direccion} de las rutinas y los datos de un programa, de sus notas."""
    if n not in NOTAS:
        d = {}
        with open(os.path.join(M.RAIZ, "src", n + ".notes"), encoding="utf-8") as f:
            for ln in f:
                q = ln.split()
                if len(q) > 2 and q[0] == "L":
                    d.setdefault(q[2], int(q[1], 16))
                elif len(q) > 3 and q[0] == "D":
                    d.setdefault(q[3], int(q[1], 16))
                elif ln.startswith("# --- de aqui abajo, automatico"):
                    break
        NOTAS[n] = d
    return NOTAS[n]


MIRA = [("command", notas("command")["hay_tecla"])] + [(n, notas(n)["lee_tecla"]) for n in M.PROGRAMAS[1:]]
FIN = 0x5600                                                           # el salto a si mismo en que acaba el juego, en MONDAIN.COM
MIRA += [("mondain", notas("mondain")["kbhit"]), ("mondain", FIN)]


class Partida:
    def __init__(self, m=None, arranca=True):
        self.m = m or M.Maquina()
        self.teclas = []
        self.donde = None
        if arranca:
            self.para()

    def cola_vacia(self):
        return self.m.w(0xF3F8) == self.m.w(0xF3FA)

    def para(self, tope=40000):
        """Hasta que el programa mire el teclado sin nada en la cola."""
        while True:
            r = self.m.hasta(*MIRA, tope=tope)
            if r == ("mondain", FIN):
                self.donde = "fin"
                return self.donde
            if self.cola_vacia() or r == MIRA[-2]:
                self.donde = r[0]
                return r[0]

    def da(self, *ts):
        for t in ts:
            if t == ".":                                               # no tocar nada hasta la siguiente vez que mire
                self.teclas.append(t)
                self.para()
                continue
            self.m.toca(NOMBRE.get(t, t))
            self.teclas.append(SIGNO.get(NOMBRE.get(t, t), t))
            self.para()
        return self.donde

    def linea(self, s):
        """Una tira de teclas."""
        return self.da(*[c for c in s if c not in "\n "])

    def a(self, nombre):
        return notas(self.donde)[nombre]

    def v(self, nombre, i=0):
        r = self.m.w(self.a(nombre) + 2 * i)
        return r - 0x10000 if r > 0x7FFF else r

    def guarda(self, ligero=False):
        return self.m.guarda(ligero), len(self.teclas), self.donde

    def repon(self, g):
        self.m.repon(g[0])
        del self.teclas[g[1]:]
        self.donde = g[2]


def partidas():
    with open(os.path.join(M.RAIZ, "tools", "partidas.json"), encoding="utf-8") as f:
        return json.load(f)
