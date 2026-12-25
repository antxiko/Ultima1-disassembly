#!/usr/bin/env python3
"""El disco: su sistema de ficheros (FAT12 del MSX-DOS 1, dos caras, 1.440 sectores de 512 bytes) y lo que hay fuera de el.

    disco.py saca      saca cada fichero a work/disco y los sectores sin dueno a work/restos
    disco.py lista     el directorio (tambien lo borrado), con sectores y fechas, y los restos
"""
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DISCO = os.path.join(RAIZ, "ultima1.dsk")
TROZO = 1024                                                           # bytes por cluster: dos sectores
FAT = 0x200                                                            # la primera copia, en el sector 1
RAIZ_DIR = 0xE00                                                       # 112 entradas de 32 bytes
DATOS = 0x1C00                                                         # el cluster 2


class Disco:
    def __init__(self, camino=DISCO):
        if isinstance(camino, bytes):
            self.b = camino
        else:
            with open(camino, "rb") as f:
                self.b = f.read()
        bps, spc, res, nf, nd, _, _, spf = struct.unpack_from("<HBHBHHBH", self.b, 11)
        self.bpb = (bps, spc, res, nf, nd, spf)
        self.clusters = (len(self.b) - DATOS) // TROZO
        self.fichas, self.borrados = [], []
        for i in range(112):
            e = self.b[RAIZ_DIR + 32 * i:RAIZ_DIR + 32 * i + 32]
            if e[0] == 0:
                break
            nombre = e[:8].decode("latin1").strip() + ("." + e[8:11].decode("latin1").strip() if e[8:11].strip() else "")
            hora, dia, primero, largo = struct.unpack_from("<HHHI", e, 22)
            fecha = "%04d-%02d-%02d %02d:%02d" % (1980 + (dia >> 9), dia >> 5 & 15, dia & 31, hora >> 11, hora >> 5 & 63) if dia else ""
            if e[0] == 0xE5:
                self.borrados.append((nombre, largo, primero, fecha))
                continue
            cadena = [primero] if largo else []
            while cadena and self.sigue(cadena[-1]) < 0xFF0:
                cadena.append(self.sigue(cadena[-1]))
            self.fichas.append((nombre, largo, cadena, fecha))

    def sigue(self, c):
        p = FAT + c * 3 // 2
        v = self.b[p] | self.b[p + 1] << 8
        return v >> 4 if c & 1 else v & 0xFFF

    def trozo(self, c):
        p = DATOS + (c - 2) * TROZO
        return self.b[p:p + TROZO]

    def lee(self, nombre):
        for n, largo, cadena, _ in self.fichas:
            if n == nombre:
                return b"".join(self.trozo(c) for c in cadena)[:largo]
        raise KeyError(nombre)

    def libres(self):
        """Los clusters que no son de ningun fichero, con lo que tienen."""
        usados = {c for _, _, cad, _ in self.fichas for c in cad}
        return [(c, self.trozo(c)) for c in range(2, self.clusters + 2) if c not in usados]

    def colas(self):
        """Lo que queda en el ultimo cluster de cada fichero, detras de su final."""
        return [(n, b"".join(self.trozo(c) for c in cad)[largo:]) for n, largo, cad, _ in self.fichas]


def abre():
    return Disco()


def lee(nombre):
    return Disco().lee(nombre)


def vacio(b):
    return len(set(b)) == 1


def main():
    d = Disco(sys.argv[2]) if len(sys.argv) > 2 else Disco()
    print("%d ficheros" % len(d.fichas), d.bpb)
    for nombre, largo, cad, fecha in d.fichas:
        print("  %-13s %6d bytes  %s  clusters %s%s  0x%05X  %s" % (nombre, largo, fecha, cad[:1], "" if cad == list(range(cad[0], cad[0] + len(cad))) else " A TROZOS %s" % cad, DATOS + (cad[0] - 2) * TROZO, d.lee(nombre)[:7].hex()) if cad else (nombre, largo, fecha))
    for x in d.borrados:
        print("  borrado", x)
    llenos = [c for c, b in d.libres() if not vacio(b)]
    print("  restos: %d clusters con algo de %d sin dueno: %s" % (len(llenos), len(d.libres()), llenos))
    if sys.argv[1:] == ["saca"]:
        for carpeta in ("disco", "restos"):
            os.makedirs(os.path.join(RAIZ, "work", carpeta), exist_ok=True)
        for nombre, _, _, _ in d.fichas:
            with open(os.path.join(RAIZ, "work", "disco", nombre), "wb") as f:
                f.write(d.lee(nombre))
        for c, b in d.libres():
            if not vacio(b):
                with open(os.path.join(RAIZ, "work", "restos", "%03d.bin" % c), "wb") as f:
                    f.write(b)


if __name__ == "__main__":
    main()
