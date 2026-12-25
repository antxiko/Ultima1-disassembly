# Por dentro

## Rehacer el disquete

La imagen no se distribuye. Con la tuya en la raíz como `ultima1.dsk` (737.280 bytes, sha1 `6077c18d50c4d15bcf5698afb8b2bcab9f95b6d0`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el disquete rehecho byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

El sistema, MSXDOS.SYS, es de Microsoft y ASCII: no está desensamblado.

## Siete programas que se pasan el turno

| | |
|---|---|
| COMMAND | la presentación |
| GEN | el personaje |
| OUT | el mundo |
| TOWN | pueblos y castillos |
| DG | las mazmorras |
| SPACE | el espacio |
| MONDAIN | el último combate |

Cada uno se carga encima del anterior, y **el personaje viaja escondido en la memoria de vídeo**. Están escritos en C.

## Las cifras

| | |
|---|---|
| bytes de los siete | 307.270 |
| de ellos, código | 160.138 |
| y datos, con nombre | 147.132 |
| bytes sin identificar | 0 |
| instrucciones | 81.948 |
| instrucciones comentadas | 37.955 (46,3 %) |
| rutinas y etiquetas | 6.540 |

La mayoría de los comentarios los pone un programa nuestro, que traduce las instrucciones a sentencias de C. Las explicaciones a mano están en las cabeceras de las rutinas. Las mazmorras y la presentación son lo menos explicado.

Lo que hemos comparado con el juego en marcha, y sale igual: el título, **220 ventanas del mundo**, **1.239 pantallas** de pueblos y castillos, **503 vistas** de mazmorra y los **49 sectores** del espacio. Todo está medido en nuestro emulador, no en un MSX2.

## La protección

El último sector del disquete lleva escrito **«Ultima I MSX2»**. El primer programa lo lee y, según lo que encuentre, **se cambia a sí mismo una instrucción**. Con un solo bit distinto, el juego no arranca.

## Quién lo hizo

Según el disquete: © 1980 **Richard A. Garriott**; 1986, **Origin Systems**; la versión de IBM, de **John Fachini**. La de MSX, de **DeskTop** y **SuperStation**, producida por **Newtopia planning** y presentada por **Pony Canyon**.

| | |
|---|---|
| Dirección | Kunihiko Kagawa |
| Coordinación | Koji Ichikawa, Yasuhiro Kawashima |
| Dirección del programa | JF2AJA / K. Mizuno |
| Programa | ef / H. Fujita, K. Takeuchi, H. Miyoshi, JH1NRR / T. Tsujioka |
| Dibujos | Mari Miyazawa |
| Música | Takeshi Yasuda |
| Diseño | Hideki Haruta |

**De qué año es:** los catálogos dicen 1986, que es lo que pone el disquete de la versión de Origin. Pero los ficheros del juego llevan fecha del **8 de enero de 1988**. Por eso aquí ponemos 1988.

## Las cuatro copias que circulan

El juego es el mismo en las cuatro. Solo cambian **las partidas guardadas**: una no tiene ninguna; otra, dos de 1999; otra, una más de 2007; y la que hemos usado, una de 2025.
