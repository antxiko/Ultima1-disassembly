"""Lo que se comprueba leyendo el disco y los listados, sin ejecutar el juego: sin numpy ni PIL."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco as D  # noqa: E402
import formatos as F  # noqa: E402
import monta  # noqa: E402
import musicas  # noqa: E402
import pintor as T  # noqa: E402
import programas as P  # noqa: E402
import textos  # noqa: E402

LISTADO = {}
for _n in P.PROGRAMAS:
    with open(P.ruta("src", _n + ".asm"), encoding="utf-8") as _f:
        LISTADO[_n] = _f.read()


def direcciones(n):
    """{etiqueta: direccion} de un listado: la de la primera linea con direccion que la sigue."""
    out, espera = {}, []
    for ln in LISTADO[n].splitlines():
        g = re.match(r"(\w+):", ln)
        if g:
            espera.append(g[1])
        g = re.search(r";\s*([0-9a-f]{4})\b", ln) if ln.startswith("\t") else None
        if g:
            for e in espera:
                out[e] = int(g[1], 16)
            espera = []
    return out


class Disco(unittest.TestCase):
    def test_el_disco(self):
        b = D.abre().b
        self.assertEqual((len(b), hashlib.sha256(bytes(b)).hexdigest()), (737280, "d6ad08483b11d705d662fba1f470c6e57d12d9834b07dd92c71e8d9ac1b67d07"))

    def test_la_clave_del_ultimo_sector(self):
        s = bytes(D.abre().b[1439 * 512:])
        self.assertEqual(s[:13], b"Ultima I MSX2")
        self.assertEqual(set(s[16:]), {0xF7})

    def test_ficheros(self):
        for _, f in monta.PROGRAMAS:
            self.assertGreater(len(D.lee(f)), 10000, f)
        self.assertEqual(sum(len(D.lee(f)) for f in monta.MUSICAS), 13380)


class Listados(unittest.TestCase):
    def test_todas_las_llamadas_tienen_nombre(self):
        for n in P.PROGRAMAS:
            malas = re.findall(r"\tcall (?:\w+,)?(0[0-9a-f]{4}h|[fF][0-9A-F]{4})\b", LISTADO[n])
            # las que van a RAM que se escribe al ejecutar o al sistema quedan con su numero
            dentro = [m for m in malas if m[-1] != "h" or P.ORG <= int(m[:-1], 16) < P.carga(n).fin]
            self.assertEqual(dentro, [], n)

    def test_rutinas_con_nombre_propio(self):
        for n in P.PROGRAMAS:
            self.assertEqual(re.findall(r"^f[0-9A-F]{4}:", LISTADO[n], re.M), [], n)

    def test_cada_programa_acaba_en_su_ultimo_byte(self):
        for n, f in monta.PROGRAMAS:
            self.assertEqual(P.carga(n).fin - P.ORG, len(D.lee(f)), n)

    def test_comentado(self):
        for n in P.PROGRAMAS:
            ins = [ln for ln in LISTADO[n].splitlines() if re.match(r"\t(?!def)[a-z].*;[0-9a-f]{4}", ln)]
            con = sum(1 for ln in ins if re.search(r";[0-9a-f]{4}\s+;", ln))
            self.assertGreater(con / len(ins), 0.35, n)

    def test_direcciones_citadas(self):
        """Las que da la web y el informe."""
        for n, r, a in (("out", "muere_y_vuelve", 0x48A4), ("out", "azar", 0x926E), ("town", "princesa_al_lado", 0x5AD6), ("town", "entra_en_castillo", 0x6E7A),
                        ("dg", "hace_el_piso", 0x4428), ("dg", "siembra_del_piso", 0x4242), ("space", "hace_un_sector", 0x2786),
                        ("mondain", "mondain_golpea", 0x48B6), ("mondain", "hechizo_matar", 0x3E11), ("mondain", "creditos", 0x51A8)):
            self.assertEqual(direcciones(n).get(r), a, (n, r))

    def test_town_no_siembra_el_azar(self):
        self.assertIsNone(re.search(r"call siembra\b", LISTADO["town"]))
        for n in ("dg", "out", "space", "mondain"):
            self.assertIsNotNone(re.search(r"(call|jp) siembra\b", LISTADO[n]), n)

    def test_solo_teclado(self):
        """Ningun programa llama a las rutinas de la BIOS que leen el mando (GTSTCK, GTTRIG)."""
        for n in P.PROGRAMAS:
            self.assertIsNone(re.search(r"\t(call|jp|ld ix,) ?0?00d[58]h", LISTADO[n]), n)


class Datos(unittest.TestCase):
    def test_mapa(self):
        m = F.mapa()
        self.assertEqual((len(m), {len(f) for f in m}), (156, {168}))
        s = {n: (x, y) for n, x, y, _ in F.sitios()}
        self.assertEqual(len(s), len(set(s.values())))
        c = [F.clase_de_sitio(n) for n in s]
        self.assertEqual([c.count(k) for k in ("pueblo", "castillo", "monumento", "mazmorra")], [32, 8, 8, 36])

    def test_planos(self):
        q = F.planos()
        self.assertEqual((len(q), len(q[0]), len(q[0][0])), (10, 38, 18))

    def test_tabla_de_dano_corta(self):
        """Quince monstruos y seis datos: del septimo en adelante se lee la tabla que sigue."""
        a, b = F.dir_de("out", "dano_y_botin"), F.dir_de("out", "vida_de_monstruos")
        self.assertEqual((a, b - a), (0x81D7, 12))
        self.assertEqual(F.palabras("out", "dano_y_botin", 15)[6:], F.palabras("out", "vida_de_monstruos", 9))

    def test_azar(self):
        """La primera tirada de un castillo, con la semilla a cero, es impar o par siempre igual: la celda 60."""
        az = T.Azar(0)
        az(1, 255)
        self.assertEqual(az.s, 0x1249)

    def test_piso_fijo_por_semilla(self):
        a, b = T.piso(503, 20, 30, 4), T.piso(503, 20, 30, 4)
        self.assertEqual(a, b)
        self.assertNotEqual(a, T.piso(504, 20, 30, 4))
        self.assertTrue(all(a[0][i] == a[i][0] == a[10][i] == a[i][10] == 1 for i in range(11)))

    def test_musicas(self):
        self.assertEqual(len(musicas.ORDEN), 9)
        self.assertTrue(musicas.titulo(musicas.lee("ULT1")).startswith("ULTIMA M1"))

    def test_textos_traducidos(self):
        l, tr = textos.inventario(), textos.traducciones()
        self.assertGreater(len(l), 2300)
        self.assertEqual([s for _, _, _, s in l if s not in tr], [])
        self.assertEqual([k for k, (e, i) in tr.items() if not e.strip() or not i.strip()], [])

    def test_partida_en_texto(self):
        with open(P.ruta("tools", "partidas.json"), encoding="utf-8") as f:
            q = json.load(f)["completa"]
        self.assertEqual((len(q["teclas"]), q["acaba"]), (10096, "fin"))


if __name__ == "__main__":
    unittest.main()
