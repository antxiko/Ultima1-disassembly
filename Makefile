# Ultima I - The First Age of Darkness (Pony Canyon) para MSX2 - desensamblado
#
# Un disquete de 720 KB con MSX-DOS y siete programas en C (MSX-C 1.1) que se pasan el mando: COMMAND, GEN, OUT, TOWN, DG, SPACE y MONDAIN.
# MSXDOS.SYS es el sistema de Microsoft y ASCII: solo se identifica. COMMAND.COM no es el del sistema: es la presentacion del juego.
#
# El orden: sacar los ficheros del disco -> trazar el codigo y generar los siete listados y el de las nueve musicas -> ensamblarlos, volver a
# montar el disco y comprobar que sale byte a byte -> las comprobaciones que el reensamblado NO cubre.
# El disco no se distribuye: hace falta en la raiz como ultima1.dsk, y `make comprueba` verifica su sha256.
SHA    = d6ad08483b11d705d662fba1f470c6e57d12d9834b07dd92c71e8d9ac1b67d07
WORK  := work
PIEZAS = python3 tools/piezas.py
# el python con PIL, numpy y lameenc: para los tests del juego, las imagenes y el sonido
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
SALIDA ?= $(WORK)/web

all: listado verify sanity

ultima1.dsk:
	@echo "Falta $@, y este repositorio NO lo distribuye."
	@echo "Es el disco de Ultima I (Pony Canyon) para MSX2, de 737280 bytes. sha256: $(SHA)"
	@false

comprueba: ultima1.dsk
	@echo "$(SHA)  ultima1.dsk" | shasum -a 256 -c -

trace: ultima1.dsk
	@python3 tools/monta.py extrae
	@$(PIEZAS) traza

listado: comprueba trace
	@$(PIEZAS) lista

# La prueba que decide si el desensamblado es fiable: los ocho listados dan sus bytes, y con ellos sale el disco entero.
verify: comprueba
	@$(PIEZAS) ensambla
	@echo "== el disco, montado con lo reensamblado =="
	@python3 tools/monta.py monta $(WORK)/monta

# Lo que el reensamblado NO puede cazar: datos leidos como codigo, bytes sin explicar, rutinas sin nombre y textos sin traducir.
sanity: trace
	@$(PIEZAS) mira
	@echo "== todos los textos, traducidos =="
	@python3 tools/textos.py comprueba

test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

# Lo que sale de leer y ejecutar el disco. Necesitan PIL, numpy y lameenc, gcc y las ROM de un MSX2 japones.
# Los secretos y los fallos, comprobados con el juego en marcha.
pruebas:
	$(PYIMG) tools/pruebas.py

coteja:
	$(PYIMG) tools/coteja.py

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)

.PHONY: all comprueba trace listado verify sanity test pruebas coteja imagenes gif sonidos

# La web: docs/ con Jekyll.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
