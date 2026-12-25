"""El juego de verdad, ejecutado con sus teclas en nuestro MSX2 (tools/maquina.py): hacen falta gcc y las ROM de un MSX2 japones. Tarda unos seis minutos."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import maquina as M  # noqa: E402
import musicas  # noqa: E402
import pruebas as Q  # noqa: E402
import sonidos as S  # noqa: E402


class Partida(unittest.TestCase):
    def test_entera_y_cotejada(self):
        """10.096 teclas, de encender al final, y por el camino las pantallas comparadas con las que se dibujan desde el disco."""
        sys.argv = ["coteja.py", "4"]
        self.assertEqual(coteja.main(), 0)
        with open(os.path.join(M.RAIZ, "work", "cotejo.json"), encoding="utf-8") as f:
            r = json.load(f)
        self.assertEqual((r["acaba"], r["teclas"], r["pisos"], r["pisos_mal"], r["sectores_mal"]), ("fin", 10096, 25, 0, 0))
        self.assertEqual({k: v[1] for k, v in r["cuenta"].items()}, {"mundo": 0, "plano": 0, "mazmorra": 0})
        self.assertGreater(r["cuenta"]["mundo"][0], 200)
        self.assertGreater(r["cuenta"]["plano"][0], 1000)
        self.assertGreater(r["cuenta"]["mazmorra"][0], 400)


    def test_los_diez_planos(self):
        self.assertEqual(Q.planos(), {k: 0 for k in range(10)})


class Fallos(unittest.TestCase):
    def test_texto_oculto(self):
        self.assertEqual(Q.firma_secreta(), ["Outside,Town,Dungeon", "Programed by JH1NRR", "PC-VAN: AKC86321"])

    def test_la_llave_siempre_abre_la_misma(self):
        self.assertEqual({c for _, _, c in Q.llave()}, {60})

    def test_proteccion(self):
        self.assertEqual(Q.proteccion()[0], "no arranca")

    def test_princesa(self):
        r = Q.princesa()
        self.assertEqual([k for k, v in r.items() if not v], ["1,-1"])

    def test_kill_dobla_la_fuerza(self):
        self.assertEqual(Q.mata_a_mondain(), (1000, 2000))

    def test_muerte_en_el_mundo(self):
        a, b, vida, comida, arma, dinero = Q.muerte()
        self.assertGreater(sum(a[1:]), 0)
        self.assertEqual((sum(b[1:]), vida, comida, arma, dinero), (0, 99, 99, 0, 0))


class Sonido(unittest.TestCase):
    def test_musicas_y_ruidos(self):
        p = S.juego()
        for n in (3, 6, 9):
            q = S.cuadros_de(n, p)
            self.assertGreater(len(q), 1000, musicas.ORDEN[n])
            self.assertGreater(sum(len(c) for c in q), 500, musicas.ORDEN[n])
        for n in range(10):
            self.assertGreater(len(S.ondas(p, n)[1]), 1, n)


if __name__ == "__main__":
    unittest.main()
