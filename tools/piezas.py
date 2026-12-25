#!/usr/bin/env python3
"""Pasa las herramientas de la serie, que trabajan de fichero en fichero, por los siete programas.

    piezas.py traza       que es codigo y que son datos (tools/z80trace.py)
    piezas.py lista       las notas (tools/anota.py) y los listados (tools/mkasm.py)
    piezas.py ensambla    los siete listados y el de las musicas, comparados con los ficheros del disco
    piezas.py mira        las comprobaciones de `make sanity`
"""
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import programas as P  # noqa: E402

RAIZ = P.RAIZ


def corre(*o, **mas):
    r = subprocess.run(list(o), cwd=RAIZ, env=dict(os.environ, W="work", PYTHONUTF8="1", **mas))
    if r.returncode:
        sys.exit(r.returncode)


def herramienta(n, *o, **mas):
    corre(sys.executable, "tools/%s.py" % n, *o, **mas)


def main():
    que = sys.argv[1]
    sys.stdout.reconfigure(line_buffering=True)
    if que == "lista":
        herramienta("anota")
        herramienta("musicas", "genera")
    if que == "ensambla":
        os.makedirs(os.path.join(RAIZ, "work", "monta"), exist_ok=True)
        for n in P.PROGRAMAS:
            corre("sh", "tools/verify_build.sh", "src/%s.asm" % n, "work/disco/%s.COM" % n.upper(), "0x0100", "sin", "work/monta")
        corre("sh", "tools/verify_build.sh", "src/musicas.asm", "work/musicas.bin", "0x0000", "sin", "work/monta")
        return
    for n in P.PROGRAMAS:
        bin_, traza = "work/disco/%s.COM" % n.upper(), "work/%s.trace.json" % n
        notas, listado = "src/%s.notes" % n, "src/%s.asm" % n
        if que == "traza":
            print("%-8s %s" % (n, "; ".join(x.strip() for x in P.traza(n).splitlines() if "codigo  " in x or "datos  " in x or "instrucc" in x)))
        elif que == "lista":
            herramienta("mkasm", bin_, "0x0100", traza, notas, "work/msx.sym", listado, "Ultima I (Pony Canyon) para MSX2: " + P.QUE[n])
        elif que == "mira":
            mas = {"JUEGO": n, "TAM": hex(P.carga(n).fin - P.ORG), "ORG": "0x0100"}
            print("-- " + n)
            herramienta("check_datos_como_codigo", "work", "src", **mas)
            herramienta("check_notas", notas, listado, **mas)
            herramienta("presupuesto", "work", "src", **mas)
            herramienta("densidad", listado, **mas)
            malos = [ln.split()[1] for ln in open(os.path.join(RAIZ, notas), encoding="utf-8") if re.match(r"L 0x[0-9A-F]{4} f[0-9A-F]{4}\b", ln)]
            print("  rutinas sin nombre: %d %s" % (len(malos), " ".join(malos)))
            if malos:
                sys.exit(1)


if __name__ == "__main__":
    main()
