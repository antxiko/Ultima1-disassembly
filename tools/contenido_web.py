#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Ultima I'
EDITOR = 'Origin Systems / Pony Canyon'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/Ultima1-disassembly'
SHA1 = '6077c18d50c4d15bcf5698afb8b2bcab9f95b6d0'
TAM = 307270
CODIGO = 160138
DATOS = 147132
RUTINAS = 6540
INSTRUCCIONES = 81948
COMENTARIOS = 37955


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Ultima I</em> es un juego de Richard Garriott y Origin Systems, en la versi&oacute;n de Pony Canyon, para MSX. Todos '
       'los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y '
       'documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Ultima I</em> is a Richard Garriott and Origin Systems, in the Pony Canyon version game for the MSX. All rights in '
       'the game remain with their holders. This is preservation, study and documentation work, and the image of the original is '
       'not distributed.'}

PORTADA = {'es': {'titulo': 'Ultima I (MSX2) - desensamblado comentado',
        'claim': 'El primer Ultima, en japon&eacute;s y para MSX2. Aqu&iacute; est&aacute; <b>el mundo entero</b>, los pueblos, '
                 'los castillos y los monstruos, <b>todos los textos traducidos</b>, cada regla con su cuenta y la partida '
                 'acabada. Y sus secretos: en cuatro castillos <b>a la princesa no se la puede rescatar</b>, el hechizo '
                 'm&aacute;s caro <b>le dobla la fuerza al malo</b>, y hay <b>un mensaje escondido</b> de quien lo '
                 'program&oacute;.',
        'ficha': ['&copy; 1980 <b>Richard A. Garriott</b>',
                  '&copy; 1986 <b>Origin Systems</b>',
                  'presentado por <b>Pony Canyon</b>',
                  '<b>MSX2</b>, un disquete',
                  'Volcado <b>6077c18d...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos del disquete</b> o de '
                 '<b>ejecutarlo</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'Ultima I (MSX2) - commented disassembly',
        'claim': 'The first Ultima, in Japanese and for the MSX2. Here is <b>the whole world</b>, the towns, the castles and the '
                 'monsters, <b>every text translated</b>, each rule with its sum and the game finished. And its secrets: in four '
                 "castles <b>the princess cannot be rescued</b>, the most expensive spell <b>doubles the villain's strength</b>, "
                 'and there is <b>a hidden message</b> from the programmer.',
        'ficha': ['&copy; 1980 <b>Richard A. Garriott</b>',
                  '&copy; 1986 <b>Origin Systems</b>',
                  'presented by <b>Pony Canyon</b>',
                  '<b>MSX2</b>, one disk',
                  'Dump <b>6077c18d...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the disk's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is about, the character and the controls',
   'de qu&eacute; va, el personaje y los controles'),
  ('THE-WORLD.html',
   'EL-MUNDO.html',
   'The world',
   'El mundo',
   'the whole map and its 84 places',
   'el mapa entero y sus 84 sitios'),
  ('TOWNS-AND-CASTLES.html',
   'PUEBLOS-Y-CASTILLOS.html',
   'Towns and castles',
   'Pueblos y castillos',
   'the ten plans, the shops, the kings and the princess',
   'los diez planos, las tiendas, los reyes y la princesa'),
  ('THE-DUNGEONS.html',
   'LAS-MAZMORRAS.html',
   'The dungeons',
   'Las mazmorras',
   'how they are made and their 25 monsters',
   'c&oacute;mo se hacen y sus 25 monstruos'),
  ('SPACE.html',
   'EL-ESPACIO.html',
   'Space',
   'El espacio',
   'the ships, the 49 sectors and the fighters',
   'las naves, los 49 sectores y los cazas'),
  ('MONDAIN.html', 'MONDAIN.html', 'Mondain', 'Mondain', 'the last fight and the ending', 'el &uacute;ltimo combate y el final'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'from power-up to the credits',
   'de encender a los cr&eacute;ditos'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'each sum: hits, prices, thefts and spells',
   'cada cuenta: golpes, precios, robos y hechizos'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the title, the letters and all the tiles',
   'el t&iacute;tulo, las letras y todas las casillas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'nine tunes, one never heard, and ten noises',
   'nueve m&uacute;sicas, una que nunca suena, y diez ruidos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'all 1,009, translated', 'los 1.009, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the message, the locked princess and the rest',
   'el mensaje, la princesa encerrada y lo dem&aacute;s')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the seven programs, the protection and the copies',
   'los siete programas, la protecci&oacute;n y las copias')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
